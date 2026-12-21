"""Intraprocedural static backward slicing over a normalized CFG."""

import argparse
import json
from collections import defaultdict, deque
from dataclasses import dataclass
from pathlib import Path
from typing import Callable, Mapping

from points_to import DemandPointsTo, EagerPointsTo, Program


@dataclass(frozen=True)
class Instruction:
    successors: tuple[str, ...] = ()
    scalar_defs: tuple[str, ...] = ()
    reads: tuple[str, ...] = ()
    writes: tuple[str, ...] = ()
    # Frontend proof of a stable, non-null address and identical access type.
    stable_access: tuple[str, str] | None = None


class SliceGraph:
    """Shared CFG and postdominator-based control dependence."""

    def __init__(
        self, pointers: Program, instructions: Mapping[str, Instruction],
        entry: str, exit_node: str,
    ):
        self.instructions = dict(instructions)
        if entry not in instructions or exit_node not in instructions:
            raise ValueError("Entry and exit must be declared instructions")
        predecessors: dict[str, list[str]] = {node: [] for node in instructions}
        for node, instruction in instructions.items():
            if bool(instruction.successors) == (node == exit_node):
                raise ValueError("Only the designated exit may have no successors")
            if not set(instruction.scalar_defs) <= instructions.keys():
                raise ValueError(f"Undeclared scalar definition at {node}")
            if not set(instruction.reads + instruction.writes) <= pointers.nodes:
                raise ValueError(f"Undeclared memory operand at {node}")
            for successor in instruction.successors:
                if successor not in predecessors:
                    raise ValueError(f"Undeclared CFG successor: {successor}")
                predecessors[successor].append(node)
        self.predecessors = predecessors
        reachable = {entry}
        work = [entry]
        while work:
            for successor in instructions[work.pop()].successors:
                if successor not in reachable:
                    reachable.add(successor)
                    work.append(successor)
        if len(reachable) != len(instructions):
            raise ValueError("All CFG instructions must be reachable from entry")

        postdom = self._immediate_postdominators(exit_node)
        control: dict[str, set[str]] = {node: set() for node in instructions}
        for node, instruction in instructions.items():
            for successor in instruction.successors:
                runner = successor
                while runner != postdom[node]:
                    control[runner].add(node)
                    if runner == exit_node:
                        break
                    runner = postdom[runner]
        self.control = {node: frozenset(items) for node, items in control.items()}

    def _immediate_postdominators(self, exit_node: str) -> dict[str, str]:
        # Dominators on the reversed CFG, processed in reverse postorder.
        seen = {exit_node}
        postorder = []
        stack = [(exit_node, iter(self.predecessors[exit_node]))]
        while stack:
            node, children = stack[-1]
            child = next(children, None)
            if child is None:
                postorder.append(node)
                stack.pop()
            elif child not in seen:
                seen.add(child)
                stack.append((child, iter(self.predecessors[child])))
        if len(seen) != len(self.instructions):
            raise ValueError("All CFG instructions must be able to reach the exit")

        order = list(reversed(postorder))
        rank = {node: index for index, node in enumerate(order)}
        parent = {exit_node: exit_node}
        changed = True
        while changed:
            changed = False
            for node in order[1:]:
                known = (
                    successor for successor in self.instructions[node].successors
                    if successor in parent
                )
                candidate = next(known)
                for successor in known:
                    left, right = candidate, successor
                    while left != right:
                        if rank[left] > rank[right]:
                            left = parent[left]
                        else:
                            right = parent[right]
                    candidate = left
                if parent.get(node) != candidate:
                    parent[node] = candidate
                    changed = True
        return parent


