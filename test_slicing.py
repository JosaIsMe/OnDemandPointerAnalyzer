import unittest
from pathlib import Path

from benchmarks.slicing_baselines import workloads
from points_to import DemandPointsTo, EagerPointsTo, Program
from slicing import BackwardSlicer, Instruction, SliceGraph, load_input


class SlicingTests(unittest.TestCase):
    def test_branch_merge_keeps_both_aliasing_writes_and_control(self):
        path = Path(__file__).with_name("benchmarks") / "slicing-example.json"
        program, graph = load_input(path)
        self.assertEqual(graph.control["then_write"], {"test"})
        self.assertEqual(graph.control["else_write"], {"test"})
        self.assertEqual(graph.control["read"], set())
        for backend in (EagerPointsTo, DemandPointsTo):
            slicer = BackwardSlicer(graph, backend(program).points_to)
            self.assertEqual(slicer.dependencies("read"), {"copy_p", "then_write", "else_write"})
            self.assertEqual(
                slicer.slice("read"), {"addr_a", "copy_p", "test", "then_write", "else_write", "read"}
            )

    def test_workload_node_sets(self):
        for case in workloads():
            graph = SliceGraph(case.pointers, case.instructions, case.entry, "exit")
            for backend in (EagerPointsTo, DemandPointsTo):
                with self.subTest(case=case.name, backend=backend.__name__):
                    slicer = BackwardSlicer(graph, backend(case.pointers).points_to)
                    self.assertEqual(tuple(map(slicer.slice, case.criteria)), case.expected)

    def test_cfg_rejects_a_component_that_cannot_reach_exit(self):
        program = Program(frozenset(), frozenset(), ())
        instructions = {
            "entry": Instruction(("trap", "exit")),
            "trap": Instruction(("trap",)),
            "exit": Instruction(),
        }
        with self.assertRaisesRegex(ValueError, "able to reach the exit"):
            SliceGraph(program, instructions, "entry", "exit")


if __name__ == "__main__":
    unittest.main()
