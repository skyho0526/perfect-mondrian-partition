module

public import PerfectMondrian.Defs

@[expose] public section

namespace Mondrian

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def exampleRects : Fin 42 → Rect := ![
  ⟨0, 357772800, 62092800, 1073318400⟩,
  ⟨62092800, 357772800, 180633600, 732582400⟩,
  ⟨0, 0, 124185600, 357772800⟩,
  ⟨884352000, 196355775, 1012802560, 542249400⟩,
  ⟨180633600, 357772800, 312345600, 695101440⟩,
  ⟨124185600, 35777280, 262169600, 357772800⟩,
  ⟨836183040, 905612400, 977478656, 1220061150⟩,
  ⟨62092800, 766656000, 206976000, 1073318400⟩,
  ⟨312345600, 357772800, 462873600, 652935360⟩,
  ⟨1214653440, 122984400, 1366041600, 416469900⟩,
  ⟨0, 1073318400, 151782400, 1366041600⟩,
  ⟨262169600, 76026720, 419865600, 357772800⟩,
  ⟨206976000, 804988800, 372556800, 1073318400⟩,
  ⟨1199514624, 1019957400, 1366041600, 1286762400⟩,
  ⟨151782400, 1073318400, 325248000, 1329451200⟩,
  ⟨462873600, 357772800, 643507200, 603741600⟩,
  ⟨419865600, 122984400, 609100800, 357772800⟩,
  ⟨372556800, 849710400, 571253760, 1073318400⟩,
  ⟨1012802560, 196355775, 1214653440, 416469900⟩,
  ⟨325248000, 1073318400, 533406720, 1286762400⟩,
  ⟨977478656, 1019957400, 1199514624, 1220061150⟩,
  ⟨643507200, 357772800, 884352000, 542249400⟩,
  ⟨571253760, 905612400, 836183040, 1073318400⟩,
  ⟨609100800, 196355775, 884352000, 357772800⟩,
  ⟨533406720, 1073318400, 836183040, 1220061150⟩,
  ⟨1012802560, 416469900, 1366041600, 542249400⟩,
  ⟨977478656, 905612400, 1366041600, 1019957400⟩,
  ⟨609100800, 122984400, 1214653440, 196355775⟩,
  ⟨533406720, 1220061150, 1199514624, 1286762400⟩,
  ⟨643507200, 542249400, 1366041600, 603741600⟩,
  ⟨571253760, 849710400, 1366041600, 905612400⟩,
  ⟨462873600, 603741600, 1366041600, 652935360⟩,
  ⟨419865600, 76026720, 1366041600, 122984400⟩,
  ⟨372556800, 804988800, 1366041600, 849710400⟩,
  ⟨325248000, 1286762400, 1366041600, 1329451200⟩,
  ⟨312345600, 652935360, 1366041600, 695101440⟩,
  ⟨262169600, 35777280, 1366041600, 76026720⟩,
  ⟨206976000, 766656000, 1366041600, 804988800⟩,
  ⟨180633600, 695101440, 1366041600, 732582400⟩,
  ⟨151782400, 1329451200, 1366041600, 1366041600⟩,
  ⟨124185600, 0, 1366041600, 35777280⟩,
  ⟨62092800, 732582400, 1366041600, 766656000⟩
]

theorem example_nondegenerate : ∀ i, (exampleRects i).x0 < (exampleRects i).x1 ∧
    (exampleRects i).y0 < (exampleRects i).y1 := by
  decide +kernel

theorem example_equal_area : ∀ i j, (exampleRects i).area = (exampleRects j).area := by
  decide +kernel

theorem example_inside : ∀ i, (exampleRects i).x1 ≤ 1366041600 ∧
    (exampleRects i).y1 ≤ 1366041600 := by
  decide +kernel

theorem example_separated : ∀ i j, i ≠ j →
    (exampleRects i).x1 ≤ (exampleRects j).x0 ∨
    (exampleRects j).x1 ≤ (exampleRects i).x0 ∨
    (exampleRects i).y1 ≤ (exampleRects j).y0 ∨
    (exampleRects j).y1 ≤ (exampleRects i).y0 := by
  decide +kernel

