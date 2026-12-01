module

public import GenericRigidity.Gluing.LocalToGlobal
public import GenericRigidity.Gluing.ManifoldFrames

/-! # One motion from dense local motions and spanning second derivatives

This is the geometric gluing step of the manuscript. The hypotheses involve the
actual first and second coordinate derivatives of `f`; no matrix reconstruction
or constancy is assumed. The existence and genericity of the dense local-motion
locus and of the spanning condition are separate inputs.
-/

@[expose] public section

open Set Filter
open scoped Topology Manifold ContDiff

namespace GenericRigidity.Gluing

variable {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
  [TopologicalSpace M] [ChartedSpace E M]

omit [FiniteDimensional ℝ F] [ChartedSpace E M] in
/-- The finite list of partial derivatives in a sampled coordinate basis is
contained in the family of all directional first and second derivatives. -/
theorem derivative_span_of_sampled_span {ι : Type*} (v : ι → E) (f : M → F)
    (e : OpenPartialHomeomorph M E) (x : M)
    (hspan : Submodule.span ℝ (range fun a : ι ⊕ (ι × ι) =>
      derivativeColumnsInChart e f (Sum.map v (Prod.map v v) a) x) = ⊤) :
    Submodule.span ℝ (range fun a : E ⊕ (E × E) => derivativeColumnsInChart e f a x) = ⊤ := by
  apply top_unique
  rw [← hspan]
  apply Submodule.span_mono
  rintro y ⟨a, rfl⟩
  exact ⟨Sum.map v (Prod.map v v) a, rfl⟩

omit [FiniteDimensional ℝ F] in
/-- A spanning collection of sampled first and second directions implies the full
directional spanning condition. Taking `v` to be a coordinate basis recovers the
usual finite list of first and second partial derivatives. -/
theorem coordinate_span_of_sampled_span {ι : Type*} (v : ι → E) (f : M → F) (c x : M)
    (hspan : Submodule.span ℝ (range fun a : ι ⊕ (ι × ι) =>
      coordinateDerivativeColumns c f (Sum.map v (Prod.map v v) a) x) = ⊤) :
    Submodule.span ℝ (range fun a : E ⊕ (E × E) => coordinateDerivativeColumns c f a x) = ⊤ := by
  apply top_unique
  rw [← hspan]
  apply Submodule.span_mono
  rintro y ⟨a, rfl⟩
  exact ⟨Sum.map v (Prod.map v v) a, rfl⟩

/-- The full gluing theorem with arbitrary C³ source charts. No compatibility
between the different pointwise choices of a spanning chart is assumed. -/
theorem exists_global_motion_of_dense_local_motion_in_atlas [IsManifold 𝓘(ℝ, E) 3 M]
    [PreconnectedSpace M] {f g : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g)
    (hspan : ∀ x, ∃ e : OpenPartialHomeomorph M E,
      e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) 3 M ∧ x ∈ e.source ∧
      Submodule.span ℝ (range fun a : E ⊕ (E × E) =>
        derivativeColumnsInChart e f a x) = ⊤)
    {s : Set M} (hs : Dense s)
    (hlocal : ∀ x ∈ s, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  apply exists_global_motion_of_local_reconstruction (hf.of_le (by decide))
    (hg.of_le (by decide)) hs hlocal
  intro x
  obtain ⟨e, he, hxe, hspan⟩ := hspan x
  exact exists_reconstruction_in_atlasChart hf hg he hxe hspan

/-- Smooth-chart version, matching the usual source charts of the Whitney topology. -/
theorem exists_global_motion_of_dense_local_motion_in_smooth_atlas
    [IsManifold 𝓘(ℝ, E) ∞ M] [PreconnectedSpace M] {f g : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ g)
    (hspan : ∀ x, ∃ e : OpenPartialHomeomorph M E,
      e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M ∧ x ∈ e.source ∧
      Submodule.span ℝ (range fun a : E ⊕ (E × E) =>
        derivativeColumnsInChart e f a x) = ⊤)
    {s : Set M} (hs : Dense s)
    (hlocal : ∀ x ∈ s, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  apply exists_global_motion_of_dense_local_motion_in_atlas (hf.of_le (by simp))
    (hg.of_le (by simp)) ?_ hs hlocal
  intro x
  obtain ⟨e, he, hxe, hspan⟩ := hspan x
  exact ⟨e, IsManifold.maximalAtlas_subset_of_le (by simp) he, hxe, hspan⟩

/-- Full span may be checked in any preferred chart `chartAt E c` containing the
point. The preferred chart may be chosen independently at each point. -/
theorem exists_global_motion_of_dense_local_motion_in_charts [IsManifold 𝓘(ℝ, E) 3 M]
    [PreconnectedSpace M] {f g : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g)
    (hspan : ∀ x, ∃ c : M, x ∈ (chartAt E c).source ∧
      Submodule.span ℝ (range fun a : E ⊕ (E × E) =>
        coordinateDerivativeColumns c f a x) = ⊤)
    {s : Set M} (hs : Dense s)
    (hlocal : ∀ x ∈ s, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  apply exists_global_motion_of_local_reconstruction (hf.of_le (by decide))
    (hg.of_le (by decide)) hs hlocal
  intro x
  obtain ⟨c, hxc, hspan⟩ := hspan x
  exact exists_reconstruction_in_chart hf hg hxc hspan

/-- Dense local rigid motions and everywhere-spanning first/second derivatives
give one global motion. C³ suffices; there is no compactness or immersion
assumption, and the comparison map need not be generic or close to f. -/
theorem exists_global_motion_of_dense_local_motion [IsManifold 𝓘(ℝ, E) 3 M]
    [PreconnectedSpace M] {f g : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g)
    (hspan : ∀ x, Submodule.span ℝ (range fun a : E ⊕ (E × E) =>
      coordinateDerivativeColumns x f a x) = ⊤)
    {s : Set M} (hs : Dense s)
    (hlocal : ∀ x ∈ s, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b :=
  exists_global_motion_of_local_reconstruction (hf.of_le (by decide))
    (hg.of_le (by decide)) hs hlocal
    (exists_local_reconstruction_of_coordinate_span hf hg hspan)

/-- The smooth version used by the generic rigidity project, with identical
geometric assumptions and the full global conclusion. -/
theorem exists_global_motion_of_dense_local_motion_smooth [IsManifold 𝓘(ℝ, E) ∞ M]
    [PreconnectedSpace M] {f g : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ g)
    (hspan : ∀ x, Submodule.span ℝ (range fun a : E ⊕ (E × E) =>
      coordinateDerivativeColumns x f a x) = ⊤)
    {s : Set M} (hs : Dense s)
    (hlocal : ∀ x ∈ s, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b :=
  exists_global_motion_of_dense_local_motion (hf.of_le (by simp))
    (hg.of_le (by simp)) hspan hs hlocal

end GenericRigidity.Gluing
