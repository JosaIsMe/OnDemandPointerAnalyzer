"""Lower a supported LLVM IR function into the shared backward slicer."""

import argparse
from dataclasses import dataclass
import json
from pathlib import Path
import re

from points_to import DemandPointsTo, EagerPointsTo, Program
from slicing import BackwardSlicer, FullRD, Instruction, SliceGraph


SCALAR_OPS = frozenset("""
    add sub mul udiv sdiv urem srem and or xor shl lshr ashr
    icmp trunc zext sext freeze
""".split())
SUPPORTED_OPS = SCALAR_OPS | {
    "alloca", "load", "store", "getelementptr", "bitcast",
    "phi", "select", "br", "switch", "ret",
}
EXIT = "exit"


@dataclass(frozen=True)
class LoweredFunction:
    pointers: Program
    graph: SliceGraph
    ir: dict[str, str]
    names: dict[str, str]

    def criterion(self, value: str) -> str:
        return self.names.get(value, value) if value.startswith("%") else value


def lower_llvm(source: str, function: str) -> LoweredFunction:
    try:
        from llvmlite import binding as llvm
    except ImportError as error:
        raise RuntimeError("Install the LLVM binding with requirements-llvm.txt") from error
    with llvm.parse_assembly(source) as module:
        module.verify()
        return _lower_function(module.get_function(function))


