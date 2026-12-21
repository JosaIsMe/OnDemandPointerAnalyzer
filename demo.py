"""Run the bundled LLVM example with both strategies."""
from pathlib import Path
import os
import subprocess
import sys
import json

root = Path(__file__).resolve().parent
env = os.environ.copy()
if (root / ".local-deps").is_dir():
    env["PYTHONPATH"] = str(root / ".local-deps")

def run(backend):
    output = subprocess.check_output(
        [sys.executable, "-B", "llvm_slicing.py", "benchmarks/slicing-example.ll",
         "demo", "%result", "--backend", backend], cwd=root, env=env, text=True)
    result = json.loads(output)
    print(backend, "指针关系数", result["unique_pointer_facts"])
    return result["slices"]["%result"]

if __name__ == "__main__":
    full = run("classical")
    demand = run("hybrid")
    if full != demand:
        raise SystemExit("两个切片不同，请检查。")
    print("两个切片相同，共保留", len(demand), "条指令。以下从结果开始，按原文逆序显示。")
    for row in reversed(demand):
        print(row["id"], row["ir"])
