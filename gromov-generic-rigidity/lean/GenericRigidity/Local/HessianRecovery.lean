module

public import GenericRigidity.Local.TangentVariation
public import GenericRigidity.Globalization.MotionDerivatives

/-! # Ordinary derivative matching from a normal Hessian

The covariant Hessian input is represented by a normal ambient vector. Adding
the actual metric tangent lift of the scalar differential supplies one ambient
linear functional matching both orders of ordinary derivatives.
-/

public section

open Set Filter
open scoped Topology InnerProduct ContDiff

namespace GenericRigidity.LocalRigidity

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  {f : E → F} {u : E → ℝ} {x : E}

/-- Add a normal Hessian representative to the tangent lift of `du` to obtain
one functional matching every first and second ordinary derivative. -/
theorem exists_first_second_match_of_normal_hessian
    (hi : Function.Injective (fderiv ℝ f x))
    (hn : ∃ ν : F, (∀ c, inner ℝ ν (fderiv ℝ f x c) = 0) ∧
      ∀ a b, fderiv ℝ (fderiv ℝ u) x a b -
          fderiv ℝ u x (coordinateTangentCorrection f a b x) =
        inner ℝ ν (fderiv ℝ (fderiv ℝ f) x a b -
          fderiv ℝ f x (coordinateTangentCorrection f a b x))) :
    ∃ L : F →L[ℝ] ℝ,
      (∀ a, fderiv ℝ u x a = L (fderiv ℝ f x a)) ∧
      ∀ a b, fderiv ℝ (fderiv ℝ u) x a b = L (fderiv ℝ (fderiv ℝ f) x a b) := by
  obtain ⟨ν, hν, hH⟩ := hn
  let T := metricTangentLift f (fderiv ℝ u) x
  have hT (a : E) : inner ℝ T (fderiv ℝ f x a) = fderiv ℝ u x a :=
    inner_metricTangentLift_fderiv hi (fderiv ℝ u) a
  have hTH (a b : E) : inner ℝ T (fderiv ℝ (fderiv ℝ f) x a b) =
      fderiv ℝ u x (coordinateTangentCorrection f a b x) := by
    obtain ⟨c, hc⟩ := metricTangentLift_mem_range f (fderiv ℝ u) x
    change fderiv ℝ f x c = T at hc
    have horth := coordinateTangentCorrection_normal hi a b c
    rw [hc, inner_sub_left, sub_eq_zero] at horth
    calc
      _ = inner ℝ (fderiv ℝ (fderiv ℝ f) x a b) T := real_inner_comm _ _
      _ = inner ℝ (fderiv ℝ f x (coordinateTangentCorrection f a b x)) T := horth
      _ = inner ℝ T (fderiv ℝ f x (coordinateTangentCorrection f a b x)) := real_inner_comm _ _
      _ = fderiv ℝ u x (coordinateTangentCorrection f a b x) := hT _
  refine ⟨(innerSL ℝ) (T + ν), ?_, ?_⟩
  · intro a
    change fderiv ℝ u x a = inner ℝ (T + ν) (fderiv ℝ f x a)
    rw [inner_add_left, hT, hν, add_zero]
  · intro a b
    change fderiv ℝ (fderiv ℝ u) x a b = inner ℝ (T + ν) (fderiv ℝ (fderiv ℝ f) x a b)
    have h := hH a b
    rw [inner_sub_right, hν, sub_zero] at h
    rw [inner_add_left, hTH]
    linarith

/-- Adding a constant matches the value as well: normal-Hessian membership
gives the actual ordinary two-jet of one scalar affine function of `f`. -/
theorem exists_affine_two_jet_of_normal_hessian
    (hf : ContDiffAt ℝ 2 f x) (hi : Function.Injective (fderiv ℝ f x))
    (hn : ∃ ν : F, (∀ c, inner ℝ ν (fderiv ℝ f x c) = 0) ∧
      ∀ a b, fderiv ℝ (fderiv ℝ u) x a b -
          fderiv ℝ u x (coordinateTangentCorrection f a b x) =
        inner ℝ ν (fderiv ℝ (fderiv ℝ f) x a b -
          fderiv ℝ f x (coordinateTangentCorrection f a b x))) :
    ∃ L : F →L[ℝ] ℝ, ∃ c : ℝ, ∀ k : ℕ, k ≤ 2 → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k u x v = iteratedFDeriv ℝ k (fun y => L (f y) + c) x v := by
  obtain ⟨L, hfirst, hsecond⟩ := exists_first_second_match_of_normal_hessian hi hn
  let c := u x - L (f x)
  have htransport (k : ℕ) (hk : k ≤ 2) (hk0 : k ≠ 0) :
      iteratedFDeriv ℝ k (fun y => L (f y) + c) x =
        L.compContinuousMultilinearMap (iteratedFDeriv ℝ k f x) :=
    Globalization.iteratedFDeriv_eq_of_eventuallyEq_affine L c hk0
      (hf.of_le (by exact_mod_cast hk)) Filter.EventuallyEq.rfl
  refine ⟨L, c, ?_⟩
  intro k hk v
  interval_cases k
  · simp [c]
  · rw [htransport 1 (by decide) (by decide)]
    change iteratedFDeriv ℝ 1 u x v = L (iteratedFDeriv ℝ 1 f x v)
    simpa only [iteratedFDeriv_one_apply] using hfirst (v 0)
  · rw [htransport 2 (by decide) (by decide)]
    change iteratedFDeriv ℝ 2 u x v = L (iteratedFDeriv ℝ 2 f x v)
    simpa only [iteratedFDeriv_two_apply] using hsecond (v 0) (v 1)

end GenericRigidity.LocalRigidity
