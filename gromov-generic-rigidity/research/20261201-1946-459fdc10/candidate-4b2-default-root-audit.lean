module
public import GenericRigidity
public section
open scoped Manifold ContDiff
#print axioms GenericRigidity.genericMetricRigidity
example (n q : ℕ) (M : Type*) [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M] [T2Space M] [SecondCountableTopology M]
    [PreconnectedSpace M] : GenericRigidity.GenericMetricRigidity n q M :=
  GenericRigidity.genericMetricRigidity n q M
