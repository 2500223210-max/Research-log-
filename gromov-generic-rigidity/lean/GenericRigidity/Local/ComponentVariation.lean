module

public import GenericRigidity.Local.TangentVariation

/-! # Cancellation of two actual metric variations

Varying a map by a fixed ambient vector times a scalar function and varying
another map tangentially isolate the covariant Hessian of the scalar component.
-/

public section

open Set
open scoped ContDiff Topology

namespace GenericRigidity.LocalRigidity

variable {E F G : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G]

/-- The scalar component of a map in a fixed ambient direction. -/
@[expose] noncomputable def ambientComponent (g : E → G) (v : G) (x : E) : ℝ := inner ℝ (g x) v

theorem contDiffOn_ambientComponent {g : E → G} {U : Set E} {k : WithTop ℕ∞}
    (hg : ContDiffOn ℝ k g U) (v : G) : ContDiffOn ℝ k (ambientComponent g v) U := by
  let L : G →L[ℝ] ℝ := innerSLFlip ℝ v
  exact hg.continuousLinearMap_comp L

/-- The derivative of a component is the corresponding component of the differential. -/
theorem fderiv_ambientComponent {g : E → G} {x : E} (hg : DifferentiableAt ℝ g x) (v : G)
    (a : E) : fderiv ℝ (ambientComponent g v) x a = inner ℝ (fderiv ℝ g x a) v := by
  let L : G →L[ℝ] ℝ := innerSLFlip ℝ v
  exact congrArg (fun M : E →L[ℝ] ℝ => M a) (L.fderiv_comp_left hg)

/-- Actual first variation in a fixed ambient direction. -/
theorem hasDerivAt_coordinateGram_componentVariation {g : E → G} {φ : E → ℝ} {x : E}
    (hg : DifferentiableAt ℝ g x) (hφ : DifferentiableAt ℝ φ x) (v : G) (a b : E) :
    HasDerivAt (fun t : ℝ => coordinateGram (fun y => g y + t • (φ y • v)) a b x)
      (fderiv ℝ φ x b * fderiv ℝ (ambientComponent g v) x a +
        fderiv ℝ φ x a * fderiv ℝ (ambientComponent g v) x b) 0 := by
  apply (hasDerivAt_coordinateGram_variation hg (hφ.smul_const v) a b).congr_deriv
  rw [fderiv_smul_const hφ, fderiv_ambientComponent hg, fderiv_ambientComponent hg]
  simp only [ContinuousLinearMap.smulRight_apply, real_inner_smul_right, real_inner_smul_left]
  rw [real_inner_comm (fderiv ℝ g x b) v]

/-- The test one-form used to subtract the two metric variations. -/
@[expose] noncomputable def testOneForm (φ u : E → ℝ) (x : E) : E →L[ℝ] ℝ :=
  φ x • fderiv ℝ u x

theorem contDiffOn_testOneForm {U : Set E} {φ u : E → ℝ} (hU : IsOpen U)
    (hφ : ContDiffOn ℝ ∞ φ U) (hu : ContDiffOn ℝ ∞ u U) :
    ContDiffOn ℝ ∞ (testOneForm φ u) U :=
  hφ.smul (hu.fderiv_of_isOpen hU (by simp))

theorem fderiv_testOneForm {φ u : E → ℝ} {x : E} (hφ : DifferentiableAt ℝ φ x)
    (hu : DifferentiableAt ℝ (fderiv ℝ u) x) (a b : E) :
    fderiv ℝ (testOneForm φ u) x a b =
      φ x * fderiv ℝ (fderiv ℝ u) x a b + fderiv ℝ φ x a * fderiv ℝ u x b := by
  change fderiv ℝ (fun y => φ y • fderiv ℝ u y) x a b = _
  rw [fderiv_fun_smul hφ hu]
  rfl

variable [CompleteSpace E] [FiniteDimensional ℝ E] [CompleteSpace F]

/-- The difference of the two scalar metric coefficients along the actual tangent
and component perturbations. -/
@[expose] noncomputable def coordinateGramVariationsSub (f : E → F) (g : E → G) (φ : E → ℝ)
    (v : G) (a b x : E) (t : ℝ) : ℝ :=
  coordinateGram (fun y => f y + t • metricTangentLift f (testOneForm φ (ambientComponent g v)) y)
    a b x - coordinateGram (fun y => g y + t • (φ y • v)) a b x

/-- Cancelling the derivative terms in the test function leaves the covariant
Hessian of the component with respect to the original map's metric. -/
theorem hasDerivAt_coordinateGram_variations_sub {f : E → F} {g : E → G} {φ : E → ℝ}
    {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hφ : ContDiffOn ℝ ∞ φ U) (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x))
    {x : E} (hx : x ∈ U) (v : G) (a b : E) :
    HasDerivAt (coordinateGramVariationsSub f g φ v a b x)
      (2 * φ x * (fderiv ℝ (fderiv ℝ (ambientComponent g v)) x a b -
        fderiv ℝ (ambientComponent g v) x (coordinateTangentCorrection f a b x))) 0 := by
  let u := ambientComponent g v
  have hu := contDiffOn_ambientComponent hg v
  have hux := hu.contDiffAt (hU.mem_nhds hx)
  have hφx := (hφ.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
  have hη := contDiffOn_testOneForm hU hφ hu
  have h₁ := hasDerivAt_coordinateGram_tangentVariation hU hf hη hi hx a b
  have h₂ := hasDerivAt_coordinateGram_componentVariation
    ((hg.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)) hφx v a b
  apply (h₁.sub h₂).congr_deriv
  have hdu := (hu.fderiv_of_isOpen hU (m := ∞) (by simp)).contDiffAt (hU.mem_nhds hx)
  rw [fderiv_testOneForm hφx (hdu.differentiableAt (by simp)),
    fderiv_testOneForm hφx (hdu.differentiableAt (by simp)), hux.isSymmSndFDerivAt (by simp) b a]
  simp only [testOneForm, smul_apply, smul_eq_mul]
  ring

/-- Equal actual metrics give the common base point, and the difference of
the derivatives at that point is twice the tested covariant Hessian. -/
theorem coordinateGram_variations_sub_zero_and_hasDerivAt {f : E → F} {g : E → G} {φ : E → ℝ}
    {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hφ : ContDiffOn ℝ ∞ φ U) (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : E} (hx : x ∈ U) (v : G) (a b : E) :
    coordinateGramVariationsSub f g φ v a b x 0 = 0 ∧
    HasDerivAt (coordinateGramVariationsSub f g φ v a b x)
      (2 * φ x * (fderiv ℝ (fderiv ℝ (ambientComponent g v)) x a b -
        fderiv ℝ (ambientComponent g v) x (coordinateTangentCorrection f a b x))) 0 := by
  refine ⟨?_, hasDerivAt_coordinateGram_variations_sub hU hf hg hφ hi hx v a b⟩
  simpa only [coordinateGramVariationsSub, zero_smul, add_zero, sub_eq_zero] using hm a b hx

end GenericRigidity.LocalRigidity
