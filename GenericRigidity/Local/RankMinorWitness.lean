module

public import GenericRigidity.Local.RankMinor
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-! A full-rank square minor exists without separately specifying pivot indices. -/

public section

namespace GenericRigidity.Local

private theorem exists_fin_independent_subfamily
    {V ι : Type*} [AddCommGroup V] [Module ℝ V] [Finite ι] (v : ι → V) :
    ∃ pick : Fin (Module.finrank ℝ (Submodule.span ℝ (Set.range v))) → ι,
      LinearIndependent ℝ (v ∘ pick) := by
  classical
  obtain ⟨I, pick, hi, hs, hl⟩ := exists_linearIndependent' ℝ v
  letI : Finite I := Finite.of_injective pick hi
  letI : Fintype I := Fintype.ofFinite I
  have hsize : Fintype.card I = Module.finrank ℝ (Submodule.span ℝ (Set.range v)) := by
    rw [← hs, finrank_span_eq_card hl]
  let e := (Fintype.equivFinOfCardEq hsize).symm
  exact ⟨pick ∘ e, hl.comp e e.injective⟩

/-- A matrix has a nonzero square minor of size its rank. -/
theorem exists_nonzero_rankMinor
    {r c : Type*} [Fintype r] [Fintype c] (A : Matrix r c ℝ) :
    ∃ (rows : Fin A.rank → r) (cols : Fin A.rank → c),
      (A.submatrix rows cols).det ≠ 0 := by
  classical
  obtain ⟨pickCol, hc⟩ := exists_fin_independent_subfamily A.col
  let ecol := (finCongr (Matrix.rank_eq_finrank_span_cols A).symm).symm
  let col : Fin A.rank → c := pickCol ∘ ecol
  let B : Matrix r (Fin A.rank) ℝ := A.submatrix id col
  have hB : B.rank = A.rank := by
    rw [Matrix.rank_eq_finrank_span_cols]
    have hcol : LinearIndependent ℝ B.col := hc.comp ecol ecol.injective
    rw [finrank_span_eq_card hcol, Fintype.card_fin]
  obtain ⟨pickRow, hr⟩ := exists_fin_independent_subfamily B.row
  let erow := (finCongr ((Matrix.rank_eq_finrank_span_row B).symm.trans hB)).symm
  let row : Fin A.rank → r := pickRow ∘ erow
  refine ⟨row, col, ?_⟩
  have hli : LinearIndependent ℝ (A.submatrix row col).row := hr.comp erow erow.injective
  intro hd
  obtain ⟨w, hw, hw0⟩ := (Matrix.exists_vecMul_eq_zero_iff).mpr hd
  apply hw
  funext i
  apply Fintype.linearIndependent_iff.mp hli w _ i
  funext j
  simpa [Matrix.vecMul, dotProduct, Finset.sum_apply] using congrFun hw0 j

end GenericRigidity.Local
