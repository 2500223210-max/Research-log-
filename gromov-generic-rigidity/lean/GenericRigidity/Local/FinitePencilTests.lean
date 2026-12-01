module

public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.Basic.Real.Basic

/-! # A finite independent family of tests for a common kernel -/

@[expose] public section

open Set Module

namespace GenericRigidity.Local

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- The span of the scalar tests and the original family have the same common kernel. -/
theorem dualCoannihilator_span_test_range {I : Type*} (L : I → Dual ℝ E) :
    (Submodule.span ℝ (range L)).dualCoannihilator = ⨅ i, LinearMap.ker (L i) := by
  apply SetLike.coe_injective
  rw [Submodule.coe_dualCoannihilator_span]
  ext x
  simp

variable [FiniteDimensional ℝ E]

/-- Exactly codimension-many of the original tests suffice. The index type may
itself restrict covectors to any chosen basic open. -/
theorem exists_independent_finite_pencil_tests {I : Type*} (L : I → Dual ℝ E)
    (H : Submodule ℝ E) (hH : (⨅ i, LinearMap.ker (L i)) = H) :
    ∃ a : Fin (finrank ℝ (E ⧸ H)) ↪ I, LinearIndependent ℝ (L ∘ a) ∧
      (⨅ j, LinearMap.ker (L (a j))) = H := by
  classical
  obtain ⟨κ, p, hp, hs, hi⟩ := exists_linearIndependent' ℝ L
  let : Finite κ := Cardinal.mk_lt_aleph0_iff.mp hi.lt_aleph0_of_finiteDimensional
  let := Fintype.ofFinite κ
  have hdim := Subspace.finrank_add_finrank_dualCoannihilator_eq (Submodule.span ℝ (range L))
  rw [dualCoannihilator_span_test_range, hH, ← hs, finrank_span_eq_card hi] at hdim
  have hquot := H.finrank_quotient_add_finrank
  have hc : Fintype.card κ = finrank ℝ (E ⧸ H) := by omega
  let e := (Fintype.equivFinOfCardEq hc).symm
  refine ⟨e.toEmbedding.trans ⟨p,hp⟩, hi.comp e e.injective, ?_⟩
  change (⨅ j, LinearMap.ker (L (p (e j)))) = H
  calc
    _ = ⨅ i, LinearMap.ker (L (p i)) := e.surjective.iInf_comp _
    _ = _ := by
      change (⨅ i, LinearMap.ker ((L ∘ p) i)) = H
      rw [← dualCoannihilator_span_test_range, hs, dualCoannihilator_span_test_range, hH]

end GenericRigidity.Local
