module

public import GenericRigidity.Algebra.PrimaryModelSpan

/-! Unique affine coordinates for the actual eliminated model kernel. -/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.ModelCoefficientEquiv

open GraphGeometry PrimaryModelKernel PrimaryModelSpan ModelElimination Jets.Ordinary
open scoped ContDiff BigOperators

abbrev Coefficients (k : ℕ) := Option (Component k) → ℝ
abbrev Kernel (k : ℕ) := LinearMap.ker (PrimaryModelKernel.residual k (fun _ => 1))

/-- The constant coefficient and graph coefficients synthesize their actual jets. -/
def synthesis (k : ℕ) : Coefficients k →ₗ[ℝ] Jets.OrdinaryJet (k+2) 1 (k+4) :=
  Fintype.linearCombination ℝ (generator (k := k))

theorem range_synthesis (k : ℕ) : LinearMap.range (synthesis k) = Kernel k := by
  rw [synthesis, Fintype.range_linearCombination, ← kernel_eq_span]

theorem synthesis_injective (k : ℕ) : Function.Injective (synthesis k) :=
  (generators_linearIndependent k).fintypeLinearCombination_injective

/-- A genuine coordinate equivalence, not a hypothesis selecting coefficients. -/
def coefficientEquiv (k : ℕ) : Coefficients k ≃ₗ[ℝ] Kernel k :=
  (LinearEquiv.ofInjective (synthesis k) (synthesis_injective k)).trans
    (LinearEquiv.ofEq _ _ (range_synthesis k))

theorem coefficientEquiv_apply (k : ℕ) (a : Coefficients k) :
    (coefficientEquiv k a : Jets.OrdinaryJet (k+2) 1 (k+4)) =
      ∑ j, a j • generator j := rfl

theorem existsUnique_coefficients (k : ℕ) (J : Kernel k) :
    ∃! a : Coefficients k, synthesis k a = J.val := by
  refine ⟨(coefficientEquiv k).symm J, ?_, ?_⟩
  · exact congrArg Subtype.val ((coefficientEquiv k).apply_symm_apply J)
  · intro a ha
    apply synthesis_injective k
    exact ha.trans (congrArg Subtype.val ((coefficientEquiv k).apply_symm_apply J)).symm

/-- Every local smooth model solution has exactly one affine coefficient tuple
for its D-jet at ones. This asserts equality of jets, not global affine equality. -/
theorem existsUnique_coefficients_of_vanishes_on {k : ℕ} {U : Set (GraphDomain k)}
    (hU : IsOpen U) (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ)
    (hu : ContDiffOn ℝ ∞ u U)
    (hz : VanishesThrough (k+2) (fun _ => 1) (eliminatedSmooth u)) :
    ∃! a : Coefficients k, synthesis k a = scalarJet (k+4) (fun _ => 1) u :=
  existsUnique_coefficients k
    ⟨scalarJet (k+4) (fun _ => 1) u, (eliminated_vanishes_iff_on hU hc u hu).mp hz⟩

end GenericRigidity.Algebra.ModelCoefficientEquiv
