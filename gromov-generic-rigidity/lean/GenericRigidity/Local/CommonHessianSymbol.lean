module

public import GenericRigidity.Local.HessianPolynomialSubstitution
public import GenericRigidity.Pullback.ChartSymbol
public import GenericRigidity.Jets.LocalAdditivity

/-! # The principal symbol annihilates actual common-metric covariant Hessians -/

@[expose] public section
noncomputable section
namespace GenericRigidity.Local.CommonHessian

open Jets HessianSubstitution MvPolynomial Filter Set
open scoped Topology ContDiff Manifold

variable {n q K : ℕ}

private theorem linearization_eq_add_of_eqOn {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ}
    (hx : x ∈ U) (P : MvPolynomial (MetricVariable n K) ℝ) (m : MetricVariable n K → ℝ)
    {A B C : SymmetricField n} (hA : ∀ b, EqOn (A b) (B b + C b) U)
    (hB : ∀ b, ContDiffOn ℝ ∞ (B b) U) (hC : ∀ b, ContDiffOn ℝ ∞ (C b) U) :
    metricLinearization P m A x = metricLinearization P m B x + metricLinearization P m C x := by
  unfold metricLinearization
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v _
  rw [← mul_add]
  apply congrArg
  have h := jetAt_eq_add_of_eqOn (q := 1) hU
    (h := fun z _ => A v.1 z) (f := fun z _ => B v.1 z) (g := fun z _ => C v.1 z)
    (fun z hz => funext fun _ => hA v.1 hz) (contDiffOn_pi.mpr fun _ => hB v.1)
    (contDiffOn_pi.mpr fun _ => hC v.1) hx K
  exact congrFun (congrFun h 0) v.2

private theorem contDiffOn_symDifferentials {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {u φ : (Fin n → ℝ) → ℝ} (hu : ContDiffOn ℝ ∞ u U) (hφ : ContDiffOn ℝ ∞ φ U) (b : Sym2 (Fin n)) :
    ContDiffOn ℝ ∞ (symDifferentials u φ b) U := by
  induction b using Sym2.inductionOn with
  | _ i j =>
    have hd (h : (Fin n → ℝ) → ℝ) (hh : ContDiffOn ℝ ∞ h U) (k : Fin n) :
        ContDiffOn ℝ ∞ (coordDeriv k h) U :=
      (hh.fderiv_of_isOpen hU (by simp)).clm_apply contDiffOn_const
    exact ((hd u hu i).mul (hd φ hφ j)).add ((hd φ hφ i).mul (hd u hu j))

private theorem smooth_covariantHessianEntry {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)} {u : (Fin n → ℝ) → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) (hu : ContDiffOn ℝ ∞ u U)
    (hinj : ∀ z ∈ U, Function.Injective (fderiv ℝ f z)) (b : Sym2 (Fin n)) :
    ContDiffOn ℝ ∞ (fun z => covariantHessianEntry f u z b) U := by
  induction b using Sym2.inductionOn with
  | _ i j =>
    intro z hz
    have hF := (hf z hz).contDiffAt (hU.mem_nhds hz)
    have hU' := (hu z hz).contDiffAt (hU.mem_nhds hz)
    have h (a b : Fin n) := contDiffAt_coordinateCovariantHessian hF hU' (hinj z hz) (Pi.single a 1) (Pi.single b 1)
    exact (((h i j).add (h j i)).div_const 2).contDiffWithinAt

private theorem metricVariationField_eq_inner {f W : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)}
    {x : Fin n → ℝ} (hf : DifferentiableAt ℝ f x) (hW : DifferentiableAt ℝ W x) (i j : Fin n) :
    metricVariationField (fun z a => f z a) (fun z a => W z a) (Sym2.mk i j) x =
      inner ℝ (fderiv ℝ f x (Pi.single i 1)) (fderiv ℝ W x (Pi.single j 1)) +
      inner ℝ (fderiv ℝ W x (Pi.single i 1)) (fderiv ℝ f x (Pi.single j 1)) := by
  have hd {h : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)} (hh : DifferentiableAt ℝ h x) (a : Fin q) (k : Fin n) :
      coordDeriv k (fun z => h z a) x = (fderiv ℝ h x (Pi.single k 1)) a := by
    let L : EuclideanSpace ℝ (Fin q) →L[ℝ] ℝ := PiLp.proj 2 (fun _ : Fin q => ℝ) a
    exact DFunLike.congr_fun ((L.hasFDerivAt.comp x hh.hasFDerivAt).fderiv) _
  simp only [metricVariationField, Sym2.lift_mk, metricVariation, hd hf, hd hW, PiLp.inner_apply,
    Real.inner_apply, Finset.sum_add_distrib]

