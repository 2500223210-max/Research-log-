module

public import GenericRigidity.Local.MetricJetVariation
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.Topology.Algebra.Module.FiniteDimension

@[expose] public section

open Filter
open scoped Topology ContDiff

namespace GenericRigidity

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- At an immersion point the Gram form is a linear isomorphism onto the
source dual. The source norm may be any norm, including ordinary coordinate sup norm. -/
theorem isInvertible_mixedMetric_self {f : E → F} {x : E}
    (hinj : Function.Injective (fderiv ℝ f x)) : (mixedMetric f f x).IsInvertible := by
  let A := mixedMetric f f x
  have hker : LinearMap.ker A.toLinearMap = ⊥ := by
    rw [Submodule.eq_bot_iff]
    intro v hv
    have hz : inner ℝ (fderiv ℝ f x v) (fderiv ℝ f x v) = 0 :=
      DFunLike.congr_fun (LinearMap.mem_ker.mp hv) v
    exact hinj ((inner_self_eq_zero.mp hz).trans (map_zero _).symm)
  have hdim : Module.finrank ℝ E = Module.finrank ℝ (E →L[ℝ] ℝ) := calc
    _ = Module.finrank ℝ (Module.Dual ℝ E) := Subspace.dual_finrank_eq.symm
    _ = _ := (LinearMap.toContinuousLinearMap : Module.Dual ℝ E ≃ₗ[ℝ] E →L[ℝ] ℝ).finrank_eq
  have hi := LinearMap.ker_eq_bot.mp hker
  let e := LinearEquiv.ofBijective A.toLinearMap
    ⟨hi, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mp hi⟩
  exact ⟨e.toContinuousLinearEquiv, rfl⟩

theorem isInvertible_mixedMetric_self_iff (f : E → F) (x : E) :
    (mixedMetric f f x).IsInvertible ↔ Function.Injective (fderiv ℝ f x) := by
  refine ⟨?_, isInvertible_mixedMetric_self⟩
  intro hm a b hab
  apply hm.injective
  exact ContinuousLinearMap.ext fun v => congrArg (fun z => inner ℝ z (fderiv ℝ f x v)) hab

/-- An injective differential persists throughout a neighborhood of a `C¹` point. -/
theorem eventually_injective_fderiv_of_injective {f : E → F} {x : E}
    (hf : ContDiffAt ℝ 1 f x) (hinj : Function.Injective (fderiv ℝ f x)) :
    ∀ᶠ y in 𝓝 x, Function.Injective (fderiv ℝ f y) := by
  let _ := FiniteDimensional.completeSpace ℝ E
  have hm := (contDiffAt_mixedMetric (k := 0) hf hf).continuousAt
  filter_upwards [hm (isInvertible_mixedMetric_self hinj).eventually_nhds] with y hy
  exact (isInvertible_mixedMetric_self_iff f y).mp hy

/-- Lift a one-form to a tangent vector along the map by inverting its induced metric. -/
noncomputable def tangentialLift (f : E → F) (ν : E → E →L[ℝ] ℝ) (x : E) : F :=
  fderiv ℝ f x ((mixedMetric f f x).inverse (ν x))

omit [FiniteDimensional ℝ E] in
theorem tangentialLift_mem_range (f : E → F) (ν : E → E →L[ℝ] ℝ) (x : E) :
    tangentialLift f ν x ∈ Set.range (fderiv ℝ f x) :=
  ⟨_, rfl⟩

theorem inner_tangentialLift_fderiv {f : E → F} (ν : E → E →L[ℝ] ℝ) {x : E}
    (hinj : Function.Injective (fderiv ℝ f x)) (v : E) :
    inner ℝ (tangentialLift f ν x) (fderiv ℝ f x v) = ν x v :=
  DFunLike.congr_fun ((isInvertible_mixedMetric_self hinj).self_apply_inverse (ν x)) v

/-- The field is as regular as the one-form and the differential near each
immersion point, even if the map is singular elsewhere. -/
theorem contDiffAt_tangentialLift {f : E → F} {ν : E → E →L[ℝ] ℝ} {x : E} {k : ℕ}
    (hf : ContDiffAt ℝ (k + 1 : ℕ) f x) (hν : ContDiffAt ℝ k ν x)
    (hinj : Function.Injective (fderiv ℝ f x)) : ContDiffAt ℝ k (tangentialLift f ν) x := by
  let _ := FiniteDimensional.completeSpace ℝ E
  have hDf : ContDiffAt ℝ k (fderiv ℝ f) x := hf.fderiv_right le_rfl
  have hm := contDiffAt_mixedMetric hf hf
  have hI := (isInvertible_mixedMetric_self hinj).contDiffAt_map_inverse.comp x hm
  exact hDf.clm_apply (hI.clm_apply hν)

