module

public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
public import Mathlib.Topology.LocallyConstant.Basic

/-! # Extending fields across the exceptional set

These local calculus and gluing statements apply to the extension step of the
paper once smooth frame fields have been constructed. -/

public section

open Set Filter
open scoped Topology Manifold ContDiff

namespace GenericRigidity

section Topology

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {U good : Set X} {f g : X → Y}

/-- Continuous fields agreeing on the good points agree throughout an open patch. -/
theorem eqOn_of_dense_inter_open [T2Space Y] (hd : Dense good) (hU : IsOpen U)
    (hf : ContinuousOn f U) (hg : ContinuousOn g U) (he : EqOn f g (U ∩ good)) :
    EqOn f g U :=
  he.of_subset_closure hf hg inter_subset_left (hd.open_subset_closure_inter hU)

/-- A closed constraint satisfied on the good points persists throughout the patch. -/
theorem mapsTo_of_dense_inter_open {C : Set Y} (hd : Dense good) (hU : IsOpen U)
    (hf : ContinuousOn f U) (hc : IsClosed C) (h : MapsTo f (U ∩ good) C) :
    MapsTo f U C := by
  intro x hx
  rw [← hc.closure_eq]
  exact ((hf x hx).mono inter_subset_left).mem_closure (hd.open_subset_closure_inter hU hx) h

end Topology

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

section Euclidean

variable {U good : Set E} {f : E → F}

/-- For a C¹ field, zero derivative on dense good points implies zero derivative everywhere
in the open domain. -/
theorem fderiv_eq_zero_of_dense (hU : IsOpen U) (hd : Dense good) (hf : ContDiffOn ℝ 1 f U)
    (h : EqOn (fderiv ℝ f) 0 (U ∩ good)) : EqOn (fderiv ℝ f) 0 U :=
  eqOn_of_dense_inter_open hd hU (hf.continuousOn_fderiv_of_isOpen hU le_rfl)
    continuousOn_const h

/-- A single value works on the entire preconnected open domain, including its bad points. -/
theorem exists_const_of_dense_fderiv_zero (hU : IsOpen U) (hconn : IsPreconnected U)
    (hd : Dense good) (hf : ContDiffOn ℝ 1 f U) (h : EqOn (fderiv ℝ f) 0 (U ∩ good)) :
    ∃ a, ∀ x ∈ U, f x = a :=
  hU.exists_is_const_of_fderiv_eq_zero hconn (hf.differentiableOn one_ne_zero)
    (fderiv_eq_zero_of_dense hU hd hf h)

end Euclidean

section Manifold

variable {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) 1 M]
  {f : M → F} {good : Set M}

/-- On a boundaryless manifold, a C¹ field which is locally constant near every good point
of a dense set is locally constant everywhere. -/
theorem isLocallyConstant_of_dense_eventuallyEq (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f)
    (hd : Dense good) (h : ∀ x ∈ good, ∀ᶠ y in 𝓝 x, f y = f x) : IsLocallyConstant f := by
  apply (IsLocallyConstant.iff_eventually_eq f).2
  intro x
  let e := chartAt E x
  let v := f ∘ e.symm
  have hx : x ∈ e.source := mem_chart_source _ _
  have hv : ContDiffOn ℝ 1 v e.target := by
    simpa [v, e, extChartAt_model_space_eq_id, extChartAt_target, extChartAt_coe_symm]
      using (contMDiff_iff.mp hf).2 x (0 : F)
  have hclosure : e.target ⊆ closure (e.target ∩ e.symm ⁻¹' good) := by
    intro z hz
    apply e.open_target.inter_closure
    refine ⟨hz, ?_⟩
    have hz' : z ∈ e.symm.source ∩ e.symm ⁻¹' closure good := ⟨hz, hd _⟩
    rw [e.symm.preimage_closure] at hz'
    exact hz'.2
  have hder : EqOn (fderiv ℝ v) 0 (e.target ∩ e.symm ⁻¹' good) := by
    intro z hz
    have hev : v =ᶠ[𝓝 z] fun _ ↦ f (e.symm z) :=
      (e.continuousAt_symm hz.1).tendsto.eventually (h _ hz.2)
    simpa using hev.fderiv_eq (𝕜 := ℝ)
  have hall := hder.of_subset_closure (hv.continuousOn_fderiv_of_isOpen e.open_target le_rfl)
    continuousOn_const inter_subset_left hclosure
  have hopen := e.open_target.isOpen_inter_preimage_of_fderiv_eq_zero
    (hv.differentiableOn one_ne_zero) hall {f x}
  have hmem : e x ∈ e.target ∩ v ⁻¹' {f x} := ⟨e.map_source hx, by simp [v, e.left_inv hx]⟩
  filter_upwards [(e.continuousAt hx).tendsto.eventually (hopen.mem_nhds hmem),
    e.open_source.mem_nhds hx] with y hy hys
  simpa [v, e.left_inv hys] using hy.2

/-- Connectedness turns the extended locally constant field into one global constant. -/
theorem exists_const_of_dense_eventuallyEq [PreconnectedSpace M]
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hd : Dense good)
    (h : ∀ x ∈ good, ∀ᶠ y in 𝓝 x, f y = f x) : ∃ a, f = Function.const M a :=
  (isLocallyConstant_of_dense_eventuallyEq hf hd h).exists_eq_const

/-- C¹ fields on an open cover with compatible values on dense overlaps glue to a
single constant, provided each field is locally constant around the good points. -/
theorem exists_const_of_dense_compatible_fields [PreconnectedSpace M] {ι : Type*}
    (U : ι → Set M) (a : ι → M → F) (hU : ∀ i, IsOpen (U i))
    (hcover : ∀ x, ∃ i, x ∈ U i) (hd : Dense good)
    (hreg : ∀ i, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) 1 (a i) (U i))
    (hagree : ∀ i j, EqOn (a i) (a j) ((U i ∩ U j) ∩ good))
    (hlocal : ∀ i x, x ∈ U i ∩ good → ∀ᶠ y in 𝓝 x, a i y = a i x) :
    ∃ c, ∀ i x, x ∈ U i → a i x = c := by
  classical
  choose index hindex using hcover
  let A (x : M) := a (index x) x
  have overlap (i j : ι) : EqOn (a i) (a j) (U i ∩ U j) :=
    eqOn_of_dense_inter_open hd ((hU i).inter (hU j))
      ((hreg i).continuousOn.mono inter_subset_left)
      ((hreg j).continuousOn.mono inter_subset_right) (hagree i j)
  have matchOn (i : ι) : EqOn A (a i) (U i) :=
    fun y hy ↦ overlap (index y) i ⟨hindex y, hy⟩
  have germ (i : ι) (x : M) (hx : x ∈ U i) : A =ᶠ[𝓝 x] a i := by
    filter_upwards [(hU i).mem_nhds hx] with y hy using matchOn i hy
  have hA : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 A := fun x ↦
    ((hreg (index x)).contMDiffAt ((hU _).mem_nhds (hindex x))).congr_of_eventuallyEq
      (germ _ x (hindex x))
  obtain ⟨c, hc⟩ := exists_const_of_dense_eventuallyEq hA hd
    (fun x hx ↦ (germ _ x (hindex x)).trans (hlocal _ x ⟨hindex x, hx⟩))
  exact ⟨c, fun i x hx ↦ (matchOn i hx).symm.trans (congrFun hc x)⟩

