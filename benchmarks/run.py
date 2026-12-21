"""Run budget sweeps and check slices against an independent reachability oracle."""
import argparse
import csv
import importlib.util
import json
import statistics
from pathlib import Path

def reachable(g, remove_proven=False):
    incoming = {n: [] for n in g['nodes']}
    for e in g['edges']:
        a, b = e.get('read_object'), e.get('write_object')
        if remove_proven and e.get('may') and a is not None and b is not None and a != b:
            continue
        incoming[e['to']].append(e['from'])
    seen, todo = set(), [g['criterion']]
    while todo:
        n = todo.pop()
        if n not in seen:
            seen.add(n)
            todo.extend(incoming[n])
    return seen

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--analyzer', type=Path, default=Path(__file__).resolve().parents[1] / 'analyzer.py')
    p.add_argument('--budgets', type=int, nargs='+', default=[0, 1, 2, 8, 128])
    p.add_argument('--repeat', type=int, default=7)
    p.add_argument('--output', type=Path, default=Path(__file__).parent / 'results.csv')
    args = p.parse_args()
    if args.repeat < 1 or any(b < 0 for b in args.budgets):
        p.error('repeat must be positive and budgets nonnegative')
    spec = importlib.util.spec_from_file_location('benchmark_analyzer', args.analyzer)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    rows = []
    for path in sorted((Path(__file__).parent / 'inputs').glob('*.json')):
        g = json.loads(path.read_text(encoding='utf-8'))
        module.validate(g)
        coarse, oracle = reachable(g), reachable(g, True)
        for budget in args.budgets:
            for mode in ('coarse', 'ordered', 'benefit'):
                module.analyze(g, mode, budget)  # warm up
                runs = [module.analyze(g, mode, budget) for _ in range(args.repeat)]
                for r in runs:
                    actual = set(r['slice'])
                    assert oracle <= actual <= coarse, (path.name, mode, budget)
                    assert r['queries'] <= budget
                    assert r['visited_work'] == sum(g['nodes'][n].get('work', 1) for n in actual)
                    if mode == 'coarse' or budget == 0:
                        assert actual == coarse
                    if mode == 'ordered' and budget >= sum(bool(e.get('may')) for e in g['edges']):
                        assert actual == oracle
                r = runs[0]
                rows.append(dict(case=path.stem, mode=mode, budget=budget,
                    **{k:r[k] for k in ('slice_size', 'visited_work', 'queries', 'pruned')},
                    oracle_size=len(oracle), excess_nodes=r['slice_size']-len(oracle),
                    median_ms=statistics.median(x['elapsed_ms'] for x in runs),
                    median_refinement_ms=statistics.median(x['refinement_ms'] for x in runs)))
    if not rows:
        raise RuntimeError('No inputs: run generate.py first')
    with args.output.open('w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(f'PASS: {len(rows)} configurations; results: {args.output}')

if __name__ == '__main__':
    main()
