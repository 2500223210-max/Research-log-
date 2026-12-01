module

public import GenericRigidity.Global.ScalarRegularLocus
public import GenericRigidity.Local.ScalarManifold

/-! Conditional rigidity of a real-valued map with spanning first and second chart derivatives. -/

public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity

variable {E M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M] [PreconnectedSpace M]

theorem scalar_motion_of_spanning_derivatives (f g : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ), ℝ⟯)
    (hfg : pullbackMetric f = pullbackMetric g)
    (hspan : ∀ p : M, Submodule.span ℝ (range (fun d : E ⊕ E × E ↦
      directionalColumn d ((f : M → ℝ) ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤) :
    ∃ (Q : ℝ ≃ₗᵢ[ℝ] ℝ) (b : ℝ), ∀ x, g x = Q (f x) + b := by
  apply exists_motion_of_dense_local_motion_of_spanning_derivatives f.contMDiff g.contMDiff
    (dense_scalar_regular_of_spanning_derivatives f hspan) hspan
  intro x hx
  obtain ⟨ε,b,hε,he⟩ := Local.ScalarManifold.local_signed_motion f g hfg x hx
  rcases hε with rfl | rfl
  · exact ⟨LinearIsometryEquiv.refl ℝ ℝ,b,by simpa using he⟩
  · exact ⟨LinearIsometryEquiv.neg ℝ,b,by simpa using he⟩

end GenericRigidity
