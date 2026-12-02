module

public import GenericRigidity.Jets.LocalMetric
public import Mathlib.Analysis.Calculus.FDeriv.Prod

/-! Smooth dependence of coordinate jets on an auxiliary parameter. -/

@[expose] public section

namespace GenericRigidity.Jets.ChartBridge

open GenericRigidity.Jets
open scoped ContDiff

variable {n q : ℕ} {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]

noncomputable section

/-- Apply a coordinate derivative in the source factor, holding the parameter fixed. -/
private def parameterPartial (i : Fin n) (f : P × (Fin n → ℝ) → ℝ) :
    P × (Fin n → ℝ) → ℝ :=
  fun z => fderiv ℝ f z (0, Pi.single i 1)

private theorem contDiff_parameterPartial {f : P × (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (i : Fin n) : ContDiff ℝ ∞ (parameterPartial i f) :=
  (hf.fderiv_right (by simp)).clm_apply contDiff_const

private theorem coordinatePartial_slice {f : P × (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (p : P) (i : Fin n) :
    coordinatePartial i (fun y => f (p, y)) = fun y => parameterPartial i f (p, y) := by
  funext y
  have h := ((hf.differentiable (by simp) (p, y)).hasFDerivAt).comp y
    (hasFDerivAt_prodMk_right (𝕜 := ℝ) p y)
  change fderiv ℝ (f ∘ Prod.mk p) y (Pi.single i 1) =
    fderiv ℝ f (p, y) (0, Pi.single i 1)
  rw [h.fderiv, ContinuousLinearMap.comp_apply, ContinuousLinearMap.inr_apply]

private theorem contDiff_coordinatePartials_withParameter {f : P × (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (l : List (Fin n)) :
    ContDiff ℝ ∞
      (fun z : P × (Fin n → ℝ) => coordinatePartials (fun y => f (z.1, y)) l z.2) := by
  induction l generalizing f with
  | nil => simpa only [coordinatePartials, Prod.mk.eta] using hf
  | cons i l ih =>
    have h : (fun z : P × (Fin n → ℝ) => coordinatePartials (fun y => f (z.1, y)) (i :: l) z.2) =
        fun z => coordinatePartials (fun y => parameterPartial i f (z.1, y)) l z.2 := by
      funext z
      change coordinatePartials (coordinatePartial i (fun y => f (z.1, y))) l z.2 = _
      rw [coordinatePartial_slice hf]
    rw [h]
    exact ih (contDiff_parameterPartial hf i)

/-- Coordinate jets of a jointly smooth family vary smoothly with the parameter
and the source point. -/
theorem contDiff_jetAt_withParameter (s : ℕ) {F : P × (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) :
    ContDiff ℝ ∞ (fun z : P × (Fin n → ℝ) => jetAt s (fun x => F (z.1, x)) z.2) := by
  refine contDiff_pi.mpr fun a => contDiff_pi.mpr fun α => ?_
  exact contDiff_coordinatePartials_withParameter ((contDiff_pi.mp hF) a)
    α.val.toMultiset.toList

end
end GenericRigidity.Jets.ChartBridge




