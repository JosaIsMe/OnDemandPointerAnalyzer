import random
import unittest

from points_to import DemandPointsTo, EagerPointsTo, Program, solve_eager


class DemandPointsToTests(unittest.TestCase):
    def test_indirect_store_through_loaded_pointer(self):
        program = Program(
            frozenset({"cell", "slot", "x", "base", "holder", "indirect", "value", "out"}),
            frozenset({"cell", "slot", "x"}),
            (
                ("load", "out", "base"),
                ("store", "indirect", "value"),
                ("load", "indirect", "holder"),
                ("store", "holder", "base"),
                ("addr", "base", "cell"),
                ("addr", "holder", "slot"),
                ("addr", "value", "x"),
            ),
        )
        solver = DemandPointsTo(program)
        self.assertEqual(solver.points_to("out"), {"x"})
        self.assertEqual(solver.pointed_by("cell"), {"base", "indirect", "slot"})
        self.assertTrue(solver.may_alias("out", "value"))
        self.assertFalse(solver.may_alias("out", "base"))

    def test_cycles_and_disconnected_constraints(self):
        unrelated = tuple(
            ("addr", f"unused{i}", "y") for i in range(1000)
        )
        program = Program(
            frozenset({"x", "y", "a", "b", "c", "d"} | {row[1] for row in unrelated}),
            frozenset({"x", "y"}),
            unrelated + (
                ("copy", "a", "b"),
                ("copy", "b", "a"),
                ("addr", "b", "x"),
                ("copy", "c", "d"),
                ("copy", "d", "c"),
            ),
        )
        solver = DemandPointsTo(program)
        self.assertEqual(solver.points_to("a"), {"x"})
        self.assertEqual(solver.expanded_queries, 2)
        self.assertEqual(solver.table_entries, 2)
        self.assertEqual(sum(map(len, solve_eager(program).values())), 1002)
        self.assertEqual(solver.points_to("b"), {"x"})
        self.assertEqual(solver.expanded_queries, 2)
        self.assertEqual(solver.points_to("c"), set())

    def test_store_lookup_avoids_unrelated_bases_and_values(self):
        nodes = {"cell", "x", "base", "value"}
        objects = {"cell", "x"}
        rows = [("addr", "base", "cell"), ("addr", "value", "x"), ("store", "base", "value")]
        for i in range(1000):
            cell, base, value = f"cell{i}", f"base{i}", f"value{i}"
            nodes.update((cell, base, value))
            objects.add(cell)
            rows.extend((("addr", base, cell), ("addr", value, "x"), ("store", base, value)))

        program = Program(frozenset(nodes), frozenset(objects), tuple(rows))
        solver = DemandPointsTo(program)
        self.assertEqual(solver.points_to("cell"), solve_eager(program)["cell"])
        self.assertEqual(solver.points_to("cell"), {"x"})
        self.assertEqual(solver.expanded_queries, 3)
        self.assertEqual(solver.table_entries, 3)

    def test_generated_programs_match_eager_in_both_query_orders(self):
        rng = random.Random(109)
        nodes = tuple("abcdefgh")
        objects = nodes[:4]
        for case in range(300):
            constraints = []
            for _ in range(rng.randrange(1, 40)):
                op = rng.choice(("addr", "copy", "load", "store"))
                right = rng.choice(objects if op == "addr" else nodes)
                constraints.append((op, rng.choice(nodes), right))
            program = Program(frozenset(nodes), frozenset(objects), tuple(constraints))
            expected = solve_eager(program)
            eager = EagerPointsTo(program)
            self.assertEqual({node: eager.points_to(node) for node in nodes}, expected)

            for reverse_first in (False, True):
                solver = DemandPointsTo(program)
                queries = [(False, node) for node in nodes]
                queries += [(True, obj) for obj in objects]
                rng.shuffle(queries)
                queries.sort(key=lambda query: query[0] != reverse_first)
                for reverse, key in queries:
                    with self.subTest(case=case, reverse_first=reverse_first, query=key):
                        if reverse:
                            self.assertEqual(
                                solver.pointed_by(key),
                                {node for node in nodes if key in expected[node]},
                            )
                        else:
                            self.assertEqual(solver.points_to(key), expected[key])
                self.assertEqual(solver.fact_count, eager.fact_count)

    def test_rejects_unsupported_input_and_unknown_queries(self):
        with self.assertRaises(ValueError):
            Program(frozenset({"p"}), frozenset(), (("gep", "p", "p"),))
        solver = DemandPointsTo(Program(frozenset({"p"}), frozenset(), ()))
        with self.assertRaises(KeyError):
            solver.points_to("external")
        with self.assertRaises(KeyError):
            solver.pointed_by("p")


if __name__ == "__main__":
    unittest.main()
