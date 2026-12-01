module

public import GenericRigidity.Local.MetricVariationJets
public import GenericRigidity.Local.PurePowerJets

/-! # The two pure-power tests on actual variations of the metric

At the center of the test, the lower spatial jet entries of the parameter
variation vanish. The top surviving entries recover the covariant Hessian
and the symmetric tensor product of two source covectors, respectively.
-/

public section

open Set Filter
open scoped ContDiff Topology BigOperators

namespace GenericRigidity.LocalRigidity

variable {E F G : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  [FiniteDimensional ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G]

/-- The actual difference of the two metric families with pure-power test φ
has no lower spatial jets in its first variation; the top one tests the Hessian. -/
theorem hasDerivAt_purePower_hessian_metric_jet {f : E → F} {g : E → G} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : E} (hx : x ∈ U) (v : G) (ξ : E →L[ℝ] ℝ) (a b : E) (j k : ℕ)
    (hjk : j ≤ k) (d : Fin j → E) :
    HasDerivAt (fun t : ℝ => iteratedFDeriv ℝ j (fun y =>
      coordinateGramVariationsSub f g (fun z => ξ (z - x) ^ k) v a b y t) x d)
      (if j = k then 2 * (k.factorial : ℝ) * (∏ i, ξ (d i)) *
        (fderiv ℝ (fderiv ℝ (ambientComponent g v)) x a b -
          fderiv ℝ (ambientComponent g v) x (coordinateTangentCorrection f a b x)) else 0) 0 := by
  have hφ : ContDiff ℝ ∞ (fun z => ξ (z - x) ^ k) :=
    (ξ.contDiff.comp (contDiff_id.sub contDiff_const)).pow k
  have h := hasDerivAt_iteratedFDeriv_coordinateGramVariationsSub hU hf hg hφ.contDiffOn hi hm hx
    v a b j d
  let H := testedCovariantHessian f g (fun _ => 1) v a b
  have hH : ContDiffAt ℝ j H x :=
    ((contDiffOn_testedCovariantHessian hU hf hg contDiffOn_const hi v a b).contDiffAt
      (hU.mem_nhds hx)).of_le (by simp)
  have he : testedCovariantHessian f g (fun y => ξ (y - x) ^ k) v a b =
      fun y => ξ (y - x) ^ k * H y := by
    funext y
    simp only [H, testedCovariantHessian, mul_one]
    ring
  apply h.congr_deriv
  rw [he, iteratedFDeriv_centered_pow_mul ξ x j k hjk hH]
  split_ifs <;> simp [H, testedCovariantHessian]
  ring

omit [CompleteSpace E] [FiniteDimensional ℝ E] in
/-- Parameter differentiation of an exact quadratic family after taking a scalar
spatial jet. Only the ordinary functions near x enter the formula. -/
private theorem hasDerivAt_iteratedFDeriv_quadratic
    {A B C : E → ℝ} {M : ℝ → E → ℝ} {x : E} (j : ℕ)
    (hA : ContDiffAt ℝ j A x) (hB : ContDiffAt ℝ j B x) (hC : ContDiffAt ℝ j C x)
    (hM : ∀ t, M t =ᶠ[𝓝 x] A + t • B + t ^ 2 • C) (d : Fin j → E) :
    HasDerivAt (fun t => iteratedFDeriv ℝ j (M t) x d) (iteratedFDeriv ℝ j B x d) 0 := by
  let l := iteratedFDeriv ℝ j B x d
  let q := iteratedFDeriv ℝ j C x d
  let base := iteratedFDeriv ℝ j A x d
  have eqn (t : ℝ) : iteratedFDeriv ℝ j (M t) x d = base + t * l + t ^ 2 * q := by
    rw [((hM t).iteratedFDeriv ℝ j).eq_of_nhds,
      iteratedFDeriv_add_apply (f := A + t • B) (g := t ^ 2 • C)
        (hA.add (hB.const_smul t)) (hC.const_smul (t ^ 2)),
      iteratedFDeriv_add_apply (f := A) (g := t • B) hA (hB.const_smul t),
      iteratedFDeriv_const_smul_apply hB, iteratedFDeriv_const_smul_apply hC]
    rfl
  have h : HasDerivAt (fun t : ℝ => base + t * l + t ^ 2 * q) l 0 := by
    simpa [Pi.add_def] using (((hasDerivAt_id (0 : ℝ)).mul_const l).const_add base).add
      (((hasDerivAt_id (0 : ℝ)).pow 2).mul_const q)
  exact h.congr_of_eventuallyEq (Eventually.of_forall eqn)

