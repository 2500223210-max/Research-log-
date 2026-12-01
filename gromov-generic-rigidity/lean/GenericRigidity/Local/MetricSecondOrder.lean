module

public import Mathlib.Analysis.Calculus.FDeriv.Symmetric
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

/-! # Second-order quantities determined by the pullback metric

On a coordinate domain, differentiating the ordinary metric coefficients
recovers the inner product of each Hessian value with each tangent vector.
-/

public section

open Filter Set
open scoped Topology

namespace GenericRigidity.LocalRigidity

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G]

/-- The ordinary coefficient of the pullback metric evaluated on two fixed
source directions, viewed as a scalar function on the coordinate domain. -/
@[expose] noncomputable def coordinateGram (f : E → F) (a b : E) (x : E) : ℝ :=
  inner ℝ (fderiv ℝ f x a) (fderiv ℝ f x b)

/-- Product rule for a coordinate metric coefficient. -/
theorem fderiv_coordinateGram_apply {f : E → F} {x : E} (hf : ContDiffAt ℝ 2 f x)
    (a b c : E) :
    fderiv ℝ (coordinateGram f b c) x a =
      inner ℝ (fderiv ℝ f x b) (fderiv ℝ (fderiv ℝ f) x a c) +
      inner ℝ (fderiv ℝ (fderiv ℝ f) x a b) (fderiv ℝ f x c) := by
  have hd := (hf.fderiv_right (by decide : 1 + 1 ≤ (2 : WithTop ℕ∞))).differentiableAt
    one_ne_zero
  have hT (v : E) :
      HasFDerivAt (fun y => fderiv ℝ f y v) ((fderiv ℝ (fderiv ℝ f) x).flip v) x := by
    simpa using hd.hasFDerivAt.clm_apply (hasFDerivAt_const (𝕜 := ℝ) v x)
  let B : F →L[ℝ] F →L[ℝ] ℝ := innerSL ℝ
  exact congrArg (fun L : E →L[ℝ] ℝ => L a)
    (B.hasFDerivAt_of_bilinear (hT b) (hT c)).fderiv

/-- The Koszul identity in fixed source directions. No nondegeneracy of the
pullback metric is required. -/
theorem twice_inner_second_first_eq_metric_derivatives {f : E → F} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (a b c : E) :
    2 * inner ℝ (fderiv ℝ (fderiv ℝ f) x a b) (fderiv ℝ f x c) =
      fderiv ℝ (coordinateGram f b c) x a + fderiv ℝ (coordinateGram f a c) x b -
        fderiv ℝ (coordinateGram f a b) x c := by
  have hs := hf.isSymmSndFDerivAt (by simp)
  rw [fderiv_coordinateGram_apply hf, fderiv_coordinateGram_apply hf, fderiv_coordinateGram_apply hf,
    hs b a, hs c b, hs c a, real_inner_comm (fderiv ℝ f x b) (fderiv ℝ (fderiv ℝ f) x a c)]
  ring

/-- Two maps with the same metric on an open set have equal Hessian–tangent
inner products there, even when their target inner-product spaces differ. -/
theorem inner_second_first_eq_of_metric_eqOn {f : E → F} {g : E → G} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 2 f U) (hg : ContDiffOn ℝ 2 g U)
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : E} (hx : x ∈ U) (a b c : E) :
    inner ℝ (fderiv ℝ (fderiv ℝ f) x a b) (fderiv ℝ f x c) =
      inner ℝ (fderiv ℝ (fderiv ℝ g) x a b) (fderiv ℝ g x c) := by
  have he (v w : E) :
      fderiv ℝ (coordinateGram f v w) x = fderiv ℝ (coordinateGram g v w) x := by
    apply Filter.EventuallyEq.fderiv_eq
    filter_upwards [hU.mem_nhds hx] with y hy using hm v w hy
  have h₁ := twice_inner_second_first_eq_metric_derivatives (hf.contDiffAt (hU.mem_nhds hx)) a b c
  have h₂ := twice_inner_second_first_eq_metric_derivatives (hg.contDiffAt (hU.mem_nhds hx)) a b c
  rw [he, he, he] at h₁
  linarith

/-- The same correction by a source tangent vector transfers Hessian normality
between isometric maps on a coordinate neighborhood. -/
theorem inner_normal_residual_eq_of_metric_eqOn {f : E → F} {g : E → G} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 2 f U) (hg : ContDiffOn ℝ 2 g U)
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : E} (hx : x ∈ U) (a b z c : E) :
    inner ℝ (fderiv ℝ (fderiv ℝ f) x a b - fderiv ℝ f x z) (fderiv ℝ f x c) =
      inner ℝ (fderiv ℝ (fderiv ℝ g) x a b - fderiv ℝ g x z) (fderiv ℝ g x c) := by
  rw [inner_sub_left, inner_sub_left, inner_second_first_eq_of_metric_eqOn hU hf hg hm hx]
  exact congrArg (_ - ·) (hm z c hx)

/-- At an immersion point, two maps with the same metric admit the same symmetric
bilinear tangential correction. Subtracting its differential image from either
ambient second derivative leaves a vector orthogonal to that map's tangent image. -/
theorem exists_common_symmetric_tangent_correction [FiniteDimensional ℝ E]
    {f : E → F} {g : E → G} {U : Set E} (hU : IsOpen U)
    (hf : ContDiffOn ℝ 2 f U) (hg : ContDiffOn ℝ 2 g U)
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : E} (hx : x ∈ U) (hi : Function.Injective (fderiv ℝ f x)) :
    ∃ Γ : E →L[ℝ] E →L[ℝ] E, (∀ a b, Γ a b = Γ b a) ∧
      ∀ a b c, inner ℝ (fderiv ℝ (fderiv ℝ f) x a b - fderiv ℝ f x (Γ a b))
        (fderiv ℝ f x c) = 0 ∧
      inner ℝ (fderiv ℝ (fderiv ℝ g) x a b - fderiv ℝ g x (Γ a b))
        (fderiv ℝ g x c) = 0 := by
  let D := (fderiv ℝ f x).toLinearMap
  let T := LinearMap.range D
  let e : E ≃L[ℝ] T := (LinearEquiv.ofInjective D hi).toContinuousLinearEquiv
  let L := e.symm.toContinuousLinearMap.comp T.orthogonalProjectionOnto
  let Γ := ((ContinuousLinearMap.compL ℝ E F E) L).comp (fderiv ℝ (fderiv ℝ f) x)
  have hΓ (a b : E) : Γ a b = L (fderiv ℝ (fderiv ℝ f) x a b) := rfl
  refine ⟨Γ, ?_, ?_⟩
  · intro a b
    exact congrArg L ((hf.contDiffAt (hU.mem_nhds hx)).isSymmSndFDerivAt (by simp) a b)
  · intro a b c
    have hproj (v : F) : fderiv ℝ f x (L v) = T.starProjection v :=
      congrArg Subtype.val (e.apply_symm_apply (T.orthogonalProjectionOnto v))
    have hnormal : inner ℝ (fderiv ℝ (fderiv ℝ f) x a b - fderiv ℝ f x (Γ a b))
        (fderiv ℝ f x c) = 0 := by
      rw [hΓ, hproj]
      exact T.starProjection_inner_eq_zero _ _ ⟨c, rfl⟩
    exact ⟨hnormal, (inner_normal_residual_eq_of_metric_eqOn hU hf hg hm hx a b (Γ a b) c).symm.trans
      hnormal⟩

end GenericRigidity.LocalRigidity