class BackwardSlicer:
    """Uses identical dependence rules with either points-to backend."""

    def __init__(self, graph: SliceGraph, points_to: Callable[[str], frozenset[str]],
                 *, pointed_by: Callable[[str], frozenset[str]] | None = None,
                 strong: bool = False, hybrid: bool = False, threshold: int = 4):
        if threshold < 0:
            raise ValueError("threshold must be nonnegative")
        self.threshold = threshold
        self.graph = graph
        self._points_to = points_to
        self._dependencies: dict[str, frozenset[str]] = {}
        self.points_to_requests = 0
        self.memory_candidates = 0
        self.reverse_requests = 0
        self.cfg_visits = 0
        self.cutoffs = 0
        self._strong = strong
        self._hybrid = hybrid
        self._pointed_by = pointed_by
        self._stores = defaultdict(set)
        self._after_store = set()
        if pointed_by is not None:
            for node, inst in graph.instructions.items():
                for address in inst.writes:
                    self._stores[address].add(node)
            # Mark once, including backedges. Stop before store-free prefixes.
            work = [node for node, inst in graph.instructions.items() if inst.writes]
            while work:
                for successor in graph.instructions[work.pop()].successors:
                    if successor not in self._after_store:
                        self._after_store.add(successor)
                        work.append(successor)

    def slice(self, criterion: str) -> frozenset[str]:
        if criterion not in self.graph.instructions:
            raise KeyError(criterion)
        seen: set[str] = set()
        work = [criterion]
        while work:
            node = work.pop()
            if node not in seen:
                seen.add(node)
                work.extend(self.dependencies(node) - seen)
        return frozenset(seen)

    def dependencies(self, node: str) -> frozenset[str]:
        if node not in self._dependencies:
            instruction = self.graph.instructions[node]
            result = set(instruction.scalar_defs) | self.graph.control[node]
            for pointer in instruction.reads:
                result.update(self._reaching_writes(node, pointer))
            self._dependencies[node] = frozenset(result)
        return self._dependencies[node]

    def _reaching_writes(self, node: str, pointer: str) -> set[str]:
        result: set[str] = set()
        visited: set[str] = set()
        work = list(self.graph.predecessors[node])
        targets = None
        candidates = None
        access = self.graph.instructions[node].stable_access if self._strong else None
        pending = []
        addresses = set()
        while work:
            before = work.pop()
            if before in visited:
                continue
            visited.add(before)
            self.cfg_visits += 1
            inst = self.graph.instructions[before]
            if access is not None and inst.writes and inst.stable_access == access:
                result.add(before)
                self.cutoffs += 1
                if candidates is not None:
                    candidates.discard(before)
                    if not candidates:
                        break
                continue
            if self._pointed_by is None or before in self._after_store:
                work.extend(self.graph.predecessors[before])
            if not inst.writes:
                continue
            if targets is None:
                targets = self._query(pointer)
                if not targets:
                    return result
            if self._pointed_by is None:
                self._check_addresses(before, targets, result)
                continue
            pending.append(before)
            if candidates is None:
                # A short predecessor list can be cheaper than a large inverse table.
                if self._hybrid:
                    addresses.update(inst.writes)
                    if len(addresses) <= self.threshold:
                        continue
                candidates = self._object_stores(targets)
                candidates.difference_update(result)
            for store in pending:
                if store in candidates:
                    candidates.remove(store)
                    result.add(store)
            pending.clear()
            if not candidates:
                break
        for store in pending:
            self._check_addresses(store, targets, result)
        return result

    def _check_addresses(self, store, targets, result):
        for address in self.graph.instructions[store].writes:
            self.memory_candidates += 1
            if not targets.isdisjoint(self._query(address)):
                result.add(store)
                break

    def _object_stores(self, targets):
        candidates = set()
        for obj in targets:
            self.reverse_requests += 1
            for address in self._pointed_by(obj):
                candidates.update(self._stores.get(address, ()))
        self.memory_candidates += len(candidates)
        return candidates

    def _query(self, pointer: str) -> frozenset[str]:
        self.points_to_requests += 1
        return self._points_to(pointer)


class FullRD(BackwardSlicer):
    """Weak-update forward RD. Optionally assemble all PDG predecessor lists."""

    def __init__(self, graph, points_to, *, full_pdg=False):
        super().__init__(graph, points_to)
        stores = [node for node, inst in graph.instructions.items() if inst.writes]
        masks = defaultdict(int)
        incoming = dict.fromkeys(graph.instructions, 0)
        generated = {}
        for index, node in enumerate(stores):
            bit = 1 << index
            generated[node] = bit
            for address in graph.instructions[node].writes:
                for obj in points_to(address):
                    masks[obj] |= bit

        # A bit represents one static store. Propagate it along every nonempty path.
        work = deque(stores)
        queued = set(stores)
        while work:
            node = work.popleft()
            queued.remove(node)
            outgoing = incoming[node] | generated.get(node, 0)
            for child in graph.instructions[node].successors:
                updated = incoming[child] | outgoing
                if updated != incoming[child]:
                    incoming[child] = updated
                    if child not in queued:
                        work.append(child)
                        queued.add(child)
        self.read_defs = {}
        for node, inst in graph.instructions.items():
            for pointer in inst.reads:
                aliases = 0
                for obj in points_to(pointer):
                    aliases |= masks[obj]
                bits = incoming[node] & aliases
                definitions = set()
                while bits:
                    bit = bits & -bits
                    definitions.add(stores[bit.bit_length() - 1])
                    bits ^= bit
                self.read_defs[node, pointer] = definitions
        if full_pdg:
            for node in graph.instructions:
                self.dependencies(node)

    def _reaching_writes(self, node, pointer):
        return self.read_defs[node, pointer]


def load_input(path: Path) -> tuple[Program, SliceGraph]:
    raw = json.loads(path.read_text(encoding="utf-8"))
    pointers = Program(
        frozenset(raw["pointer_nodes"]),
        frozenset(raw["objects"]),
        tuple(tuple(row) for row in raw["constraints"]),
    )
    instructions = {
        node: Instruction(
            tuple(fields.get("successors", ())),
            tuple(fields.get("scalar_defs", ())),
            tuple(fields.get("reads", ())),
            tuple(fields.get("writes", ())),
        )
        for node, fields in raw["instructions"].items()
    }
    return pointers, SliceGraph(pointers, instructions, raw["entry"], raw["exit"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("criterion", nargs="+")
    parser.add_argument("--backend", choices=("demand", "eager"), default="demand")
    args = parser.parse_args()
    try:
        program, graph = load_input(args.input)
        backend = DemandPointsTo if args.backend == "demand" else EagerPointsTo
        solver = backend(program)
        slicer = BackwardSlicer(graph, solver.points_to)
        slices = {criterion: sorted(slicer.slice(criterion)) for criterion in args.criterion}
    except (KeyError, OSError, TypeError, ValueError) as error:
        parser.error(str(error))
    print(json.dumps({
        "backend": args.backend,
        "slices": slices,
        "unique_pointer_facts": solver.fact_count,
        "points_to_requests": slicer.points_to_requests,
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
