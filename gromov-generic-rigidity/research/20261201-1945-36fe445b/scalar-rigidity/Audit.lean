import GenericRigidity.Global.ScalarRigidity

open scoped Manifold ContDiff
open GenericRigidity

#print axioms dense_scalar_regular_of_spanning_derivatives
#print axioms scalar_motion_of_spanning_derivatives

-- Even the all-point rank condition is vacuous when the source is empty.
example {E M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M]
    [PreconnectedSpace M] [IsEmpty M] (f g : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ), ℝ⟯)
    (hfg : pullbackMetric f = pullbackMetric g) :
    ∃ (Q : ℝ ≃ₗᵢ[ℝ] ℝ) (b : ℝ), ∀ x, g x = Q (f x) + b :=
  scalar_motion_of_spanning_derivatives f g hfg (fun p => isEmptyElim p)
