module

public import GenericRigidity.Exceptional.RankFrameBridge
public import GenericRigidity.Gluing.GlobalMotion

/-! # Global rigid motion from ordinary chart jets and dense local motions -/

@[expose] public section

open Set Filter GenericRigidity.Jets GenericRigidity.Exceptional
open scoped Topology Manifold ContDiff

namespace GenericRigidity.Gluing

variable {n q s : ℕ} {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace M] [ChartedSpace E M]
  [IsManifold 𝓘(ℝ, E) ∞ M] [PreconnectedSpace M]

/-- Ordinary-jet first/second rank everywhere and genuine local motion germs densely imply
one global affine isometry. The source chart witnessing rank can vary freely with the point. -/
theorem exists_global_motion_of_dense_local_motion_and_ordinaryJet_rank (hs : 2 ≤ s)
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (hr : ∀ x : M, ∃ e : OpenPartialHomeomorph M E,
      e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M ∧ x ∈ e.source ∧
      ¬ (Matrix.of (fun i a => jetAt s (fun y => B (f (e.symm (A.symm y))))
        (A (e x)) a (firstSecondSelector n hs i))).rank < q)
    {good : Set M} (hd : Dense good)
    (hmotion : ∀ x ∈ good, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      (⇑g) =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  let : FiniteDimensional ℝ F := B.symm.toLinearEquiv.finiteDimensional
  apply exists_global_motion_of_dense_local_motion_in_smooth_atlas f.contMDiff g.contMDiff
    ?_ hd hmotion
  intro x
  obtain ⟨e, he, hx, hrank⟩ := hr x
  exact ⟨e, he, hx, span_derivativeColumnsInChart_of_jet_rank hs A B e he f hx hrank⟩

/-- Compact chart tests covering M are one way to supply the rank witnesses; local
finiteness is needed for strong openness, independently of this gluing implication. -/
theorem exists_global_motion_of_dense_local_motion_and_chartTest_rank {ι : Type*} (hs : 2 ≤ s)
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (c : ι → Whitney.ChartTest E M) (hc : ∀ x : M, ∃ i, x ∈ (c i).carrier)
    (hr : ∀ i x, x ∈ (c i).carrier →
      ¬ (Matrix.of (fun j a => jetAt s (fun y => B (f ((c i).chart.symm (A.symm y))))
        (A ((c i).chart x)) a (firstSecondSelector n hs j))).rank < q)
    {good : Set M} (hd : Dense good)
    (hmotion : ∀ x ∈ good, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      (⇑g) =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  apply exists_global_motion_of_dense_local_motion_and_ordinaryJet_rank hs A B f g ?_ hd hmotion
  intro x
  obtain ⟨i, hx⟩ := hc x
  exact ⟨(c i).chart, (c i).compatible, (c i).subset_source hx, hr i x hx⟩

end GenericRigidity.Gluing
