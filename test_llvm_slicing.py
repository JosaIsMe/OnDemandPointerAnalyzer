import importlib.util
from pathlib import Path
import unittest

from llvm_slicing import lower_llvm
from points_to import DemandPointsTo, EagerPointsTo
from slicing import BackwardSlicer


@unittest.skipUnless(importlib.util.find_spec("llvmlite"), "optional LLVM dependency")
class LLVMSlicingTests(unittest.TestCase):
    def test_strong_cutoff_is_path_and_width_sensitive(self):
        lowered = lower_llvm("""
            define i32 @overwrite(i1 %flag) {
            entry:
              %x = alloca i32
              store i32 0, ptr %x
              store i32 1, ptr %x
              br i1 %flag, label %left, label %right
            left:
              store i32 2, ptr %x
              br label %join
            right:
              store i8 3, ptr %x
              br label %join
            join:
              %result = load i32, ptr %x
              ret i32 %result
            }
        """, "overwrite")
        for strong in (True, False):
            expected = {"b0.1", "b0.3", "b0.4", "b1.1", "b2.1", "b3.1"}
            if not strong:
                expected.add("b0.2")
            for mode in ("forward", "object", "hybrid"):
                solver = DemandPointsTo(lowered.pointers)
                reverse = solver.pointed_by if mode != "forward" else None
                slicer = BackwardSlicer(lowered.graph, solver.points_to, pointed_by=reverse,
                                        strong=strong, hybrid=mode == "hybrid")
                self.assertEqual(slicer.slice("b3.1"), expected)

    def test_pointer_parameters_can_alias_through_external_memory(self):
        lowered = lower_llvm("""
            define i32 @external_read(ptr %slot, ptr %p) {
              %address = load ptr, ptr %slot
              store i32 5, ptr %p
              %result = load i32, ptr %address
              ret i32 %result
            }
        """, "external_read")
        for backend in (DemandPointsTo, EagerPointsTo):
            slicer = BackwardSlicer(lowered.graph, backend(lowered.pointers).points_to)
            self.assertEqual(slicer.slice("b0.3"), {"b0.1", "b0.2", "b0.3"})

    def test_both_backends_keep_branch_writes_and_exclude_other_object(self):
        path = Path(__file__).with_name("benchmarks") / "slicing-example.ll"
        lowered = lower_llvm(path.read_text(encoding="utf-8"), "demo")
        eager = EagerPointsTo(lowered.pointers)
        demand = DemandPointsTo(lowered.pointers)
        result = lowered.criterion("%result")
        selected = BackwardSlicer(lowered.graph, demand.points_to).slice(result)
        self.assertEqual(selected, BackwardSlicer(lowered.graph, eager.points_to).slice(result))
        self.assertTrue({"b0.5", "b0.6", "b0.7", "b1.2", "b2.1", "b3.1", "b3.3"} <= selected)
        self.assertTrue({"b0.2", "b0.3", "b3.2"}.isdisjoint(selected))
        self.assertLess(demand.fact_count, eager.fact_count)

    def test_constant_phi_retains_branch_condition(self):
        lowered = lower_llvm("""
            define i32 @choose(i1 %flag) {
            entry:
              br i1 %flag, label %left, label %right
            left:
              br label %join
            right:
              br label %join
            join:
              %value = phi i32 [ 1, %left ], [ 2, %right ]
              ret i32 %value
            }
        """, "choose")
        solver = DemandPointsTo(lowered.pointers)
        actual = BackwardSlicer(lowered.graph, solver.points_to).slice(lowered.criterion("%value"))
        self.assertEqual(actual, {"b0.1", "b1.1", "b2.1", "b3.1"})

    def test_unmodeled_call_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "unsupported opcode call"):
            lower_llvm("""
                declare void @external()
                define void @demo() {
                  call void @external()
                  ret void
                }
            """, "demo")


if __name__ == "__main__":
    unittest.main()
