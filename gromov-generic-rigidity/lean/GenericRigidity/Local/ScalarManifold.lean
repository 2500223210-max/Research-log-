module

public import GenericRigidity.Local.ScalarTarget
public import GenericRigidity.Pullback.Coordinates
public import GenericRigidity.Topology.Neighborhoods

/-! A regular scalar-valued map and a comparison with the same pullback
metric differ by one signed translation on a manifold neighborhood. -/

@[expose] public noncomputable section
namespace GenericRigidity.Local.ScalarManifold

open ChartedSpace Set Filter
open scoped Manifold ContDiff Topology

variable {E M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace M]
  [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M]

local notation "I" => 𝓘(ℝ,E)
local notation "S" => C^∞⟮I,M;𝓘(ℝ),ℝ⟯

theorem local_signed_motion_in_chart (f g : S) (hfg : pullbackMetric f = pullbackMetric g)
    (x : M) (hn : mvfderiv I f x ≠ 0) (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas I ∞ M) (hx : x ∈ e.source) :
    ∃ ε b : ℝ, (ε = 1 ∨ ε = -1) ∧ ∀ᶠ y in 𝓝 x, g y = ε * f y + b := by
  have ht := e.map_source hx
  have hdiff : e.MDifferentiable I I :=
    ⟨fun y hy => ((contMDiffAt_of_mem_maximalAtlas he hy).mdifferentiableAt (by simp)).mdifferentiableWithinAt,
     fun y hy => ((contMDiffAt_symm_of_mem_maximalAtlas he hy).mdifferentiableAt (by simp)).mdifferentiableWithinAt⟩
  have hreg : fderiv ℝ ((f : M → ℝ) ∘ e.symm) (e x) ≠ 0 := by
    intro hz
    apply hn
    have hzero : mvfderiv I f (e.symm (e x)) = 0 := by
      apply ContinuousLinearMap.ext
      intro v
      obtain ⟨w,rfl⟩ := hdiff.symm.mfderiv_surjective ht v
      have h := mvfderiv_comp_apply (e x) (f.contMDiff.mdifferentiableAt (by simp))
        (hdiff.mdifferentiableAt_symm ht) w
      rw [mvfderiv_eq_fderiv, hz] at h
      exact h.symm
    rwa [e.left_inv hx] at hzero
  have hm := (pullbackMetric_eq_iff_chart_inner g f).mp hfg.symm e he
  obtain ⟨r,hr,_,ε,b,hε,hb⟩ := ScalarTarget.local_motion_of_fderiv_products
    e.open_target ht (Whitney.contDiffOn_inChart f e he) (Whitney.contDiffOn_inChart g e he)
    (fun y hy v w => by simpa only [Real.inner_apply, Function.comp_def] using hm y hy v w) hreg
  refine ⟨ε,b,hε,?_⟩
  filter_upwards [(e.continuousAt hx).tendsto (Metric.ball_mem_nhds (e x) hr),
    e.open_source.mem_nhds hx] with y hy hys
  simpa only [e.left_inv hys] using hb (e y) hy

theorem local_signed_motion (f g : S) (hfg : pullbackMetric f = pullbackMetric g)
    (x : M) (hn : mvfderiv I f x ≠ 0) :
    ∃ ε b : ℝ, (ε = 1 ∨ ε = -1) ∧ ∀ᶠ y in 𝓝 x, g y = ε * f y + b :=
  local_signed_motion_in_chart f g hfg x hn (chartAt E x)
    (IsManifold.subset_maximalAtlas (chart_mem_atlas E x)) (mem_chart_source E x)

end GenericRigidity.Local.ScalarManifold