def diameterSq (r : Rect) : ℕ :=
  (r.x1 - r.x0)^2 + (r.y1 - r.y0)^2

theorem example_diameters_distinct : ∀ i j, i ≠ j →
    diameterSq (exampleRects i) ≠ diameterSq (exampleRects j) := by
  decide +kernel

def xGrid : Fin 23 → ℕ := ![0, 62092800, 124185600, 151782400, 180633600, 206976000, 262169600, 312345600, 325248000, 372556800, 419865600, 462873600, 533406720, 571253760, 609100800, 643507200, 836183040, 884352000, 977478656, 1012802560, 1199514624, 1214653440, 1366041600]
def yGrid : Fin 22 → ℕ := ![0, 35777280, 76026720, 122984400, 196355775, 357772800, 416469900, 542249400, 603741600, 652935360, 695101440, 732582400, 766656000, 804988800, 849710400, 905612400, 1019957400, 1073318400, 1220061150, 1286762400, 1329451200, 1366041600]

/-- Every closed cell in the compressed grid is contained in a rectangle. -/
theorem example_grid_covered : ∀ (x : Fin 22) (y : Fin 21), ∃ i : Fin 42,
    (exampleRects i).x0 ≤ xGrid x.castSucc ∧ xGrid x.succ ≤ (exampleRects i).x1 ∧
    (exampleRects i).y0 ≤ yGrid y.castSucc ∧ yGrid y.succ ≤ (exampleRects i).y1 := by
  decide +kernel

theorem xGrid_cell (v : ℝ) (hlo : 0 ≤ v) (hhi : v ≤ 1366041600) :
    ∃ i : Fin 22, (xGrid i.castSucc : ℝ) ≤ v ∧ v ≤ (xGrid i.succ : ℝ) := by
  by_cases h0 : v ≤ 62092800
  · refine ⟨0, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
  ·
    by_cases h1 : v ≤ 124185600
    · refine ⟨1, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
    ·
      by_cases h2 : v ≤ 151782400
      · refine ⟨2, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
      ·
        by_cases h3 : v ≤ 180633600
        · refine ⟨3, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
        ·
          by_cases h4 : v ≤ 206976000
          · refine ⟨4, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
          ·
            by_cases h5 : v ≤ 262169600
            · refine ⟨5, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
            ·
              by_cases h6 : v ≤ 312345600
              · refine ⟨6, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
              ·
                by_cases h7 : v ≤ 325248000
                · refine ⟨7, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                ·
                  by_cases h8 : v ≤ 372556800
                  · refine ⟨8, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                  ·
                    by_cases h9 : v ≤ 419865600
                    · refine ⟨9, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                    ·
                      by_cases h10 : v ≤ 462873600
                      · refine ⟨10, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                      ·
                        by_cases h11 : v ≤ 533406720
                        · refine ⟨11, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                        ·
                          by_cases h12 : v ≤ 571253760
                          · refine ⟨12, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                          ·
                            by_cases h13 : v ≤ 609100800
                            · refine ⟨13, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                            ·
                              by_cases h14 : v ≤ 643507200
                              · refine ⟨14, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                              ·
                                by_cases h15 : v ≤ 836183040
                                · refine ⟨15, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                                ·
                                  by_cases h16 : v ≤ 884352000
                                  · refine ⟨16, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                                  ·
                                    by_cases h17 : v ≤ 977478656
                                    · refine ⟨17, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                                    ·
                                      by_cases h18 : v ≤ 1012802560
                                      · refine ⟨18, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                                      ·
                                        by_cases h19 : v ≤ 1199514624
                                        · refine ⟨19, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                                        ·
                                          by_cases h20 : v ≤ 1214653440
                                          · refine ⟨20, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith
                                          ·
                                            refine ⟨21, ?_, ?_⟩ <;> norm_num [xGrid] <;> linarith

