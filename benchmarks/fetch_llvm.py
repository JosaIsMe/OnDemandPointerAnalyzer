"""Download public LLVM regression inputs as data only."""
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import re
import time
from urllib.request import urlopen

TAG = "llvmorg-20.1.8"
SUITES = ("Analysis/BasicAA", "Analysis/MemorySSA", "Transforms/Mem2Reg")
ROOT = Path(__file__).parent / "llvm-inputs"


def read_url(url):
    for attempt in range(3):
        try:
            with urlopen(url, timeout=20) as response:
                return response.read()
        except OSError:
            if attempt == 2:
                raise
            time.sleep(1 + attempt)


def fetch(item):
    relative, sha = item
    path = ROOT / relative
    try:
        if path.exists():
            data = path.read_bytes()
        else:
            data = read_url(f"https://raw.githubusercontent.com/llvm/llvm-project/{TAG}/llvm/test/{relative}")
        blob = f"blob {len(data)}".encode() + bytes([0]) + data
        if hashlib.sha1(blob).hexdigest() != sha:
            raise ValueError("Git blob mismatch")
        if not path.exists():
            path.write_bytes(data)
    except (OSError, ValueError) as error:
        print(relative, error, flush=True)
        return False
    return True


def main():
    items = []
    for suite in SUITES:
        listing = json.loads(read_url(
            f"https://api.github.com/repos/llvm/llvm-project/contents/llvm/test/{suite}?ref={TAG}"
        ))
        (ROOT / suite).mkdir(parents=True, exist_ok=True)
        for entry in listing:
            if re.fullmatch(r"[A-Za-z0-9_.-]+\.ll", entry["name"]):
                items.append((suite + "/" + entry["name"], entry["sha"]))
        print(suite, len(listing), flush=True)
    with ThreadPoolExecutor(max_workers=8) as pool:
        count = sum(pool.map(fetch, items))
    print(f"Verified {count}/{len(items)} inputs")
    if count != len(items):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
