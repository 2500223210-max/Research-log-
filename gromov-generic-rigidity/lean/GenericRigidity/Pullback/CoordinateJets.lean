module

public import GenericRigidity.Pullback.Coordinates
public import GenericRigidity.Jets.SmoothMetric
public import GenericRigidity.Exceptional.TotalDerivative

/-! # Ordinary metric jets on a manifold chart -/

@[expose] public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity

variable {n q r : ℕ} {M : Type*} [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]

/-- A smooth map written in ordinary tuple coordinates in source and target. -/
noncomputable def ordinaryChartMap
    (c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n)))
    (f : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯) :
    (Fin n → ℝ) → Fin q → ℝ := fun y a => f (ordinaryChartParam c y) a

variable {c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))}
    {f : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯}
    {g : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin r)), EuclideanSpace ℝ (Fin r)⟯}

omit [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] in
theorem isOpen_ordinaryChartTarget (c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))) :
    IsOpen (WithLp.toLp 2 ⁻¹' c.target) :=
  c.open_target.preimage (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).symm.continuous

theorem contDiffOn_ordinaryChartMap
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M) :
    ContDiffOn ℝ ∞ (ordinaryChartMap c f) (WithLp.toLp 2 ⁻¹' c.target) := by
  intro x hx
  let X := (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).symm
  let Y := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)
  have hp := (contMDiffAt_symm_of_mem_maximalAtlas hc hx).comp x
    (X.contDiff.contDiffAt.contMDiffAt)
  exact (Y.contDiff.contDiffAt.comp x (f.contMDiff.contMDiffAt.comp x hp).contDiffAt).contDiffWithinAt

theorem eqOn_smoothMetric_ordinaryChartMap (hfg : pullbackMetric f = pullbackMetric g)
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M) (i j : Fin n) :
    EqOn (Jets.smoothMetric (ordinaryChartMap c f) i j) (Jets.smoothMetric (ordinaryChartMap c g) i j)
      (WithLp.toLp 2 ⁻¹' c.target) :=
  eqOn_chart_metric_coefficients hfg hc i j

private theorem smoothMetric_germ {F G : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
    (h : F =ᶠ[𝓝 x] G) (i j : Fin n) :
    Jets.smoothMetric F i j =ᶠ[𝓝 x] Jets.smoothMetric G i j := by
  have he (a : Fin q) : (fun z => F z a) =ᶠ[𝓝 x] (fun z => G z a) := h.mono fun _ e => congrFun e a
  have hd (a : Fin q) := (he a).fderiv (𝕜 := ℝ)
  filter_upwards [Filter.eventually_all.mpr hd] with y hy
  simp only [Jets.smoothMetric, Jets.coordDeriv, hy]

theorem smoothCoordinate_chart_metricJet
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target) {s : ℕ} (i j : Fin n) (α : Jets.JetIndex n s) :
    Jets.smoothCoordinate (Jets.smoothMetric (ordinaryChartMap c f) i j) x α.val =
      Jets.metricJet (Jets.jetAt (s+1) (ordinaryChartMap c f) x) i j α := by
  obtain ⟨G, hG, he⟩ := Exceptional.exists_contDiff_of_contDiffOn_open (isOpen_ordinaryChartTarget c)
    (contDiffOn_ordinaryChartMap (f := f) hc) hx
  rw [(Exceptional.jetAt_eventuallyEq he (s+1)).eq_of_nhds, ← Jets.smoothCoordinate_smoothMetric hG]
  exact (Exceptional.coordinatePartials_eventuallyEq (smoothMetric_germ he i j) _).eq_of_nhds

/-- Equal manifold pullback metrics have identical ordinary finite metric jets at every point
of every compatible chart, even when the target dimensions differ. -/
theorem metricJet_ordinaryChartMap_eq (hfg : pullbackMetric f = pullbackMetric g)
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target) (s : ℕ) (i j : Fin n)
    (α : Jets.JetIndex n s) :
    Jets.metricJet (Jets.jetAt (s+1) (ordinaryChartMap c f) x) i j α =
      Jets.metricJet (Jets.jetAt (s+1) (ordinaryChartMap c g) x) i j α := by
  rw [← smoothCoordinate_chart_metricJet hc hx, ← smoothCoordinate_chart_metricJet hc hx]
  exact (Exceptional.coordinatePartials_eventuallyEq
    ((eqOn_smoothMetric_ordinaryChartMap hfg hc i j).eventuallyEq_of_mem
      ((isOpen_ordinaryChartTarget c).mem_nhds hx)) _).eq_of_nhds

end GenericRigidity
