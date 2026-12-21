"""Cold, weak-update ablation and threshold sweep. Run as python -m benchmarks.study."""
import csv
from collections import defaultdict
from pathlib import Path

from llvmlite import binding as llvm

from benchmarks.fetch_llvm import ROOT
from benchmarks.long_llvm import CASES, SIZES, criteria, generate
from llvm_slicing import _lower_function, lower_llvm
from points_to import DemandPointsTo, EagerPointsTo
from slicing import BackwardSlicer, FullRD

HERE = Path(__file__).parent
THRESHOLDS = (0, 1, 2, 4, 8, 16, 32)


def write_csv(name, rows):
    rows = list(rows)
    with (HERE / name).open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(name, len(rows), flush=True)


def inputs():
    by_file = defaultdict(lambda: defaultdict(list))
    with (HERE / "public-results.csv").open(encoding="utf-8") as stream:
        for row in csv.DictReader(stream):
            by_file[row["file"]][row["function"]].append(row["criterion"])
    for path, functions in by_file.items():
        with llvm.parse_assembly((ROOT / path).read_text(encoding="utf-8")) as module:
            module.verify()
            for name, queries in functions.items():
                yield "llvm", path + "@" + name, _lower_function(module.get_function(name)), queries
    for count in SIZES:
        for case in CASES:
            queries = [value for _, value in criteria(case, count)]
            yield "long", f"{case}-{count}", lower_llvm(generate(case, count), "work"), queries


def real_inputs():
    coverage = []
    files = sorted((HERE / "stb").glob("*.ll"))
    if not files:
        raise RuntimeError("Compile stb inputs first")
    for path in files:
        with llvm.parse_assembly(path.read_text(encoding="utf-8")) as module:
            module.verify()
            for func in module.functions:
                if func.is_declaration:
                    continue
                name = path.stem + "@" + func.name
                ops = [i.opcode for block in func.blocks for i in block.instructions]
                info = dict(program=name, instructions=len(ops))
                try:
                    function = _lower_function(func)
                except ValueError as error:
                    coverage.append(dict(**info, status=str(error).splitlines()[0][:140]))
                    continue
                pairs = list(zip(function.ir, ops, strict=True))
                loads = [node for node, op in pairs if op == "load"]
                if len(ops) < 34 or not loads:
                    coverage.append(dict(**info, status="short or no load"))
                    continue
                coverage.append(dict(**info, status="selected"))
                queries = [loads[0], loads[len(loads) // 2], loads[-1]]
                queries.extend(node for node, op in pairs if op == "ret")
                yield "stb", name, function, list(dict.fromkeys(queries))
    write_csv("stb-coverage.csv", coverage)


def measure(cases):
    for suite, name, function, queries in cases:
        graph = function.graph
        full = EagerPointsTo(function.pointers)
        baseline = FullRD(graph, full.points_to, full_pdg=True)
        for criterion in queries:
            node = function.criterion(criterion)
            expected = baseline.slice(node)
            for mode in ["B0", "B1", "B2", "B3", *(f"T{k}" for k in THRESHOLDS)]:
                solver = full if mode in ("B0", "B1", "B2") else DemandPointsTo(function.pointers)
                if mode == "B0":
                    engine = baseline
                elif mode == "B1":
                    engine = FullRD(graph, full.points_to)
                elif mode.startswith("T"):
                    engine = BackwardSlicer(graph, solver.points_to, pointed_by=solver.pointed_by,
                                            hybrid=True, threshold=int(mode[1:]))
                else:
                    engine = BackwardSlicer(graph, solver.points_to)
                selected = engine.slice(node)
                if selected != expected:
                    raise AssertionError((name, criterion, mode, selected ^ expected))
                for item in selected:
                    if engine.dependencies(item) != baseline.dependencies(item):
                        raise AssertionError((name, criterion, mode, item))
                reads = len(baseline.read_defs) if mode in ("B0", "B1") else sum(
                    len(graph.instructions[item].reads) for item in selected
                )
                yield dict(suite=suite, program=name, criterion=criterion, mode=mode,
                           instructions=len(function.ir), slice_size=len(selected),
                           facts=solver.fact_count, reads=reads,
                           edges=sum(map(len, engine._dependencies.values())),
                           constraints=len(set(function.pointers.constraints) if solver is full else solver.activated),
                           visits=engine.cfg_visits, reverse=engine.reverse_requests)


if __name__ == "__main__":
    write_csv("study.csv", measure(inputs()))
    write_csv("study-stb.csv", measure(real_inputs()))
