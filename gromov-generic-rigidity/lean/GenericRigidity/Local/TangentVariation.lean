module

public import GenericRigidity.Local.MetricSecondOrder
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.Calculus

/-! # Tangent variation of the induced metric

The metric dual of a smooth one-form is obtained by inverting the Gram operator
of the differential in fixed Euclidean source coordinates.
-/

public section

open Set Filter
open scoped ContDiff Topology InnerProduct

namespace GenericRigidity.LocalRigidity

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]

/-- The Gram operator of a map between real Hilbert spaces. -/
@[expose] noncomputable def gramOperator (D : E →L[ℝ] F) : E →L[ℝ] E := D†.comp D

/-- The Gram operator of an injection on a finite-dimensional source is invertible. -/
theorem gramOperator_isInvertible [FiniteDimensional ℝ E] (D : E →L[ℝ] F)
    (hi : Function.Injective D) : (gramOperator D).IsInvertible := by
  have h : Function.Injective (gramOperator D).toLinearMap :=
    D.adjoint_comp_self_injective_iff.mpr hi
  exact ⟨(LinearEquiv.ofBijective (gramOperator D).toLinearMap
    ⟨h, LinearMap.injective_iff_surjective.mp h⟩).toContinuousLinearEquiv, rfl⟩

/-- A smooth family of injective maps has a smooth inverse Gram operator. -/
theorem contDiffOn_inverse_gramOperator [FiniteDimensional ℝ E] {X : Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X] {U : Set X} {D : X → E →L[ℝ] F}
    {n : WithTop ℕ∞} (hD : ContDiffOn ℝ n D U) (hi : ∀ x ∈ U, Function.Injective (D x)) :
    ContDiffOn ℝ n (fun x => (gramOperator (D x)).inverse) U := by
  let Ad : (E →L[ℝ] F) →L[ℝ] F →L[ℝ] E :=
    (ContinuousLinearMap.adjoint : (E →L[ℝ] F) ≃ₗᵢ[ℝ] (F →L[ℝ] E)).toContinuousLinearEquiv
      |>.toContinuousLinearMap
  have hG : ContDiffOn ℝ n (fun x => gramOperator (D x)) U :=
    (hD.continuousLinearMap_comp Ad).clm_comp hD
  intro x hx
  have h : ContDiffAt ℝ n (fun A : E →L[ℝ] E => A.inverse) (gramOperator (D x)) :=
    (gramOperator_isInvertible (D x) (hi x hx)).contDiffAt_map_inverse
  exact h.comp_contDiffWithinAt x (hG x hx)

/-- Tangent vector field along f corresponding to the covector η in the induced metric. -/
@[expose] noncomputable def metricTangentLift (f : E → F) (η : E → E →L[ℝ] ℝ) (x : E) : F :=
  let D := fderiv ℝ f x
  D ((gramOperator D).inverse ((InnerProductSpace.toDual ℝ E).symm (η x)))

theorem metricTangentLift_mem_range (f : E → F) (η : E → E →L[ℝ] ℝ) (x : E) :
    metricTangentLift f η x ∈ LinearMap.range (fderiv ℝ f x).toLinearMap := ⟨_, rfl⟩

/-- The tangent lift realizes the given one-form on every tangent direction. -/
theorem inner_metricTangentLift_fderiv [FiniteDimensional ℝ E] {f : E → F} {x : E}
    (hi : Function.Injective (fderiv ℝ f x)) (η : E → E →L[ℝ] ℝ) (c : E) :
    inner ℝ (metricTangentLift f η x) (fderiv ℝ f x c) = η x c := by
  let D := fderiv ℝ f x
  let y := (InnerProductSpace.toDual ℝ E).symm (η x)
  change inner ℝ (D ((gramOperator D).inverse y)) (D c) = _
  rw [← D.adjoint_inner_left c]
  change inner ℝ (gramOperator D ((gramOperator D).inverse y)) c = _
  rw [(gramOperator_isInvertible D hi).self_apply_inverse]
  exact InnerProductSpace.toDual_symm_apply

/-- Smoothness of the explicitly constructed lift throughout the immersion region. -/
theorem contDiffOn_metricTangentLift [FiniteDimensional ℝ E] {f : E → F}
    {η : E → E →L[ℝ] ℝ} {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hη : ContDiffOn ℝ ∞ η U) (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x)) :
    ContDiffOn ℝ ∞ (metricTangentLift f η) U := by
  have hD : ContDiffOn ℝ ∞ (fderiv ℝ f) U := hf.fderiv_of_isOpen hU (by simp)
  let R : (E →L[ℝ] ℝ) →L[ℝ] E :=
    ((InnerProductSpace.toDual ℝ E).symm : (E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] E).toContinuousLinearEquiv
      |>.toContinuousLinearMap
  have hI := contDiffOn_inverse_gramOperator hD hi
  exact hD.clm_apply (hI.clm_apply (hη.continuousLinearMap_comp R))

