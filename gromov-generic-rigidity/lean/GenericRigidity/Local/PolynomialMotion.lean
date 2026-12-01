module

public import GenericRigidity.Local.FiniteJetConditions
public import GenericRigidity.Local.CoordinateFrame
public import GenericRigidity.Exceptional.TotalDerivative
public import GenericRigidity.Pullback.Coordinates

@[expose] public section
noncomputable section
universe u v
namespace GenericRigidity.Local

open Jets MvPolynomial Set
open scoped Topology Manifold ContDiff

/-- Every good jet of a smooth map to the maximal Euclidean target gives a genuine
local motion for every competitor with the same standard pullback metric. -/
theorem exists_maximalTarget_localMotionPolynomial (n : ℕ) (hn : 2 ≤ n) :
    let N := n*(n+1)/2-1
    let H := EuclideanSpace ℝ (Fin N)
    let t := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin N => ℝ)
    ∃ (s : ℕ) (R : MvPolynomial (JetVariable n N s) ℝ), 2+(n-2+2) ≤ s ∧ R ≠ 0 ∧
      ∀ {E : Type u} {M : Type v} [NormedAddCommGroup E] [NormedSpace ℝ E]
        [TopologicalSpace M] [ChartedSpace E M],
        ∀ (c : E ≃L[ℝ] (Fin n → ℝ))
          (f g : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,H), H⟯), pullbackMetric g = pullbackMetric f →
          ∀ (e : OpenPartialHomeomorph M E) {x : M}, x ∈ e.source →
          ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,E) ∞ e.symm e.target →
          eval (Function.uncurry (jetAt s (t ∘ (f ∘ e.symm) ∘ c.symm) (c (e x)))) R ≠ 0 →
          ∃ Q : H ≃ₗᵢ[ℝ] H, ∃ b : H, (g : M → H) =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  dsimp only
  obtain ⟨s,R,hs,hR,hgood⟩ := exists_maximalTargetScalarJetPolynomial n hn
  refine ⟨s,R,hs,hR,?_⟩
  intro E M _ _ _ _ c f g hm e x hx he hRx
  let N := n*(n+1)/2-1
  let t := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin N => ℝ)
  let U := c.symm ⁻¹' e.target
  have ho : IsOpen U := e.open_target.preimage c.symm.continuous
  have hxU : c (e x) ∈ U := by simpa [U] using e.map_source hx
  let F := t ∘ (f ∘ e.symm) ∘ c.symm
  let G := t ∘ (g ∘ e.symm) ∘ c.symm
  have hF : ContDiffOn ℝ ∞ F U := ((f.contMDiff.comp_contMDiffOn he).contDiffOn.comp_continuousLinearMap
    c.symm.toContinuousLinearMap).continuousLinearMap_comp t.toContinuousLinearMap
  have hG : ContDiffOn ℝ ∞ G U := ((g.contMDiff.comp_contMDiffOn he).contDiffOn.comp_continuousLinearMap
    c.symm.toContinuousLinearMap).continuousLinearMap_comp t.toContinuousLinearMap
  let V := U ∩ (fun z => eval (Function.uncurry (jetAt s F z)) R) ⁻¹' ({0}ᶜ : Set ℝ)
  have hV : IsOpen V := (Exceptional.contDiffOn_eval_jetAt ho hF R).continuousOn.isOpen_inter_preimage
    ho isClosed_singleton.isOpen_compl
  have hxV : c (e x) ∈ V := ⟨hxU,hRx⟩
  obtain ⟨hdet, hspan⟩ := hgood hV (hF.mono inter_subset_left) (fun _ hz => hz.2)
  have hm' (i j : Fin n) : EqOn (smoothMetric F i j) (smoothMetric G i j) V := by
    intro z hz
    have hp := ((he.contMDiffAt (e.open_target.mem_nhds hz.1)).mdifferentiableAt (by simp)).comp z
      c.symm.differentiableAt.mdifferentiableAt
    exact coordinate_metric_eq_of_pullbackMetric_eq hm.symm hp i j
  have hJ := hspan (hG.mono inter_subset_left) hm'
  have hsub : c ⁻¹' V ⊆ e.target := by
    intro y hy
    simpa [U] using (show c y ∈ V from hy).1
  exact exists_local_motion_of_selectedDet_and_ordinary_jet_span_chart
    (Graph.modelRows (Graph.modelSourceEquiv n hn) (Graph.modelTargetEquiv n hn)) c t
    (by omega : 3 ≤ 2+(n-2+2))
    f g hm e hx he (hV.preimage c.continuous) hxV hsub (hdet _ hxV)
    (fun y hy j => hJ (c y) hy j)

end GenericRigidity.Local
