module

public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Geometry.Manifold.ContMDiff.Atlas
public import Mathlib.Geometry.Manifold.MFDeriv.NormedSpace

/-! # Constancy from dense first-order data

A recovered matrix field need only be constantly equal to a motion on germs at the
good points. Its continuous derivative and the mean-value theorem extend this local
constancy across the exceptional set. On a boundaryless manifold the argument runs
in the open target of each ordinary chart.
-/

public section

open Set Filter
open scoped Topology Manifold

namespace GenericRigidity.Globalization

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Vanishing on a relatively dense subset extends to the whole open coordinate domain. -/
theorem fderiv_eq_zero_of_denseOn {f : E → F} {U D : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 1 f U)
    (hDU : D ⊆ U) (hd : U ⊆ closure D) (hz : D.EqOn (fderiv ℝ f) 0) :
    U.EqOn (fderiv ℝ f) 0 :=
  hz.of_subset_closure (hf.continuousOn_fderiv_of_isOpen hU le_rfl)
    continuousOn_const hDU hd

/-- The constant exists even if the preconnected coordinate domain is empty. -/
theorem exists_const_of_fderiv_eq_zero_denseOn {f : E → F} {U D : Set E}
    (hU : IsOpen U) (hc : IsPreconnected U) (hf : ContDiffOn ℝ 1 f U)
    (hDU : D ⊆ U) (hd : U ⊆ closure D) (hz : D.EqOn (fderiv ℝ f) 0) :
    ∃ c, ∀ x ∈ U, f x = c :=
  hU.exists_is_const_of_fderiv_eq_zero hc hf.differentiableOn_one
    (fderiv_eq_zero_of_denseOn hU hf hDU hd hz)

