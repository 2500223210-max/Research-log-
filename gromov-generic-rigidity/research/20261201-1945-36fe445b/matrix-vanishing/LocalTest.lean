import GenericRigidity.Jets.MatrixVanishing

open Set GenericRigidity.Jets.Ordinary
open scoped ContDiff Topology

/-- The scalar multiplier x₀ vanishes elsewhere, and the residual is only smooth
where x₀ is positive. At the point x₀=1 its finite-order zero test is preserved. -/
example (s : ℕ) (θ : (Fin 1 → ℝ) → ℝ)
    (hθ : ContDiffOn ℝ ∞ θ {x | 0 < x 0}) :
    VanishesThrough s (fun _ : Fin 1 ↦ 1) (fun x ↦ x 0 * θ x) ↔
      VanishesThrough s (fun _ : Fin 1 ↦ 1) θ := by
  let A (x : Fin 1 → ℝ) : ℝ →L[ℝ] ℝ := x 0 • ContinuousLinearMap.id ℝ ℝ
  refine vanishesThrough_clm_apply_iff_on (A := A)
    (U := {x : Fin 1 → ℝ | 0 < x 0}) (isOpen_lt continuous_const (continuous_apply 0))
    (by norm_num) ?_ hθ ?_
  · exact ((contDiff_apply ℝ (fun _ : Fin 1 ↦ ℝ) 0).smul contDiff_const).contDiffOn
  · simpa [A] using
      (ContinuousLinearMap.isInvertible_equiv (f := ContinuousLinearEquiv.refl ℝ ℝ))