omit [CompleteSpace E] [CompleteSpace F] in
/-- The first variation is obtained from the actual pullback of the affine family f+tW. -/
theorem hasDerivAt_coordinateGram_variation {f W : E → F} {x : E}
    (hf : DifferentiableAt ℝ f x) (hW : DifferentiableAt ℝ W x) (a b : E) :
    HasDerivAt (fun t : ℝ => coordinateGram (fun y => f y + t • W y) a b x)
      (inner ℝ (fderiv ℝ f x a) (fderiv ℝ W x b) +
       inner ℝ (fderiv ℝ W x a) (fderiv ℝ f x b)) 0 := by
  have h (v : E) : HasDerivAt (fun t : ℝ => fderiv ℝ f x v + t • fderiv ℝ W x v)
      (fderiv ℝ W x v) 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (fderiv ℝ W x v)).const_add (fderiv ℝ f x v)
  have hd (t : ℝ) : fderiv ℝ (fun y => f y + t • W y) x = fderiv ℝ f x + t • fderiv ℝ W x :=
    (hf.hasFDerivAt.add (hW.hasFDerivAt.const_smul t)).fderiv
  simpa only [coordinateGram, hd, add_apply, smul_apply,
    zero_smul, add_zero] using (h a).inner ℝ (h b)

/-- Differentiating the identity between the lift pairing and the one-form gives
the ordinary Leibniz rule with its Hessian correction. -/
theorem fderiv_oneForm_eq_lift_pairings [FiniteDimensional ℝ E] {f : E → F}
    {η : E → E →L[ℝ] ℝ} {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hη : ContDiffOn ℝ ∞ η U) (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x))
    {x : E} (hx : x ∈ U) (a b : E) :
    fderiv ℝ η x a b = inner ℝ (metricTangentLift f η x) (fderiv ℝ (fderiv ℝ f) x a b) +
      inner ℝ (fderiv ℝ (metricTangentLift f η) x a) (fderiv ℝ f x b) := by
  have hW := ((contDiffOn_metricTangentLift hU hf hη hi).contDiffAt (hU.mem_nhds hx)).differentiableAt
    (by simp)
  have hD := ((hf.fderiv_of_isOpen hU (m := ∞) (by simp)).contDiffAt (hU.mem_nhds hx)).differentiableAt
    (by simp)
  have hη' := (hη.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
  have hV : HasFDerivAt (fun y => fderiv ℝ f y b) ((fderiv ℝ (fderiv ℝ f) x).flip b) x := by
    simpa using hD.hasFDerivAt.clm_apply (hasFDerivAt_const (𝕜 := ℝ) b x)
  have he : (fun y => η y b) =ᶠ[𝓝 x]
      fun y => inner ℝ (metricTangentLift f η y) (fderiv ℝ f y b) := by
    filter_upwards [hU.mem_nhds hx] with y hy using (inner_metricTangentLift_fderiv (hi y hy) η b).symm
  have hl : HasFDerivAt (fun y => η y b) ((fderiv ℝ η x).flip b) x := by
    simpa using hη'.hasFDerivAt.clm_apply (hasFDerivAt_const (𝕜 := ℝ) b x)
  exact congrArg (fun L : E →L[ℝ] ℝ => L a)
    ((hl.congr_of_eventuallyEq he.symm).unique (hW.hasFDerivAt.inner ℝ hV))

