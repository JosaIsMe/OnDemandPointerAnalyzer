"""Compile unmodified stb implementations to IR without linking or running them."""
import argparse
from pathlib import Path
import subprocess


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("zig", help="Path to Zig 0.14.1 executable")
    args = parser.parse_args()
    directory = Path(__file__).parent / "stb"
    for name in ("image", "image_write", "truetype", "rect_pack", "perlin", "dxt", "vorbis"):
        stem = "stb_" + name
        filename = stem + (".c" if name == "vorbis" else ".h")
        subprocess.run([
            args.zig, "cc", "-target", "x86_64-linux-musl", "-x", "c",
            "-O0", "-g0", "-fno-builtin", "-fno-stack-protector", "-fno-sanitize=all",
            "-DNDEBUG", "-D" + stem.upper() + "_IMPLEMENTATION",
            "-S", "-emit-llvm", filename, "-o", stem + ".ll",
        ], cwd=directory, check=True)


if __name__ == "__main__":
    main()
