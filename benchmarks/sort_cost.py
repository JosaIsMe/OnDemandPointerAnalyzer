"""Measure the cost of sorting empty/singleton candidate lists on identical slices."""
import csv
import random
import json
import statistics
from pathlib import Path
from detail import HERE, analyze

source = Path(analyze.__code__.co_filename).read_text(encoding="utf-8-sig")
original = "if mode=='benefit': candidates=sorted(candidates,key=estimate,reverse=True)"
guarded = "if mode=='benefit' and len(candidates)>1: candidates=sorted(candidates,key=estimate,reverse=True)"
assert source.count(original) == 1
namespace = {"__name__": "guarded_experiment"}
exec(compile(source.replace(original, guarded), "<guarded>", "exec"), namespace)
rng = random.Random(20261215)
rows = []
for path in sorted((HERE / "inputs").glob("*.json")):
    graph = json.loads(path.read_text(encoding="utf-8"))
    for budget in (0, 1, 2, 3, 8, 128):
        variants = [("ordered", analyze, "ordered"), ("original", analyze, "benefit"),
                    ("guarded", namespace["analyze"], "benefit")]
        samples = {name: [] for name, _, _ in variants}
        for trial in range(32):
            rng.shuffle(variants)
            results = {}
            for name, func, mode in variants:
                result = func(graph, mode, budget)
                results[name] = result
                if trial:
                    samples[name].append(result["elapsed_ms"])
            for key in ("slice", "queries", "pruned", "trace", "visited_work"):
                assert results["original"][key] == results["guarded"][key]
        rows.append(dict(case=path.stem, budget=budget,
                         same_as_ordered=results["original"]["slice"] == results["ordered"]["slice"],
                         **{name+"_ms": statistics.median(times) for name,times in samples.items()}))
with (HERE / "sort-cost.csv").open("w", encoding="utf-8", newline="") as file:
    writer = csv.DictWriter(file, fieldnames=list(rows[0]))
    writer.writeheader()
    writer.writerows(rows)
for row in rows:
    if row["budget"] == 1:
        print(row)
for budget in (0,1,2,3,8,128):
    matched = [r for r in rows if r["budget"] == budget and r["same_as_ordered"]]
    print(budget,len(matched),[statistics.median(r[k]/r["ordered_ms"] for r in matched)
                              for k in ("original_ms", "guarded_ms")])
