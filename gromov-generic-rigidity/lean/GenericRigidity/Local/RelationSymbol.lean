module

public import GenericRigidity.Local.MetricSymbolTests
public import Mathlib.Analysis.Calculus.Deriv.Prod

/-! # Principal symbol of a differentiable relation on genuine metric jets

A differentiable relation on finitely many actual coordinate derivatives,
vanishing on the metrics of smooth maps, annihilates the two pure-power
tests via its derivative at the common metric jet.
-/

public section

open Set Filter
open scoped ContDiff Topology BigOperators

namespace GenericRigidity.LocalRigidity

variable {κ E F G : Type*} [Fintype κ] [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [NormedAddCommGroup G] [InnerProductSpace ℝ G]

/-- A finite tuple of true spatial metric derivatives. Each entry has its own pair
of metric directions and ordered tuple of derivative directions. -/
@[expose] noncomputable def selectedMetricJet (r : κ → ℕ) (a b : κ → E)
    (d : ∀ i, Fin (r i) → E) (f : E → F) (x : E) : κ → ℝ :=
  fun i => iteratedFDeriv ℝ (r i) (coordinateGram f (a i) (b i)) x (d i)

omit [Fintype κ] in
/-- Equality of the metric coefficient germs gives equality of every selected entry. -/
theorem selectedMetricJet_eq_of_gram_eqOn (r : κ → ℕ) (a b : κ → E) (d : ∀ i, Fin (r i) → E)
    {f : E → F} {g : E → G} {U : Set E} (hU : IsOpen U) {x : E} (hx : x ∈ U)
    (hm : ∀ v w, EqOn (coordinateGram f v w) (coordinateGram g v w) U) :
    selectedMetricJet r a b d f x = selectedMetricJet r a b d g x := by
  funext i
  have he : coordinateGram f (a i) (b i) =ᶠ[𝓝 x] coordinateGram g (a i) (b i) := by
    filter_upwards [hU.mem_nhds hx] with y hy using hm (a i) (b i) hy
  exact congrArg (fun T : E [×(r i)]→L[ℝ] ℝ => T (d i))
    ((he.iteratedFDeriv ℝ (r i)).eq_of_nhds)

omit [Fintype κ] in
/-- Every finite family of selected metric jet components varies differentiably
along the actual affine family f+tW. -/
theorem differentiableAt_selectedMetricJet_variation (r : κ → ℕ) (a b : κ → E)
    (d : ∀ i, Fin (r i) → E) {f W : E → F} {U : Set E} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (hW : ContDiffOn ℝ ∞ W U) {x : E} (hx : x ∈ U) :
    DifferentiableAt ℝ (fun t : ℝ => selectedMetricJet r a b d (fun y => f y + t • W y) x) 0 := by
  apply differentiableAt_pi.mpr
  intro i
  let A := coordinateGram f (a i) (b i)
  let C := coordinateGram W (a i) (b i)
  let B (y : E) := inner ℝ (fderiv ℝ f y (a i)) (fderiv ℝ W y (b i)) +
    inner ℝ (fderiv ℝ W y (a i)) (fderiv ℝ f y (b i))
  have hf' : ContDiffOn ℝ ∞ (fderiv ℝ f) U := hf.fderiv_of_isOpen hU (by simp)
  have hW' : ContDiffOn ℝ ∞ (fderiv ℝ W) U := hW.fderiv_of_isOpen hU (by simp)
  have hB' : ContDiffOn ℝ ∞ B U :=
    ((hf'.clm_apply contDiffOn_const).inner ℝ (hW'.clm_apply contDiffOn_const)).add
      ((hW'.clm_apply contDiffOn_const).inner ℝ (hf'.clm_apply contDiffOn_const))
  have hB : ContDiffAt ℝ (r i) B x := (hB'.contDiffAt (hU.mem_nhds hx)).of_le (by simp)
  have hA : ContDiffAt ℝ (r i) A x :=
    ((contDiffOn_coordinateGram hU hf _ _).contDiffAt (hU.mem_nhds hx)).of_le (by simp)
  have hC : ContDiffAt ℝ (r i) C x :=
    ((contDiffOn_coordinateGram hU hW _ _).contDiffAt (hU.mem_nhds hx)).of_le (by simp)
  have eqn (t : ℝ) : selectedMetricJet r a b d (fun y => f y + t • W y) x i =
      iteratedFDeriv ℝ (r i) A x (d i) + t * iteratedFDeriv ℝ (r i) B x (d i) +
        t ^ 2 * iteratedFDeriv ℝ (r i) C x (d i) := by
    have he : coordinateGram (fun y => f y + t • W y) (a i) (b i) =ᶠ[𝓝 x]
        A + t • B + t ^ 2 • C := by
      filter_upwards [hU.mem_nhds hx] with y hy using coordinateGram_affine_variation_eq_quadratic
        ((hf.contDiffAt (hU.mem_nhds hy)).differentiableAt (by simp))
        ((hW.contDiffAt (hU.mem_nhds hy)).differentiableAt (by simp)) (a i) (b i) t
    unfold selectedMetricJet
    rw [(he.iteratedFDeriv ℝ (r i)).eq_of_nhds,
      iteratedFDeriv_add_apply (f := A + t • B) (g := t ^ 2 • C) (hA.add (hB.const_smul t))
        (hC.const_smul (t ^ 2)),
      iteratedFDeriv_add_apply (f := A) (g := t • B) hA (hB.const_smul t),
      iteratedFDeriv_const_smul_apply hB, iteratedFDeriv_const_smul_apply hC]
    rfl
  simp_rw [eqn]
  fun_prop

private theorem relation_kills_curve {Y : Type*} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    {P : Y → ℝ} {u : ℝ → Y} {u' : Y} (hP : DifferentiableAt ℝ P (u 0))
    (hu : HasDerivAt u u' 0) (hz : ∀ t, P (u t) = 0) : fderiv ℝ P (u 0) u' = 0 := by
  have h := hP.hasFDerivAt.comp_hasDerivAt 0 hu
  exact (h.congr_of_eventuallyEq (Eventually.of_forall fun t => (hz t).symm)).unique
    (hasDerivAt_const 0 (0 : ℝ))

variable [CompleteSpace E] [FiniteDimensional ℝ E] [CompleteSpace F]

/-- A differentiable relation satisfied by smooth metrics annihilates the
top-order symmetric product of any two covectors. -/
theorem fderiv_relation_tangent_symbol_eq_zero (r : κ → ℕ) (a b : κ → E)
    (d : ∀ i, Fin (r i) → E) (K : ℕ) (hr : ∀ i, r i ≤ K) {f : E → F} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    {x : E} (hx : x ∈ U) {P : (κ → ℝ) → ℝ} (hP : DifferentiableAt ℝ P (selectedMetricJet r a b d f x))
    (hrel : ∀ z : E → F, ContDiffOn ℝ ∞ z U → P (selectedMetricJet r a b d z x) = 0)
    (ξ η₀ : E →L[ℝ] ℝ) :
    fderiv ℝ P (selectedMetricJet r a b d f x) (fun i =>
      if r i = K then (∏ l, ξ (d i l)) * (ξ (a i) * η₀ (b i) + ξ (b i) * η₀ (a i)) else 0) = 0 := by
  let η (z : E) := ξ (z-x) ^ (K+1) • η₀
  let W := metricTangentLift f η
  let J (t : ℝ) := selectedMetricJet r a b d (fun y => f y + t • W y) x
  let v (i : κ) := if r i = K then (∏ l, ξ (d i l)) * (ξ (a i) * η₀ (b i) + ξ (b i) * η₀ (a i)) else 0
  let c : ℝ := (K+1).factorial
  have hη : ContDiff ℝ ∞ η :=
    ((ξ.contDiff.comp (contDiff_id.sub contDiff_const)).pow (K+1)).smul_const η₀
  have hW := contDiffOn_metricTangentLift hU hf hη.contDiffOn hi
  have hJ : HasDerivAt J (c • v) 0 := by
    apply hasDerivAt_pi.mpr
    intro i
    apply (hasDerivAt_purePower_tangent_metric_jet hU hf hi hx ξ η₀ (a i) (b i) (r i) K (hr i) (d i)).congr_deriv
    by_cases e : r i = K <;> simp [v, c, e, mul_assoc]
  have hz (t : ℝ) : P (J t) = 0 := hrel _ (hf.add (hW.const_smul t))
  have h0 : J 0 = selectedMetricJet r a b d f x := by simp [J]
  have hkill := relation_kills_curve (h0.symm ▸ hP) hJ hz
  rw [h0, map_smul, smul_eq_mul, mul_eq_zero] at hkill
  exact hkill.resolve_left (by dsimp [c]; exact_mod_cast Nat.factorial_ne_zero (K+1))

/-- On the common metric jet, the same linearized relation annihilates the
top-order corrected Hessian of every component of the comparison map. -/
theorem fderiv_relation_hessian_symbol_eq_zero (r : κ → ℕ) (a b : κ → E)
    (d : ∀ i, Fin (r i) → E) (K : ℕ) (hr : ∀ i, r i ≤ K)
    {f : E → F} {g : E → G} {U : Set E} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hg : ContDiffOn ℝ ∞ g U) (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ v w, EqOn (coordinateGram f v w) (coordinateGram g v w) U)
    {x : E} (hx : x ∈ U) {P : (κ → ℝ) → ℝ} (hP : DifferentiableAt ℝ P (selectedMetricJet r a b d f x))
    (hrelF : ∀ z : E → F, ContDiffOn ℝ ∞ z U → P (selectedMetricJet r a b d z x) = 0)
    (hrelG : ∀ z : E → G, ContDiffOn ℝ ∞ z U → P (selectedMetricJet r a b d z x) = 0)
    (ξ : E →L[ℝ] ℝ) (v : G) :
    fderiv ℝ P (selectedMetricJet r a b d f x) (fun i =>
      if r i = K then (∏ l, ξ (d i l)) *
        (fderiv ℝ (fderiv ℝ (ambientComponent g v)) x (a i) (b i) -
         fderiv ℝ (ambientComponent g v) x (coordinateTangentCorrection f (a i) (b i) x)) else 0) = 0 := by
  let φ (z : E) := ξ (z-x) ^ K
  let W := metricTangentLift f (testOneForm φ (ambientComponent g v))
  let V (z : E) := φ z • v
  let Jf (t : ℝ) := selectedMetricJet r a b d (fun y => f y + t • W y) x
  let Jg (t : ℝ) := selectedMetricJet r a b d (fun y => g y + t • V y) x
  let T (i : κ) := if r i = K then (∏ l, ξ (d i l)) *
    (fderiv ℝ (fderiv ℝ (ambientComponent g v)) x (a i) (b i) -
     fderiv ℝ (ambientComponent g v) x (coordinateTangentCorrection f (a i) (b i) x)) else 0
  let c : ℝ := 2 * K.factorial
  have hφ : ContDiff ℝ ∞ φ := (ξ.contDiff.comp (contDiff_id.sub contDiff_const)).pow K
  have hW : ContDiffOn ℝ ∞ W U := contDiffOn_metricTangentLift hU hf
    (contDiffOn_testOneForm hU hφ.contDiffOn (contDiffOn_ambientComponent hg v)) hi
  have hV : ContDiffOn ℝ ∞ V U := hφ.contDiffOn.smul_const v
  have hdF : DifferentiableAt ℝ Jf 0 := differentiableAt_selectedMetricJet_variation r a b d hU hf hW hx
  have hdG : DifferentiableAt ℝ Jg 0 := differentiableAt_selectedMetricJet_variation r a b d hU hg hV hx
  have hdiff : HasDerivAt (Jf - Jg) (c • T) 0 := by
    apply hasDerivAt_pi.mpr
    intro i
    have h := hasDerivAt_purePower_hessian_metric_jet hU hf hg hi hm hx v ξ (a i) (b i) (r i) K
      (hr i) (d i)
    have ht (t : ℝ) : (Jf - Jg) t i = iteratedFDeriv ℝ (r i)
        (fun y => coordinateGramVariationsSub f g φ v (a i) (b i) y t) x (d i) := by
      let A := coordinateGram (fun y => f y + t • W y) (a i) (b i)
      let B := coordinateGram (fun y => g y + t • V y) (a i) (b i)
      have hA : ContDiffAt ℝ (r i) A x :=
        ((contDiffOn_coordinateGram hU (hf.add (hW.const_smul t)) _ _).contDiffAt
          (hU.mem_nhds hx)).of_le (by simp)
      have hB : ContDiffAt ℝ (r i) B x :=
        ((contDiffOn_coordinateGram hU (hg.add (hV.const_smul t)) _ _).contDiffAt
          (hU.mem_nhds hx)).of_le (by simp)
      change _ = iteratedFDeriv ℝ (r i) (A-B) x (d i)
      rw [iteratedFDeriv_sub_apply hA hB]
      rfl
    apply (h.congr_of_eventuallyEq (Eventually.of_forall ht)).congr_deriv
    by_cases e : r i = K <;> simp [T, c, e, mul_assoc]
  have hbaseF : Jf 0 = selectedMetricJet r a b d f x := by simp [Jf]
  have hbaseG : Jg 0 = selectedMetricJet r a b d f x := by
    simpa [Jg] using (selectedMetricJet_eq_of_gram_eqOn r a b d hU hx hm).symm
  have hzF (t : ℝ) : P (Jf t) = 0 := hrelF _ (hf.add (hW.const_smul t))
  have hzG (t : ℝ) : P (Jg t) = 0 := hrelG _ (hg.add (hV.const_smul t))
  have hkF := relation_kills_curve (hbaseF.symm ▸ hP) hdF.hasDerivAt hzF
  have hkG := relation_kills_curve (hbaseG.symm ▸ hP) hdG.hasDerivAt hzG
  rw [hbaseF] at hkF
  rw [hbaseG] at hkG
  have he := (hdF.hasDerivAt.sub hdG.hasDerivAt).unique hdiff
  have hk := congrArg (fderiv ℝ P (selectedMetricJet r a b d f x)) he
  rw [map_sub, hkF, hkG, sub_zero, map_smul, smul_eq_mul] at hk
  exact (mul_eq_zero.mp hk.symm).resolve_left (by positivity)

end GenericRigidity.LocalRigidity
