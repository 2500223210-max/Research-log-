module

public import GenericRigidity.Local.MetricVariation
public import GenericRigidity.Pullback
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.Calculus.ContDiff.Operations

@[expose] public section

open Filter
open scoped ContDiff Topology Manifold

namespace GenericRigidity

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- In source coordinates the two differentials define the bilinear form
`(v,w) ↦ ⟨df(v),dg(w)⟩`. Taking `g=f` gives the ordinary metric field. -/
noncomputable def mixedMetric (f g : E → F) (x : E) : E →L[ℝ] E →L[ℝ] ℝ :=
  (innerSL ℝ).bilinearComp (fderiv ℝ f x) (fderiv ℝ g x)

@[simp] theorem mixedMetric_apply (f g : E → F) (x v w : E) :
    mixedMetric f g x v w = inner ℝ (fderiv ℝ f x v) (fderiv ℝ g x w) := rfl

/-- The metric expressed with ordinary Euclidean derivatives is the manifold
pullback in the canonical trivialization of the tangent spaces. -/
theorem pullbackMetric_selfModel_apply (f : C^∞⟮𝓘(ℝ, E), E; 𝓘(ℝ, F), F⟯)
    (x : E) (v w : TangentSpace 𝓘(ℝ, E) x) :
    pullbackMetric f x v w = mixedMetric f f x
      (NormedSpace.fromTangentSpace (𝕜 := ℝ) x v) (NormedSpace.fromTangentSpace (𝕜 := ℝ) x w) := by
  simp only [pullbackMetric_apply, mvfderiv_eq_fderiv, mixedMetric_apply]
  rfl

private theorem isBoundedBilinearMap_inner_bilinearComp :
    IsBoundedBilinearMap ℝ (fun p : (E →L[ℝ] F) × (E →L[ℝ] F) =>
      ((innerSL ℝ).bilinearComp p.1 p.2 : E →L[ℝ] E →L[ℝ] ℝ)) where
  add_left a b c := by ext v w; simp
  smul_left t a b := by ext v w; simp
  add_right a b c := by ext v w; simp [inner_add_right]
  smul_right t a b := by ext v w; simp
  bound := by
    refine ⟨1, zero_lt_one, fun a b => ?_⟩
    unfold ContinuousLinearMap.bilinearComp
    rw [ContinuousLinearMap.opNorm_flip]
    calc
      _ ≤ ‖((innerSL ℝ).comp a).flip‖ * ‖b‖ := ContinuousLinearMap.opNorm_comp_le _ _
      _ = ‖(innerSL ℝ).comp a‖ * ‖b‖ := by rw [ContinuousLinearMap.opNorm_flip]
      _ ≤ (‖innerSL ℝ (E := F)‖ * ‖a‖) * ‖b‖ :=
        mul_le_mul_of_nonneg_right (ContinuousLinearMap.opNorm_comp_le _ _) (norm_nonneg _)
      _ ≤ 1 * ‖a‖ * ‖b‖ := by gcongr; exact norm_innerSL_le ℝ

private theorem contDiffAt_bilinear_pair {A B C : Type*} [NormedAddCommGroup A] [NormedSpace ℝ A]
    [NormedAddCommGroup B] [NormedSpace ℝ B] [NormedAddCommGroup C] [NormedSpace ℝ C]
    {b : A × B → C} (hb : IsBoundedBilinearMap ℝ b) {u : E → A} {v : E → B} {x : E} {k : ℕ}
    (hu : ContDiffAt ℝ k u x) (hv : ContDiffAt ℝ k v x) :
    ContDiffAt ℝ k (fun y => b (u y, v y)) x :=
  hb.contDiff.contDiffAt.comp x (hu.prodMk hv)

set_option backward.isDefEq.respectTransparency false in
/-- The mixed metric loses one derivative in the map variables. -/
theorem contDiffAt_mixedMetric {f g : E → F} {x : E} {k : ℕ}
    (hf : ContDiffAt ℝ (k + 1 : ℕ) f x) (hg : ContDiffAt ℝ (k + 1 : ℕ) g x) :
    ContDiffAt ℝ k (mixedMetric f g) x := by
  have hdf : ContDiffAt ℝ k (fderiv ℝ f) x := hf.fderiv_right le_rfl
  have hdg : ContDiffAt ℝ k (fderiv ℝ g) x := hg.fderiv_right le_rfl
  exact contDiffAt_bilinear_pair (A := E →L[ℝ] F) (B := E →L[ℝ] F) (C := E →L[ℝ] E →L[ℝ] ℝ)
    (b := fun p => (innerSL ℝ).bilinearComp p.1 p.2)
    (isBoundedBilinearMap_inner_bilinearComp (E := E) (F := F)) hdf hdg

/-- The metric of the full affine family is exactly quadratic in its real parameter. -/
theorem mixedMetric_add_smul_self {f W : E → F} {x : E} (hf : DifferentiableAt ℝ f x)
    (hW : DifferentiableAt ℝ W x) (t : ℝ) :
    mixedMetric (f + t • W) (f + t • W) x = mixedMetric f f x +
      t • (mixedMetric f W x + mixedMetric W f x) + t ^ 2 • mixedMetric W W x := by
  ext v w
  simp only [mixedMetric_apply, fderiv_add hf (hW.const_smul t), fderiv_const_smul hW t,
    add_apply, smul_apply, inner_add_left, inner_add_right,
    real_inner_smul_left, real_inner_smul_right, smul_eq_mul]
  ring

