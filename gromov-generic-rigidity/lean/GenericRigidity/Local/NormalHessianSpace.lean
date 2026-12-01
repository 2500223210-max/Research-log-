module

public import GenericRigidity.Local.HessianRecovery
public import GenericRigidity.Local.ComponentVariation
public import Mathlib.LinearAlgebra.Span.Basic

/-! # The normal-Hessian range and actual scalar components

Subtracting the metric tangent lift from an ambient vector preserves its
pairings with the canonical normal residual. Thus the range of normal
pairings is exactly the span of the covariant Hessians of ambient components.
-/

public section

open Set Filter Module
open scoped Topology InnerProduct ContDiff

namespace GenericRigidity.LocalRigidity

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [CompleteSpace F]

/-- Remove the tangent part of an ambient vector using the induced Gram operator. -/
@[expose] noncomputable def canonicalNormalPart (f : E → F) (x : E) (v : F) : F :=
  v - metricTangentLift f (fun y => ((innerSL ℝ) v).comp (fderiv ℝ f y)) x

/-- Pairing the actual normal second-derivative residual with an ambient vector. -/
@[expose] noncomputable def normalHessianPairing (f : E → F) (x : E) :
    F →ₗ[ℝ] (E → E → ℝ) where
  toFun v a b := inner ℝ v (fderiv ℝ (fderiv ℝ f) x a b -
    fderiv ℝ f x (coordinateTangentCorrection f a b x))
  map_add' v w := by ext a b; simp [inner_add_left]
  map_smul' c v := by ext a b; simp [inner_smul_left]

/-- The scalar covariant Hessian using the canonical correction of `f`. -/
@[expose] noncomputable def scalarCovariantHessian (f : E → F) (u : E → ℝ)
    (x : E) : E → E → ℝ :=
  fun a b => fderiv ℝ (fderiv ℝ u) x a b -
    fderiv ℝ u x (coordinateTangentCorrection f a b x)

/-- The constructed normal part is orthogonal to every actual tangent vector. -/
theorem canonicalNormalPart_normal {f : E → F} {x : E}
    (hi : Function.Injective (fderiv ℝ f x)) (v : F) (a : E) :
    inner ℝ (canonicalNormalPart f x v) (fderiv ℝ f x a) = 0 := by
  unfold canonicalNormalPart
  rw [inner_sub_left, inner_metricTangentLift_fderiv hi]
  change inner ℝ v (fderiv ℝ f x a) - inner ℝ v (fderiv ℝ f x a) = 0
  exact sub_self _

/-- Removing the tangent part does not change a pairing with the normal Hessian. -/
theorem normalHessianPairing_canonicalNormalPart {f : E → F} {x : E}
    (hi : Function.Injective (fderiv ℝ f x)) (v : F) :
    normalHessianPairing f x (canonicalNormalPart f x v) = normalHessianPairing f x v := by
  let η := fun y => ((innerSL ℝ) v).comp (fderiv ℝ f y)
  obtain ⟨c, hc⟩ := metricTangentLift_mem_range f η x
  change fderiv ℝ f x c = metricTangentLift f η x at hc
  funext a b
  have horth := coordinateTangentCorrection_normal hi a b c
  rw [hc, real_inner_comm] at horth
  change inner ℝ (v - metricTangentLift f η x) _ = inner ℝ v _
  rw [inner_sub_left, horth, sub_zero]

/-- Membership in the ambient pairing range is already membership represented
by a normal ambient vector. No extra normality premise is needed. -/
theorem mem_range_normalHessianPairing_iff {f : E → F} {x : E}
    (hi : Function.Injective (fderiv ℝ f x)) (h : E → E → ℝ) :
    h ∈ LinearMap.range (normalHessianPairing f x) ↔
      ∃ ν : F, (∀ a, inner ℝ ν (fderiv ℝ f x a) = 0) ∧
        ∀ a b, h a b = inner ℝ ν (fderiv ℝ (fderiv ℝ f) x a b -
          fderiv ℝ f x (coordinateTangentCorrection f a b x)) := by
  constructor
  · rintro ⟨v, rfl⟩
    refine ⟨canonicalNormalPart f x v, canonicalNormalPart_normal hi v, ?_⟩
    intro a b
    exact (congrFun (congrFun (normalHessianPairing_canonicalNormalPart hi v) a) b).symm
  · rintro ⟨ν, _, hν⟩
    exact ⟨ν, funext fun a => funext fun b => (hν a b).symm⟩

