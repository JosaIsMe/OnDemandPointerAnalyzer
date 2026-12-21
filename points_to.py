"""Andersen points-to analysis over a finite, normalized constraint program."""

from collections import defaultdict, deque
from dataclasses import dataclass
from functools import partial
from types import MappingProxyType
from typing import Callable, Literal, Mapping


Operation = Literal["addr", "copy", "load", "store"]
Constraint = tuple[Operation, str, str]
Query = tuple[Literal["pt", "rev"], str]


@dataclass(frozen=True)
class Program:
    # Object IDs share the node namespace: Pt(o) is the content of object o.
    nodes: frozenset[str]
    objects: frozenset[str]
    constraints: tuple[Constraint, ...]

    def __post_init__(self):
        if not self.objects <= self.nodes:
            raise ValueError("Every abstract object must also be a node")
        for op, left, right in self.constraints:
            if op not in ("addr", "copy", "load", "store"):
                raise ValueError(f"Unsupported constraint: {op}")
            if left not in self.nodes or right not in self.nodes:
                raise ValueError(f"Undeclared node in {(op, left, right)}")
            if op == "addr" and right not in self.objects:
                raise ValueError(f"Address target is not an object: {right}")


def solve_eager(program: Program) -> Mapping[str, frozenset[str]]:
    """Independent exhaustive fixed point for checking demand answers."""
    points = {node: set() for node in program.nodes}
    changed = True
    while changed:
        changed = False
        for op, left, right in program.constraints:
            if op == "addr":
                transfers = [(left, {right})]
            elif op == "copy":
                transfers = [(left, points[right])]
            elif op == "load":
                transfers = [(left, points[obj]) for obj in points[right]]
            else:
                transfers = [(obj, points[right]) for obj in points[left]]

            for target, values in transfers:
                before = len(points[target])
                points[target].update(values)
                changed |= len(points[target]) != before

    return MappingProxyType({node: frozenset(values) for node, values in points.items()})


class EagerPointsTo:
    """Exhaustive Andersen analysis with a worklist of new facts."""

    def __init__(self, program: Program):
        points = {node: set() for node in program.nodes}
        copies = defaultdict(set)
        loads = defaultdict(list)
        stores = defaultdict(list)
        seeds = []
        work = deque()
        for op, left, right in program.constraints:
            if op == "addr":
                seeds.append((left, right))
            elif op == "copy":
                copies[right].add(left)
            elif op == "load":
                loads[right].append(left)
            else:
                stores[left].append(right)

        def emit(node, obj):
            if obj not in points[node]:
                points[node].add(obj)
                work.append((node, obj))

        def connect(source, target):
            if target not in copies[source]:
                copies[source].add(target)
                for obj in points[source]:
                    emit(target, obj)

        for node, obj in seeds:
            emit(node, obj)
        while work:
            node, obj = work.popleft()
            for target in copies.get(node, ()):
                emit(target, obj)
            for target in loads.get(node, ()):
                connect(obj, target)
            for source in stores.get(node, ()):
                connect(source, obj)

        self._points = {node: frozenset(values) for node, values in points.items()}

    @property
    def fact_count(self) -> int:
        return sum(map(len, self._points.values()))

    def points_to(self, pointer: str) -> frozenset[str]:
        return self._points[pointer]


