"""Generate deterministic synthetic dependence graphs; standard library only."""
import json
from pathlib import Path

def graph(sizes, shared=False, proof='disjoint', cycle=False, cost=1, probability=0.5):
    nodes = {'return': {'work': 1}}
    edges = []
    for branch, size in enumerate(sizes):
        region = f'branch_{branch}'
        root = f'{region}_0'
        edge = dict(**{'from': root, 'to': 'return'}, may=True,
                    cost=cost, probability=probability)
        if proof != 'missing':
            edge.update(read_object='allocation_read',
                        write_object='allocation_read' if proof == 'same' else f'allocation_{branch}')
        edges.append(edge)
        for i in range(size):
            name = f'{region}_{i}'
            nodes[name] = dict(work=1, region=region, summary_work=size-i)
            if i:
                edges.append({'from': name, 'to': f'{region}_{i-1}'})
        if shared:
            edges.append({'from': root, 'to': 'return'})
        if cycle:
            edges.append({'from': root, 'to': f'{region}_{size-1}'})
    return dict(nodes=nodes, edges=edges, criterion='return')

def cases():
    return {
        'budget_competition': graph([1, 32, 256]),
        'reverse_order': graph([256, 32, 1]),
        'shared_regions': graph([32, 256], shared=True),
        'unknown_objects': graph([32, 256], proof='missing'),
        'same_object': graph([32, 256], proof='same'),
        'cyclic_unknown': graph([32, 256], proof='missing', cycle=True),
        'threshold_equal': graph([32], cost=16),
        'low_probability': graph([256], probability=0.001),
        'wide_fan_in': graph([16]*128),
        'deep_chain': graph([10000]),
    }

if __name__ == '__main__':
    target = Path(__file__).parent / 'inputs'
    target.mkdir(exist_ok=True)
    for name, value in cases().items():
        (target / f'{name}.json').write_text(json.dumps(value, indent=2), encoding='utf-8')