/-- At an immersion point, for every scalar component of every map with the same
metric on the chart domain, the common metric symbol annihilates its covariant Hessian. -/
theorem metricPrincipalSymbol_common_covariantHessian
    {f g : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hinj : Function.Injective (fderiv ℝ f x))
    (hm : ∀ i j, EqOn (smoothMetric (fun z a => f z a) i j) (smoothMetric (fun z a => g z a) i j) U)
    (a : Fin q) (ξ : Fin n → ℝ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K (fun z a => f z a) x) ξ
      (covariantHessianEntry f (fun z => g z a) x) = 0 := by
  have hi := eventually_injective_fderiv_of_injective (((hf x hx).contDiffAt (hU.mem_nhds hx)).of_le (by simp)) hinj
  obtain ⟨V, hsub, hV, hxV⟩ := mem_nhds_iff.mp (inter_mem (hU.mem_nhds hx) hi)
  have hVU : V ⊆ U := fun _ h => (hsub h).1
  have hI (z : Fin n → ℝ) (hz : z ∈ V) : Function.Injective (fderiv ℝ f z) := (hsub hz).2
  let u (z : Fin n → ℝ) := g z a
  let Φ := symbolMultiplier K ξ x
  let φ := fun z => Φ z / 2
  let ν := fun z => φ z • fderiv ℝ u z
  let W := tangentialLift f ν
  let Y := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)
  have hF : ContDiffOn ℝ ∞ (fun z a => f z a) V := Y.contDiff.comp_contDiffOn (hf.mono hVU)
  have hG : ContDiffOn ℝ ∞ (fun z a => g z a) V := Y.contDiff.comp_contDiffOn (hg.mono hVU)
  have hu : ContDiffOn ℝ ∞ u V := (contDiffOn_pi.mp hG) a
  have hΦ : ContDiff ℝ ∞ Φ := contDiff_symbolMultiplier K ξ x
  have hφ : ContDiffOn ℝ ∞ φ V := (hΦ.div_const 2).contDiffOn
  have hν : ContDiffOn ℝ ∞ ν V := hφ.smul (hu.fderiv_of_isOpen hV (by simp))
  have hW : ContDiffOn ℝ ∞ W V := contDiffOn_tangentialLift hV (hf.mono hVU) hν hI
  let B (b : Sym2 (Fin n)) (z : Fin n → ℝ) := covariantHessianEntry f u z b
  have hB (b) : ContDiffOn ℝ ∞ (B b) V := smooth_covariantHessianEntry hV (hf.mono hVU) hu hI b
  let m := smoothMetricJet K (fun z a => f z a) x
  have he (b : Sym2 (Fin n)) : EqOn (metricVariationField (fun z a => f z a) (fun z a => W z a) b)
      (symDifferentials u φ b + (fun z => Φ z * B b z)) V := by
    induction b using Sym2.inductionOn with
    | _ i j =>
      intro z hz
      have hfz := (hf z (hVU hz)).contDiffAt (hU.mem_nhds (hVU hz))
      have huz := (hu z hz).contDiffAt (hV.mem_nhds hz)
      have hφz := (hφ z hz).contDiffAt (hV.mem_nhds hz)
      have hwz := (hW z hz).contDiffAt (hV.mem_nhds hz)
      rw [metricVariationField_eq_inner (hfz.differentiableAt (by simp)) (hwz.differentiableAt (by simp))]
      simp only [Pi.add_apply, symDifferentials, Sym2.lift_mk, B]
      rw [covariantHessianEntry_mk (hfz.of_le (by simp)) (huz.of_le (by simp)) i j]
      have hv := metric_variation_sub_scalar_eq_covariantHessian (u := u) (φ := φ)
        (hfz.of_le (by simp)) (huz.of_le (by simp)) (hφz.of_le (by simp)) (hI z hz)
        (Pi.single j 1) (Pi.single i 1)
      change inner ℝ (fderiv ℝ f z (Pi.single j 1)) (fderiv ℝ W z (Pi.single i 1)) +
        inner ℝ (fderiv ℝ W z (Pi.single j 1)) (fderiv ℝ f z (Pi.single i 1)) -
        (coordDeriv i φ z * coordDeriv j u z + coordDeriv j φ z * coordDeriv i u z) =
        2 * φ z * coordinateCovariantHessian f u z (Pi.single j 1) (Pi.single i 1) at hv
      rw [show inner ℝ (fderiv ℝ f z (Pi.single j 1)) (fderiv ℝ W z (Pi.single i 1)) =
        inner ℝ (fderiv ℝ W z (Pi.single i 1)) (fderiv ℝ f z (Pi.single j 1)) from real_inner_comm _ _,
        show inner ℝ (fderiv ℝ W z (Pi.single j 1)) (fderiv ℝ f z (Pi.single i 1)) =
        inner ℝ (fderiv ℝ f z (Pi.single i 1)) (fderiv ℝ W z (Pi.single j 1)) from real_inner_comm _ _,
        show 2 * φ z = Φ z by dsimp [φ]; ring] at hv
      linarith only [hv]
  have hstack := linearization_eq_add_of_eqOn hV hxV P m he (contDiffOn_symDifferentials hV hu hφ)
    (fun b => hΦ.contDiffOn.mul (hB b))
  have h₁ := metricLinearization_variation_on hV hxV hF (Y.contDiff.comp_contDiffOn hW) P hP
  have h₂ := metricLinearization_common_component_on hV hxV hG (fun i j => (hm i j).mono hVU) a hφ P hP
  have h₃ := metricLinearization_multiplier_on hV hxV P m ξ B hB
  change metricLinearization P m (metricVariationField (fun z a => f z a) (fun z a => W z a)) x = 0 at h₁
  change metricLinearization P m (symDifferentials u φ) x = 0 at h₂
  rw [h₁, h₂, zero_add] at hstack
  exact h₃.symm.trans hstack.symm

