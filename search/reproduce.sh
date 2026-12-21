#!/bin/sh
# Re-runs the search and compares the result with the recorded output and with the Lean proof.
# Needs only Python 3 (standard library). Takes well under a second of CPU time.
# Works in a temporary copy, so nothing in the repository is changed.
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
PY=${PYTHON:-python3}
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
cp "$HERE/trip.py" "$HERE/layout.py" "$HERE/make_table.py" "$WORK/"
cd "$WORK"
mkdir scratch

$PY -I trip.py 200 30 > scratch/trip42.log      # 1. search for 42 intervals
$PY -I layout.py      > scratch/layout.log      # 2. arrange them into a tiling
$PY -I make_table.py                            # 3. reduce to the table of exact integers

# Everything except timing columns must equal the recorded output.
strip() { awk '$1=="HIT!"{print;next} {print $1,$2,$3}' "$1"; }
[ "$(strip scratch/trip42.log)" = "$(strip "$HERE/expected/trip42.log")" ]
cmp scratch/tiles42.json "$HERE/expected/tiles42.json"
cmp scratch/table.txt "$HERE/expected/table.txt"
cmp scratch/sweep.txt "$HERE/expected/sweep.txt"
echo "search output matches the recorded output"

$PY -I "$HERE/compare_with_lean.py" scratch/tiles42.json "$HERE/../PerfectMondrian/Final.lean"
