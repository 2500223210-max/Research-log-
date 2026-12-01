module

public import GenericRigidity.Local.FromJets
public import GenericRigidity.Pullback
public import GenericRigidity.Globalization.ChartGluing

/-! # From the standard pullback metric to local motion in a chart

The metric premise here is the project's continuous bilinear pullback field,
defined using the genuine manifold differential. The coordinate comparison
is obtained by its chain rule, including at singular points.
-/

public section

open Set Filter
open scoped Topology Manifold ContDiff

namespace GenericRigidity.LocalRigidity

variable {E X F G M : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G]
  [TopologicalSpace M] [ChartedSpace E M]

/-- The shared manifold pullback equality gives the ordinary Gram equality after
any differentiable coordinate parametrization. -/
theorem inner_fderiv_comp_eq_of_pullbackMetric_eq
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯)
    (hmetric : pullbackMetric f = pullbackMetric g)
    {e : X → M} {x : X} (he : MDifferentiableAt 𝓘(ℝ, X) 𝓘(ℝ, E) e x)
    (v w : X) :
    inner ℝ (fderiv ℝ (f ∘ e) x v) (fderiv ℝ (f ∘ e) x w) =
      inner ℝ (fderiv ℝ (g ∘ e) x v) (fderiv ℝ (g ∘ e) x w) := by
  have hdf (v : X) : fderiv ℝ (f ∘ e) x v =
      mvfderiv 𝓘(ℝ, E) f (e x)
        (mfderiv 𝓘(ℝ, X) 𝓘(ℝ, E) e x ((NormedSpace.fromTangentSpace (𝕜 := ℝ) x).symm v)) := by
    simpa only [mvfderiv_eq_fderiv, ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_apply,
      ContinuousLinearEquiv.apply_symm_apply] using
      mvfderiv_comp_apply x (f.contMDiff.mdifferentiableAt (by simp)) he
        ((NormedSpace.fromTangentSpace (𝕜 := ℝ) x).symm v)
  have hdg (v : X) : fderiv ℝ (g ∘ e) x v =
      mvfderiv 𝓘(ℝ, E) g (e x)
        (mfderiv 𝓘(ℝ, X) 𝓘(ℝ, E) e x ((NormedSpace.fromTangentSpace (𝕜 := ℝ) x).symm v)) := by
    simpa only [mvfderiv_eq_fderiv, ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_apply,
      ContinuousLinearEquiv.apply_symm_apply] using
      mvfderiv_comp_apply x (g.contMDiff.mdifferentiableAt (by simp)) he
        ((NormedSpace.fromTangentSpace (𝕜 := ℝ) x).symm v)
  rw [hdf, hdf, hdg, hdg]
  exact (pullbackMetric_eq_iff f g).mp hmetric _ _ _

variable {ι : Type*} [Finite ι] [FiniteDimensional ℝ F]

/-- Actual pointwise matching three-jets in a smooth chart, together with the
standard pullback metric equality, determine a genuine local motion on the source. -/
theorem exists_local_motion_of_pointwise_matches_chart
    (directions : ι → E)
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (hmetric : pullbackMetric g = pullbackMetric f)
    (e : OpenPartialHomeomorph M E) {x : M} (hx : x ∈ e.source)
    (he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 3 e.symm e.target)
    {U : Set E} (hU : IsOpen U) (hxU : e x ∈ U) (hUt : U ⊆ e.target)
    (hspan : Submodule.span ℝ (range
      (Globalization.derivativeColumn directions (f ∘ e.symm) (e x))) = ⊤)
    (hm : ∀ y ∈ U, ∃ L : F →L[ℝ] F, ∀ k : ℕ, 1 ≤ k → k ≤ 3 → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k (g ∘ e.symm) y v = L (iteratedFDeriv ℝ k (f ∘ e.symm) y v)) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, (g : M → F) =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  have hf3 : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 (f : M → F) := f.contMDiff.of_le (by simp)
  have hg3 : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 (g : M → F) := g.contMDiff.of_le (by simp)
  have hfc : ContDiffOn ℝ 3 (f ∘ e.symm) U :=
    (hf3.comp_contMDiffOn he).contDiffOn.mono hUt
  have hgc : ContDiffOn ℝ 3 (g ∘ e.symm) U :=
    (hg3.comp_contMDiffOn he).contDiffOn.mono hUt
  obtain ⟨Q, b, hQ⟩ := exists_local_motion_of_pointwise_matches_at directions hU hxU
    hfc hgc hspan hm (fun y hy i j => inner_fderiv_comp_eq_of_pullbackMetric_eq g f hmetric
      ((he.contMDiffAt (e.open_target.mem_nhds (hUt hy))).mdifferentiableAt (by decide))
      (directions i) (directions j))
  exact ⟨Q, b, (e.eventually_nhds' (fun y => g y = Q (f y) + b) hx).mp hQ⟩

/-- Dense pointwise three-jet matching on coordinate neighborhoods is sufficient
for one global motion. The metric is the standard pullback field; the source
may be noncompact or empty. Generic production of these hypotheses is separate. -/
theorem exists_global_motion_of_dense_matches_charts [PreconnectedSpace M]
    (directions : ι → E)
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (hmetric : pullbackMetric g = pullbackMetric f)
    {D : Set M} (hd : Dense D)
    (c : M → OpenPartialHomeomorph M E) (hx : ∀ x, x ∈ (c x).source)
    (hc : ∀ x, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 3 (c x).symm (c x).target)
    (hspan : ∀ x, Submodule.span ℝ (range
      (Globalization.derivativeColumn directions (f ∘ (c x).symm) (c x x))) = ⊤)
    (hm : ∀ x ∈ D, ∃ U : Set E, IsOpen U ∧ c x x ∈ U ∧ U ⊆ (c x).target ∧
      ∀ y ∈ U, ∃ L : F →L[ℝ] F, ∀ k : ℕ, 1 ≤ k → k ≤ 3 → ∀ v : Fin k → E,
        iteratedFDeriv ℝ k (g ∘ (c x).symm) y v =
          L (iteratedFDeriv ℝ k (f ∘ (c x).symm) y v)) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  apply Globalization.exists_global_motion_of_dense_charts directions c hx hc
    (f.contMDiff.of_le (by simp)) (g.contMDiff.of_le (by simp)) hd hspan
  intro x hxD
  obtain ⟨U, hU, hxU, hUt, hmatch⟩ := hm x hxD
  exact exists_local_motion_of_pointwise_matches_chart directions f g hmetric
    (c x) (hx x) (hc x) hU hxU hUt (hspan x) hmatch

end GenericRigidity.LocalRigidity
