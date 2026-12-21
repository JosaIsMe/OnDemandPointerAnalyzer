"""Line-level teaching model of checkout.c. Direct initializers use canonical addresses."""
import json
from pathlib import Path
from points_to import Program, DemandPointsTo, EagerPointsTo
from slicing import SliceGraph, Instruction, BackwardSlicer, FullRD

source = Path(__file__).with_name("checkout.c").read_text().splitlines()
objects = "standard special shipping points wrapping".split()
addresses = "regular vip fee bonus pack".split()
copies = [('chosen','vip'), ('chosen','regular'), ('discounted','vip'),
          ('credit','bonus'), ('delivery','fee')]
program = Program(frozenset(objects + addresses + [a for a,b in copies]), frozenset(objects),
                  tuple([('addr',a,b) for a,b in zip(addresses,objects)] +
                        [('copy',a,b) for a,b in copies]))
defs = {5:[3,4],6:[5],7:[5],20:[13],22:[12],25:[13],26:[15],27:[14],
        30:[25,5],32:[25,5],36:[27],38:[27],42:[16,3],44:[16],48:[26,3],
        50:[26,3],54:[14],57:[15],58:[20,22],59:[16],60:[14],61:[57,59],
        62:[58,60],63:[62]}
reads = {57:'bonus',58:'chosen',59:'pack',60:'fee'}
writes = dict(zip(range(6,11),addresses))
writes.update({30:'discounted',32:'discounted',36:'delivery',38:'delivery',
               42:'pack',44:'pack',48:'credit',50:'credit',54:'fee'})
branches = {19:(20,22),29:(30,32),35:(36,38),41:(42,44),47:(48,50),53:(54,57)}
lines = sorted(set(defs)|set(branches)|set(writes)|{3,4,12,13,14,15,16})
edges = dict(zip(lines,[(i,) for i in lines[1:]+[64]]))
edges.update(branches)
for first,second in list(branches.values())[:-1]:
    edges[first] = edges[second]
def build(n):
    return Instruction(tuple(map(str,edges[n])),tuple(map(str,defs.get(n,[]))),
                       (reads[n],) if n in reads else (), (writes[n],) if n in writes else ())
graph = SliceGraph(program,{**{str(n):build(n) for n in lines},'64':Instruction()},'3','64')

def trace():
    solver = DemandPointsTo(program)
    events = []
    def query(kind,key):
        values = solver.points_to(key) if kind=='Pt' else solver.pointed_by(key)
        events.append([kind,key,sorted(values)])
        return values
    slicer = BackwardSlicer(graph,lambda x:query('Pt',x),pointed_by=lambda x:query('Rev',x),
                            hybrid=True,threshold=4)
    todo, seen, steps = [63],set(),[]
    while todo:
        n = todo.pop(0)
        seen.add(n)
        events.clear()
        deps = set(map(int,slicer.dependencies(str(n))))
        control = sorted(map(int,graph.control[str(n)]))
        scalar = defs.get(n,[])
        memory = sorted(deps-set(control)-set(scalar))
        todo.extend(sorted(deps-seen-set(todo)))
        steps.append(dict(n=n,scalar=scalar,control=control,memory=memory,events=list(events),
                          todo=todo.copy(),seen=sorted(seen),facts=solver.fact_count))
    eager = EagerPointsTo(program)
    baseline = FullRD(graph,eager.points_to,full_pdg=True)
    assert baseline.slice('63') == slicer.slice('63') == set(map(str,seen))
    return dict(steps=steps,source=source,eager=eager.fact_count)

if __name__ == '__main__':
    print(json.dumps(trace()))
