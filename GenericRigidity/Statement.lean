module

public import GenericRigidity.Pullback
public import GenericRigidity.Topology.Defs
public import Mathlib.Analysis.InnerProductSpace.PiL2

@[expose] public section

open scoped Manifold ContDiff

namespace GenericRigidity

/-- The main theorem of *Generic metric rigidity of smooth maps*, as a proposition.
The source has the boundaryless Euclidean model of dimension `n`. Preconnectedness
allows even the empty source. The comparison map ranges over the whole smooth mapping
space. The single orthogonal transformation and translation work at every point. -/
def GenericMetricRigidity (n q : ℕ) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M] : Prop :=
  let E := EuclideanSpace ℝ (Fin n)
  let F := EuclideanSpace ℝ (Fin q)
  letI := Whitney.strongTopology E M F
  2 ≤ n → 1 ≤ q → q < n * (n + 1) / 2 →
    ∃ O : Set C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
      IsOpen O ∧ Dense O ∧ ∀ f ∈ O, ∀ g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
        pullbackMetric g = pullbackMetric f →
          ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x : M, g x = Q (f x) + b

/-- On the empty source the whole mapping space works and the identity motion suffices. -/
theorem genericMetricRigidity_of_isEmpty (n q : ℕ) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M] [IsEmpty M] :
    GenericMetricRigidity n q M := by
  let _ := Whitney.strongTopology (EuclideanSpace ℝ (Fin n)) M (EuclideanSpace ℝ (Fin q))
  intro _ _ _
  refine ⟨Set.univ, isOpen_univ, dense_univ, ?_⟩
  intro f _ g _
  exact ⟨LinearIsometryEquiv.refl ℝ _, 0, fun x => isEmptyElim x⟩

end GenericRigidity
