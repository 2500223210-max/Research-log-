module

public import GenericRigidity.Local.RankMinorWitness

/-! Choose an invertible pivot block from any derivative frame with independent columns. -/

public section

namespace GenericRigidity.Local

/-- When all columns are independent, a square invertible pivot block can be
chosen using only a selection of rows. -/
theorem exists_pivotRows_of_independent_columns
    {r : Type*} [Fintype r] {q : ℕ} (A : Matrix r (Fin q) ℝ)
    (hcol : LinearIndependent ℝ A.col) :
    ∃ pick : Fin q ↪ r, (A.submatrix pick id).det ≠ 0 := by
  classical
  have hsize : A.rank = q := by
    rw [Matrix.rank_eq_finrank_span_cols, finrank_span_eq_card hcol, Fintype.card_fin]
  have hrowSize : Module.finrank ℝ (Submodule.span ℝ (Set.range A.row)) = q :=
    (Matrix.rank_eq_finrank_span_row A).symm.trans hsize
  obtain ⟨ι, pick, hpick, hs, hli⟩ := exists_linearIndependent' ℝ A.row
  letI : Finite ι := Finite.of_injective pick hpick
  letI : Fintype ι := Fintype.ofFinite ι
  have hc : Fintype.card ι = q := by
    rw [← hrowSize, ← hs, finrank_span_eq_card hli]
  let e := (Fintype.equivFinOfCardEq hc).symm
  let rows : Fin q ↪ r := ⟨pick ∘ e, hpick.comp e.injective⟩
  refine ⟨rows, ?_⟩
  have hmatrix : LinearIndependent ℝ (A.submatrix rows id).row :=
    hli.comp e e.injective
  intro hd
  obtain ⟨w, hw, hAw⟩ := (Matrix.exists_vecMul_eq_zero_iff).mpr hd
  apply hw
  funext i
  apply Fintype.linearIndependent_iff.mp hmatrix w _ i
  funext j
  simpa [Matrix.vecMul, dotProduct, Finset.sum_apply] using congrFun hAw j

/-- Complete pivot rows to an enumeration by all remaining rows, preserving the
given pivot order and giving a canonical index for every required derivative. -/
@[expose]
noncomputable def pivotRowEnumeration {r : Type*} {q : ℕ} (pivot : Fin q ↪ r) :
    (Fin q ⊕ {j : r // j ∉ Set.range pivot}) ≃ r := by
  classical
  exact (Equiv.sumCongr (Equiv.ofInjective pivot pivot.injective) (Equiv.refl _)).trans
    (Equiv.sumCompl (fun j : r => j ∈ Set.range pivot))

@[simp] theorem pivotRowEnumeration_inl {r : Type*} {q : ℕ} (pivot : Fin q ↪ r) (i : Fin q) :
    pivotRowEnumeration pivot (.inl i) = pivot i := by
  classical
  simp [pivotRowEnumeration, Equiv.sumCompl_apply_inl]

end GenericRigidity.Local
