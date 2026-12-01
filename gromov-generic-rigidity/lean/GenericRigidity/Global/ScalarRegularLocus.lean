module

public import GenericRigidity.Global.FrameFields
public import GenericRigidity.Pullback

/-! Density of nonzero scalar differentials under spanning by the first two derivatives. -/

public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity

variable {E M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]

theorem dense_scalar_regular_of_spanning_derivatives (f : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ), ℝ⟯)
    (hspan : ∀ p : M, Submodule.span ℝ (range (fun d : E ⊕ E × E ↦
      directionalColumn d ((f : M → ℝ) ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤) :
    Dense {x : M | mvfderiv 𝓘(ℝ,E) f x ≠ 0} := by
  classical
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨p,hp⟩
  by_contra hnone
  have hz (y : M) (hy : y ∈ U) : mvfderiv 𝓘(ℝ,E) f y = 0 := by
    by_contra hn
    exact hnone ⟨y,hy,hn⟩
  let e := chartAt E p
  have hp' : p ∈ e.source := mem_chart_source E p
  have ht : e p ∈ e.target := e.map_source hp'
  have htend : Tendsto e.symm (𝓝 (e p)) (𝓝 p) := by
    simpa only [e.left_inv hp'] using (e.continuousAt_symm ht).tendsto
  have he : ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,E) ∞ e.symm e.target := contMDiffOn_chart_symm
  have hfirst (v : E) : (fun z => fderiv ℝ ((f : M → ℝ) ∘ e.symm) z v) =ᶠ[𝓝 (e p)] 0 := by
    filter_upwards [htend.eventually (hU.mem_nhds hp), e.open_target.mem_nhds ht] with z hzU hzt
    have hc := mvfderiv_comp_apply z (f.contMDiff.mdifferentiableAt (by simp))
      ((he.contMDiffAt (e.open_target.mem_nhds hzt)).mdifferentiableAt (by simp))
      ((NormedSpace.fromTangentSpace (𝕜 := ℝ) z).symm v)
    rw [mvfderiv_eq_fderiv, hz _ hzU] at hc
    exact hc
  have hcols (d : E ⊕ E × E) :
      directionalColumn d ((f : M → ℝ) ∘ e.symm) (e p) = 0 := by
    rcases d with v | ⟨v,w⟩
    · exact (hfirst v).eq_of_nhds
    · change fderiv ℝ _ (e p) w = 0
      rw [(hfirst v).fderiv_eq (𝕜 := ℝ), fderiv_zero]
      rfl
  have hle : Submodule.span ℝ (range (fun d : E ⊕ E × E ↦
      directionalColumn d ((f : M → ℝ) ∘ e.symm) (e p))) ≤ ⊥ := by
    apply Submodule.span_le.mpr
    rintro _ ⟨d,rfl⟩
    exact hcols d
  rw [show Submodule.span ℝ (range (fun d : E ⊕ E × E ↦
    directionalColumn d ((f : M → ℝ) ∘ e.symm) (e p))) = ⊤ from hspan p] at hle
  exact bot_ne_top (top_unique hle)

end GenericRigidity
