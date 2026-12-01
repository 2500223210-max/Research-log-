module

public import GenericRigidity.Local.GenericPencil
public import GenericRigidity.Local.ScalarJetRecovery
public import GenericRigidity.Local.ResidualElimination
public import GenericRigidity.Jets.JointPolynomial
public import GenericRigidity.GraphDimensions

@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open GenericRigidity.Jets GenericRigidity.Graph GenericRigidity.ScalarModel
open MvPolynomial Set
open scoped ContDiff

variable {k n q r K : ℕ}

/-- The three independently witnessed polynomial conditions can be imposed on
one ordinary jet. On its nonzero open locus every comparison component has its
actual D-jet in the affine span, with no condition on the comparison map's rank. -/
theorem exists_commonMetricScalarJetPolynomial (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r) (hr : r = q-n)
    (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0)
    (v : MetricVariable n K) (hv : order v.2.val = K)
    (hc : metricSymbolCoefficient q P v ≠ 0) :
    ∃ (s : ℕ) (R : MvPolynomial (JetVariable n q s) ℝ),
      2+(k+2) ≤ s ∧ R ≠ 0 ∧
      ∀ {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}, IsOpen U →
        ContDiffOn ℝ ∞ F U →
        (∀ x ∈ U, eval (Function.uncurry (jetAt s F x)) R ≠ 0) →
        (∀ x ∈ U, selectedDet (modelRows e τ) F x ≠ 0) ∧
        ∀ {G : (Fin n → ℝ) → Fin q → ℝ}, ContDiffOn ℝ ∞ G U →
          (∀ i j, EqOn (smoothMetric F i j) (smoothMetric G i j) U) →
          ∀ x ∈ U, ∀ a, jetAt (2+(k+2)) G x a ∈ Submodule.span ℝ
            (insert (jetAt (2+(k+2)) (fun _ => fun _ : Fin 1 => (1:ℝ)) x 0)
              (range (jetAt (2+(k+2)) F x))) := by
  classical
  obtain ⟨PN,hPN,_,hN⟩ := exists_normalPencilPolynomial e τ ν hr
  obtain ⟨PE,hPE,_,hE⟩ := exists_graphEliminationPolynomial e τ
  let D := 2+(k+2)
  let s := max (K+1) D
  have hDs : D ≤ s := le_max_right _ _
  have hKs : K+1 ≤ s := le_max_left _ _
  have h₂s : 2 ≤ s := (by omega : 2 ≤ D).trans hDs
  let R := jetPolynomialLift h₂s PN *
    (jetPolynomialLift hDs PE * jetPolynomialLift hKs (metricSymbolCoefficient q P v))
  have hR : R ≠ 0 := mul_ne_zero ((jetPolynomialLift_ne_zero_iff _ _).mpr hPN)
    (mul_ne_zero ((jetPolynomialLift_ne_zero_iff _ _).mpr hPE)
      ((jetPolynomialLift_ne_zero_iff _ _).mpr hc))
  refine ⟨s,R,hDs,hR,?_⟩
  intro F U hU hF hgood
  have hparts (x) (hx : x ∈ U) :
      eval (Function.uncurry (jetAt 2 F x)) PN ≠ 0 ∧
      eval (Function.uncurry (jetAt D F x)) PE ≠ 0 ∧
      eval (Function.uncurry (jetAt (K+1) F x)) (metricSymbolCoefficient q P v) ≠ 0 := by
    simpa only [R,map_mul,mul_ne_zero_iff,eval_jetPolynomialLift_jetAt] using hgood x hx
  have hI (x) (hx : x ∈ U) : selectedDet (modelRows e τ) F x ≠ 0 :=
    (hE (jetAt D F x) (hparts x hx).2.1).1
  refine ⟨hI,?_⟩
  intro G hG hmetric x hx a
  rw [← affineJetFamily_range_eq]
  apply scalarJet_mem_affineSpan_of_residual_zero _ _ hU hx hF ((contDiffOn_pi.mp hG) a)
    (hI x hx) (hE (jetAt D F x) (hparts x hx).2.1).2
  intro z y hy
  obtain ⟨hinj,hker⟩ := hN hU hy hF (hparts y hy).1
  apply eliminatedOnMaps_eq_zero_of_residual_mem _ hU hy hF ((contDiffOn_pi.mp hG) a)
    hinj (hI y hy) _ z
  have hc' : eval (smoothMetricJet K F y) (pderiv v P) ≠ 0 := by
    rw [show smoothMetricJet K F y = _ from funext (smoothMetricJet_eq_eval_on hU hy hF)]
    simpa only [eval_metricSymbolCoefficient] using (hparts y hy).2.2
  exact common_residual_mem_of_pencil_kernel (modelPencilEntries e ν) _ hU hy hF hG
    hinj hmetric (eval_normalizedNormalBasis_mem e τ ν hU hy hF hinj) hker P hP
    v.1 v.2 hv hc' a

/-- In every source dimension n≥2 the maximal target has a genuine nonzero
finite ordinary-jet polynomial implying the local scalar-jet recovery criterion. -/
theorem exists_maximalTargetScalarJetPolynomial (n : ℕ) (hn : 2 ≤ n) :
    let N := n*(n+1)/2-1
    let D := 2+(n-2+2)
    let I := modelRows (modelSourceEquiv n hn) (modelTargetEquiv n hn)
    ∃ (s : ℕ) (R : MvPolynomial (JetVariable n N s) ℝ),
      D ≤ s ∧ R ≠ 0 ∧
      ∀ {F : (Fin n → ℝ) → Fin N → ℝ} {U : Set (Fin n → ℝ)}, IsOpen U →
        ContDiffOn ℝ ∞ F U →
        (∀ x ∈ U, eval (Function.uncurry (jetAt s F x)) R ≠ 0) →
        (∀ x ∈ U, selectedDet I F x ≠ 0) ∧
        ∀ {G : (Fin n → ℝ) → Fin N → ℝ}, ContDiffOn ℝ ∞ G U →
          (∀ i j, EqOn (smoothMetric F i j) (smoothMetric G i j) U) →
          ∀ x ∈ U, ∀ a, jetAt D G x a ∈ Submodule.span ℝ
            (insert (jetAt D (fun _ => fun _ : Fin 1 => (1:ℝ)) x 0)
              (range (jetAt D F x))) := by
  obtain ⟨K,P,v,_,hv,_,hP,hc⟩ := exists_nonzero_metricSymbolCoefficient n hn
  exact exists_commonMetricScalarJetPolynomial (modelSourceEquiv n hn)
    (modelTargetEquiv n hn) (modelVerticalEquiv n hn) rfl P hP v hv hc

end GenericRigidity.Local