theorem yGrid_cell (v : ℝ) (hlo : 0 ≤ v) (hhi : v ≤ 1366041600) :
    ∃ i : Fin 21, (yGrid i.castSucc : ℝ) ≤ v ∧ v ≤ (yGrid i.succ : ℝ) := by
  by_cases h0 : v ≤ 35777280
  · refine ⟨0, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
  ·
    by_cases h1 : v ≤ 76026720
    · refine ⟨1, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
    ·
      by_cases h2 : v ≤ 122984400
      · refine ⟨2, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
      ·
        by_cases h3 : v ≤ 196355775
        · refine ⟨3, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
        ·
          by_cases h4 : v ≤ 357772800
          · refine ⟨4, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
          ·
            by_cases h5 : v ≤ 416469900
            · refine ⟨5, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
            ·
              by_cases h6 : v ≤ 542249400
              · refine ⟨6, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
              ·
                by_cases h7 : v ≤ 603741600
                · refine ⟨7, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                ·
                  by_cases h8 : v ≤ 652935360
                  · refine ⟨8, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                  ·
                    by_cases h9 : v ≤ 695101440
                    · refine ⟨9, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                    ·
                      by_cases h10 : v ≤ 732582400
                      · refine ⟨10, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                      ·
                        by_cases h11 : v ≤ 766656000
                        · refine ⟨11, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                        ·
                          by_cases h12 : v ≤ 804988800
                          · refine ⟨12, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                          ·
                            by_cases h13 : v ≤ 849710400
                            · refine ⟨13, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                            ·
                              by_cases h14 : v ≤ 905612400
                              · refine ⟨14, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                              ·
                                by_cases h15 : v ≤ 1019957400
                                · refine ⟨15, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                                ·
                                  by_cases h16 : v ≤ 1073318400
                                  · refine ⟨16, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                                  ·
                                    by_cases h17 : v ≤ 1220061150
                                    · refine ⟨17, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                                    ·
                                      by_cases h18 : v ≤ 1286762400
                                      · refine ⟨18, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                                      ·
                                        by_cases h19 : v ≤ 1329451200
                                        · refine ⟨19, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith
                                        ·
                                          refine ⟨20, ?_, ?_⟩ <;> norm_num [yGrid] <;> linarith

theorem example_covers : (⋃ i, (exampleRects i).region) = square 1366041600 := by
  ext p
  simp only [Set.mem_iUnion, square, Rect.region, Set.mem_ofPred_eq, Nat.cast_zero, Nat.cast_ofNat]
  constructor
  · rintro ⟨i, hi⟩
    have hs := example_inside i
    constructor
    · exact le_trans (Nat.cast_nonneg _) hi.1
    constructor
    · exact le_trans hi.2.1 (by exact_mod_cast hs.1)
    constructor
    · exact le_trans (Nat.cast_nonneg _) hi.2.2.1
    · exact le_trans hi.2.2.2 (by exact_mod_cast hs.2)
  · intro hp
    obtain ⟨x, hx0, hx1⟩ := xGrid_cell (p 0) hp.1 hp.2.1
    obtain ⟨y, hy0, hy1⟩ := yGrid_cell (p 1) hp.2.2.1 hp.2.2.2
    obtain ⟨i, a, b, c, d⟩ := example_grid_covered x y
    refine ⟨i, ?_, ?_, ?_, ?_⟩
    · exact le_trans (by exact_mod_cast a) hx0
    · exact le_trans hx1 (by exact_mod_cast b)
    · exact le_trans (by exact_mod_cast c) hy0
    · exact le_trans hy1 (by exact_mod_cast d)

private theorem interior_coord_upper {s : Set Plane} (k : Fin 2) (c : ℝ)
    (h : ∀ p ∈ s, p k ≤ c) {p : Plane} (hp : p ∈ interior s) : p k < c := by
  have hm : s ⊆ (fun p : Plane => p k) ⁻¹' Set.Iic c := h
  have ht := (PiLp.isOpenMap_apply 2 (fun _ : Fin 2 => ℝ) k).interior_preimage_subset_preimage_interior
    (interior_mono hm hp)
  simpa only [Set.mem_preimage, interior_Iic, Set.mem_Iio] using ht

