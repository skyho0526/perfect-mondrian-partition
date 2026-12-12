module

public import PerfectMondrian

@[expose] public section

namespace Mondrian

/-- The square of side 1366041600 splits into 42 pairwise non-congruent integer-sided rectangles
of equal area. -/
theorem exists_perfect_partition_42 : ∃ R : Fin 42 → Rect,
    IsMondrianPartition 1366041600 R ∧ ∀ i j, (R i).area = (R j).area := by
  exact aux_op_R1

/-- A perfect Mondrian partition exists: some square splits into at least two pairwise
non-congruent integer-sided rectangles of equal area. -/
theorem exists_perfect_partition : ∃ (n k : ℕ) (R : Fin k → Rect),
    2 ≤ k ∧ IsMondrianPartition n R ∧ ∀ i j, (R i).area = (R j).area := by
  obtain ⟨R, h, ha⟩ := exists_perfect_partition_42
  exact ⟨_, _, R, by norm_num, h, ha⟩

end Mondrian