def _lower_function(function) -> LoweredFunction:
    blocks = list(function.blocks)
    if not blocks:
        raise ValueError(f"@{function.name} has no function body")

    def integer(value):
        return value.type.type_kind.name == "integer"

    arguments = tuple(function.arguments)
    if any(not integer(arg) and str(arg.type) != "ptr" for arg in arguments):
        raise ValueError("Only integer and default-address-space pointer arguments are supported")
    groups = {block: tuple(block.instructions) for block in blocks}
    ids = {
        inst: f"b{block_index}.{index}"
        for block_index, block in enumerate(blocks)
        for index, inst in enumerate(groups[block], 1)
    }
    names = {"%" + inst.name: node for inst, node in ids.items() if inst.name}
    ir = {node: str(inst).strip() for inst, node in ids.items()}
    nodes = {node for inst, node in ids.items() if str(inst.type) == "ptr"}
    objects: set[str] = set()
    constraints = []
    instructions = {EXIT: Instruction()}
    stable = {ids[inst] for inst in groups[blocks[0]] if inst.opcode == "alloca"}
    pointer_args = {
        arg: f"arg:{index}" for index, arg in enumerate(arguments) if str(arg.type) == "ptr"
    }
    if pointer_args:
        # Incoming pointers may alias each other and point to further external data.
        external = "obj:external"
        objects.add(external)
        nodes.update(pointer_args.values())
        constraints.append(("addr", external, external))
        constraints.extend(("addr", name, external) for name in pointer_args.values())

    def pointer(value):
        if value in pointer_args:
            return pointer_args[value]
        if str(value.type) == "ptr" and ids.get(value) in nodes:
            return ids[value]
        if str(value.type) == "ptr" and value.value_kind.name == "constant_pointer_null":
            nodes.add("null")
            return "null"
        raise ValueError(f"Unsupported pointer operand: {str(value).strip()}")

    for block, group in groups.items():
        for index, inst in enumerate(group):
            node, op = ids[inst], inst.opcode
            if op not in SUPPORTED_OPS:
                raise ValueError(f"{node}: unsupported opcode {op}")
            operands = tuple(inst.operands)
            for value in operands:
                if value in groups:
                    continue
                if value.type.is_pointer:
                    pointer(value)
                elif not integer(value) or (
                    value not in ids and value not in arguments
                    and value.value_kind.name != "constant_int"
                ):
                    raise ValueError(f"{node}: unsupported operand: {str(value).strip()}")
            if not integer(inst) and str(inst.type) not in {"ptr", "void"}:
                raise ValueError(f"{node}: unsupported result type {inst.type}")
            scalar_defs = [ids[value] for value in operands if value in ids]
            reads, writes = (), ()
            if op in {"load", "store"} and re.search(r"\b(?:load|store)\s+(?:atomic|volatile)\b", ir[node]):
                raise ValueError(f"{node}: atomic or volatile memory access is unsupported")

            if op == "alloca":
                obj = "obj:" + node
                objects.add(obj)
                constraints.append(("addr", node, obj))
            elif op == "load":
                address = pointer(operands[0])
                reads = (address,)
                if str(inst.type) == "ptr":
                    constraints.append(("load", node, address))
            elif op == "store":
                address = pointer(operands[1])
                writes = (address,)
                if operands[0].type.is_pointer:
                    constraints.append(("store", address, pointer(operands[0])))
            elif op in {"getelementptr", "bitcast"}:
                if op == "getelementptr" and not re.search(r"\bgetelementptr\s+inbounds\b", ir[node]):
                    raise ValueError(f"{node}: only inbounds getelementptr is supported")
                constraints.append(("copy", node, pointer(operands[0])))
            elif op in {"phi", "select", "freeze"}:
                if op == "phi":
                    # Incoming values alone miss branch selection for constant inputs.
                    scalar_defs.extend(ids[groups[pred][-1]] for pred in inst.incoming_blocks)
                if str(inst.type) == "ptr":
                    if op == "freeze":
                        raise ValueError(f"{node}: pointer freeze is unsupported")
                    sources = operands[1:] if op == "select" else operands
                    constraints.extend(("copy", node, pointer(value)) for value in sources)

            if op == "ret":
                successors = (EXIT,)
            elif op in {"br", "switch"}:
                successors = tuple(ids[groups[value][0]] for value in operands if value in groups)
            else:
                successors = (ids[group[index + 1]],)
            access = None
            if op in {"load", "store"} and address in stable:
                value_type = inst.type if reads else operands[0].type
                access = (address, str(value_type))
            instructions[node] = Instruction(successors, tuple(dict.fromkeys(scalar_defs)), reads, writes, access)

    pointers = Program(frozenset(nodes | objects), frozenset(objects), tuple(constraints))
    graph = SliceGraph(pointers, instructions, ids[groups[blocks[0]][0]], EXIT)
    return LoweredFunction(pointers, graph, ir, names)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("function", help="LLVM function name without @")
    parser.add_argument("criterion", nargs="+", help="e.g. %%value or b2.3")
    parser.add_argument("--backend", choices=("classical", "lazy-pdg", "demand", "eager", "object", "hybrid"), default="demand")
    parser.add_argument("--threshold", type=int, default=4)
    parser.add_argument("--strong", action="store_true", help="Stop at proven full overwrites")
    args = parser.parse_args()
    try:
        lowered = lower_llvm(args.input.read_text(encoding="utf-8"), args.function)
        full_rd = args.backend in ("classical", "lazy-pdg")
        if full_rd and args.strong:
            parser.error("Full RD uses weak updates. Use eager for strong updates.")
        backend = EagerPointsTo if full_rd or args.backend == "eager" else DemandPointsTo
        solver = backend(lowered.pointers)
        reverse = solver.pointed_by if args.backend in ("object", "hybrid") else None
        if full_rd:
            slicer = FullRD(lowered.graph, solver.points_to, full_pdg=args.backend == "classical")
        else:
            slicer = BackwardSlicer(lowered.graph, solver.points_to, pointed_by=reverse,
                                    strong=args.strong, hybrid=args.backend == "hybrid", threshold=args.threshold)
        slices = {}
        for criterion in args.criterion:
            selected = slicer.slice(lowered.criterion(criterion))
            slices[criterion] = [
                {"id": node, "ir": code} for node, code in lowered.ir.items() if node in selected
            ]
    except (KeyError, OSError, RuntimeError, ValueError) as error:
        parser.error(str(error))
    print(json.dumps({
        "backend": args.backend, "function": args.function, "slices": slices,
        "unique_pointer_facts": solver.fact_count, "strong": args.strong,
        "cfg_visits": slicer.cfg_visits, "cutoffs": slicer.cutoffs,
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
