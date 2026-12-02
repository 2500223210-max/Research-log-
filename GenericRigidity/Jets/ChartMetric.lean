module

public import GenericRigidity.Exceptional.TaylorChartPerturbation
public import GenericRigidity.Pullback.Coordinates

/-! Equal manifold pullback forms have the same metric jets in scalar chart coordinates. -/

@[expose] public section

namespace GenericRigidity.Exceptional

open Filter Set
open scoped ContDiff Manifold Topology

open GenericRigidity.Jets GenericRigidity.Jets.ChartBridge

variable {n q r s : ℕ} {M : Type*} [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]

local notation "Eₙ" => EuclideanSpace ℝ (Fin n)
local notation "Fq" => EuclideanSpace ℝ (Fin q)
local notation "Fr" => EuclideanSpace ℝ (Fin r)

/-- Equal pullback forms have equal scalar coefficients throughout each compatible chart,
even when the two Euclidean target dimensions differ. -/
theorem inducedMetricCoeff_eqOn_of_pullbackMetric_eq
    (e : OpenPartialHomeomorph M Eₙ) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, Eₙ) ∞ M)
    (f : C^∞⟮𝓘(ℝ, Eₙ), M; 𝓘(ℝ, Fq), Fq⟯)
    (g : C^∞⟮𝓘(ℝ, Eₙ), M; 𝓘(ℝ, Fr), Fr⟯)
    (h : pullbackMetric f = pullbackMetric g) (i j : Fin n) :
    EqOn (inducedMetricCoeff (euclideanChartCoordinates e f) i j)
      (inducedMetricCoeff (euclideanChartCoordinates e g) i j) (euclideanChartTarget e) := by
  intro y hy
  have hy' : WithLp.toLp 2 y ∈ e.target := by
    simpa only [euclideanChartTarget, mem_preimage, EuclideanSpace.equiv,
      PiLp.coe_symm_continuousLinearEquiv] using hy
  simpa only [inducedMetricCoeff, Finset.sum_apply, Pi.mul_apply,
    coordinatePartial, euclideanChartCoordinates, ordinaryChartParam, EuclideanSpace.equiv,
    PiLp.coe_continuousLinearEquiv, PiLp.coe_symm_continuousLinearEquiv]
    using (eqOn_chart_metric_coefficients h he i j hy')

/-- Equal pullback forms give the same ordinary metric jet at every point of a compatible chart. -/
theorem inducedMetricJet_eq_of_pullbackMetric_eq
    (e : OpenPartialHomeomorph M Eₙ) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, Eₙ) ∞ M)
    (f : C^∞⟮𝓘(ℝ, Eₙ), M; 𝓘(ℝ, Fq), Fq⟯)
    (g : C^∞⟮𝓘(ℝ, Eₙ), M; 𝓘(ℝ, Fr), Fr⟯)
    (h : pullbackMetric f = pullbackMetric g)
    {y : Fin n → ℝ} (hy : y ∈ euclideanChartTarget e) :
    inducedMetricJet s (euclideanChartCoordinates e f) y =
      inducedMetricJet s (euclideanChartCoordinates e g) y := by
  funext z
  obtain ⟨p, α⟩ := z
  induction p using Sym2.inductionOn with
  | _ i j =>
    have hcoeff : inducedMetricCoeff (euclideanChartCoordinates e f) i j =ᶠ[𝓝 y]
        inducedMetricCoeff (euclideanChartCoordinates e g) i j :=
      (inducedMetricCoeff_eqOn_of_pullbackMetric_eq e he f g h i j).eventuallyEq_of_mem
        ((isOpen_euclideanChartTarget e).mem_nhds hy)
    exact (coordinatePartials_eventuallyEq hcoeff α.val.toMultiset.toList).eq_of_nhds

/-- A universal relation for the comparison map's target dimension is satisfied by
the actual chart metric jet of every map with the same manifold pullback form. -/
theorem eval_inducedMetricJet_of_pullbackMetric_eq
    (e : OpenPartialHomeomorph M Eₙ) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, Eₙ) ∞ M)
    (f : C^∞⟮𝓘(ℝ, Eₙ), M; 𝓘(ℝ, Fq), Fq⟯)
    (g : C^∞⟮𝓘(ℝ, Eₙ), M; 𝓘(ℝ, Fr), Fr⟯)
    (h : pullbackMetric f = pullbackMetric g) {y : Fin n → ℝ} (hy : y ∈ euclideanChartTarget e)
    (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : MvPolynomial.aeval (metricJetFamily r s) P = 0) :
    MvPolynomial.eval (inducedMetricJet s (euclideanChartCoordinates e f) y) P = 0 := by
  rw [inducedMetricJet_eq_of_pullbackMetric_eq e he f g h hy]
  exact eval_inducedMetricJet_of_relation_of_contDiffOn (isOpen_euclideanChartTarget e)
    (contDiffOn_euclideanChartCoordinates e he g) hy P hP

end GenericRigidity.Exceptional



