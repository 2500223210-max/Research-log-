module

public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Geometry.Manifold.ContMDiff.Atlas
public import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
public import Mathlib.Geometry.Manifold.MFDeriv.NormedSpace
public import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
public import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-! # Extending a zero derivative from a dense set -/

@[expose] public section

open Set Filter
open scoped Topology Manifold

namespace GenericRigidity.Gluing

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The coordinate derivative extends across the complement of a relatively dense set. -/
theorem fderiv_eq_zero_on_of_denseWithin {U s : Set E} {f : E → F}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 1 f U) (hs : U ⊆ closure (U ∩ s))
    (hz : ∀ x ∈ U ∩ s, fderiv ℝ f x = 0) : EqOn (fderiv ℝ f) 0 U :=
  (show EqOn (fderiv ℝ f) 0 (U ∩ s) from hz).of_subset_closure
    (hf.continuousOn_fderiv_of_isOpen hU le_rfl) continuousOn_const inter_subset_left hs

/-- Local constancy in an open chart, without connectedness of its target. -/
theorem eventually_eq_of_denseWithin_fderiv_zero {U s : Set E} {f : E → F}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 1 f U) (hs : U ⊆ closure (U ∩ s))
    (hz : ∀ x ∈ U ∩ s, fderiv ℝ f x = 0) {x : E} (hx : x ∈ U) :
    ∀ᶠ y in 𝓝 x, f y = f x := by
  have ho := hU.isOpen_inter_preimage_of_fderiv_eq_zero (hf.differentiableOn one_ne_zero)
    (fderiv_eq_zero_on_of_denseWithin hU hf hs hz) {f x}
  filter_upwards [ho.mem_nhds (show x ∈ U ∩ f ⁻¹' {f x} from ⟨hx, rfl⟩)] with y hy
  exact hy.2

variable {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) 1 M]
  {s : Set M} {f : M → F}

/-- A C¹ vector-valued map on a boundaryless manifold is locally constant if its
manifold derivative vanishes on a dense set. -/
theorem isLocallyConstant_of_dense_mfderiv_zero
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hs : Dense s)
    (hz : ∀ x ∈ s, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) : IsLocallyConstant f := by
  apply (IsLocallyConstant.iff_eventually_eq f).2
  intro x
  let e := chartAt E x
  have hx : x ∈ e.source := mem_chart_source E x
  have he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 1 e.symm e.target := contMDiffOn_chart_symm
  have hc := (hf.comp_contMDiffOn he).contDiffOn
  have hd : e.target ⊆ closure (e.target ∩ e.symm ⁻¹' s) := by
    intro z hz'
    apply e.open_target.inter_closure
    refine ⟨hz', ?_⟩
    have h : z ∈ e.symm.source ∩ e.symm ⁻¹' closure s := ⟨hz', hs _⟩
    rw [e.symm.preimage_closure] at h
    exact h.2
  have hzero : ∀ z ∈ e.target ∩ e.symm ⁻¹' s, fderiv ℝ (f ∘ e.symm) z = 0 := by
    intro z hz'
    have he' := (he z hz'.1).contMDiffAt (e.open_target.mem_nhds hz'.1)
    have h := mfderiv_comp z (hf.mdifferentiable one_ne_zero (e.symm z))
      (he'.mdifferentiableAt one_ne_zero)
    rw [hz _ hz'.2, ContinuousLinearMap.zero_comp] at h
    rw [mfderiv_eq_fderiv] at h
    exact h
  have hl := eventually_eq_of_denseWithin_fderiv_zero e.open_target hc hd hzero (e.map_source hx)
  filter_upwards [(e.continuousAt hx).tendsto.eventually hl, e.open_source.mem_nhds hx]
    with y hy hy'
  simpa only [Function.comp_apply, e.left_inv hx, e.left_inv hy'] using hy

omit [IsManifold 𝓘(ℝ, E) 1 M] in
/-- Eventual constancy makes the manifold derivative vanish at the point. -/
theorem mfderiv_zero_of_eventually_const {x : M} {a : F}
    (h : f =ᶠ[𝓝 x] fun _ => a) : mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0 := by
  rw [h.mfderiv_eq, mfderiv_const, ContinuousLinearMap.comp_zero]

/-- A C¹ field which agrees with a constant germ at every good point of a dense
set is locally constant on the entire manifold. The constants may vary with the point. -/
theorem isLocallyConstant_of_dense_eventually_const
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hs : Dense s)
    (hc : ∀ x ∈ s, ∃ a : F, f =ᶠ[𝓝 x] fun _ => a) : IsLocallyConstant f := by
  apply isLocallyConstant_of_dense_mfderiv_zero hf hs
  intro x hx
  obtain ⟨_, ha⟩ := hc x hx
  exact mfderiv_zero_of_eventually_const ha

/-- The extended derivative at each point of the manifold. -/
theorem mfderiv_zero_of_dense_mfderiv_zero
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hs : Dense s)
    (hz : ∀ x ∈ s, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) (x : M) :
    mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0 :=
  mfderiv_zero_of_eventually_const
    ((IsLocallyConstant.iff_eventually_eq f).1 (isLocallyConstant_of_dense_mfderiv_zero hf hs hz) x)

/-- Pairwise equality avoids a nonemptiness assumption on the source. -/
theorem eq_of_dense_mfderiv_zero [PreconnectedSpace M]
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hs : Dense s)
    (hz : ∀ x ∈ s, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) (x y : M) : f x = f y :=
  (isLocallyConstant_of_dense_mfderiv_zero hf hs hz).apply_eq_of_preconnectedSpace x y

end GenericRigidity.Gluing
