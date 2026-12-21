"""Check that the 42 rectangles produced by the search are exactly the ones in the Lean proof.

usage: python3 compare_with_lean.py tiles42.json ../PerfectMondrian/Final.lean

`tiles42.json` is written by layout.py as [n, [[x0, x1, y0, y1], ...]].
`Final.lean` lists `Rect` values as <x0, y0, x1, y1> in `exampleRects`.
"""
import json
import re
import sys
from pathlib import Path

tiles, lean = Path(sys.argv[1]), Path(sys.argv[2])
n, rows = json.loads(tiles.read_text())
searched = {(x0, y0, x1, y1) for x0, x1, y0, y1 in rows}

text = lean.read_text(encoding="utf-8")
block = text.split("def exampleRects", 1)[1].split("theorem", 1)[0]
in_lean = {tuple(map(int, m)) for m in re.findall(r"⟨(\d+), (\d+), (\d+), (\d+)⟩", block)}

print("square side n =", n)
print("rectangles from search:", len(searched), "| in Lean exampleRects:", len(in_lean))
if searched != in_lean:
    sys.exit("MISMATCH between the search output and the Lean example")
print("identical sets of rectangles")