private theorem interior_coord_lower {s : Set Plane} (k : Fin 2) (c : ℝ)
    (h : ∀ p ∈ s, c ≤ p k) {p : Plane} (hp : p ∈ interior s) : c < p k := by
  have hm : s ⊆ (fun p : Plane => p k) ⁻¹' Set.Ici c := h
  have ht := (PiLp.isOpenMap_apply 2 (fun _ : Fin 2 => ℝ) k).interior_preimage_subset_preimage_interior
    (interior_mono hm hp)
  simpa only [Set.mem_preimage, interior_Ici, Set.mem_Ioi] using ht

theorem example_interiors_disjoint : Pairwise (fun i j =>
    Disjoint (interior (exampleRects i).region) (interior (exampleRects j).region)) := by
  intro i j hij
  apply Set.disjoint_left.mpr
  intro p hp hq
  rcases example_separated i j hij with h | h | h | h
  · have a := interior_coord_upper 0 _ (s := (exampleRects i).region) (fun _ hp => hp.2.1) hp
    have b := interior_coord_lower 0 _ (s := (exampleRects j).region) (fun _ hp => hp.1) hq
    have c : ((exampleRects i).x1 : ℝ) ≤ (exampleRects j).x0 := by exact_mod_cast h
    linarith
  · have a := interior_coord_upper 0 _ (s := (exampleRects j).region) (fun _ hp => hp.2.1) hq
    have b := interior_coord_lower 0 _ (s := (exampleRects i).region) (fun _ hp => hp.1) hp
    have c : ((exampleRects j).x1 : ℝ) ≤ (exampleRects i).x0 := by exact_mod_cast h
    linarith
  · have a := interior_coord_upper 1 _ (s := (exampleRects i).region) (fun _ hp => hp.2.2.2) hp
    have b := interior_coord_lower 1 _ (s := (exampleRects j).region) (fun _ hp => hp.2.2.1) hq
    have c : ((exampleRects i).y1 : ℝ) ≤ (exampleRects j).y0 := by exact_mod_cast h
    linarith
  · have a := interior_coord_upper 1 _ (s := (exampleRects j).region) (fun _ hp => hp.2.2.2) hq
    have b := interior_coord_lower 1 _ (s := (exampleRects i).region) (fun _ hp => hp.2.2.1) hp
    have c : ((exampleRects j).y1 : ℝ) ≤ (exampleRects i).y0 := by exact_mod_cast h
    linarith

private def realDiameterSq (r : Rect) : ℝ :=
  ((r.x1 : ℝ) - r.x0)^2 + ((r.y1 : ℝ) - r.y0)^2

private def cornerLow (r : Rect) : Plane := WithLp.toLp 2 ![(r.x0 : ℝ), (r.y0 : ℝ)]
private def cornerHigh (r : Rect) : Plane := WithLp.toLp 2 ![(r.x1 : ℝ), (r.y1 : ℝ)]

private theorem corner_mem (r : Rect) (hx : r.x0 ≤ r.x1) (hy : r.y0 ≤ r.y1) :
    cornerLow r ∈ r.region ∧ cornerHigh r ∈ r.region := by
  simp [cornerLow, cornerHigh, Rect.region, show (r.x0 : ℝ) ≤ r.x1 by exact_mod_cast hx,
    show (r.y0 : ℝ) ≤ r.y1 by exact_mod_cast hy]

private theorem corner_distance (r : Rect) :
    dist (cornerLow r) (cornerHigh r) ^ 2 = realDiameterSq r := by
  simp [EuclideanSpace.dist_sq_eq, Fin.sum_univ_two, Real.dist_eq,
    cornerLow, cornerHigh, realDiameterSq, sq_abs]
  ring

