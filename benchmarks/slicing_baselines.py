"""Generate CFG workloads and compare eager and demand Andersen backends."""

import argparse
import csv
from dataclasses import dataclass
from pathlib import Path
from statistics import median
from time import perf_counter

from points_to import DemandPointsTo, EagerPointsTo, Program
from slicing import BackwardSlicer, Instruction, SliceGraph


@dataclass(frozen=True)
class Workload:
    name: str
    pointers: Program
    instructions: dict[str, Instruction]
    entry: str
    criteria: tuple[str, ...]
    expected: tuple[frozenset[str], ...]


def regions(name: str, region_count: int, chain_length: int, query_count: int,
            shared_slot: bool = False, scalar_only: bool = False) -> Workload:
    instructions = {"entry": Instruction(tuple(f"r{i}.root" for i in range(region_count))),
                    "exit": Instruction()}
    constraints = []
    objects = set()
    criteria = []
    expected = []
    for index in range(region_count):
        def node(part):
            return f"r{index}.{part}"

        slot = "shared.slot" if shared_slot else node("slot")
        data, noise = node("data"), node("noise")
        objects.update((slot, data, noise))
        chain = [node(f"ptr{step}") for step in range(chain_length)]
        root, loaded, unrelated = node("root"), node("load_addr"), node("unrelated")
        constraints.extend((
            ("addr", root, slot),
            ("addr", chain[0], data),
            ("addr", unrelated, noise),
            ("store", root, chain[-1]),
            ("load", loaded, root),
        ))
        constraints.extend(("copy", after, before) for before, after in zip(chain, chain[1:]))

        pointer_store, write, noise_write, sink = (
            node("write_addr"), node("write"), node("noise_write"), node("sink")
        )
        instructions[root] = Instruction((chain[0],))
        for step, current in enumerate(chain):
            successor = chain[step + 1] if step + 1 < len(chain) else pointer_store
            definitions = (chain[step - 1],) if step else ()
            instructions[current] = Instruction((successor,), definitions)
        instructions[pointer_store] = Instruction((loaded,), (root, chain[-1]), writes=(root,))
        instructions[loaded] = Instruction((write,), (root,), reads=(root,))
        instructions[write] = Instruction((unrelated,), (chain[0],), writes=(chain[0],))
        instructions[unrelated] = Instruction((noise_write,))
        instructions[noise_write] = Instruction((sink,), (unrelated,), writes=(unrelated,))
        instructions[sink] = Instruction(("exit",), (loaded,), reads=(loaded,))
        if index < query_count:
            criteria.append(sink)
            expected.append(frozenset([root, *chain, pointer_store, loaded, write, sink, "entry"]))

    if scalar_only:
        criteria = ["entry"]
        expected = [frozenset({"entry"})]
    nodes = frozenset(name for _, left, right in constraints for name in (left, right))
    program = Program(nodes, frozenset(objects), tuple(constraints))
    return Workload(name, program, instructions, "entry", tuple(criteria), tuple(expected))


def loop_merge() -> Workload:
    program = Program(frozenset({"a", "p", "obj"}), frozenset({"obj"}),
                      (("addr", "a", "obj"), ("copy", "p", "a")))
    instructions = {
        "a": Instruction(("p",)),
        "p": Instruction(("initial",), ("a",)),
        "initial": Instruction(("header",), ("a",), writes=("a",)),
        "header": Instruction(("body", "done")),
        "body": Instruction(("header",), ("p",), writes=("p",)),
        "done": Instruction(("exit",), ("p",), reads=("p",)),
        "exit": Instruction(),
    }
    return Workload("loop_merge", program, instructions, "a", ("done",),
                    (frozenset({"a", "p", "initial", "header", "body", "done"}),))


def workloads() -> tuple[Workload, ...]:
    return (
        loop_merge(),
        regions("scalar_only", 64, 12, 0, scalar_only=True),
        regions("local_small", 16, 12, 1),
        regions("local_large", 256, 12, 1),
        regions("quarter_coverage", 64, 12, 16),
        regions("full_coverage", 64, 12, 64),
        regions("shared_slot", 64, 12, 1, shared_slot=True),
    )


def measure(case: Workload, backend, repeat: int) -> dict:
    graph = SliceGraph(case.pointers, case.instructions, case.entry, "exit")
    prep_times = []
    slice_times = []
    total_times = []
    for _ in range(repeat):
        start = perf_counter()
        pointers = backend(case.pointers)
        prepared = perf_counter()
        slicer = BackwardSlicer(graph, pointers.points_to)
        slices = tuple(slicer.slice(criterion) for criterion in case.criteria)
        end = perf_counter()
        for criterion, actual, expected in zip(case.criteria, slices, case.expected, strict=True):
            if actual != expected:
                raise AssertionError(
                    f"{case.name}/{backend.__name__}/{criterion}: "
                    f"missing={sorted(expected - actual)}, extra={sorted(actual - expected)}"
                )
        prep_times.append(prepared - start)
        slice_times.append(end - prepared)
        total_times.append(end - start)
        metrics = {
            "slice_nodes_total": sum(map(len, slices)),
            "memory_candidates": slicer.memory_candidates,
            "points_to_requests": slicer.points_to_requests,
            "unique_pointer_facts": pointers.fact_count,
            "demand_tables": getattr(pointers, "expanded_queries", ""),
            "demand_table_entries": getattr(pointers, "table_entries", ""),
        }
        del slicer, pointers
    return {
        "case": case.name,
        "backend": "demand" if backend is DemandPointsTo else "eager",
        "cfg_nodes": len(case.instructions),
        "constraints": len(case.pointers.constraints),
        "criteria": len(case.criteria),
        **metrics,
        "median_pointer_setup_ms": round(1000 * median(prep_times), 3),
        "median_slice_ms": round(1000 * median(slice_times), 3),
        "median_setup_and_slice_ms": round(1000 * median(total_times), 3),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repeat", type=int, default=7)
    parser.add_argument("--output", type=Path, default=Path(__file__).with_name("slicing-results.csv"))
    args = parser.parse_args()
    if args.repeat < 1:
        parser.error("--repeat must be positive")
    rows = []
    for case in workloads():
        eager = measure(case, EagerPointsTo, args.repeat)
        demand = measure(case, DemandPointsTo, args.repeat)
        if demand["unique_pointer_facts"] > eager["unique_pointer_facts"]:
            raise AssertionError(f"{case.name}: demand produced more unique facts than eager")
        for metric in ("memory_candidates", "points_to_requests"):
            if eager[metric] != demand[metric]:
                raise AssertionError(f"{case.name}: different slicer workload for {metric}")
        rows.extend((eager, demand))
    with args.output.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=tuple(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(f"PASS: {len(rows) // 2} workloads, all slice node sets match; {args.output}")


if __name__ == "__main__":
    main()