/-- The tangent variation of a metric coefficient is the sum of the two derivatives
of the one-form, corrected by twice its value on the tangential Hessian coefficient. -/
theorem hasDerivAt_coordinateGram_metricTangentLift [FiniteDimensional ℝ E] {f : E → F}
    {η : E → E →L[ℝ] ℝ} {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hη : ContDiffOn ℝ ∞ η U) (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x))
    {x : E} (hx : x ∈ U) (a b z : E)
    (hz : ∀ c, inner ℝ (fderiv ℝ (fderiv ℝ f) x a b - fderiv ℝ f x z) (fderiv ℝ f x c) = 0) :
    HasDerivAt (fun t : ℝ => coordinateGram (fun y => f y + t • metricTangentLift f η y) a b x)
      (fderiv ℝ η x a b + fderiv ℝ η x b a - 2 * η x z) 0 := by
  let W := metricTangentLift f η
  have hfx := hf.contDiffAt (hU.mem_nhds hx)
  have h := hasDerivAt_coordinateGram_variation (hfx.differentiableAt (by simp))
    (((contDiffOn_metricTangentLift hU hf hη hi).contDiffAt (hU.mem_nhds hx)).differentiableAt
      (by simp)) a b
  have h₁ := fderiv_oneForm_eq_lift_pairings hU hf hη hi hx a b
  have h₂ := fderiv_oneForm_eq_lift_pairings hU hf hη hi hx b a
  have hpair : inner ℝ (W x) (fderiv ℝ (fderiv ℝ f) x a b) = η x z := by
    obtain ⟨v, hv⟩ := metricTangentLift_mem_range f η x
    have horth := hz v
    change fderiv ℝ f x v = W x at hv
    rw [hv, inner_sub_left, sub_eq_zero] at horth
    calc
      _ = inner ℝ (fderiv ℝ (fderiv ℝ f) x a b) (W x) := real_inner_comm _ _
      _ = inner ℝ (fderiv ℝ f x z) (W x) := horth
      _ = inner ℝ (W x) (fderiv ℝ f x z) := real_inner_comm _ _
      _ = η x z := inner_metricTangentLift_fderiv (hi x hx) η z
  rw [hfx.isSymmSndFDerivAt (by simp) b a] at h₂
  change inner ℝ (metricTangentLift f η x) (fderiv ℝ (fderiv ℝ f) x a b) = η x z at hpair
  rw [hpair] at h₁ h₂
  convert h using 1
  rw [← real_inner_comm (fderiv ℝ f x a) (fderiv ℝ (metricTangentLift f η) x b)]
  linarith

/-- The coordinate tangential Hessian coefficient is obtained by the same inverse
Gram operator. Its definition varies with the point. -/
@[expose] noncomputable def coordinateTangentCorrection (f : E → F) (a b x : E) : E :=
  let D := fderiv ℝ f x
  (gramOperator D).inverse ((D†) (fderiv ℝ (fderiv ℝ f) x a b))

/-- The residual after subtracting the canonical correction is normal. -/
theorem coordinateTangentCorrection_normal [FiniteDimensional ℝ E] {f : E → F} {x : E}
    (hi : Function.Injective (fderiv ℝ f x)) (a b c : E) :
    inner ℝ (fderiv ℝ (fderiv ℝ f) x a b - fderiv ℝ f x (coordinateTangentCorrection f a b x))
      (fderiv ℝ f x c) = 0 := by
  let D := fderiv ℝ f x
  let H := fderiv ℝ (fderiv ℝ f) x a b
  change inner ℝ (H - D ((gramOperator D).inverse ((D†) H))) (D c) = 0
  rw [inner_sub_left, sub_eq_zero, ← D.adjoint_inner_left c H,
    ← D.adjoint_inner_left c (D _)]
  change inner ℝ ((D†) H) c = inner ℝ (gramOperator D ((gramOperator D).inverse ((D†) H))) c
  rw [(gramOperator_isInvertible D hi).self_apply_inverse]

/-- The Christoffel correction in each pair of fixed coordinate directions is
smooth throughout the immersion region. -/
theorem contDiffOn_coordinateTangentCorrection [FiniteDimensional ℝ E] {f : E → F}
    {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x)) (a b : E) :
    ContDiffOn ℝ ∞ (coordinateTangentCorrection f a b) U := by
  have hD : ContDiffOn ℝ ∞ (fderiv ℝ f) U := hf.fderiv_of_isOpen hU (by simp)
  have hH : ContDiffOn ℝ ∞ (fderiv ℝ (fderiv ℝ f)) U := hD.fderiv_of_isOpen hU (by simp)
  let Ad : (E →L[ℝ] F) →L[ℝ] F →L[ℝ] E :=
    (ContinuousLinearMap.adjoint : (E →L[ℝ] F) ≃ₗᵢ[ℝ] (F →L[ℝ] E)).toContinuousLinearEquiv
      |>.toContinuousLinearMap
  exact (contDiffOn_inverse_gramOperator hD hi).clm_apply
    ((hD.continuousLinearMap_comp Ad).clm_apply ((hH.clm_apply contDiffOn_const).clm_apply
      contDiffOn_const))

/-- The derivative of the tangent metric variation as an expression entirely
in the original immersion and the supplied one-form. -/
theorem hasDerivAt_coordinateGram_tangentVariation [FiniteDimensional ℝ E] {f : E → F}
    {η : E → E →L[ℝ] ℝ} {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hη : ContDiffOn ℝ ∞ η U) (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x))
    {x : E} (hx : x ∈ U) (a b : E) :
    HasDerivAt (fun t : ℝ => coordinateGram (fun y => f y + t • metricTangentLift f η y) a b x)
      (fderiv ℝ η x a b + fderiv ℝ η x b a - 2 * η x (coordinateTangentCorrection f a b x)) 0 :=
  hasDerivAt_coordinateGram_metricTangentLift hU hf hη hi hx a b _
    (coordinateTangentCorrection_normal (hi x hx) a b)

end GenericRigidity.LocalRigidity
