import GenericRigidity.Globalization.ChartGluing
open Set Filter Module
open scoped ContDiff Topology Manifold
open GenericRigidity.Globalization

#print axioms existsUnique_local_motion_of_dense_chart
#print axioms exists_global_motion_of_dense_charts
#print axioms exists_global_motion_of_dense_atlas

section
variable {E F M J : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M] [PreconnectedSpace M]

private abbrev I := Fin (finrank ℝ E)

private def columnIndex (i : (I (E := E)) ⊕ {p : (I (E := E)) × I (E := E) // p.1 ≤ p.2}) :
    I (E := E) ⊕ ((I (E := E)) × I (E := E)) :=
  match i with
  | .inl j => .inl j
  | .inr p => .inr p.val

-- Any chosen family of chart pieces whose interiors cover the source.
-- The rank assumption uses first columns and one entry for each mixed pair.
example {f g : M → F} {D : Set M} (d : Basis (I (E := E)) ℝ E)
    (c : J → OpenPartialHomeomorph M E) (K : J → Set M)
    (hcover : ∀ x, ∃ j, x ∈ interior (K j))
    (hdomain : ∀ j, K j ⊆ (c j).source)
    (hc : ∀ j, c j ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M)
    (hf : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) ∞ f) (hg : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) ∞ g)
    (hD : Dense D)
    (hr : ∀ j, ∀ x ∈ K j, Submodule.span ℝ
      (range (derivativeColumn d (f ∘ (c j).symm) (c j x) ∘ columnIndex)) = ⊤)
    (hgood : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  apply exists_global_motion_of_dense_atlas d (hf.of_le (by decide)) (hg.of_le (by decide)) hD _ hgood
  intro x
  obtain ⟨j, hx⟩ := hcover x
  have hxK : x ∈ K j := interior_subset hx
  refine ⟨c j, hdomain j hxK, IsManifold.maximalAtlas_subset_of_le
    (by decide : (3 : WithTop ℕ∞) ≤ ∞) (hc j), top_unique ?_⟩
  rw [← hr j x hxK]
  exact Submodule.span_mono (fun _ ⟨i, hi⟩ => ⟨columnIndex i, hi⟩)

end