theorem contDiffAt_tangentialLift_infty {f : E → F} {ν : E → E →L[ℝ] ℝ} {x : E}
    (hf : ContDiffAt ℝ ∞ f x) (hν : ContDiffAt ℝ ∞ ν x)
    (hinj : Function.Injective (fderiv ℝ f x)) : ContDiffAt ℝ ∞ (tangentialLift f ν) x := by
  apply contDiffAt_infty.2
  intro k
  exact contDiffAt_tangentialLift (hf.of_le (by simp)) (hν.of_le (by simp)) hinj

/-- Smoothness on any open set of immersion points. -/
theorem contDiffOn_tangentialLift {f : E → F} {ν : E → E →L[ℝ] ℝ} {U : Set E} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (hν : ContDiffOn ℝ ∞ ν U)
    (hinj : ∀ x ∈ U, Function.Injective (fderiv ℝ f x)) : ContDiffOn ℝ ∞ (tangentialLift f ν) U :=
  fun x hx => (contDiffAt_tangentialLift_infty (hf.contDiffAt (hU.mem_nhds hx))
    (hν.contDiffAt (hU.mem_nhds hx)) (hinj x hx)).contDiffWithinAt

/-- Inverting the Gram form gives the prescribed one-form on a whole
neighborhood of an immersion point. -/
theorem eventually_inner_tangentialLift_fderiv {f : E → F} (ν : E → E →L[ℝ] ℝ) {x : E}
    (hf : ContDiffAt ℝ 1 f x) (hinj : Function.Injective (fderiv ℝ f x)) :
    ∀ᶠ y in 𝓝 x, ∀ v : E, inner ℝ (tangentialLift f ν y) (fderiv ℝ f y v) = ν y v := by
  filter_upwards [eventually_injective_fderiv_of_injective hf hinj] with y hy v
  exact inner_tangentialLift_fderiv ν hy v

/-- The Christoffel term in fixed linear source coordinates. It is the
tangential part of the second derivative, expressed as a source vector. -/
noncomputable def inducedConnectionTerm (f : E → F) (x v w : E) : E :=
  (mixedMetric f f x).inverse
    ((innerSL ℝ (fderiv ℝ (fderiv ℝ f) x v w)).comp (fderiv ℝ f x))

/-- Pairing the lifted one-form with the second derivative amounts to
evaluating the one-form on the Christoffel term. -/
theorem inner_tangentialLift_secondFDeriv {f : E → F} (ν : E → E →L[ℝ] ℝ) {x : E}
    (hinj : Function.Injective (fderiv ℝ f x)) (v w : E) :
    inner ℝ (tangentialLift f ν x) (fderiv ℝ (fderiv ℝ f) x v w) =
      ν x (inducedConnectionTerm f x v w) := by
  let θ := (innerSL ℝ (fderiv ℝ (fderiv ℝ f) x v w)).comp (fderiv ℝ f x)
  let a := (mixedMetric f f x).inverse (ν x)
  let b := (mixedMetric f f x).inverse θ
  have hθ : mixedMetric f f x b = θ := (isInvertible_mixedMetric_self hinj).self_apply_inverse θ
  calc
    _ = θ a := real_inner_comm _ _
    _ = inner ℝ (fderiv ℝ f x b) (fderiv ℝ f x a) := (DFunLike.congr_fun hθ a).symm
    _ = inner ℝ (tangentialLift f ν x) (fderiv ℝ f x b) := real_inner_comm _ _
    _ = _ := inner_tangentialLift_fderiv ν hinj b

