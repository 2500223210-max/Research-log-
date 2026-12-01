import GenericRigidity

open scoped ContDiff Manifold
open GenericRigidity

namespace FullTargetConsumer

abbrev V (d : ℕ) := EuclideanSpace ℝ (Fin d)

abbrev Conclusion (n q : ℕ) (M : Type*) [TopologicalSpace M] [ChartedSpace (V n) M] :=
  let _ := Whitney.strongTopology (V n) M (V q)
  ∃ O : Set C^∞⟮𝓘(ℝ, V n), M; 𝓘(ℝ, V q), V q⟯,
    IsOpen O ∧ Dense O ∧ ∀ f ∈ O, ∀ g : C^∞⟮𝓘(ℝ, V n), M; 𝓘(ℝ, V q), V q⟯,
      pullbackMetric g = pullbackMetric f →
        ∃ (Q : V q ≃ₗᵢ[ℝ] V q) (b : V q), ∀ x : M, g x = Q (f x) + b

theorem all_dimensions (n q : ℕ) (M : Type*) [TopologicalSpace M] [ChartedSpace (V n) M]
    [IsManifold 𝓘(ℝ, V n) ∞ M] [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]
    (hn : 2 ≤ n) (hq : 1 ≤ q) (hlt : q < n * (n + 1) / 2) : Conclusion n q M :=
  genericMetricRigidity n q M hn hq hlt

theorem plane : Conclusion 2 2 (V 2) :=
  genericMetricRigidity 2 2 (V 2) (by decide) (by decide) (by decide)

theorem empty_source (n q : ℕ) (M : Type*) [TopologicalSpace M] [ChartedSpace (V n) M]
    [IsManifold 𝓘(ℝ, V n) ∞ M] [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]
    [IsEmpty M] (hn : 2 ≤ n) (hq : 1 ≤ q) (hlt : q < n * (n + 1) / 2) :
    Conclusion n q M :=
  genericMetricRigidity n q M hn hq hlt

#check @GenericRigidity.genericMetricRigidity
#print axioms GenericRigidity.genericMetricRigidity
#print axioms FullTargetConsumer.all_dimensions
#print axioms FullTargetConsumer.plane
#print axioms FullTargetConsumer.empty_source

end FullTargetConsumer
