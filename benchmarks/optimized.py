"""Compare object-driven and hybrid slicing with matched full PTA references."""
import csv
from collections import defaultdict
from pathlib import Path

from llvmlite import binding as llvm

from benchmarks.fetch_llvm import ROOT
from benchmarks.long_llvm import CASES, SIZES, criteria, generate
from llvm_slicing import lower_llvm, _lower_function
from points_to import DemandPointsTo, EagerPointsTo
from slicing import BackwardSlicer


HERE = Path(__file__).parent


def compare(function, queries):
    full = EagerPointsTo(function.pointers)
    for name, criterion in queries:
        node = function.criterion(criterion)
        row = dict(program=name, criterion=criterion, eager=full.fact_count)
        for strong in (False, True):
            reference = BackwardSlicer(function.graph, full.points_to, strong=strong)
            expected = reference.slice(node)
            if not strong:
                weak = expected
            elif not expected <= weak:
                raise AssertionError((name, criterion, expected - weak))
            row["strong_size" if strong else "weak_size"] = len(expected)
            for label in ("forward", "object", "hybrid"):
                solver = DemandPointsTo(function.pointers)
                reverse = solver.pointed_by if label != "forward" else None
                slicer = BackwardSlicer(function.graph, solver.points_to, pointed_by=reverse,
                                        strong=strong, hybrid=label == "hybrid")
                actual = slicer.slice(node)
                if expected != actual:
                    raise AssertionError((name, criterion, label, strong, actual ^ expected))
                prefix = label + ("_strong" if strong else "")
                row[prefix] = solver.fact_count
                row[prefix + "_visits"] = slicer.cfg_visits
                row[prefix + "_cuts"] = slicer.cutoffs
                if not 0 <= solver.fact_count <= full.fact_count:
                    raise AssertionError((name, criterion, prefix))
        yield row


def public():
    inputs = defaultdict(lambda: defaultdict(list))
    with (HERE / "public-results.csv").open(encoding="utf-8") as stream:
        for row in csv.DictReader(stream):
            name = row["file"] + "@" + row["function"]
            inputs[row["file"]][row["function"]].append((name, row["criterion"]))
    for path, functions in inputs.items():
        with llvm.parse_assembly((ROOT / path).read_text(encoding="utf-8")) as module:
            module.verify()
            for function, queries in functions.items():
                yield from compare(_lower_function(module.get_function(function)), queries)


def long_inputs():
    for count in SIZES:
        for case in CASES:
            function = lower_llvm(generate(case, count), "work")
            queries = [(f"{case}-{count}", criterion) for _, criterion in criteria(case, count)]
            yield from compare(function, queries)


def save(suite, rows):
    with (HERE / f"optimized-{suite}.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(suite, len(rows), "matched", flush=True)
    for field in ("eager", "forward", "object", "hybrid", "forward_strong", "object_strong", "hybrid_strong"):
        print(field, sum(row[field] for row in rows), flush=True)


if __name__ == "__main__":
    save("public", list(public()))
    save("long", list(long_inputs()))
