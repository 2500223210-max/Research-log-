module

public import Mathlib.Analysis.Calculus.ImplicitContDiff
public import Mathlib.Topology.MetricSpace.HausdorffDimension
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Regular level sets in finite-dimensional real normed spaces -/

@[expose] public section

open Set Filter Module MeasureTheory TopologicalSpace
open scoped Topology ContDiff ENNReal

namespace GenericRigidity.Exceptional

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F] {f : E → F} {x : E}

/-- A genuine surjective derivative straightens the map to a first projection
in coordinates whose inverse has the same differentiability class at the basepoint. -/
theorem exists_regular_level_chart {k : WithTop ℕ∞} (hk : k ≠ 0) (hf : ContDiffAt ℝ k f x)
    (hd : Function.Surjective (fderiv ℝ f x)) :
    ∃ e : OpenPartialHomeomorph E (F × (fderiv ℝ f x).ker),
      x ∈ e.source ∧ e x = (f x, 0) ∧ (∀ y, (e y).1 = f y) ∧
      ContDiffAt ℝ k e x ∧ ContDiffAt ℝ k e.symm (f x, 0) := by
  classical
  let := FiniteDimensional.completeSpace ℝ E
  let := FiniteDimensional.completeSpace ℝ F
  let D := fderiv ℝ f x
  have hD : D.range = ⊤ := LinearMap.range_eq_top.mpr hd
  let hker := D.ker_closedComplemented_of_finiteDimensional_range
  let H := hf.hasStrictFDerivAt_fderiv hk
  let p : ImplicitFunctionData ℝ E F D.ker :=
    { leftFun := f
      leftDeriv := D
      rightFun := fun y => Classical.choose hker (y - x)
      rightDeriv := Classical.choose hker
      pt := x
      hasStrictFDerivAt_leftFun := H
      hasStrictFDerivAt_rightFun :=
        (Classical.choose hker).comp_hasStrictFDerivAt ((hasStrictFDerivAt_id x).sub_const x)
      range_leftDeriv := hD
      range_rightDeriv := LinearMap.range_eq_of_proj (Classical.choose_spec hker)
      isCompl_ker := LinearMap.isCompl_of_proj (Classical.choose_spec hker) }
  have hright : ContDiffAt ℝ k p.rightFun p.pt :=
    (Classical.choose hker).contDiff.contDiffAt.comp x (contDiffAt_id.sub contDiffAt_const)
  have hbase : p.prodFun p.pt = (f x, 0) := by
    rw [ImplicitFunctionData.prodFun_apply]
    change (f x, Classical.choose hker (x - x)) = _
    simp
  have hforward : (p.toOpenPartialHomeomorph : E → F × D.ker) = fun y => (f y, p.rightFun y) :=
    funext fun y => p.toOpenPartialHomeomorph_apply y
  have hback : (p.toOpenPartialHomeomorph.symm : F × D.ker → E) =
      Function.uncurry p.implicitFunction :=
    funext fun y => (p.implicitFunction_apply (x := y.1) (y := y.2)).symm
  refine ⟨p.toOpenPartialHomeomorph, p.pt_mem_toOpenPartialHomeomorph_source, ?_, ?_, ?_, ?_⟩
  · rw [p.toOpenPartialHomeomorph_coe]
    exact hbase
  · intro y
    rw [p.toOpenPartialHomeomorph_apply]
  · rw [hforward]
    exact hf.prodMk hright
  · rw [hback, ← hbase]
    exact ImplicitFunctionData.contDiffAt_implicitFunction (φ := p) hf hright hk

/-- Near a regular point the fiber is contained in the Lipschitz image of a
neighborhood in the kernel. The parameter space has the expected codimension. -/
theorem exists_lipschitz_regular_level_patch (hf : ContDiffAt ℝ 1 f x)
    (hd : Function.Surjective (fderiv ℝ f x)) :
    ∃ U ∈ 𝓝 x, ∃ V ∈ 𝓝 (0 : (fderiv ℝ f x).ker), ∃ g : (fderiv ℝ f x).ker → E,
      (∃ K, LipschitzOnWith K g V) ∧ U ∩ f ⁻¹' {f x} ⊆ g '' V := by
  obtain ⟨e, hx, he, hfst, _, hs⟩ := exists_regular_level_chart one_ne_zero hf hd
  let g := fun z : (fderiv ℝ f x).ker => e.symm (f x, z)
  have hg : ContDiffAt ℝ 1 g 0 :=
    hs.comp 0 (contDiffAt_const.prodMk contDiffAt_id)
  obtain ⟨K, V, hV, hLip⟩ := hg.exists_lipschitzOnWith
  have hproj : ContinuousAt (fun y => (e y).2) x := (e.continuousAt hx).snd
  have hV' : V ∈ 𝓝 (e x).2 := by simpa only [he] using hV
  refine ⟨e.source ∩ (fun y => (e y).2) ⁻¹' V,
    inter_mem (e.open_source.mem_nhds hx) (hproj.preimage_mem_nhds hV'),
    V, hV, g, ⟨K, hLip⟩, ?_⟩
  rintro y ⟨⟨hy, hyV⟩, hyf⟩
  have hfy : f y = f x := hyf
  refine ⟨(e y).2, hyV, ?_⟩
  change e.symm (f x, (e y).2) = y
  rw [← hfy, ← hfst y, Prod.mk.eta, e.left_inv hy]

/-- Any subset of a regular level has the expected upper bound on its Hausdorff
dimension, including when the subset is nonclosed or not a manifold itself. -/
theorem dimH_regular_level_le {S : Set E} {b : F} (hlevel : ∀ x ∈ S, f x = b)
    (hf : ∀ x ∈ S, ContDiffAt ℝ 1 f x)
    (hd : ∀ x ∈ S, Function.Surjective (fderiv ℝ f x)) :
    dimH S ≤ (finrank ℝ E - finrank ℝ F : ℕ) := by
  classical
  have hloc (x : E) (hx : x ∈ S) : ∃ U ∈ 𝓝[S] x, dimH U ≤ (finrank ℝ E - finrank ℝ F : ℕ) := by
    obtain ⟨U, hU, V, _, g, ⟨K, hK⟩, hsub⟩ := exists_lipschitz_regular_level_patch (hf x hx) (hd x hx)
    refine ⟨U ∩ S, inter_mem (mem_nhdsWithin_of_mem_nhds hU) self_mem_nhdsWithin, ?_⟩
    have hdim := (fderiv ℝ f x).toLinearMap.finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.mpr (hd x hx), finrank_top] at hdim
    have ht : finrank ℝ (fderiv ℝ f x).ker = finrank ℝ E - finrank ℝ F := by omega
    calc
      dimH (U ∩ S) ≤ dimH (g '' V) := dimH_mono (fun y hy =>
        hsub ⟨hy.1, (hlevel y hy.2).trans (hlevel x hx).symm⟩)
      _ ≤ dimH V := hK.dimH_image_le
      _ ≤ dimH (univ : Set (fderiv ℝ f x).ker) := dimH_mono (subset_univ _)
      _ = _ := by rw [Real.dimH_univ_eq_finrank, ht]
  choose! U hU hdim using hloc
  obtain ⟨t, ht, hc, hcover⟩ := countable_cover_nhdsWithin hU
  apply (dimH_mono hcover).trans
  rw [dimH_bUnion hc]
  exact iSup₂_le fun x hx => hdim x (ht hx)

end GenericRigidity.Exceptional
