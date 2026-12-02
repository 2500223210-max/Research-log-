module

public import GenericRigidity.Globalization.GlobalMotion

/-! # Continuation in the charts witnessing the rank condition

Jet avoidance supplies full rank in a chart of a chosen cover at each point.
The chart used to recover the motion can be that very chart. The proofs compare
the resulting affine germs as maps on the source manifold.
-/

public section

open Set Filter
open scoped Topology Manifold

namespace GenericRigidity.Globalization

variable {ι E F M : Type*} [Finite ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
  [TopologicalSpace M] [ChartedSpace E M]
  {f g : M → F} {D : Set M}

/-- One chart witnessing full rank gives existence and uniqueness of the entire motion germ
at its marked point. -/
theorem existsUnique_local_motion_of_dense_chart {x : M} (directions : ι → E)
    (e : OpenPartialHomeomorph M E) (hx : x ∈ e.source)
    (he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 3 e.symm e.target)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g) (hd : Dense D)
    (hs : Submodule.span ℝ (range (derivativeColumn directions (f ∘ e.symm) (e x))) = ⊤)
    (hm : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃! p : (F ≃ₗᵢ[ℝ] F) × F, g =ᶠ[𝓝 x] fun z => p.1 (f z) + p.2 := by
  have hfc : ContDiffOn ℝ 3 (f ∘ e.symm) e.target := (hf.comp_contMDiffOn he).contDiffOn
  have hgc : ContDiffOn ℝ 3 (g ∘ e.symm) e.target := (hg.comp_contMDiffOn he).contDiffOn
  have hd' : e.target ⊆ closure (e.symm ⁻¹' D) := by
    intro y hy
    have h : y ∈ e.symm.source ∩ e.symm ⁻¹' closure D := ⟨hy, hd _⟩
    rw [e.symm.preimage_closure D] at h
    exact h.2
  obtain ⟨Q, b, hQ⟩ := exists_local_motion_of_dense directions e.open_target (e.map_source hx)
    hfc hgc hd' hs (fun y hy => by
      obtain ⟨L, a, hL⟩ := hm (e.symm y) hy.2
      exact ⟨L, a, (e.symm.continuousAt hy.1).eventually hL⟩)
  refine ⟨(Q, b), (e.eventually_nhds' (fun y => g y = Q (f y) + b) hx).mp hQ, ?_⟩
  intro p hp
  have hp' : (g ∘ e.symm) =ᶠ[𝓝 (e x)] fun z => p.1 ((f ∘ e.symm) z) + p.2 :=
    (e.eventually_nhds' (fun y => g y = p.1 (f y) + p.2) hx).mpr hp
  have hparts := affine_eq_of_eventuallyEq_of_derivativeColumn_span directions
    ((hfc.contDiffAt (e.open_target.mem_nhds (e.map_source hx))).of_le
      (by decide : (2 : WithTop ℕ∞) ≤ 3)) hs
    (Q := p.1.toContinuousLinearEquiv.toContinuousLinearMap)
    (R := Q.toContinuousLinearEquiv.toContinuousLinearMap) hp' hQ
  apply Prod.ext _ hparts.2
  ext v
  exact DFunLike.congr_fun hparts.1 v

/-- Full derivative rank can be supplied in a different chart at each point. -/
theorem exists_global_motion_of_dense_charts [PreconnectedSpace M] (directions : ι → E)
    (c : M → OpenPartialHomeomorph M E) (hx : ∀ x, x ∈ (c x).source)
    (hc : ∀ x, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 3 (c x).symm (c x).target)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g) (hd : Dense D)
    (hs : ∀ x, Submodule.span ℝ
      (range (derivativeColumn directions (f ∘ (c x).symm) (c x x))) = ⊤)
    (hm : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  let P := (F ≃ₗᵢ[ℝ] F) × F
  let : Nonempty P := ⟨LinearIsometryEquiv.refl ℝ F, 0⟩
  have hloc (x : M) := existsUnique_local_motion_of_dense_chart directions
    (c x) (hx x) (hc x) hf hg hd (hs x) hm
  obtain ⟨p, hp⟩ := exists_global_of_unique_local (fun y (p : P) => g y = p.1 (f y) + p.2)
    (fun x => (hloc x).exists) (fun x _ _ h₁ h₂ => (hloc x).unique h₁ h₂)
  exact ⟨p.1, p.2, hp⟩

/-- An atlas cover witnessing full derivative rank pointwise suffices. -/
theorem exists_global_motion_of_dense_atlas [PreconnectedSpace M] (directions : ι → E)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g) (hd : Dense D)
    (hcover : ∀ x, ∃ e : OpenPartialHomeomorph M E, x ∈ e.source ∧
      e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) 3 M ∧
      Submodule.span ℝ (range (derivativeColumn directions (f ∘ e.symm) (e x))) = ⊤)
    (hm : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  choose c hx hc hs using hcover
  exact exists_global_motion_of_dense_charts directions c hx
    (fun x => contMDiffOn_symm_of_mem_maximalAtlas (hc x)) hf hg hd hs hm

end GenericRigidity.Globalization