private theorem eventually_eq_of_fderiv_eq_zeroOn {f : E → F} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 1 f U) (hz : U.EqOn (fderiv ℝ f) 0)
    {x : E} (hx : x ∈ U) : ∀ᶠ y in 𝓝 x, f y = f x := by
  have hopen := hU.isOpen_inter_preimage_of_fderiv_eq_zero hf.differentiableOn_one hz {f x}
  filter_upwards [hopen.mem_nhds (show x ∈ U ∩ f ⁻¹' {f x} from ⟨hx, rfl⟩)] with y hy
  exact hy.2

/-- Ambient local constancy on the good germs suffices; the open set may be disconnected. -/
theorem eventually_eq_of_locally_constant_denseOn {f : E → F} {U D : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 1 f U) (hd : U ⊆ closure D)
    (hloc : ∀ x ∈ U ∩ D, ∀ᶠ y in 𝓝 x, f y = f x) {x : E} (hx : x ∈ U) :
    ∀ᶠ y in 𝓝 x, f y = f x := by
  apply eventually_eq_of_fderiv_eq_zeroOn hU hf _ hx
  apply fderiv_eq_zero_of_denseOn hU hf inter_subset_left (fun x hx ↦ hU.inter_closure ⟨hx, hd hx⟩)
  intro y hy
  have h : f =ᶠ[𝓝 y] fun _ ↦ f y := hloc y hy
  simpa using h.fderiv_eq (𝕜 := ℝ)

variable {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) 1 M]

/-- In an open manifold domain, vanishing of the intrinsic derivative on dense good
points implies actual local constancy at every point of the domain. -/
theorem eventually_eq_of_mfderiv_eq_zero_denseOn {f : M → F} {U D : Set M}
    (hU : IsOpen U) (hf : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f U) (hd : U ⊆ closure D)
    (hz : ∀ x ∈ U ∩ D, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) {x : M} (hxU : x ∈ U) :
    ∀ᶠ y in 𝓝 x, f y = f x := by
  let e := chartAt E x
  have hx : x ∈ e.source := mem_chart_source E x
  have he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 1 e.symm e.target :=
    contMDiffOn_chart_symm
  let V := e.target ∩ e.symm ⁻¹' U
  have hV : IsOpen V := e.symm.continuousOn.isOpen_inter_preimage e.open_target hU
  have hchart : ContDiffOn ℝ 1 (f ∘ e.symm) V :=
    (hf.comp (he.mono inter_subset_left) (fun _ hy ↦ hy.2)).contDiffOn
  have hd' : V ⊆ closure (e.symm ⁻¹' D) := by
    intro y hy
    have h : y ∈ e.symm.source ∩ e.symm ⁻¹' closure D := ⟨hy.1, hd hy.2⟩
    rw [e.symm.preimage_closure D] at h
    exact h.2
  have hzero : V.EqOn (fderiv ℝ (f ∘ e.symm)) 0 := by
    apply fderiv_eq_zero_of_denseOn hV hchart inter_subset_left
      (fun y hy ↦ hV.inter_closure ⟨hy, hd' hy⟩)
    intro y hy
    have he' := (he.contMDiffAt (e.open_target.mem_nhds hy.1.1)).mdifferentiableAt one_ne_zero
    have hf' := (hf.contMDiffAt (hU.mem_nhds hy.1.2)).mdifferentiableAt one_ne_zero
    have hcomp := mfderiv_comp y hf' he'
    rw [hz _ ⟨hy.1.2, hy.2⟩, ContinuousLinearMap.zero_comp, mfderiv_eq_fderiv] at hcomp
    exact hcomp
  have hxV : e x ∈ V := ⟨e.map_source hx, by simpa only [mem_preimage, e.left_inv hx] using hxU⟩
  have hp := eventually_eq_of_fderiv_eq_zeroOn hV hchart hzero hxV
  filter_upwards [(e.continuousAt hx).eventually hp, e.open_source.mem_nhds hx] with y hy hy'
  simpa only [Function.comp_apply, e.left_inv hy', e.left_inv hx] using hy

/-- The intrinsic derivative vanishes throughout the open manifold domain. -/
theorem mfderiv_eq_zero_of_denseOn {f : M → F} {U D : Set M}
    (hU : IsOpen U) (hf : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f U) (hd : U ⊆ closure D)
    (hz : ∀ x ∈ U ∩ D, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) {x : M} (hx : x ∈ U) :
    mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0 := by
  have h : f =ᶠ[𝓝 x] fun _ ↦ f x := eventually_eq_of_mfderiv_eq_zero_denseOn hU hf hd hz hx
  simpa using h.mfderiv_eq (I := 𝓘(ℝ, E)) (I' := 𝓘(ℝ, F))

/-- A C¹ vector-valued field on a boundaryless manifold is locally constant if its
manifold derivative vanishes on a dense set. -/
theorem isLocallyConstant_of_mfderiv_eq_zero_dense {f : M → F} {D : Set M}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hd : Dense D)
    (hz : ∀ x ∈ D, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) : IsLocallyConstant f :=
  (IsLocallyConstant.iff_eventually_eq _).2 fun _ ↦
    eventually_eq_of_mfderiv_eq_zero_denseOn isOpen_univ hf.contMDiffOn (fun x _ ↦ hd x)
      (fun x hx ↦ hz x hx.2) trivial

/-- A field which is constant near every good point has one value on a preconnected
boundaryless manifold, including the empty manifold. -/
theorem exists_const_of_locally_constant_dense [PreconnectedSpace M] {f : M → F} {D : Set M}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hd : Dense D)
    (hloc : ∀ x ∈ D, ∀ᶠ y in 𝓝 x, f y = f x) : ∃ c, ∀ x, f x = c := by
  have hlc := isLocallyConstant_of_mfderiv_eq_zero_dense hf hd (fun x hx ↦ by
    have h : f =ᶠ[𝓝 x] fun _ ↦ f x := hloc x hx
    simpa using h.mfderiv_eq (I := 𝓘(ℝ, E)) (I' := 𝓘(ℝ, F)))
  obtain ⟨c, hc⟩ := hlc.exists_eq_const
  exact ⟨c, fun x ↦ congrFun hc x⟩

end GenericRigidity.Globalization