/-- Every ambient basis supplies generators for the actual pairing range. -/
theorem normalHessianPairing_range_eq_span {ι : Type*} (B : Basis ι ℝ F)
    (f : E → F) (x : E) :
    LinearMap.range (normalHessianPairing f x) =
      Submodule.span ℝ (Set.range (fun i => normalHessianPairing f x (B i))) := by
  rw [LinearMap.range_eq_map, ← B.span_eq, Submodule.map_span, ← Set.range_comp]
  rfl

/-- The normal residual paired with an ambient vector is exactly the covariant
Hessian of the actual scalar component in that direction. -/
theorem normalHessianPairing_eq_covariantHessian {f : E → F} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (v : F) :
    normalHessianPairing f x v = scalarCovariantHessian f (ambientComponent f v) x := by
  let L : F →L[ℝ] ℝ := innerSLFlip ℝ v
  have hfirst := fderiv_ambientComponent (hf.differentiableAt (by norm_num)) v
  have hsecond (a b : E) :
      fderiv ℝ (fderiv ℝ (ambientComponent f v)) x a b =
        inner ℝ (fderiv ℝ (fderiv ℝ f) x a b) v := by
    have h := congrArg (fun T : E [×2]→L[ℝ] ℝ => T ![a, b])
      (L.iteratedFDeriv_comp_left hf (i := 2) (by norm_num))
    have he : L ∘ f = ambientComponent f v := rfl
    rw [he] at h
    have heval (z : F) : L z = inner ℝ z v := rfl
    simpa only [ContinuousLinearMap.compContinuousMultilinearMap_coe,
      Function.comp_apply, iteratedFDeriv_two_apply, heval,
      Matrix.cons_val_zero, Matrix.cons_val_one] using h
  funext a b
  change inner ℝ v (_ - _) = _ - _
  rw [hsecond, hfirst, inner_sub_right, real_inner_comm v, real_inner_comm v]

/-- The paper's component-span description of the normal-Hessian space, using
the actual scalar covariant Hessians and an arbitrary ambient basis. -/
theorem normalHessianPairing_range_eq_covariantHessian_span {ι : Type*}
    (B : Basis ι ℝ F) {f : E → F} {x : E} (hf : ContDiffAt ℝ 2 f x) :
    LinearMap.range (normalHessianPairing f x) = Submodule.span ℝ
      (Set.range (fun i => scalarCovariantHessian f (ambientComponent f (B i)) x)) := by
  rw [normalHessianPairing_range_eq_span B]
  simp_rw [normalHessianPairing_eq_covariantHessian hf]

/-- A scalar Hessian in the concrete component span yields one functional
matching both ordinary first and second derivatives. -/
theorem exists_first_second_match_of_covariantHessian_mem_span {ι : Type*}
    (B : Basis ι ℝ F) {f : E → F} {u : E → ℝ} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (hi : Function.Injective (fderiv ℝ f x))
    (hu : scalarCovariantHessian f u x ∈ Submodule.span ℝ
      (Set.range (fun i => scalarCovariantHessian f (ambientComponent f (B i)) x))) :
    ∃ L : F →L[ℝ] ℝ,
      (∀ a, fderiv ℝ u x a = L (fderiv ℝ f x a)) ∧
      ∀ a b, fderiv ℝ (fderiv ℝ u) x a b = L (fderiv ℝ (fderiv ℝ f) x a b) := by
  rw [← normalHessianPairing_range_eq_covariantHessian_span B hf] at hu
  exact exists_first_second_match_of_normal_hessian hi
    ((mem_range_normalHessianPairing_iff hi _).mp hu)

/-- The same membership gives the whole scalar affine two-jet, including its value. -/
theorem exists_affine_two_jet_of_covariantHessian_mem_span {ι : Type*}
    (B : Basis ι ℝ F) {f : E → F} {u : E → ℝ} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (hi : Function.Injective (fderiv ℝ f x))
    (hu : scalarCovariantHessian f u x ∈ Submodule.span ℝ
      (Set.range (fun i => scalarCovariantHessian f (ambientComponent f (B i)) x))) :
    ∃ L : F →L[ℝ] ℝ, ∃ c : ℝ, ∀ k : ℕ, k ≤ 2 → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k u x v = iteratedFDeriv ℝ k (fun y => L (f y) + c) x v := by
  rw [← normalHessianPairing_range_eq_covariantHessian_span B hf] at hu
  exact exists_affine_two_jet_of_normal_hessian hf hi
    ((mem_range_normalHessianPairing_iff hi _).mp hu)

end GenericRigidity.LocalRigidity
