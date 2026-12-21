"""Generate verified LLVM functions and measure cold backward slices by fact count."""

import argparse
import csv
from pathlib import Path

from llvm_slicing import lower_llvm
from points_to import DemandPointsTo, EagerPointsTo
from slicing import BackwardSlicer


SIZES = (64, 256, 1024)
CASES = ("isolated", "shared8", "shared64", "linear")
DEPTH = 8


def generate(case: str, count: int) -> str:
    """Each region writes an integer through a GEP chain and reads via a pointer slot."""
    width = {"isolated": 1, "shared8": 8, "shared64": 64, "linear": 1}[case]
    lines = ["define i32 @work(i32 %key) {", "entry:"]
    for start in range(0, count, width):
        lines.append(f"  %slot{start} = alloca ptr")
    if case != "linear":
        lines.append("  switch i32 %key, label %region0 [")
        for i in range(1, count):
            lines.append(f"    i32 {i}, label %region{i}")
        lines.append("  ]")

    for i in range(count):
        if case != "linear":
            lines.append(f"region{i}:")
        slot = f"%slot{i - i % width}"
        lines.append(f"  %x{i} = alloca [16 x i32]")
        address = f"%x{i}"
        for step in range(DEPTH):
            target = f"%addr{i}_{step}"
            lines.append(f"  {target} = getelementptr inbounds i32, ptr {address}, i64 1")
            address = target
        lines.extend([
            f"  store i32 {i + 1}, ptr {address}",
            f"  store ptr {address}, ptr {slot}",
            f"  %p{i} = load ptr, ptr {slot}",
            f"  %read{i} = load i32, ptr %p{i}",
        ])
        if case == "linear":
            previous = f"%sum{i - 1}" if i else "0"
            lines.append(f"  %sum{i} = add i32 {previous}, %read{i}")
        else:
            lines.append(f"  ret i32 %read{i}")
    if case == "linear":
        lines.append(f"  ret i32 %sum{count - 1}")
    lines.append("}")
    return "\n".join(lines) + "\n"


def criteria(case, count):
    for label, index in (("first", 0), ("middle", count // 2), ("last", count - 1)):
        yield label, f"%read{index}"
    if case == "linear":
        yield "sum", f"%sum{count - 1}"


def benchmark(case, count, source):
    function = lower_llvm(source, "work")
    eager = EagerPointsTo(function.pointers)
    reads = {node for node, inst in function.graph.instructions.items() if inst.reads}
    for label, criterion in criteria(case, count):
        node = function.criterion(criterion)
        reference = BackwardSlicer(function.graph, eager.points_to)
        expected = reference.slice(node)
        demand = DemandPointsTo(function.pointers)
        actual = BackwardSlicer(function.graph, demand.points_to)
        selected = actual.slice(node)
        if expected != selected:
            raise AssertionError((case, count, criterion, expected ^ selected))
        if not actual.points_to_requests or actual.points_to_requests != reference.points_to_requests:
            raise AssertionError((case, count, criterion, "unexpected query workload"))
        full, partial = eager.fact_count, demand.fact_count
        if not 0 < partial <= full:
            raise AssertionError((case, count, criterion, full, partial))
        yield dict(case=case, regions=count, instructions=len(function.ir),
                   position=label, criterion=criterion, slice_nodes=len(selected),
                   all_reads=len(reads), sliced_reads=len(reads & selected),
                   candidate_writes=actual.memory_candidates, requests=actual.points_to_requests,
                   eager_facts=full, demand_facts=partial, avoided_facts=full - partial,
                   avoided_pct=round(100 * (full - partial) / full, 4),
                   demand_table_entries=demand.table_entries)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--emit", type=Path, help="Also save all generated .ll programs here")
    args = parser.parse_args()
    if args.emit:
        args.emit.mkdir(parents=True, exist_ok=True)
    rows = []
    for count in SIZES:
        for case in CASES:
            source = generate(case, count)
            if args.emit:
                (args.emit / f"{case}-{count}.ll").write_text(source, encoding="utf-8")
            batch = list(benchmark(case, count, source))
            rows.extend(batch)
            print(case, count, [(row["position"], row["avoided_pct"]) for row in batch], flush=True)
    with Path(__file__).with_name("long-results.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(f"PASS: {len(rows)} matching slice sets")


if __name__ == "__main__":
    main()
