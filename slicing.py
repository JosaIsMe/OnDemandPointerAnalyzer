"""Intraprocedural static backward slicing over a normalized CFG."""

from collections import defaultdict
from dataclasses import dataclass
from typing import Callable, Mapping

from points_to import Program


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
    """Hybrid backward slicing with path-local full-overwrite cutoffs."""

    def __init__(self, graph: SliceGraph, points_to: Callable[[str], frozenset[str]],
                 *, pointed_by: Callable[[str], frozenset[str]],
                 threshold: int = 4):
        if threshold < 0:
            raise ValueError("threshold must be nonnegative")
        self.threshold = threshold
        self.graph = graph
        self._points_to = points_to
        self._dependencies: dict[str, frozenset[str]] = {}
        self.cfg_visits = 0
        self.cutoffs = 0
        self._pointed_by = pointed_by
        self._stores = defaultdict(set)
        self._after_store = set()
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
        access = self.graph.instructions[node].stable_access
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
            if before in self._after_store:
                work.extend(self.graph.predecessors[before])
            if not inst.writes:
                continue
            if targets is None:
                targets = self._points_to(pointer)
                if not targets:
                    return result
            pending.append(before)
            if candidates is None:
                # A short predecessor list can be cheaper than a large inverse table.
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
            if not targets.isdisjoint(self._points_to(address)):
                result.add(store)
                break

    def _object_stores(self, targets):
        candidates = set()
        for obj in targets:
            for address in self._pointed_by(obj):
                candidates.update(self._stores.get(address, ()))
        return candidates