/-- A common manifold pullback metric gives the Hessian symbol identity in every
compatible chart, with only the reference map required to be immersive at this point. -/
theorem metricPrincipalSymbol_common_covariantHessian_ordinaryChartMap
    {M : Type*} [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    {c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))}
    {f g : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯}
    (hfg : pullbackMetric f = pullbackMetric g)
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target)
    (hinj : Function.Injective (mvfderiv 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) f (ordinaryChartParam c x)))
    (a : Fin q) (ξ : Fin n → ℝ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K (ordinaryChartMap c f) x) ξ
      (covariantHessianEntry (fun z => f (ordinaryChartParam c z)) (fun z => ordinaryChartMap c g z a) x) = 0 := by
  let F := fun z => f (ordinaryChartParam c z)
  let G := fun z => g (ordinaryChartParam c z)
  let Y := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)
  let U := WithLp.toLp 2 ⁻¹' c.target
  have hf : ContDiffOn ℝ ∞ F U := Y.symm.contDiff.comp_contDiffOn (contDiffOn_ordinaryChartMap (f := f) hc)
  have hg : ContDiffOn ℝ ∞ G U := Y.symm.contDiff.comp_contDiffOn (contDiffOn_ordinaryChartMap (f := g) hc)
  have hJ := (injective_fderiv_ordinaryChartMap_iff hc hx).mpr hinj
  have hd : fderiv ℝ (ordinaryChartMap c f) x = Y.toContinuousLinearMap.comp (fderiv ℝ F x) :=
    (Y.toContinuousLinearMap.hasFDerivAt.comp x
      (((hf x hx).contDiffAt ((isOpen_ordinaryChartTarget c).mem_nhds hx)).differentiableAt (by simp)).hasFDerivAt).fderiv
  rw [hd] at hJ
  have hI : Function.Injective (fderiv ℝ F x) := fun _ _ he => hJ (congrArg Y he)
  exact metricPrincipalSymbol_common_covariantHessian (isOpen_ordinaryChartTarget c) hx hf hg hI
    (eqOn_smoothMetric_ordinaryChartMap hfg hc) a ξ P hP

end GenericRigidity.Local.CommonHessian