/-- The tangent pure-power test recovers the symmetric product of the test covector
and a constant one-form as the top spatial jet of the actual metric variation. -/
theorem hasDerivAt_purePower_tangent_metric_jet {f : E → F} {U : Set E} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    {x : E} (hx : x ∈ U) (ξ η₀ : E →L[ℝ] ℝ) (a b : E) (j k : ℕ)
    (hjk : j ≤ k) (d : Fin j → E) :
    HasDerivAt (fun t : ℝ => iteratedFDeriv ℝ j
      (coordinateGram (fun y => f y + t • metricTangentLift f
        (fun z => ξ (z - x) ^ (k + 1) • η₀) y) a b) x d)
      (if j = k then ((k + 1).factorial : ℝ) * (∏ i, ξ (d i)) *
        (ξ a * η₀ b + ξ b * η₀ a) else 0) 0 := by
  let ℓ (y : E) := ξ (y - x)
  let η (y : E) := ℓ y ^ (k + 1) • η₀
  let W := metricTangentLift f η
  let Γ := coordinateTangentCorrection f a b
  let H (y : E) := ((k + 1 : ℕ) : ℝ) * (ξ a * η₀ b + ξ b * η₀ a) - 2 * ℓ y * η₀ (Γ y)
  let B (y : E) := ℓ y ^ k * H y
  have hℓ : ContDiff ℝ ∞ ℓ := ξ.contDiff.comp (contDiff_id.sub contDiff_const)
  have hη : ContDiff ℝ ∞ η := (hℓ.pow (k + 1)).smul_const η₀
  have hW : ContDiffOn ℝ ∞ W U := contDiffOn_metricTangentLift hU hf hη.contDiffOn hi
  have hΓ := contDiffOn_coordinateTangentCorrection hU hf hi a b
  have hH : ContDiffOn ℝ ∞ H U :=
    contDiffOn_const.sub ((contDiffOn_const.mul hℓ.contDiffOn).mul (hΓ.continuousLinearMap_comp η₀))
  have hB : ContDiffOn ℝ ∞ B U := (hℓ.contDiffOn.pow k).mul hH
  have hDη (y u w : E) :
      fderiv ℝ η y u w = ((k + 1 : ℕ) : ℝ) * ℓ y ^ k * ξ u * η₀ w := by
    have hl : HasFDerivAt ℓ ξ y := by
      simpa only [ℓ, map_sub] using ξ.hasFDerivAt.sub_const (ξ x)
    have hd : fderiv ℝ η y = _ := ((hl.pow (k+1)).smul_const η₀).fderiv
    rw [hd]
    simp [smul_eq_mul, nsmul_eq_mul]
  have hraw (y : E) (hy : y ∈ U) : inner ℝ (fderiv ℝ f y a) (fderiv ℝ W y b) +
      inner ℝ (fderiv ℝ W y a) (fderiv ℝ f y b) = B y := by
    have h := (hasDerivAt_coordinateGram_variation
      ((hf.contDiffAt (hU.mem_nhds hy)).differentiableAt (by simp))
      ((hW.contDiffAt (hU.mem_nhds hy)).differentiableAt (by simp)) a b).unique
      (hasDerivAt_coordinateGram_tangentVariation hU hf hη.contDiffOn hi hy a b)
    rw [h, hDη, hDη]
    change _ + _ - 2 * (ℓ y ^ (k + 1) * η₀ (Γ y)) = _
    simp only [B, H, pow_succ]
    ring
  have hM (t : ℝ) : coordinateGram (fun y => f y + t • W y) a b =ᶠ[𝓝 x]
      coordinateGram f a b + t • B + t ^ 2 • coordinateGram W a b := by
    filter_upwards [hU.mem_nhds hx] with y hy
    change _ = coordinateGram f a b y + t * B y + t ^ 2 * coordinateGram W a b y
    rw [coordinateGram_affine_variation_eq_quadratic
      ((hf.contDiffAt (hU.mem_nhds hy)).differentiableAt (by simp))
      ((hW.contDiffAt (hU.mem_nhds hy)).differentiableAt (by simp)), hraw y hy]
  have h := hasDerivAt_iteratedFDeriv_quadratic j
    (((contDiffOn_coordinateGram hU hf a b).contDiffAt (hU.mem_nhds hx)).of_le (by simp))
    ((hB.contDiffAt (hU.mem_nhds hx)).of_le (by simp))
    (((contDiffOn_coordinateGram hU hW a b).contDiffAt (hU.mem_nhds hx)).of_le (by simp)) hM d
  apply h.congr_deriv
  change iteratedFDeriv ℝ j (fun y => ξ (y - x) ^ k * H y) x d = _
  rw [iteratedFDeriv_centered_pow_mul ξ x j k hjk
    ((hH.contDiffAt (hU.mem_nhds hx)).of_le (by simp))]
  split_ifs <;> simp [H, ℓ, Nat.factorial_succ]
  ring

end GenericRigidity.LocalRigidity
