module

public import GenericRigidity.Local.OrdinaryToWord
public import GenericRigidity.Local.Charts

/-! # Actual local and global motions from ordinary scalar-jet spans

This interface consumes the primary finite ordinary jet coordinates directly.
The conversion to all multilinear derivative evaluations is proved, including
on open coordinate domains and across a continuous linear source equivalence.
The scalar-kernel and generic-avoidance arguments must still supply the stated
span hypotheses; no local motion certificate is included in their definition.
-/

public section

open Set Filter
open scoped Topology Manifold ContDiff

namespace GenericRigidity.LocalRigidity

variable {E F ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F] [Finite ι]
  {n q D : ℕ}

/-- Genuine scalar ordinary-jet span membership implies an actual local motion.
The original maps need only be smooth on the given open set. -/
theorem exists_local_motion_of_ordinary_jet_span
    (directions : ι → E) (sourceCoord : E ≃L[ℝ] (Fin n → ℝ))
    (targetCoord : F ≃L[ℝ] (Fin q → ℝ)) (hD : 3 ≤ D)
    {f g : E → F} {U : Set E} {x : E} (hU : IsOpen U) (hx : x ∈ U)
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hspan : Submodule.span ℝ (range (Globalization.derivativeColumn directions f x)) = ⊤)
    (hjets : ∀ y ∈ U, ∀ j, Jets.jetAt D (targetCoord ∘ g ∘ sourceCoord.symm) (sourceCoord y) j ∈
      Submodule.span ℝ (insert
        (Jets.jetAt D (fun _ => fun _ : Fin 1 => (1 : ℝ)) (sourceCoord y) 0)
        (range (Jets.jetAt D (targetCoord ∘ f ∘ sourceCoord.symm) (sourceCoord y)))))
    (hmetric : ∀ y ∈ U, ∀ i j,
      inner ℝ (fderiv ℝ g y (directions i)) (fderiv ℝ g y (directions j)) =
      inner ℝ (fderiv ℝ f y (directions i)) (fderiv ℝ f y (directions j))) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  apply exists_local_motion_of_pointwise_matches_at directions hU hx
    (hf.of_le (by simp)) (hg.of_le (by simp)) hspan _ hmetric
  intro y hy
  obtain ⟨L, hL⟩ := exists_jet_match_of_ordinary_jet_span_in_coordinates
    sourceCoord targetCoord targetCoord hU hf hg hy (hjets y hy)
  exact ⟨L, fun k hk hk' => hL k hk (hk'.trans hD)⟩

variable {M : Type*} [TopologicalSpace M] [ChartedSpace E M]

/-- The ordinary finite-jet hypothesis in one smooth chart uses the actual
standard pullback metric and yields a motion germ on the original source. -/
theorem exists_local_motion_of_ordinary_jet_span_chart
    (directions : ι → E) (sourceCoord : E ≃L[ℝ] (Fin n → ℝ))
    (targetCoord : F ≃L[ℝ] (Fin q → ℝ)) (hD : 3 ≤ D)
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (hmetric : pullbackMetric g = pullbackMetric f)
    (e : OpenPartialHomeomorph M E) {x : M} (hx : x ∈ e.source)
    (he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) ∞ e.symm e.target)
    {U : Set E} (hU : IsOpen U) (hxU : e x ∈ U) (hUt : U ⊆ e.target)
    (hspan : Submodule.span ℝ (range
      (Globalization.derivativeColumn directions (f ∘ e.symm) (e x))) = ⊤)
    (hjets : ∀ y ∈ U, ∀ j,
      Jets.jetAt D (targetCoord ∘ (g ∘ e.symm) ∘ sourceCoord.symm) (sourceCoord y) j ∈
        Submodule.span ℝ (insert
          (Jets.jetAt D (fun _ => fun _ : Fin 1 => (1 : ℝ)) (sourceCoord y) 0)
          (range (Jets.jetAt D (targetCoord ∘ (f ∘ e.symm) ∘ sourceCoord.symm) (sourceCoord y))))) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, (g : M → F) =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  have hfc : ContDiffOn ℝ ∞ (f ∘ e.symm) U :=
    (f.contMDiff.comp_contMDiffOn he).contDiffOn.mono hUt
  have hgc : ContDiffOn ℝ ∞ (g ∘ e.symm) U :=
    (g.contMDiff.comp_contMDiffOn he).contDiffOn.mono hUt
  obtain ⟨Q, b, hQ⟩ := exists_local_motion_of_ordinary_jet_span directions sourceCoord targetCoord
    hD hU hxU hfc hgc hspan hjets (fun y hy i j =>
      inner_fderiv_comp_eq_of_pullbackMetric_eq g f hmetric
        ((he.contMDiffAt (e.open_target.mem_nhds (hUt hy))).mdifferentiableAt (by simp))
        (directions i) (directions j))
  exact ⟨Q, b, (e.eventually_nhds' (fun y => g y = Q (f y) + b) hx).mp hQ⟩

/-- Ordinary scalar-jet spans on dense coordinate neighborhoods give one global
motion, allowing a noncompact or empty preconnected source. -/
theorem exists_global_motion_of_dense_ordinary_jet_spans [PreconnectedSpace M]
    (directions : ι → E) (sourceCoord : E ≃L[ℝ] (Fin n → ℝ))
    (targetCoord : F ≃L[ℝ] (Fin q → ℝ)) (hD : 3 ≤ D)
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (hmetric : pullbackMetric g = pullbackMetric f)
    {S : Set M} (hd : Dense S)
    (c : M → OpenPartialHomeomorph M E) (hx : ∀ x, x ∈ (c x).source)
    (hc : ∀ x, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) ∞ (c x).symm (c x).target)
    (hspan : ∀ x, Submodule.span ℝ (range
      (Globalization.derivativeColumn directions (f ∘ (c x).symm) (c x x))) = ⊤)
    (hjets : ∀ x ∈ S, ∃ U : Set E, IsOpen U ∧ c x x ∈ U ∧ U ⊆ (c x).target ∧
      ∀ y ∈ U, ∀ j,
        Jets.jetAt D (targetCoord ∘ (g ∘ (c x).symm) ∘ sourceCoord.symm) (sourceCoord y) j ∈
          Submodule.span ℝ (insert
            (Jets.jetAt D (fun _ => fun _ : Fin 1 => (1 : ℝ)) (sourceCoord y) 0)
            (range (Jets.jetAt D (targetCoord ∘ (f ∘ (c x).symm) ∘ sourceCoord.symm)
              (sourceCoord y))))) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  apply Globalization.exists_global_motion_of_dense_charts directions c hx
    (fun x => (hc x).of_le (by simp)) (f.contMDiff.of_le (by simp))
    (g.contMDiff.of_le (by simp)) hd hspan
  intro x hxS
  obtain ⟨U, hU, hxU, hUt, hj⟩ := hjets x hxS
  exact exists_local_motion_of_ordinary_jet_span_chart directions sourceCoord targetCoord hD
    f g hmetric (c x) (hx x) (hc x) hU hxU hUt (hspan x) hj

end GenericRigidity.LocalRigidity