private theorem rectangle_distance_le (r : Rect) {p q : Plane} (hp : p ∈ r.region)
    (hq : q ∈ r.region) : dist p q ^ 2 ≤ realDiameterSq r := by
  have hx : |p 0 - q 0| ≤ (r.x1 : ℝ) - r.x0 := abs_le.mpr ⟨by linarith [hp.1, hq.2.1], by linarith [hp.2.1, hq.1]⟩
  have hy : |p 1 - q 1| ≤ (r.y1 : ℝ) - r.y0 := abs_le.mpr ⟨by linarith [hp.2.2.1, hq.2.2.2], by linarith [hp.2.2.2, hq.2.2.1]⟩
  have hx' := (sq_le_sq₀ (abs_nonneg _) (le_trans (abs_nonneg _) hx)).2 hx
  have hy' := (sq_le_sq₀ (abs_nonneg _) (le_trans (abs_nonneg _) hy)).2 hy
  simp only [sq_abs] at hx' hy'
  rw [EuclideanSpace.dist_sq_eq]
  simp only [Fin.sum_univ_two, Real.dist_eq, sq_abs, realDiameterSq]
  linarith

private theorem isometry_diameter_le (r s : Rect) (hx : r.x0 ≤ r.x1) (hy : r.y0 ≤ r.y1)
    (f : Plane ≃ᵢ Plane) (hf : f '' r.region = s.region) :
    realDiameterSq r ≤ realDiameterSq s := by
  have hm := corner_mem r hx hy
  have ha : f (cornerLow r) ∈ s.region := hf ▸ Set.mem_image_of_mem f hm.1
  have hb : f (cornerHigh r) ∈ s.region := hf ▸ Set.mem_image_of_mem f hm.2
  calc
    realDiameterSq r = dist (cornerLow r) (cornerHigh r) ^ 2 := (corner_distance r).symm
    _ = dist (f (cornerLow r)) (f (cornerHigh r)) ^ 2 := by rw [f.dist_eq]
    _ ≤ realDiameterSq s := rectangle_distance_le s ha hb

private theorem congruent_diameter (r s : Rect) (hrx : r.x0 ≤ r.x1) (hry : r.y0 ≤ r.y1)
    (hsx : s.x0 ≤ s.x1) (hsy : s.y0 ≤ s.y1) (h : Congruent r s) :
    diameterSq r = diameterSq s := by
  obtain ⟨f, hf⟩ := h
  have hf' : f.symm '' s.region = r.region := by
    rw [← hf, Set.image_image]
    simp
  have heq : realDiameterSq r = realDiameterSq s := le_antisymm
    (isometry_diameter_le r s hrx hry f hf)
    (isometry_diameter_le s r hsx hsy f.symm hf')
  have hr : (diameterSq r : ℝ) = realDiameterSq r := by
    simp [diameterSq, realDiameterSq, Nat.cast_sub hrx, Nat.cast_sub hry]
  have hs : (diameterSq s : ℝ) = realDiameterSq s := by
    simp [diameterSq, realDiameterSq, Nat.cast_sub hsx, Nat.cast_sub hsy]
  exact_mod_cast (hr.trans (heq.trans hs.symm))

theorem example_noncongruent : Pairwise (fun i j => ¬ Congruent (exampleRects i) (exampleRects j)) := by
  intro i j hij h
  have hi := example_nondegenerate i
  have hj := example_nondegenerate j
  exact example_diameters_distinct i j hij
    (congruent_diameter _ _ hi.1.le hi.2.le hj.1.le hj.2.le h)

/-- A perfect Mondrian partition exists: the square of side 1366041600 splits into 42 pairwise
non-congruent integer rectangles of equal area. -/
theorem aux_op_R1 : ∃ R : Fin 42 → Rect,
    IsMondrianPartition 1366041600 R ∧ ∀ i j, (R i).area = (R j).area := by
  exact ⟨exampleRects, ⟨example_nondegenerate, example_covers, example_interiors_disjoint,
    example_noncongruent⟩, example_equal_area⟩

end Mondrian
