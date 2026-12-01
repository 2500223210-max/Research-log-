module

public import GenericRigidity.Local.ComponentVariation

/-! # Spatial derivatives of the tangent and component variations

A pullback metric varies quadratically under an affine variation of the map.
The exact identity can be differentiated in the source before taking the
parameter derivative, in every order including zero.
-/

public section

open Filter Set
open scoped ContDiff Topology

namespace GenericRigidity.LocalRigidity

variable {E F G : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G]

/-- Quadratic expansion of one actual coordinate metric coefficient. -/
theorem coordinateGram_affine_variation_eq_quadratic {f W : E → F} {x : E}
    (hf : DifferentiableAt ℝ f x) (hW : DifferentiableAt ℝ W x) (a b : E) (t : ℝ) :
    coordinateGram (fun y => f y + t • W y) a b x =
      coordinateGram f a b x + t *
        (inner ℝ (fderiv ℝ f x a) (fderiv ℝ W x b) + inner ℝ (fderiv ℝ W x a) (fderiv ℝ f x b)) +
      t ^ 2 * coordinateGram W a b x := by
  have h : fderiv ℝ (fun y => f y + t • W y) x = fderiv ℝ f x + t • fderiv ℝ W x :=
    (hf.hasFDerivAt.add (hW.hasFDerivAt.const_smul t)).fderiv
  simp only [coordinateGram, h, add_apply, smul_apply, inner_add_left, inner_add_right,
    real_inner_smul_left, real_inner_smul_right]
  ring

/-- Smoothness in the point of a metric coefficient in fixed directions. -/
theorem contDiffOn_coordinateGram {f : E → F} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (a b : E) : ContDiffOn ℝ ∞ (coordinateGram f a b) U := by
  have hD : ContDiffOn ℝ ∞ (fderiv ℝ f) U := hf.fderiv_of_isOpen hU (by simp)
  exact (hD.clm_apply contDiffOn_const).inner ℝ (hD.clm_apply contDiffOn_const)

variable [CompleteSpace E] [CompleteSpace F]

/-- The linear coefficient of the two metric variations: twice the tested
covariant Hessian of an actual component. -/
@[expose] noncomputable def testedCovariantHessian (f : E → F) (g : E → G) (φ : E → ℝ)
    (v : G) (a b x : E) : ℝ :=
  let u := ambientComponent g v
  2 * φ x * (fderiv ℝ (fderiv ℝ u) x a b - fderiv ℝ u x (coordinateTangentCorrection f a b x))

/-- The quadratic coefficient is the difference of the metrics of the two
variation fields themselves. -/
@[expose] noncomputable def variationQuadraticCoefficient (f : E → F) (g : E → G) (φ : E → ℝ)
    (v : G) (a b x : E) : ℝ :=
  coordinateGram (metricTangentLift f (testOneForm φ (ambientComponent g v))) a b x -
    coordinateGram (fun y => φ y • v) a b x

variable [FiniteDimensional ℝ E]

theorem contDiffOn_testedCovariantHessian {f : E → F} {g : E → G} {φ : E → ℝ} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) (hφ : ContDiffOn ℝ ∞ φ U)
    (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x)) (v : G) (a b : E) :
    ContDiffOn ℝ ∞ (testedCovariantHessian f g φ v a b) U := by
  have hu := contDiffOn_ambientComponent hg v
  have hD : ContDiffOn ℝ ∞ (fderiv ℝ (ambientComponent g v)) U := hu.fderiv_of_isOpen hU (by simp)
  have hH : ContDiffOn ℝ ∞ (fderiv ℝ (fderiv ℝ (ambientComponent g v))) U :=
    hD.fderiv_of_isOpen hU (by simp)
  exact (contDiffOn_const.mul hφ).mul (((hH.clm_apply contDiffOn_const).clm_apply contDiffOn_const).sub
    (hD.clm_apply (contDiffOn_coordinateTangentCorrection hU hf hi a b)))

theorem contDiffOn_variationQuadraticCoefficient {f : E → F} {g : E → G} {φ : E → ℝ} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) (hφ : ContDiffOn ℝ ∞ φ U)
    (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x)) (v : G) (a b : E) :
    ContDiffOn ℝ ∞ (variationQuadraticCoefficient f g φ v a b) U := by
  have hW := contDiffOn_metricTangentLift hU hf
    (contDiffOn_testOneForm hU hφ (contDiffOn_ambientComponent hg v)) hi
  exact (contDiffOn_coordinateGram hU hW a b).sub (contDiffOn_coordinateGram hU (hφ.smul_const v) a b)

