import GenericRigidity.Globalization.ChartGluing
import Mathlib.Analysis.InnerProductSpace.PiL2

open Set Filter
open scoped ContDiff Manifold Topology
open GenericRigidity.Globalization

#print axioms GenericRigidity.Globalization.existsUnique_local_motion_of_dense_chart
#print axioms GenericRigidity.Globalization.exists_global_motion_of_dense_charts
#print axioms GenericRigidity.Globalization.exists_global_motion_of_dense_atlas
#check @GenericRigidity.Globalization.exists_global_motion_of_dense_atlas

section ManuscriptCover

variable {n q : ℕ}
local notation "E" => EuclideanSpace ℝ (Fin n)
local notation "F" => EuclideanSpace ℝ (Fin q)

example {M : Type*} [TopologicalSpace M] [ChartedSpace E M]
    [IsManifold 𝓘(ℝ,E) ∞ M] [PreconnectedSpace M]
    {f g : M → F} {D : Set M}
    (a : ℕ → OpenPartialHomeomorph M E) (K : ℕ → Set M)
    (ha : ∀ i, a i ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M)
    (hK : ∀ i, K i ⊆ (a i).source) (hcover : ∀ x, ∃ i, x ∈ interior (K i))
    (hf : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) ∞ f) (hg : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) ∞ g)
    (hd : Dense D) (hs : ∀ i, ∀ x ∈ K i, Submodule.span ℝ
      (range (derivativeColumn (EuclideanSpace.basisFun (Fin n) ℝ)
        (f ∘ (a i).symm) (a i x))) = ⊤)
    (hm : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  apply exists_global_motion_of_dense_atlas (EuclideanSpace.basisFun (Fin n) ℝ)
    (hf.of_le (m := 3) (by decide)) (hg.of_le (m := 3) (by decide)) hd _ hm
  intro x
  obtain ⟨i, hx⟩ := hcover x
  have hxK := interior_subset hx
  exact ⟨a i, hK i hxK, IsManifold.maximalAtlas_subset_of_le (by decide) (ha i), hs i x hxK⟩

end ManuscriptCover