/-- Lifting a general one-form gives its symmetrized covariant derivative as
the first variation of the induced metric. -/
theorem metric_variation_tangentialLift {f : E → F} {ν : E → E →L[ℝ] ℝ} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (hν : ContDiffAt ℝ 1 ν x)
    (hinj : Function.Injective (fderiv ℝ f x)) (v w : E) :
    let W := tangentialLift f ν
    inner ℝ (fderiv ℝ f x v) (fderiv ℝ W x w) + inner ℝ (fderiv ℝ W x v) (fderiv ℝ f x w) =
      fderiv ℝ (fun y => ν y w) x v + fderiv ℝ (fun y => ν y v) x w -
      2 * ν x (inducedConnectionTerm f x v w) := by
  have hW := (contDiffAt_tangentialLift hf hν hinj).differentiableAt one_ne_zero
  have hd := (hasDerivAt_metric_variation (hf.differentiableAt (by decide)) hW v w).unique
    (hasDerivAt_metric_tangential_variation hf hW v w)
  have hdual (a : E) : (fun y => inner ℝ (tangentialLift f ν y) (fderiv ℝ f y a)) =ᶠ[𝓝 x]
      fun y => ν y a := by
    filter_upwards [eventually_inner_tangentialLift_fderiv ν (hf.of_le (by decide)) hinj] with y hy
    exact hy a
  rw [(hdual w).fderiv_eq, (hdual v).fderiv_eq, inner_tangentialLift_secondFDeriv ν hinj] at hd
  exact hd