/-- The coordinate metric difference is an exact polynomial in the parameter
with the tested covariant Hessian as its linear coefficient. -/
theorem coordinateGramVariationsSub_eq_quadratic {f : E → F} {g : E → G} {φ : E → ℝ}
    {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hφ : ContDiffOn ℝ ∞ φ U) (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : E} (hx : x ∈ U) (v : G) (a b : E) (t : ℝ) :
    coordinateGramVariationsSub f g φ v a b x t =
      t * testedCovariantHessian f g φ v a b x + t ^ 2 * variationQuadraticCoefficient f g φ v a b x := by
  let W := metricTangentLift f (testOneForm φ (ambientComponent g v))
  let V := fun y => φ y • v
  have hW := ((contDiffOn_metricTangentLift hU hf
    (contDiffOn_testOneForm hU hφ (contDiffOn_ambientComponent hg v)) hi).contDiffAt
    (hU.mem_nhds hx)).differentiableAt (by simp)
  have hV : DifferentiableAt ℝ V x := ((hφ.contDiffAt (hU.mem_nhds hx)).differentiableAt
    (by simp)).smul_const v
  have hfx := (hf.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
  have hgx := (hg.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
  have hraw := (hasDerivAt_coordinateGram_variation hfx hW a b).sub
    (hasDerivAt_coordinateGram_variation hgx hV a b)
  have hlin := hraw.unique (hasDerivAt_coordinateGram_variations_sub hU hf hg hφ hi hx v a b)
  change coordinateGram (fun y => f y + t • W y) a b x - coordinateGram (fun y => g y + t • V y) a b x =
    t * testedCovariantHessian f g φ v a b x + t ^ 2 * (coordinateGram W a b x - coordinateGram V a b x)
  rw [coordinateGram_affine_variation_eq_quadratic hfx hW,
    coordinateGram_affine_variation_eq_quadratic hgx hV, hm a b hx]
  unfold testedCovariantHessian
  rw [← hlin]
  change _ = t * ((_ + _) - (_ + _)) + _
  ring

/-- Exact quadratic expansion after differentiating in arbitrarily many fixed
source directions. This includes order zero. -/
theorem iteratedFDeriv_coordinateGramVariationsSub_eq_quadratic {f : E → F} {g : E → G}
    {φ : E → ℝ} {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hg : ContDiffOn ℝ ∞ g U) (hφ : ContDiffOn ℝ ∞ φ U)
    (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : E} (hx : x ∈ U) (v : G) (a b : E) (k : ℕ) (d : Fin k → E) (t : ℝ) :
    iteratedFDeriv ℝ k (fun y => coordinateGramVariationsSub f g φ v a b y t) x d =
      t * iteratedFDeriv ℝ k (testedCovariantHessian f g φ v a b) x d +
      t ^ 2 * iteratedFDeriv ℝ k (variationQuadraticCoefficient f g φ v a b) x d := by
  let L := testedCovariantHessian f g φ v a b
  let Q := variationQuadraticCoefficient f g φ v a b
  have hL : ContDiffAt ℝ k L x := ((contDiffOn_testedCovariantHessian hU hf hg hφ hi v a b).contDiffAt
    (hU.mem_nhds hx)).of_le (by simp)
  have hQ : ContDiffAt ℝ k Q x := ((contDiffOn_variationQuadraticCoefficient hU hf hg hφ hi v a b).contDiffAt
    (hU.mem_nhds hx)).of_le (by simp)
  have he : (fun y => coordinateGramVariationsSub f g φ v a b y t) =ᶠ[𝓝 x] t • L + t ^ 2 • Q := by
    filter_upwards [hU.mem_nhds hx] with y hy using
      coordinateGramVariationsSub_eq_quadratic hU hf hg hφ hi hm hy v a b t
  rw [(he.iteratedFDeriv ℝ k).eq_of_nhds,
    iteratedFDeriv_add_apply (f := t • L) (g := t ^ 2 • Q) (hL.const_smul t) (hQ.const_smul (t ^ 2)),
    iteratedFDeriv_const_smul_apply hL, iteratedFDeriv_const_smul_apply hQ]
  rfl

/-- The true derivative in the real variation parameter of every spatial metric
jet entry is the matching spatial derivative of the tested covariant Hessian. -/
theorem hasDerivAt_iteratedFDeriv_coordinateGramVariationsSub {f : E → F} {g : E → G}
    {φ : E → ℝ} {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hg : ContDiffOn ℝ ∞ g U) (hφ : ContDiffOn ℝ ∞ φ U)
    (hi : ∀ x ∈ U, Function.Injective (fderiv ℝ f x))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : E} (hx : x ∈ U) (v : G) (a b : E) (k : ℕ) (d : Fin k → E) :
    HasDerivAt (fun t : ℝ =>
      iteratedFDeriv ℝ k (fun y => coordinateGramVariationsSub f g φ v a b y t) x d)
      (iteratedFDeriv ℝ k (testedCovariantHessian f g φ v a b) x d) 0 := by
  let L := iteratedFDeriv ℝ k (testedCovariantHessian f g φ v a b) x d
  let Q := iteratedFDeriv ℝ k (variationQuadraticCoefficient f g φ v a b) x d
  have h : HasDerivAt (fun t : ℝ => t * L + t ^ 2 * Q) L 0 := by
    simpa [Pi.add_def] using ((hasDerivAt_id (0 : ℝ)).mul_const L).add (((hasDerivAt_id (0 : ℝ)).pow 2).mul_const Q)
  exact h.congr_of_eventuallyEq (Eventually.of_forall fun t =>
    iteratedFDeriv_coordinateGramVariationsSub_eq_quadratic hU hf hg hφ hi hm hx v a b k d t)

end GenericRigidity.LocalRigidity
