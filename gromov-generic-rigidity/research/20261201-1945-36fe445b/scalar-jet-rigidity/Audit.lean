import GenericRigidity.Global.ScalarJetRigidity

open GenericRigidity GenericRigidity.Jets.ScalarCriticalJet
open scoped Manifold ContDiff
private abbrev V (n : ℕ) := EuclideanSpace ℝ (Fin n)

#print axioms isClosed_scalarCriticalJet
#print axioms chartScalarJet
#print axioms span_directionalColumn_of_chartScalarJet
#print axioms euclideanScalar_motion_of_chartJet_avoidance

example {M : Type*} [TopologicalSpace M] [ChartedSpace (V 2) M] [IsManifold 𝓘(ℝ,V 2) ∞ M]
    [PreconnectedSpace M] (f g : C^∞⟮𝓘(ℝ,V 2), M; 𝓘(ℝ,V 1), V 1⟯)
    (hg : pullbackMetric g = pullbackMetric f)
    (h : ∀ x : M, chartScalarJet f (chartAt (V 2) x) x ∉ critical 2 2) :
    ∃ (Q : V 1 ≃ₗᵢ[ℝ] V 1) (b : V 1), ∀ x, g x = Q (f x) + b :=
  euclideanScalar_motion_of_chartJet_avoidance f g hg h

example {M : Type*} [TopologicalSpace M] [ChartedSpace (V 2) M] [IsManifold 𝓘(ℝ,V 2) ∞ M]
    [PreconnectedSpace M] [IsEmpty M] (f g : C^∞⟮𝓘(ℝ,V 2), M; 𝓘(ℝ,V 1), V 1⟯)
    (hg : pullbackMetric g = pullbackMetric f) :
    ∃ (Q : V 1 ≃ₗᵢ[ℝ] V 1) (b : V 1), ∀ x, g x = Q (f x) + b :=
  euclideanScalar_motion_of_chartJet_avoidance f g hg (fun x => isEmptyElim x)
