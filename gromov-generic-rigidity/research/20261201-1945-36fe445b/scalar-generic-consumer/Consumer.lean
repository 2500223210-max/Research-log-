import GenericRigidity.Global.ScalarGenericRigidity

open scoped Manifold ContDiff
open GenericRigidity

namespace ScalarGenericConsumer

abbrev V (n : ℕ) := EuclideanSpace ℝ (Fin n)

abbrev Expanded (n : ℕ) (M : Type*) [TopologicalSpace M] [ChartedSpace (V n) M] :=
  let _ := Whitney.strongTopology (V n) M (V 1)
  ∃ O : Set C^∞⟮𝓘(ℝ, V n), M; 𝓘(ℝ, V 1), V 1⟯,
    IsOpen O ∧ Dense O ∧ ∀ f ∈ O, ∀ g : C^∞⟮𝓘(ℝ, V n), M; 𝓘(ℝ, V 1), V 1⟯,
      pullbackMetric g = pullbackMetric f →
        ∃ (Q : V 1 ≃ₗᵢ[ℝ] V 1) (b : V 1), ∀ x : M, g x = Q (f x) + b

theorem arbitrary_source (n : ℕ) (hn : 2 ≤ n) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (V n) M] [IsManifold 𝓘(ℝ, V n) ∞ M] [T2Space M]
    [SecondCountableTopology M] [PreconnectedSpace M] : Expanded n M := by
  have hprod : 2 * 3 ≤ n * (n + 1) := Nat.mul_le_mul hn (by omega)
  exact (genericMetricRigidity_scalar (n := n) (M := M)) hn (by decide) (by omega)

theorem plane : Expanded 2 (V 2) :=
  (genericMetricRigidity_scalar (n := 2) (M := V 2)) (by decide) (by decide) (by decide)

theorem empty_source (M : Type*) [TopologicalSpace M] [ChartedSpace (V 2) M]
    [IsManifold 𝓘(ℝ, V 2) ∞ M] [T2Space M] [SecondCountableTopology M]
    [PreconnectedSpace M] [IsEmpty M] : Expanded 2 M :=
  (genericMetricRigidity_scalar (n := 2) (M := M)) (by decide) (by decide) (by decide)

#check @genericMetricRigidity_scalar
#print axioms GenericRigidity.genericMetricRigidity_scalar
#print axioms ScalarGenericConsumer.arbitrary_source
#print axioms ScalarGenericConsumer.plane
#print axioms ScalarGenericConsumer.empty_source

end ScalarGenericConsumer
