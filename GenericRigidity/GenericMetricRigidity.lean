module

public import GenericRigidity.GenericRigidityAssembly
public import GenericRigidity.Local.LocalMotionPolynomial

public section

namespace GenericRigidity

open scoped Manifold ContDiff

/-- Generic smooth maps in the strong Whitney topology are determined by
their pullback Euclidean form up to one global Euclidean motion, in the
dimension range stated by `GenericMetricRigidity`. -/
theorem genericMetricRigidity (n q : ℕ) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M] :
    GenericMetricRigidity n q M := by
  intro hn hq hlt
  obtain ⟨s, R, hR, _, hlocal⟩ := Local.exists_denseLocalMotionPolynomial n hn
  have hmax : GenericMetricRigidity n (n * (n + 1) / 2 - 1) M :=
    genericMetricRigidity_maximal_of_nonzero_localPolynomial hn R hR
      (fun hU hf hg hx hmetric hR' => hlocal hU hf hg hmetric _ hx hR')
  exact (genericMetricRigidity_of_maximal hmax q) hn hq hlt

end GenericRigidity