class DemandPointsTo:
    """Single-threaded, reusable query session for one immutable program."""

    def __init__(self, program: Program):
        self.program = program
        self._incoming = defaultdict(list)
        self._address_users = defaultdict(list)
        self._copy_users = defaultdict(list)
        self._load_users = defaultdict(list)
        self._stores_by_base = defaultdict(list)
        self._stores_by_value = defaultdict(list)
        for op, left, right in program.constraints:
            if op == "store":
                self._stores_by_base[left].append(right)
                self._stores_by_value[right].append(left)
                continue
            self._incoming[left].append((op, right))
            if op == "addr":
                self._address_users[right].append(left)
            elif op == "copy":
                self._copy_users[right].append(left)
            else:
                self._load_users[right].append(left)

        self._answers: dict[Query, set[str]] = {}
        self.activated: set[Constraint] = set()
        self._completed: dict[Query, frozenset[str]] = {}
        self._listeners: dict[Query, list[Callable[[str], None]]] = defaultdict(list)
        self._work = deque()

    @property
    def expanded_queries(self) -> int:
        return len(self._completed)

    @property
    def table_entries(self) -> int:
        return sum(map(len, self._completed.values()))

    @property
    def fact_count(self) -> int:
        """Unique (node, object) pairs, including facts from reverse tables."""
        count = 0
        for (direction, key), values in self._completed.items():
            if direction == "pt":
                count += len(values)
            else:
                count += sum(
                    key not in self._completed.get(("pt", node), ())
                    for node in values
                )
        return count

    def points_to(self, pointer: str) -> frozenset[str]:
        if pointer not in self.program.nodes:
            raise KeyError(pointer)
        return self._solve(("pt", pointer))

    def pointed_by(self, obj: str) -> frozenset[str]:
        if obj not in self.program.objects:
            raise KeyError(obj)
        return self._solve(("rev", obj))

    def may_alias(self, left: str, right: str) -> bool:
        return not self.points_to(left).isdisjoint(self.points_to(right))

    def _solve(self, query: Query) -> frozenset[str]:
        if query not in self._completed:
            self._demand(query)
            while self._work:
                self._work.popleft()()
            self._completed.update(
                (key, frozenset(values)) for key, values in self._answers.items()
            )
            self._answers.clear()
            self._listeners.clear()
        return self._completed[query]

    def _demand(self, query: Query):
        if query not in self._answers and query not in self._completed:
            self._answers[query] = set()
            self._work.append(partial(self._expand, query))

    def _watch(self, query: Query, receive: Callable[[str], None]):
        if query in self._completed:
            values = self._completed[query]
        else:
            self._demand(query)
            self._listeners[query].append(receive)
            values = self._answers[query]
        for value in values:
            self._work.append(partial(receive, value))

    def _emit(self, query: Query, value: str):
        values = self._answers[query]
        if value not in values:
            values.add(value)
            for receive in self._listeners.get(query, ()):
                self._work.append(partial(receive, value))

    def _expand(self, query: Query):
        direction, node = query
        emit = partial(self._emit, query)
        if direction == "pt":
            for op, source in self._incoming.get(node, ()):
                self.activated.add((op, node, source))
                if op == "addr":
                    emit(source)
                elif op == "copy":
                    self._watch(("pt", source), emit)
                else:
                    self._watch(("pt", source), partial(self._read_cell, emit))
            if node in self.program.objects and self._stores_by_base:
                self._watch(("rev", node), partial(self._read_store_values, emit))
        else:
            for pointer in self._address_users.get(node, ()):
                self.activated.add(("addr", pointer, node))
                emit(pointer)
            self._watch(query, partial(self._follow_reverse, emit))

    def _read_cell(self, emit: Callable[[str], None], cell: str):
        self._watch(("pt", cell), emit)

    def _read_store_values(self, emit: Callable[[str], None], base: str):
        for value in self._stores_by_base.get(base, ()):
            self.activated.add(("store", base, value))
            self._watch(("pt", value), emit)

    def _follow_reverse(self, emit: Callable[[str], None], pointer: str):
        for target in self._copy_users.get(pointer, ()):
            self.activated.add(("copy", target, pointer))
            emit(target)
        for base in self._stores_by_value.get(pointer, ()):
            self.activated.add(("store", base, pointer))
            self._watch(("pt", base), emit)
        if pointer in self.program.objects and self._load_users:
            self._watch(("rev", pointer), partial(self._emit_load_targets, emit))

    def _emit_load_targets(self, emit: Callable[[str], None], base: str):
        for target in self._load_users.get(base, ()):
            self.activated.add(("load", target, base))
            emit(target)
