module

public import GenericRigidity.Local.TaylorKernelRank
public import GenericRigidity.ScalarJet
public import Mathlib.Algebra.MvPolynomial.Degrees

/-! The finite polynomial scalar model bounds the nullity of a compatible residual. -/

@[expose] public section

open MvPolynomial GenericRigidity.Jets GenericRigidity.ScalarModel

namespace GenericRigidity.Local

variable {k : ℕ}

/-- Place the Taylor polynomial at the original model point, using the graph coordinate type. -/
noncomputable def modelScalarJetTaylor
    (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ)
    (u : JetIndex (k + 2) (k + 4) → ℝ) : Poly k :=
  shift (-x) (renameEquiv ℝ e (scalarJetTaylor u))

/-- A model residual whose kernel satisfies the prolonged graph equations has
nullity at most the dimension of the constant and graph-coordinate family. -/
theorem finrank_modelKernel_le_of_prolonged_equations
    {W : Type*} [AddCommGroup W] [Module ℝ W]
    (L : (JetIndex (k + 2) (k + 4) → ℝ) →ₗ[ℝ] W)
    (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ)
    (hmodel : ∀ u, L u = 0 →
      (∀ i, VanishesThrough (pderiv i (pderiv i (modelScalarJetTaylor e x u))) x (k + 2)) ∧
        VanishesThrough (operator (modelScalarJetTaylor e x u)) x (k + 2)) :
    Module.finrank ℝ L.ker ≤ (k + 2) * (k + 3) / 2 := by
  let T : (JetIndex (k + 2) (k + 4) → ℝ) →ₗ[ℝ] Poly k :=
    (shift (-x)).toLinearMap.comp
      ((renameEquiv ℝ e).toLinearEquiv.toLinearMap.comp scalarJetTaylorLinear)
  have hT (u : JetIndex (k + 2) (k + 4) → ℝ) : T u = modelScalarJetTaylor e x u := by
    change shift (-x) (renameEquiv ℝ e (scalarJetTaylorLinear u)) = _
    rw [scalarJetTaylorLinear_apply]
    rfl
  have hinj : Function.Injective T := by
    intro u v h
    rw [hT, hT] at h
    have hh := congrArg (shift x) h
    have hp (U : Poly k) : shift x (shift (-x) U) = U := by
      simpa only [neg_neg] using shift_neg_shift (-x) U
    exact scalarJetTaylor_injective ((renameEquiv ℝ e).injective (by
      simpa only [modelScalarJetTaylor, hp] using hh))
  letI : Module.Finite ℝ ↥(graphSpace k) := by
    rw [graphSpace_eq_span]
    exact Module.Finite.span_of_finite ℝ (Set.finite_range _)
  rw [← graphSpace_finrank_eq_metric_count]
  apply finiteRank_residualKernel_le_of_mem_solutionSpace L T hinj (graphSpace k)
  intro u hu
  rw [hT]
  have hdegree : (modelScalarJetTaylor e x u).totalDegree ≤ k + 4 := by
    unfold modelScalarJetTaylor
    apply (totalDegree_shift_le _ _).trans
    rw [totalDegree_renameEquiv]
    exact scalarJetTaylor_totalDegree u
  exact (prolonged_scalar_equations_iff _ x hdegree).mp (hmodel u hu)

end GenericRigidity.Local