/-- Once C¹ frame fields have been constructed and identified with local motions
on the good points, a single ambient motion works everywhere. -/
theorem exists_motion_of_dense_local_fields [PreconnectedSpace M] {ι : Type*} {g : M → F}
    (U : ι → Set M) (a : ι → M → F →L[ℝ] F) (hU : ∀ i, IsOpen (U i))
    (hcover : ∀ x, ∃ i, x ∈ U i) (hd : Dense good)
    (hreg : ∀ i, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F →L[ℝ] F) 1 (a i) (U i))
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 g)
    (hgood : ∀ x ∈ good, ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
      (∀ᶠ y in 𝓝 x, g y = Q (f y) + b) ∧
      ∀ i, x ∈ U i → ∀ᶠ y in 𝓝 x, a i y = Q.toLinearIsometry.toContinuousLinearMap) :
    ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x, g x = Q (f x) + b := by
  classical
  obtain hM | hM := isEmpty_or_nonempty M
  · exact ⟨LinearIsometryEquiv.refl ℝ F, 0, isEmptyElim⟩
  obtain ⟨A, hA⟩ := exists_const_of_dense_compatible_fields U a hU hcover hd hreg
    (fun i j x hx ↦ by
      obtain ⟨_, _, _, hQ⟩ := hgood x hx.2
      exact ((hQ i hx.1.1).self_of_nhds).trans (hQ j hx.1.2).self_of_nhds.symm)
    (fun i x hx ↦ by
      obtain ⟨_, _, _, hQ⟩ := hgood x hx.2
      exact (hQ i hx.1).mono fun y hy ↦ hy.trans (hQ i hx.1).self_of_nhds.symm)
  obtain ⟨x₀, hx₀⟩ := hd.nonempty
  obtain ⟨Q, _, _, hQ⟩ := hgood x₀ hx₀
  obtain ⟨i₀, hi₀⟩ := hcover x₀
  have hAQ : A = Q.toLinearIsometry.toContinuousLinearMap :=
    (hA i₀ x₀ hi₀).symm.trans (hQ i₀ hi₀).self_of_nhds
  let r (x : M) := g x - A (f x)
  have hr : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 r :=
    ((ContinuousLinearMap.fst ℝ F F - ContinuousLinearMap.snd ℝ F F).contMDiff).comp
      (hg.prodMk_space (A.contMDiff.comp hf))
  obtain ⟨b, hb⟩ := exists_const_of_dense_eventuallyEq hr hd (fun x hx ↦ by
    obtain ⟨Q', b', he, hm⟩ := hgood x hx
    obtain ⟨i, hi⟩ := hcover x
    have hlocal : A = Q'.toLinearIsometry.toContinuousLinearMap :=
      (hA i x hi).symm.trans (hm i hi).self_of_nhds
    have he' : ∀ᶠ y in 𝓝 x, r y = b' := he.mono fun y hy ↦ by simp [r, hlocal, hy]
    exact he'.mono fun y hy ↦ hy.trans he'.self_of_nhds.symm)
  refine ⟨Q, b, fun x ↦ ?_⟩
  have hb' : g x - Q (f x) = b := by simpa [r, hAQ] using congrFun hb x
  rw [sub_eq_iff_eq_add] at hb'
  simpa [add_comm] using hb'

end Manifold

end GenericRigidity
