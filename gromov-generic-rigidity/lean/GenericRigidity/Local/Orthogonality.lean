module

public import GenericRigidity.Globalization.MotionDerivatives
public import Mathlib.Analysis.Calculus.FDeriv.Symmetric
public import Mathlib.Analysis.InnerProductSpace.LinearMap

/-! # Orthogonality of a metric-preserving affine comparison

In a coordinate neighborhood where the first and second derivatives span the
ambient target, the pullback metric detects every constant symmetric bilinear form.
-/

public section

open Filter Set
open scoped Topology

namespace GenericRigidity.LocalRigidity

open GenericRigidity.Globalization

variable {ι E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

private theorem hasFDerivAt_directional {f : E → F} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (v : E) :
    HasFDerivAt (fun y => fderiv ℝ f y v) ((fderiv ℝ (fderiv ℝ f) x).flip v) x := by
  have h := (hf.fderiv_right (by decide : 1 + 1 ≤ (2 : WithTop ℕ∞))).differentiableAt
    one_ne_zero
  simpa using h.hasFDerivAt.clm_apply (hasFDerivAt_const (𝕜 := ℝ) v x)

private theorem eval_deriv_zero_of_eventually_zero {Y : Type*} [NormedAddCommGroup Y]
    [NormedSpace ℝ Y] {a : E → Y} {x : E} {a' : E →L[ℝ] Y}
    (ha : HasFDerivAt a a' x) (hzero : a =ᶠ[𝓝 x] fun _ => 0) (v : E) : a' v = 0 := by
  have hz := ha.congr_of_eventuallyEq hzero.symm
  have heq := hz.unique (hasFDerivAt_const (0 : Y) x)
  exact congrArg (fun L : E →L[ℝ] Y => L v) heq

/-- A symmetric ambient form is determined by its pullback on any nonempty open set
where first and second derivative columns span the ambient space at every point. -/
theorem bilinear_eq_zero_of_tangent_gram_zero (directions : ι → E)
    {U : Set E} (hU : IsOpen U) (hne : U.Nonempty) {f : E → F}
    (hf : ContDiffOn ℝ 2 f U) (B : F →L[ℝ] F →L[ℝ] ℝ)
    (hsymm : ∀ v w, B v w = B w v)
    (hgram : ∀ x ∈ U, ∀ i j, B (fderiv ℝ f x (directions i)) (fderiv ℝ f x (directions j)) = 0)
    (hspan : ∀ x ∈ U, Submodule.span ℝ (Set.range (derivativeColumn directions f x)) = ⊤) :
    ∀ v w, B v w = 0 := by
  let T (x : E) (i : ι) := fderiv ℝ f x (directions i)
  let H (x : E) (i j : ι) := fderiv ℝ (fderiv ℝ f) x (directions i) (directions j)
  have hd (x : E) (hx : x ∈ U) (i j k : ι) :
      B (T x j) (H x i k) + B (H x i j) (T x k) = 0 := by
    have hfx := hf.contDiffAt (hU.mem_nhds hx)
    apply eval_deriv_zero_of_eventually_zero
      (B.hasFDerivAt_of_bilinear (hasFDerivAt_directional hfx (directions j))
        (hasFDerivAt_directional hfx (directions k))) _ (directions i)
    filter_upwards [hU.mem_nhds hx] with y hy using hgram y hy j k
  have hmix (x : E) (hx : x ∈ U) (i j k : ι) : B (H x i j) (T x k) = 0 := by
    have hs (i j : ι) : H x i j = H x j i :=
      (hf.contDiffAt (hU.mem_nhds hx)).isSymmSndFDerivAt (by simp) (directions i) (directions j)
    have h₁ := hd x hx i j k
    have h₂ := hd x hx j i k
    have h₃ := hd x hx k i j
    rw [hsymm (T x j)] at h₁
    rw [hsymm (T x i), hs j i] at h₂
    rw [hsymm (T x i), hs k j, hs k i] at h₃
    linarith
  have hrad (x : E) (hx : x ∈ U) (i : ι) : B (T x i) = 0 := by
    apply ContinuousLinearMap.coe_injective
    apply LinearMap.ext_on_range (hspan x hx)
    rintro (j | ⟨j, k⟩)
    · exact hgram x hx i j
    · change B (T x i) (iteratedFDeriv ℝ 2 f x ![directions j, directions k]) = 0
      rw [iteratedFDeriv_two_apply, hsymm]
      exact hmix x hx j k i
  obtain ⟨x, hx⟩ := hne
  have heq : B.toLinearMap = 0 := by
    apply LinearMap.ext_on_range (hspan x hx)
    rintro (j | ⟨j, k⟩)
    · exact hrad x hx j
    · change B (iteratedFDeriv ℝ 2 f x ![directions j, directions k]) = 0
      rw [iteratedFDeriv_two_apply]
      apply eval_deriv_zero_of_eventually_zero
        (B.hasFDerivAt.comp x (hasFDerivAt_directional (hf.contDiffAt (hU.mem_nhds hx))
          (directions k))) _ (directions j)
      filter_upwards [hU.mem_nhds hx] with y hy using hrad y hy k
  intro v w
  exact congrArg (fun L : F →L[ℝ] ℝ => L w) (LinearMap.congr_fun heq v)

/-- A constant affine comparison inducing the same metric on a nonempty open set
has orthogonal linear part if the first and second derivative columns span there. -/
theorem exists_linearIsometryEquiv_of_affine_metric
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (directions : ι → E) {U : Set E} (hU : IsOpen U) (hne : U.Nonempty) {f g : E → V}
    (hf : ContDiffOn ℝ 2 f U) (C : V →L[ℝ] V) (b : V)
    (haff : EqOn g (fun y => C (f y) + b) U)
    (hmetric : ∀ x ∈ U, ∀ i j,
      inner ℝ (fderiv ℝ g x (directions i)) (fderiv ℝ g x (directions j)) =
      inner ℝ (fderiv ℝ f x (directions i)) (fderiv ℝ f x (directions j)))
    (hspan : ∀ x ∈ U, Submodule.span ℝ (Set.range (derivativeColumn directions f x)) = ⊤) :
    ∃ Q : V ≃ₗᵢ[ℝ] V, ∀ v, Q v = C v := by
  let B : V →L[ℝ] V →L[ℝ] ℝ := (innerSL ℝ).bilinearComp C C - innerSL ℝ
  have hB (v w : V) : B v w = inner ℝ (C v) (C w) - inner ℝ v w := rfl
  have hs (v w : V) : B v w = B w v := by
    rw [hB, hB, real_inner_comm (C v), real_inner_comm v]
  have hgram (x : E) (hx : x ∈ U) (i j : ι) :
      B (fderiv ℝ f x (directions i)) (fderiv ℝ f x (directions j)) = 0 := by
    have hg : g =ᶠ[𝓝 x] fun y => C (f y) + b := by
      filter_upwards [hU.mem_nhds hx] with y hy using haff hy
    have hd := fderiv_eq_of_eventuallyEq_affine C b
      ((hf.contDiffAt (hU.mem_nhds hx)).differentiableAt (by decide)) hg
    rw [hB, sub_eq_zero]
    simpa only [hd, ContinuousLinearMap.comp_apply] using hmetric x hx i j
  have hzero := bilinear_eq_zero_of_tangent_gram_zero directions hU hne hf B hs hgram hspan
  have hinner (v w : V) : inner ℝ (C v) (C w) = inner ℝ v w :=
    sub_eq_zero.mp ((hB v w).symm.trans (hzero v w))
  let Q : V →ₗᵢ[ℝ] V := ⟨C.toLinearMap, (LinearMap.norm_map_iff_inner_map_map C).2 hinner⟩
  exact ⟨Q.toLinearIsometryEquiv rfl, fun _ => rfl⟩

end GenericRigidity.LocalRigidity