omit [FiniteDimensional ℝ E] in
/-- The coordinate Koszul identity computes the pairing of the second
derivative with each tangent direction from the first derivatives of the metric. -/
theorem two_inner_secondFDeriv_fderiv {f : E → F} {x : E} (hf : ContDiffAt ℝ 2 f x) (v w z : E) :
    2 * inner ℝ (fderiv ℝ (fderiv ℝ f) x v w) (fderiv ℝ f x z) =
      fderiv ℝ (fun y => mixedMetric f f y w z) x v +
      fderiv ℝ (fun y => mixedMetric f f y v z) x w -
      fderiv ℝ (fun y => mixedMetric f f y v w) x z := by
  have hDf := (hf.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero
  have hcol (a : E) : DifferentiableAt ℝ (fun y => fderiv ℝ f y a) x :=
    (ContinuousLinearMap.apply ℝ F a).differentiableAt.comp x hDf
  have hdcol (a b : E) :
      fderiv ℝ (fun y => fderiv ℝ f y a) x b = fderiv ℝ (fderiv ℝ f) x b a :=
    DFunLike.congr_fun ((ContinuousLinearMap.apply ℝ F a).hasFDerivAt.comp x hDf.hasFDerivAt).fderiv b
  have hpair (a b c : E) : fderiv ℝ (fun y => mixedMetric f f y a b) x c =
      inner ℝ (fderiv ℝ f x a) (fderiv ℝ (fderiv ℝ f) x c b) +
      inner ℝ (fderiv ℝ (fderiv ℝ f) x c a) (fderiv ℝ f x b) := by
    rw [show (fun y => mixedMetric f f y a b) =
      (fun y => inner ℝ (fderiv ℝ f y a) (fderiv ℝ f y b)) from rfl,
      fderiv_inner_apply ℝ (hcol a) (hcol b), hdcol, hdcol]
  have hs := hf.isSymmSndFDerivAt (by simp)
  rw [hpair, hpair, hpair, hs w v, hs z w, hs z v,
    real_inner_comm (fderiv ℝ f x w) (fderiv ℝ (fderiv ℝ f) x v z)]
  ring

omit [FiniteDimensional ℝ E] in
/-- Maps inducing the same metric germ have the same coordinate Christoffel
term, even when the two ambient inner-product spaces differ. -/
theorem inducedConnectionTerm_eq_of_metric_germ {G : Type*} [NormedAddCommGroup G]
    [InnerProductSpace ℝ G] {f : E → F} {g : E → G} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (hg : ContDiffAt ℝ 2 g x)
    (hfg : mixedMetric f f =ᶠ[𝓝 x] mixedMetric g g) (v w : E) :
    inducedConnectionTerm f x v w = inducedConnectionTerm g x v w := by
  have hd (a b : E) :
      fderiv ℝ (fun y => mixedMetric f f y a b) x =
      fderiv ℝ (fun y => mixedMetric g g y a b) x := by
    apply Filter.EventuallyEq.fderiv_eq
    filter_upwards [hfg] with y hy
    rw [hy]
  have hθ : (innerSL ℝ (fderiv ℝ (fderiv ℝ f) x v w)).comp (fderiv ℝ f x) =
      (innerSL ℝ (fderiv ℝ (fderiv ℝ g) x v w)).comp (fderiv ℝ g x) := by
    apply ContinuousLinearMap.ext
    intro a
    have h₁ := two_inner_secondFDeriv_fderiv hf v w a
    have h₂ := two_inner_secondFDeriv_fderiv hg v w a
    rw [hd, hd, hd] at h₁
    change inner ℝ (fderiv ℝ (fderiv ℝ f) x v w) (fderiv ℝ f x a) =
      inner ℝ (fderiv ℝ (fderiv ℝ g) x v w) (fderiv ℝ g x a)
    linarith
  unfold inducedConnectionTerm
  rw [hfg.eq_of_nhds, hθ]

/-- The Hessian of a scalar function in source coordinates, using the
Christoffel term of the metric induced by `f`. -/
noncomputable def coordinateCovariantHessian (f : E → F) (u : E → ℝ) (x v w : E) : ℝ :=
  fderiv ℝ (fderiv ℝ u) x v w - fderiv ℝ u x (inducedConnectionTerm f x v w)

/-- The covariant Hessian entries are smooth on the open immersion locus. -/
theorem contDiffAt_coordinateCovariantHessian {f : E → F} {u : E → ℝ} {x : E}
    (hf : ContDiffAt ℝ ∞ f x) (hu : ContDiffAt ℝ ∞ u x)
    (hinj : Function.Injective (fderiv ℝ f x)) (v w : E) :
    ContDiffAt ℝ ∞ (fun y => coordinateCovariantHessian f u y v w) x := by
  let _ := FiniteDimensional.completeSpace ℝ E
  have hDf : ContDiffAt ℝ ∞ (fderiv ℝ f) x := hf.fderiv_right (by simp)
  have hDu : ContDiffAt ℝ ∞ (fderiv ℝ u) x := hu.fderiv_right (by simp)
  have hm : ContDiffAt ℝ ∞ (mixedMetric f f) x := contDiffAt_infty.2 fun k =>
    contDiffAt_mixedMetric (hf.of_le (by simp)) (hf.of_le (by simp))
  have hI := (isInvertible_mixedMetric_self hinj).contDiffAt_map_inverse.comp x hm
  have h₂f : ContDiffAt ℝ ∞ (fun y => fderiv ℝ (fderiv ℝ f) y v w) x :=
    ((hDf.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const).clm_apply contDiffAt_const
  have h₂u : ContDiffAt ℝ ∞ (fun y => fderiv ℝ (fderiv ℝ u) y v w) x :=
    ((hDu.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const).clm_apply contDiffAt_const
  have hθ := ((innerSL ℝ : F →L[ℝ] F →L[ℝ] ℝ).contDiff.contDiffAt.comp x h₂f).clm_comp hDf
  exact h₂u.sub (hDu.clm_apply (hI.clm_apply hθ))

/-- At an immersion point, the tangential variation lifting `φ du` minus the
scalar-component variation is twice `φ` times the covariant Hessian of `u`. -/
theorem metric_variation_sub_scalar_eq_covariantHessian {f : E → F} {u φ : E → ℝ} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (hu : ContDiffAt ℝ 2 u x) (hφ : ContDiffAt ℝ 1 φ x)
    (hinj : Function.Injective (fderiv ℝ f x)) (v w : E) :
    let W := tangentialLift f (fun y => φ y • fderiv ℝ u y)
    inner ℝ (fderiv ℝ f x v) (fderiv ℝ W x w) +
      inner ℝ (fderiv ℝ W x v) (fderiv ℝ f x w) -
      (fderiv ℝ φ x w * fderiv ℝ u x v + fderiv ℝ φ x v * fderiv ℝ u x w) =
      2 * φ x * coordinateCovariantHessian f u x v w := by
  let ν : E → E →L[ℝ] ℝ := fun y => φ y • fderiv ℝ u y
  have hν : ContDiffAt ℝ 1 ν x := hφ.smul (hu.fderiv_right (m := 1) le_rfl)
  have hW := (contDiffAt_tangentialLift hf hν hinj).differentiableAt one_ne_zero
  have hdual (a : E) : (fun y => inner ℝ (tangentialLift f ν y) (fderiv ℝ f y a)) =ᶠ[𝓝 x]
      fun y => φ y * fderiv ℝ u y a := by
    filter_upwards [eventually_inner_tangentialLift_fderiv ν (hf.of_le (by decide)) hinj] with y hy
    exact hy a
  have h := metric_variation_sub_scalar_eq_hessian hf hW hu (hφ.differentiableAt one_ne_zero) hdual v w
  rw [inner_tangentialLift_secondFDeriv ν hinj] at h
  refine h.trans ?_
  have rearrange (a b c : ℝ) : 2 * (a * b - a * c) = 2 * a * (b - c) := by ring
  exact rearrange (φ x) (fderiv ℝ (fderiv ℝ u) x v w) (fderiv ℝ u x (inducedConnectionTerm f x v w))

end GenericRigidity
