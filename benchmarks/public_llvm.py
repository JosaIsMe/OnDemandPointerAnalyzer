"""Compare cold slices for every load and return in supported LLVM test functions."""
import csv
from pathlib import Path
from statistics import median
from time import perf_counter_ns
import tracemalloc

from llvmlite import binding as llvm

from benchmarks.fetch_llvm import ROOT, SUITES
from llvm_slicing import _lower_function
from points_to import DemandPointsTo, EagerPointsTo
from slicing import BackwardSlicer


def run(function, criterion, backend):
    start = perf_counter_ns()
    solver = backend(function.pointers)
    slicer = BackwardSlicer(function.graph, solver.points_to)
    selected = slicer.slice(criterion)
    elapsed = perf_counter_ns() - start
    return selected, elapsed, solver, slicer.points_to_requests


def measure(function, criterion):
    backends = {"eager": EagerPointsTo, "demand": DemandPointsTo}
    samples = {name: [] for name in backends}
    results = {}
    for name, backend in backends.items():
        tracemalloc.start()
        try:
            selected, _, solver, requests = run(function, criterion, backend)
            peak = tracemalloc.get_traced_memory()[1]
        finally:
            tracemalloc.stop()
        if name == "eager":
            expected = selected
            expected_requests = requests
        elif selected != expected or requests != expected_requests:
            raise AssertionError((criterion, selected ^ expected, requests, expected_requests))
        results[name + "_facts"] = solver.fact_count
        results[name + "_peak_bytes"] = peak
    for trial in range(30):
        order = backends if trial % 2 == 0 else reversed(backends)
        for name in order:
            elapsed = run(function, criterion, backends[name])[1]
            samples[name].append(elapsed)
    for name, times in samples.items():
        results[name + "_us"] = median(times) / 1000
    return dict(slice_size=len(expected), requests=expected_requests, **results)


def save(name, rows):
    with Path(__file__).with_name(name).open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def main():
    files = sorted(path for suite in SUITES for path in (ROOT / suite).glob("*.ll"))
    if len(files) != 231:
        raise RuntimeError("Run python -B benchmarks/fetch_llvm.py first")
    coverage, rows = [], []
    for path in files:
        relative = path.relative_to(ROOT).as_posix()
        try:
            module = llvm.parse_assembly(path.read_text(encoding="utf-8"))
            module.verify()
        except RuntimeError as error:
            coverage.append(dict(file=relative, function="", status="invalid IR", detail=str(error).splitlines()[0]))
            continue
        with module:
            for function in module.functions:
                if function.is_declaration:
                    continue
                info = dict(file=relative, function=function.name)
                try:
                    lowered = _lower_function(function)
                except ValueError as error:
                    coverage.append(dict(**info, status="unsupported", detail=str(error)[:130]))
                    continue
                coverage.append(dict(**info, status="supported", detail=""))
                for node, inst in zip(lowered.ir, (i for b in function.blocks for i in b.instructions), strict=True):
                    if inst.opcode in {"load", "ret"}:
                        rows.append(dict(**info, criterion=node, opcode=inst.opcode,
                                         instructions=len(lowered.ir), **measure(lowered, node)))
    save("public-coverage.csv", coverage)
    save("public-results.csv", rows)
    print(len(files), "files,", len(rows), "matched criteria")
    for label, subset in [
        ("all", rows), ("queried", [r for r in rows if r["requests"]]),
        ("no queries", [r for r in rows if not r["requests"]]),
    ]:
        print(label, len(subset), "criteria", len({r["file"] for r in subset}), "files")
        for metric in ("facts", "us", "peak_bytes"):
            eager, demand = (sum(r[mode + "_" + metric] for r in subset) for mode in ("eager", "demand"))
            if eager:
                print(metric, eager, demand, "reduction", round(100 * (1 - demand / eager), 2))


if __name__ == "__main__":
    main()
