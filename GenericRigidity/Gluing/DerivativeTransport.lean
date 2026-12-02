module

public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Analysis.Calculus.FDeriv.Add

/-! # First and second derivative columns of an affine germ -/

@[expose] public section

open Filter
open scoped Topology

namespace GenericRigidity.Gluing

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]
  {f : E → F} {g : E → G} {Q : F →L[ℝ] G} {b : G} {x : E}

/-- A fixed affine germ transports the entire first derivative. -/
theorem fderiv_of_eventually_affine (hf : DifferentiableAt ℝ f x)
    (h : g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    fderiv ℝ g x = Q.comp (fderiv ℝ f x) := by
  rw [h.fderiv_eq, fderiv_add_const]
  exact (Q.hasFDerivAt.comp x hf.hasFDerivAt).fderiv

/-- An affine germ transports each second derivative column, in both fixed
directions, without assuming differentiability of the comparison map separately. -/
theorem secondFDeriv_apply_of_eventually_affine (hf : ContDiffAt ℝ 2 f x)
    (h : g =ᶠ[𝓝 x] fun y => Q (f y) + b) (v w : E) :
    fderiv ℝ (fderiv ℝ g) x v w = Q (fderiv ℝ (fderiv ℝ f) x v w) := by
  let post := ContinuousLinearMap.compL ℝ E F G Q
  have h' : fderiv ℝ g =ᶠ[𝓝 x] fun y => post (fderiv ℝ f y) := by
    filter_upwards [h.eventuallyEq_nhds, hf.eventually (by decide)] with y hy hy'
    exact fderiv_of_eventually_affine (hy'.differentiableAt (by decide)) hy
  have hd : ContDiffAt ℝ 1 (fderiv ℝ f) x := hf.fderiv_right le_rfl
  have h'' : fderiv ℝ (fun y => post (fderiv ℝ f y)) x = post.comp (fderiv ℝ (fderiv ℝ f) x) :=
    (post.hasFDerivAt.comp x (hd.differentiableAt one_ne_zero).hasFDerivAt).fderiv
  rw [h'.fderiv_eq, h'']
  rfl

/-- C³ in a chart suffices for the first-order frame columns to be C¹. -/
theorem contDiffAt_firstColumn (hf : ContDiffAt ℝ 3 f x) (v : E) :
    ContDiffAt ℝ 1 (fun y => fderiv ℝ f y v) x :=
  (hf.fderiv_right (m := 1) (by decide)).clm_apply contDiffAt_const

/-- C³ in a chart suffices for the second-order frame columns to be C¹. -/
theorem contDiffAt_secondColumn (hf : ContDiffAt ℝ 3 f x) (v w : E) :
    ContDiffAt ℝ 1 (fun y => fderiv ℝ (fderiv ℝ f) y v w) x :=
  (((hf.fderiv_right (m := 2) le_rfl).fderiv_right (m := 1) le_rfl).clm_apply
    contDiffAt_const).clm_apply contDiffAt_const

end GenericRigidity.Gluing
