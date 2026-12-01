module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Parameter charts for rank-deficient matrices

A nonzero vector in the right kernel has some nonzero coordinate. Dividing by
that coordinate lets us recover the corresponding column of the matrix from
the other columns and the remaining coordinates of the normalized vector.
-/

@[expose] public section

namespace GenericRigidity

open scoped BigOperators ContDiff
open Module

variable {rows cols : Type*} [Fintype rows] [Fintype cols] [DecidableEq cols]

/-- The free matrix entries and the non-pivot coordinates of the annihilator. -/
abbrev RankChartParameters (rows : Type*) (pivot : cols) :=
  (rows → {j : cols // j ≠ pivot} → ℝ) × ({j : cols // j ≠ pivot} → ℝ)

/-- Recover the pivot column using the annihilator relation. -/
def rankChart (pivot : cols) (p : RankChartParameters rows pivot) : Matrix rows cols ℝ :=
  fun i j => if h : j ≠ pivot then p.1 i ⟨j, h⟩ else -∑ k, p.1 i k * p.2 k

omit [Fintype rows] [DecidableEq cols] in
private theorem rank_lt_iff_exists_mulVec_eq_zero (A : Matrix rows cols ℝ) :
    A.rank < Fintype.card cols ↔ ∃ v, v ≠ 0 ∧ A.mulVec v = 0 := by
  have hrank := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  rw [← Matrix.rank, Module.finrank_pi] at hrank
  constructor
  · intro h
    by_contra! hz
    have hker : LinearMap.ker A.mulVecLin = ⊥ := by
      rw [Submodule.eq_bot_iff]
      exact fun v hv => by
        by_contra hne
        exact hz v hne (by simpa using hv)
    rw [hker, finrank_bot, Nat.add_zero] at hrank
    exact (ne_of_lt h) hrank
  · rintro ⟨v, hne, hv⟩
    have hker : LinearMap.ker A.mulVecLin ≠ ⊥ := by
      intro heq
      have hmem : v ∈ LinearMap.ker A.mulVecLin := by simpa using hv
      rw [heq, Submodule.mem_bot] at hmem
      exact hne hmem
    letI := Submodule.nontrivial_iff_ne_bot.mpr hker
    have hpos : 0 < finrank ℝ (LinearMap.ker A.mulVecLin) := Module.finrank_pos
    omega

omit [Fintype rows] in
/-- The finite family of charts has union exactly the deficient-rank locus. -/
theorem rank_lt_iff_exists_rankChart (A : Matrix rows cols ℝ) :
    A.rank < Fintype.card cols ↔ ∃ pivot p, rankChart pivot p = A := by
  rw [rank_lt_iff_exists_mulVec_eq_zero]
  constructor
  · rintro ⟨v, hv, hAv⟩
    have hex : ∃ pivot, v pivot ≠ 0 := by
      by_contra! h
      exact hv (funext h)
    obtain ⟨pivot, hpivot⟩ := hex
    let w : cols → ℝ := (v pivot)⁻¹ • v
    have hwp : w pivot = 1 := inv_mul_cancel₀ hpivot
    have hw : A.mulVec w = 0 := by
      rw [Matrix.mulVec_smul, hAv, smul_zero]
    refine ⟨pivot, (fun i j => A i j, fun j => w j), ?_⟩
    ext i j
    by_cases hj : j = pivot
    · subst j
      have hi : (∑ k, A i k * w k) = 0 := congrFun hw i
      rw [Fintype.sum_eq_add_sum_subtype_ne _ pivot, hwp, mul_one] at hi
      simpa [rankChart] using (eq_neg_of_add_eq_zero_left hi).symm
    · simp [rankChart, hj]
  · rintro ⟨pivot, p, rfl⟩
    let w : cols → ℝ := fun j => if h : j ≠ pivot then p.2 ⟨j, h⟩ else 1
    refine ⟨w, ?_, ?_⟩
    · intro hz
      simpa [w] using congrFun hz pivot
    · funext i
      change (∑ j, rankChart pivot p i j * w j) = 0
      rw [Fintype.sum_eq_add_sum_subtype_ne _ pivot]
      have hsum : (∑ j : {j // j ≠ pivot}, rankChart pivot p i j * w j) =
          ∑ j, p.1 i j * p.2 j := by
        apply Finset.sum_congr rfl
        intro j _
        simp only [rankChart, w, dif_pos j.property]
      rw [hsum]
      simp [rankChart, w]

/-- The chart images cover exactly the matrices whose rows fail to span. -/
theorem rankDeficient_eq_iUnion_range_rankChart :
    {A : Matrix rows cols ℝ | Submodule.span ℝ (Set.range A.row) ≠ ⊤} =
      ⋃ pivot : cols, Set.range (rankChart (rows := rows) pivot) := by
  ext A
  simp only [Set.mem_setOf_eq, Set.mem_iUnion, Set.mem_range, ← rank_lt_iff_exists_rankChart]
  constructor
  · intro h
    apply lt_of_le_of_ne (Matrix.rank_le_card_width A)
    intro heq
    apply h
    apply Submodule.eq_top_of_finrank_eq
    rwa [← Matrix.rank_eq_finrank_span_row, Module.finrank_pi]
  · intro hlt htop
    rw [Matrix.rank_eq_finrank_span_row, htop, finrank_top, Module.finrank_pi] at hlt
    exact (lt_irrefl _) hlt

/-- The chart is smooth because each entry is a coordinate or a sum of products. -/
theorem contDiff_rankChart (pivot : cols) :
    ContDiff ℝ ∞ (fun (p : RankChartParameters rows pivot) i j =>
      rankChart pivot p i j) := by
  apply contDiff_pi.mpr
  intro i
  apply contDiff_pi.mpr
  intro j
  by_cases hj : j ≠ pivot
  · simpa [rankChart, hj] using
      (contDiff_pi.mp (contDiff_pi.mp contDiff_fst i) (⟨j, hj⟩ : {k // k ≠ pivot}) :
        ContDiff ℝ ∞ (fun p : RankChartParameters rows pivot => p.1 i ⟨j, hj⟩))
  · simp only [rankChart, dif_neg hj]
    apply ContDiff.neg
    apply ContDiff.sum
    intro k _
    exact (contDiff_pi.mp (contDiff_pi.mp contDiff_fst i) k).mul
      (contDiff_pi.mp contDiff_snd k)

/-- The parameter count is the number of free entries plus the annihilator coordinates. -/
theorem finrank_rankChartParameters (pivot : cols) :
    Module.finrank ℝ (RankChartParameters rows pivot) =
      Fintype.card rows * (Fintype.card cols - 1) + (Fintype.card cols - 1) := by
  simp [RankChartParameters, Module.finrank_prod, Module.finrank_pi_fintype,
    Fintype.card_subtype_compl]

end GenericRigidity
