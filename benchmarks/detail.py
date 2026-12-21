"""Run the four-policy comparison and exhaust the three-branch orderings."""
import csv
import itertools
import json
import random
import statistics
import sys
from pathlib import Path

from run import reachable

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent if (HERE.parent / "analyzer.py").exists()
                       else Path("D:/Codex_Project/SA_Final")))
from analyzer import analyze, validate

MODES = ("coarse", "ordered", "rank_only", "benefit")
BUDGETS = (0, 1, 2, 3, 8, 128)
REPEATS = 31


def policies(graph):
    # The original benefit check is p * saving > cost. On these nonnegative
    # inputs, -1 forces it true even for a required region. No timed copying.
    forced = dict(graph, edges=[dict(e, cost=-1) if e.get("may") else e
                                for e in graph["edges"]])
    return {name: (forced, "benefit") if name == "rank_only" else (graph, name)
            for name in MODES}


def sweep(graph, name, rng):
    validate(graph)
    coarse = reachable(graph)
    oracle = reachable(graph, True)
    candidates = sum(bool(e.get("may")) for e in graph["edges"])
    variants = policies(graph)
    configs = list(itertools.product(BUDGETS, MODES))
    samples = {key: [] for key in configs}
    ref_times = {key: [] for key in configs}
    results = {}
    for trial in range(REPEATS + 1):
        rng.shuffle(configs)
        for budget, mode in configs:
            key = budget, mode
            r = analyze(*variants[mode], budget)
            actual = set(r["slice"])
            assert oracle <= actual <= coarse
            assert r["queries"] <= budget
            assert r["visited_work"] == sum(graph["nodes"][n]["work"] for n in actual)
            if budget == 0 or mode == "coarse":
                assert actual == coarse
            if mode in ("ordered", "rank_only"):
                assert r["queries"] == min(budget, candidates)
                if budget >= candidates:
                    assert actual == oracle
            if trial:
                assert results[key]["slice"] == r["slice"]
                samples[key].append(r["elapsed_ms"])
                ref_times[key].append(r["refinement_ms"])
            else:
                results[key] = r
    for budget, mode in sorted(configs):
        key = budget, mode
        r = results[key]
        q1, median, q3 = statistics.quantiles(samples[key], n=4, method="inclusive")
        yield dict(case=name, budget=budget, mode=mode, slice_size=r["slice_size"],
                   oracle_size=len(oracle), excess_nodes=r["slice_size"]-len(oracle),
                   queries=r["queries"], pruned=r["pruned"], visited_work=r["visited_work"],
                   same_slice_as_ordered=r["slice"] == results[budget,"ordered"]["slice"],
                   median_ms=median, p25_ms=q1, p75_ms=q3,
                   median_refinement_ms=statistics.median(ref_times[key]))


def permutations(graph):
    candidates = [e for e in graph["edges"] if e.get("may")]
    assert len(candidates) == 3
    for order in itertools.permutations(candidates):
        labels = [graph["nodes"][e["from"]]["summary_work"] for e in order]
        replacements = iter(order)
        g = dict(graph, edges=[next(replacements) if e.get("may") else e for e in graph["edges"]])
        for name, args in policies(g).items():
            if name == "coarse":
                continue
            runs = [analyze(*args, b) for b in range(4)]
            assert all(reachable(g, True) <= set(r["slice"]) <= reachable(g) for r in runs)
            def needed(limit):
                return next((r["queries"] for r in runs if r["slice_size"] <= limit), None)
            yield dict(order=" / ".join(map(str, labels)), mode=name,
                       **{f"size_b{i}": r["slice_size"] for i, r in enumerate(runs)},
                       q_le_34=needed(34), q_le_2=needed(2), q_eq_1=needed(1))


def save(name, rows):
    with (HERE / name).open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


if __name__ == "__main__":
    rng = random.Random(20261215)
    rows = []
    for path in sorted((HERE / "inputs").glob("*.json")):
        graph = json.loads(path.read_text(encoding="utf-8"))
        rows.extend(sweep(graph, path.stem, rng))
        if path.stem == "budget_competition":
            orders = list(permutations(graph))
    assert len(rows) == 240 and len(orders) == 18
    save("detail.csv", rows)
    save("orders.csv", orders)
    print(f"PASS: {len(rows)} configurations x {REPEATS} trials, {len(orders)} order-policy pairs")