/-- Every finite spatial derivative has the same exact quadratic dependence on
the variation parameter. This holds locally for maps of class `C^(k+1)`. -/
theorem iteratedFDeriv_metric_variation {f W : E → F} {x : E} (k : ℕ)
    (hf : ContDiffAt ℝ (k + 1 : ℕ) f x) (hW : ContDiffAt ℝ (k + 1 : ℕ) W x) (t : ℝ) :
    iteratedFDeriv ℝ k (mixedMetric (f + t • W) (f + t • W)) x =
      iteratedFDeriv ℝ k (mixedMetric f f) x +
      t • (iteratedFDeriv ℝ k (mixedMetric f W) x + iteratedFDeriv ℝ k (mixedMetric W f) x) +
      t ^ 2 • iteratedFDeriv ℝ k (mixedMetric W W) x := by
  have hpath : mixedMetric (f + t • W) (f + t • W) =ᶠ[𝓝 x]
      mixedMetric f f + t • (mixedMetric f W + mixedMetric W f) + t ^ 2 • mixedMetric W W := by
    filter_upwards [hf.eventually (by simp), hW.eventually (by simp)] with y hfy hWy
    exact mixedMetric_add_smul_self (hfy.differentiableAt (by simp))
      (hWy.differentiableAt (by simp)) t
  have hff := contDiffAt_mixedMetric hf hf
  have hWW := contDiffAt_mixedMetric hW hW
  have hfW := contDiffAt_mixedMetric hf hW
  have hWf := contDiffAt_mixedMetric hW hf
  have hcross : ContDiffAt ℝ k (mixedMetric f W + mixedMetric W f) x := hfW.add hWf
  have hlin : ContDiffAt ℝ k (t • (mixedMetric f W + mixedMetric W f)) x := hcross.const_smul t
  have hconstlin : ContDiffAt ℝ k (mixedMetric f f + t • (mixedMetric f W + mixedMetric W f)) x :=
    hff.add hlin
  have hquad : ContDiffAt ℝ k (t ^ 2 • mixedMetric W W) x := hWW.const_smul (t ^ 2)
  rw [(hpath.iteratedFDeriv ℝ k).eq_of_nhds,
    iteratedFDeriv_add_apply hconstlin hquad, iteratedFDeriv_add_apply hff hlin,
    iteratedFDeriv_const_smul_apply hcross, iteratedFDeriv_const_smul_apply hWW,
    iteratedFDeriv_add_apply hfW hWf]

private theorem hasDerivAt_quadratic_vector {V : Type*} [AddCommGroup V] [Module ℝ V]
    [TopologicalSpace V] [IsTopologicalAddGroup V] [ContinuousSMul ℝ V]
    (a b c : V) : HasDerivAt (fun t : ℝ => a + t • b + t ^ 2 • c) b 0 := by
  let L : (ℝ × ℝ × ℝ) →L[ℝ] V := (ContinuousLinearMap.toSpanSingleton ℝ a).coprod
    ((ContinuousLinearMap.toSpanSingleton ℝ b).coprod (ContinuousLinearMap.toSpanSingleton ℝ c))
  have hp : HasDerivAt (fun t : ℝ => ((1 : ℝ), t, t ^ 2)) ((0 : ℝ), (1 : ℝ), (0 : ℝ)) 0 :=
    (hasDerivAt_const _ _).prodMk ((hasDerivAt_id' _).prodMk (by simpa using hasDerivAt_pow 2 (0 : ℝ)))
  have h := (L.hasFDerivAt.comp 0 hp.hasFDerivAt).hasDerivAt
  simpa [L, Function.comp_def, add_assoc] using h

set_option backward.isDefEq.respectTransparency false in
/-- The linearization of every finite spatial metric jet is the jet of the
cross terms, with the base field and each variation only `C^(k+1)` at `x`. -/
theorem hasDerivAt_iteratedFDeriv_metric_variation {f W : E → F} {x : E} (k : ℕ)
    (hf : ContDiffAt ℝ (k + 1 : ℕ) f x) (hW : ContDiffAt ℝ (k + 1 : ℕ) W x) :
    HasDerivAt (fun t : ℝ => iteratedFDeriv ℝ k (mixedMetric (f + t • W) (f + t • W)) x)
      (iteratedFDeriv ℝ k (mixedMetric f W) x + iteratedFDeriv ℝ k (mixedMetric W f) x) 0 := by
  let a := iteratedFDeriv ℝ k (mixedMetric f f) x
  let b := iteratedFDeriv ℝ k (mixedMetric f W) x + iteratedFDeriv ℝ k (mixedMetric W f) x
  let c := iteratedFDeriv ℝ k (mixedMetric W W) x
  have hh := hasDerivAt_quadratic_vector a b c
  have heq : (fun t : ℝ => iteratedFDeriv ℝ k (mixedMetric (f + t • W) (f + t • W)) x) =
      (fun t : ℝ => a + t • b + t ^ 2 • c) :=
    funext (iteratedFDeriv_metric_variation k hf hW)
  rw [heq]
  exact hh

end GenericRigidity
