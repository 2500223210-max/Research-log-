import GenericRigidity.Global.ScalarJetInvariance

open GenericRigidity GenericRigidity.Jets.ScalarCriticalJet
open scoped Manifold ContDiff
private abbrev V (n : ℕ) := EuclideanSpace ℝ (Fin n)

#print axioms chartScalarJet_mem_critical_iff
#print axioms chartAt_avoids_scalarCritical_of_cover

example {M : Type*} [TopologicalSpace M] [ChartedSpace (V 2) M] [IsManifold 𝓘(ℝ,V 2) ∞ M]
    {e : OpenPartialHomeomorph M (V 2)} (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,V 2) ∞ M)
    (f : C^∞⟮𝓘(ℝ,V 2), M; 𝓘(ℝ,V 1), V 1⟯) {x : M} (hx : x ∈ e.source) :
    chartScalarJet f e x ∈ critical 2 2 ↔ chartScalarJet f (chartAt (V 2) x) x ∈ critical 2 2 :=
  chartScalarJet_mem_critical_iff f he (IsManifold.chart_mem_maximalAtlas x) hx (mem_chart_source _ x)

example {M : Type*} [TopologicalSpace M] [ChartedSpace (V 2) M] [IsManifold 𝓘(ℝ,V 2) ∞ M]
    [IsEmpty M] (f : C^∞⟮𝓘(ℝ,V 2), M; 𝓘(ℝ,V 1), V 1⟯) :
    ∀ x : M, chartScalarJet f (chartAt (V 2) x) x ∉ critical 2 2 :=
  chartAt_avoids_scalarCritical_of_cover f (fun i : Fin 0 => i.elim0) (fun i => i.elim0)
    (fun x => isEmptyElim x)
