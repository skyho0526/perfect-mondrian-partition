# A perfect Mondrian partition

A Lean 4 (Mathlib) proof that **perfect Mondrian partitions exist**: the square of side
1,366,041,600 can be cut into 42 rectangles with integer sides, pairwise non-congruent, all of the
same area (44,430,229,831,680,000).

## Background

The Mondrian art puzzle asks to cut an `n × n` square into pairwise non-congruent integer-sided
rectangles, minimising `M(n)`, the largest area minus the smallest. A partition with `M(n) = 0` is
called perfect. It was conjectured that `M(n) ≠ 0` for every `n` (see O'Kuhn and Slaughter,
arXiv:2610.19193, and the discussion in Roldán, arXiv:2612.12915). García-Colín, Leemans, Müßig and
Roldán showed by computer that there is no perfect partition for `n ≤ 1000` (arXiv:2311.02385), and
Dalfó, Fiol, López and Martínez-Pérez showed that a perfect partition needs at least nine integer
rectangles (arXiv:2007.09643). The example here is far beyond the searched range.

## Statement

`Challenge.lean` states two theorems:

- `Mondrian.exists_perfect_partition_42`: there are 42 rectangles forming a Mondrian partition of
  the square of side 1366041600, all of equal area.
- `Mondrian.exists_perfect_partition`: some square has a Mondrian partition into at least two
  rectangles of equal area.

A rectangle is `[x0, x1] × [y0, y1]` with natural-number corners and `x0 < x1`, `y0 < y1`. A Mondrian
partition needs the union of the closed rectangles to be the closed square, pairwise disjoint
interiors, and no two rectangles related by an isometry of the Euclidean plane (rotations and
reflections included). Taking integer corners and axis-parallel sides loses nothing for an existence
statement: such rectangles are in particular integer-sided rectangles.

## Proof

The 42 rectangles are written out in `PerfectMondrian/Final.lean` (`exampleRects`). Lean checks:

1. every rectangle is nondegenerate, lies in the square, and has the same area (`decide +kernel`);
2. any two are separated along one of the axes, which gives disjoint interiors;
3. the square is covered: the coordinates of all corners cut it into a 22 × 21 grid, each grid cell is
   checked to lie in some rectangle, and every point of the square lies in a grid cell;
4. the squared diagonals are pairwise different. An isometry preserves the largest distance between
   two points of a set, and for a rectangle this is its diagonal, so no two rectangles are congruent.

## Status and honesty notes

- The construction was found by a language-model agent (OpenAI GPT-6.3 Astra) with its own search
  scripts, described in [SEARCH.md](SEARCH.md) (not part of the proof); the Lean proof was written by another agent (GPT-6.1 Terra); the runs were directed by the
  submitter and orchestrated from Claude Code. See `formalization.yaml`.
- The proof has no `sorry` and uses only `propext`, `Classical.choice`, `Quot.sound`. It was checked
  with `lake comparator --paranoid --inadvisably-no-sandbox` (Lean 4.36.0), run locally without the
  Linux sandbox.
- The coordinate table was also checked by a separate exact-integer script before formalization.
  **No human mathematician has reviewed this work.** Web, arXiv and OEIS searches on 2026-12-12 found
  no earlier perfect partition; the search was limited and no claim of priority is made beyond it.
- No claim is made that 42 pieces or this side length is smallest.

## Build

`lake build` (Lean `v4.36.0`, Mathlib `v4.36.0`). License: Apache-2.0.
