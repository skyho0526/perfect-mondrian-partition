module

public import Mathlib

/-!
# A perfect Mondrian partition

The Mondrian art puzzle asks to cut an `n × n` square into pairwise non-congruent rectangles with
integer sides so that the difference between the largest and the smallest area is as small as
possible. A partition in which all areas are equal is called *perfect*; it had been asked whether
one exists, and conjectured that none does.

This file states that one exists, in two forms: an instance with side 1366041600 and 42 pieces, and
the plain existence statement. See `README.md`.
-/

@[expose] public section

namespace Mondrian

/-- The Euclidean plane. -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

/-- An axis-parallel rectangle `[x0, x1] × [y0, y1]` with integer corners. -/
structure Rect where
  x0 : ℕ
  y0 : ℕ
  x1 : ℕ
  y1 : ℕ

/-- The closed region of the plane covered by a rectangle. -/
def Rect.region (r : Rect) : Set Plane :=
  {p | (r.x0 : ℝ) ≤ p 0 ∧ p 0 ≤ (r.x1 : ℝ) ∧ (r.y0 : ℝ) ≤ p 1 ∧ p 1 ≤ (r.y1 : ℝ)}

/-- The area of a rectangle (used only for rectangles with `x0 < x1` and `y0 < y1`). -/
def Rect.area (r : Rect) : ℕ := (r.x1 - r.x0) * (r.y1 - r.y0)

/-- The closed square of side `n`. -/
def square (n : ℕ) : Set Plane := (Rect.mk 0 0 n n).region

/-- Two rectangles are congruent if a plane isometry, possibly reversing orientation,
carries one region onto the other. -/
def Congruent (r s : Rect) : Prop := ∃ f : Plane ≃ᵢ Plane, f '' r.region = s.region

/-- A Mondrian partition of the square of side `n`: nondegenerate integer-cornered rectangles
with disjoint interiors, covering the square, pairwise non-congruent. -/
def IsMondrianPartition (n : ℕ) {k : ℕ} (R : Fin k → Rect) : Prop :=
  (∀ i, (R i).x0 < (R i).x1 ∧ (R i).y0 < (R i).y1) ∧
  (⋃ i, (R i).region) = square n ∧
  Pairwise (fun i j => Disjoint (interior (R i).region) (interior (R j).region)) ∧
  Pairwise (fun i j => ¬ Congruent (R i) (R j))

/-- The square of side 1366041600 splits into 42 pairwise non-congruent integer-sided rectangles
of equal area. -/
theorem exists_perfect_partition_42 : ∃ R : Fin 42 → Rect,
    IsMondrianPartition 1366041600 R ∧ ∀ i j, (R i).area = (R j).area := by
  sorry

/-- A perfect Mondrian partition exists: some square splits into at least two pairwise
non-congruent integer-sided rectangles of equal area. -/
theorem exists_perfect_partition : ∃ (n k : ℕ) (R : Fin k → Rect),
    2 ≤ k ∧ IsMondrianPartition n R ∧ ∀ i j, (R i).area = (R j).area := by
  sorry

end Mondrian
