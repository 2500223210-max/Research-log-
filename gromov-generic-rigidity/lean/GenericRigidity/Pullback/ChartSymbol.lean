module

public import GenericRigidity.Pullback.ChartImmersion
public import GenericRigidity.Jets.MetricSymbol

/-! # A common metric and its principal symbol on a manifold chart -/

public section

open Set MvPolynomial
open scoped Manifold ContDiff Topology

namespace GenericRigidity

variable {n q K : ℕ} {M : Type*} [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
  {c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))}
  {f g : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯}

theorem smoothMetricJet_ordinaryChartMap_eq {r : ℕ}
    {g : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin r)), EuclideanSpace ℝ (Fin r)⟯}
    (hfg : pullbackMetric f = pullbackMetric g)
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target) (s : ℕ) :
    Jets.smoothMetricJet s (ordinaryChartMap c f) x = Jets.smoothMetricJet s (ordinaryChartMap c g) x :=
  by
    funext ⟨b, α⟩
    induction b using Sym2.inductionOn with
    | _ i j =>
      exact Jets.smoothCoordinate_congr ((eqOn_smoothMetric_ordinaryChartMap hfg hc i j).eventuallyEq_of_mem
        ((isOpen_ordinaryChartTarget c).mem_nhds hx)) _

theorem metricPrincipalSymbol_tangent_ordinaryChartMap
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target)
    (hinj : Function.Injective (mvfderiv 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) f (ordinaryChartParam c x)))
    (ξ η : Fin n → ℝ) (P : MvPolynomial (Jets.MetricVariable n K) ℝ)
    (hP : aeval (Jets.metricJetFamily q K) P = 0) :
    Jets.metricPrincipalSymbol P (Jets.smoothMetricJet K (ordinaryChartMap c f) x) ξ
      (Jets.symCovectors ξ η) = 0 :=
  Jets.metricPrincipalSymbol_tangent_on (isOpen_ordinaryChartTarget c) hx (contDiffOn_ordinaryChartMap hc)
    ((injective_fderiv_ordinaryChartMap_iff hc hx).mpr hinj) ξ η P hP

theorem metricLinearization_common_component_ordinaryChartMap (hfg : pullbackMetric f = pullbackMetric g)
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target)
    (a : Fin q) {φ : (Fin n → ℝ) → ℝ} (hφ : ContDiffOn ℝ ∞ φ (WithLp.toLp 2 ⁻¹' c.target))
    (P : MvPolynomial (Jets.MetricVariable n K) ℝ) (hP : aeval (Jets.metricJetFamily q K) P = 0) :
    Jets.metricLinearization P (Jets.smoothMetricJet K (ordinaryChartMap c f) x)
      (Jets.symDifferentials (fun z => ordinaryChartMap c g z a) φ) x = 0 :=
  Jets.metricLinearization_common_component_on (isOpen_ordinaryChartTarget c) hx
    (contDiffOn_ordinaryChartMap hc) (eqOn_smoothMetric_ordinaryChartMap hfg hc) a hφ P hP

end GenericRigidity
