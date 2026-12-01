import GenericRigidity.Global.EuclideanScalarRigidity
import GenericRigidity.Statement

open GenericRigidity Set
open scoped Manifold ContDiff

#print axioms directionalColumn_comp_linearIsometryEquiv
#print axioms euclideanScalar_motion_of_spanning_derivatives

private abbrev V (n : ℕ) := EuclideanSpace ℝ (Fin n)
example {n : ℕ} {M : Type*} [TopologicalSpace M] [ChartedSpace (V n) M]
    [IsManifold 𝓘(ℝ,V n) ∞ M] [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]
    (f g : C^∞⟮𝓘(ℝ,V n), M; 𝓘(ℝ,V 1), V 1⟯) (hgf : pullbackMetric g = pullbackMetric f)
    (hs : ∀ p : M, Submodule.span ℝ (range (fun d : V n ⊕ V n × V n =>
      directionalColumn d ((f : M → V 1) ∘ (chartAt (V n) p).symm) (chartAt (V n) p p))) = ⊤) :
    ∃ (Q : V 1 ≃ₗᵢ[ℝ] V 1) (b : V 1), ∀ x, g x = Q (f x) + b :=
  euclideanScalar_motion_of_spanning_derivatives f g hgf.symm hs
