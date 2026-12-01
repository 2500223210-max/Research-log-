module

public import GenericRigidity.Global.DenseGluing
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Geometry.Manifold.ContMDiff.Atlas

/-! # Reconstruction from locally invertible frames

The paper's fields are obtained by composing the comparison frame with the
inverse source frame. The parameter space of a frame may differ from its target.
-/

@[expose] public section

open Set Filter
open scoped Topology Manifold ContDiff

namespace GenericRigidity

variable {K E F G : Type*}
  [NormedAddCommGroup K] [NormedSpace ℝ K] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- Candidate linear part of the motion recovered from a chosen frame. -/
noncomputable def reconstructedFrame (B : K →L[ℝ] F) (C : K →L[ℝ] G) : F →L[ℝ] G :=
  C.comp B.inverse

/-- Frame reconstruction recovers any linear operator carrying one frame to the other. -/
theorem reconstructedFrame_eq {B : K →L[ℝ] F} {C : K →L[ℝ] G} {Q : F →L[ℝ] G}
    (hB : B.IsInvertible) (hC : C = Q.comp B) : reconstructedFrame B C = Q := by
  subst C
  ext v
  exact congrArg Q (hB.self_apply_inverse v)

variable {M : Type*} [TopologicalSpace M] [ChartedSpace E M]

/-- The reconstructed field is as smooth as its frames wherever the source frame is invertible. -/
theorem contMDiffOn_reconstructedFrame [CompleteSpace K] {r : WithTop ℕ∞} {U : Set M}
    {B : M → K →L[ℝ] F} {C : M → K →L[ℝ] G}
    (hB : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, K →L[ℝ] F) r B U)
    (hC : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, K →L[ℝ] G) r C U)
    (hinv : ∀ x ∈ U, (B x).IsInvertible) :
    ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F →L[ℝ] G) r (fun x ↦ reconstructedFrame (B x) (C x)) U := by
  apply hC.clm_comp
  intro x hx
  exact (hinv x hx).contDiffAt_map_inverse.contMDiffAt.comp_contMDiffWithinAt x (hB x hx)

/-- The motion is global when local derivative frames transform by the good-point motions
and the source frame remains invertible throughout each patch. -/
theorem exists_motion_of_dense_frames [IsManifold 𝓘(ℝ, E) 1 M] [PreconnectedSpace M]
    [CompleteSpace K] {ι : Type*} {good : Set M} {f g : M → F}
    (U : ι → Set M) (B C : ι → M → K →L[ℝ] F)
    (hU : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i) (hd : Dense good)
    (hB : ∀ i, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, K →L[ℝ] F) 1 (B i) (U i))
    (hC : ∀ i, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, K →L[ℝ] F) 1 (C i) (U i))
    (hinv : ∀ i x, x ∈ U i → (B i x).IsInvertible)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 g)
    (hgood : ∀ x ∈ good, ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
      (∀ᶠ y in 𝓝 x, g y = Q (f y) + b) ∧
      ∀ i, x ∈ U i → ∀ᶠ y in 𝓝 x, C i y = Q.toLinearIsometry.toContinuousLinearMap.comp (B i y)) :
    ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x, g x = Q (f x) + b := by
  apply exists_motion_of_dense_local_fields U (fun i x ↦ reconstructedFrame (B i x) (C i x))
    hU hcover hd (fun i ↦ contMDiffOn_reconstructedFrame (hB i) (hC i) (hinv i)) hf hg
  intro x hx
  obtain ⟨Q, b, h, hm⟩ := hgood x hx
  refine ⟨Q, b, h, fun i hi ↦ ?_⟩
  filter_upwards [(hU i).mem_nhds hi, hm i hi] with y hy he
  exact reconstructedFrame_eq (hinv i y hy) he

/-- A fixed first directional derivative or a fixed derivative of a first directional derivative. -/
noncomputable def directionalColumn (d : E ⊕ E × E) (f : E → F) (x : E) : F :=
  match d with
  | .inl v => fderiv ℝ f x v
  | .inr (v, w) => fderiv ℝ (fun y ↦ fderiv ℝ f y v) x w

theorem contDiffOn_directionalColumn {U : Set E} (hU : IsOpen U) {f : E → F}
    (hf : ContDiffOn ℝ ∞ f U) (d : E ⊕ E × E) : ContDiffOn ℝ ∞ (directionalColumn d f) U := by
  have first {h : E → F} (hh : ContDiffOn ℝ ∞ h U) (v : E) :
      ContDiffOn ℝ ∞ (fun y ↦ fderiv ℝ h y v) U :=
    ((contDiffOn_infty_iff_fderiv_of_isOpen hU).mp hh).2.clm_apply contDiffOn_const
  cases d with
  | inl v => exact first hf v
  | inr vw => exact first (first hf vw.1) vw.2

/-- The linear part of a local affine isometry transports actual first and second derivatives. -/
theorem eventuallyEq_directionalColumn {f g : E → F} {x : E} (Q : F ≃ₗᵢ[ℝ] F) (b : F)
    (h : ∀ᶠ y in 𝓝 x, g y = Q (f y) + b) (d : E ⊕ E × E) :
    ∀ᶠ y in 𝓝 x, directionalColumn d g y = Q (directionalColumn d f y) := by
  have he : g =ᶠ[𝓝 x] fun y ↦ Q (f y) + b := h
  have first (v : E) : (fun y ↦ fderiv ℝ g y v) =ᶠ[𝓝 x] fun y ↦ Q (fderiv ℝ f y v) := by
    filter_upwards [he.fderiv (𝕜 := ℝ)] with y hy
    rw [hy, fderiv_add_const]
    exact congrArg (fun L : E →L[ℝ] F ↦ L v) Q.comp_fderiv
  cases d with
  | inl v => exact first v
  | inr vw =>
    filter_upwards [(first vw.1).fderiv (𝕜 := ℝ)] with y hy
    change fderiv ℝ (fun z ↦ fderiv ℝ g z vw.1) y vw.2 = _
    rw [hy]
    exact congrArg (fun L : E →L[ℝ] F ↦ L vw.2) Q.comp_fderiv

/-- Operator with the prescribed columns, acting on their real coefficients. -/
noncomputable def columnOperator {m : ℕ} (c : Fin m → F) : (Fin m → ℝ) →L[ℝ] F :=
  ∑ k, (ContinuousLinearMap.proj (R := ℝ) k).smulRight (c k)

@[simp] theorem columnOperator_apply {m : ℕ} (c : Fin m → F) (v : Fin m → ℝ) :
    columnOperator c v = ∑ k, v k • c k := by
  simp [columnOperator]

theorem exists_invertible_columnOperator [FiniteDimensional ℝ F] {ι : Type*} (v : ι → F)
    (hs : Submodule.span ℝ (range v) = ⊤) :
    ∃ sel : Fin (Module.finrank ℝ F) → ι, (columnOperator (v ∘ sel)).IsInvertible := by
  classical
  have hb := Submodule.exists_fun_fin_finrank_span_eq ℝ (range v)
  rw [hs, finrank_top] at hb
  obtain ⟨w, hw, hs', hi⟩ := hb
  choose sel hsel using hw
  let e := Module.Basis.mk hi hs'.ge
  refine ⟨sel, e.equivFun.symm.toContinuousLinearEquiv, ?_⟩
  ext a
  change e.equivFun.symm a = _
  simp [e, Function.comp_def, hsel]

/-- Selected derivative columns in the chart centered at p, evaluated at x. -/
noncomputable def chartDerivativeFrame {m : ℕ} (p : M) (d : Fin m → E ⊕ E × E)
    (f : M → F) (x : M) : (Fin m → ℝ) →L[ℝ] F :=
  columnOperator fun k ↦ directionalColumn (d k) (f ∘ (chartAt E p).symm) (chartAt E p x)

theorem contMDiffOn_chartDerivativeFrame [IsManifold 𝓘(ℝ, E) ∞ M] {f : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ f) {m : ℕ} (p : M) (d : Fin m → E ⊕ E × E) :
    ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, (Fin m → ℝ) →L[ℝ] F) ∞
      (chartDerivativeFrame p d f) (chartAt E p).source := by
  let e := chartAt E p
  have hf' : ContDiffOn ℝ ∞ (f ∘ e.symm) e.target :=
    (hf.comp_contMDiffOn contMDiffOn_chart_symm).contDiffOn
  have h : ContDiffOn ℝ ∞ (fun y ↦ columnOperator fun k ↦
      directionalColumn (d k) (f ∘ e.symm) y) e.target := by
    apply ContDiffOn.sum
    intro k _
    exact ((ContinuousLinearMap.smulRightL ℝ (Fin m → ℝ) F
      (ContinuousLinearMap.proj (R := ℝ) k)).contDiff.comp_contDiffOn
      (contDiffOn_directionalColumn e.open_target hf' (d k)))
  exact h.contMDiffOn.comp contMDiffOn_chart e.mapsTo

theorem eventuallyEq_chartDerivativeFrame {m : ℕ} (p : M) (d : Fin m → E ⊕ E × E) {f g : M → F}
    {x : M} (hx : x ∈ (chartAt E p).source) (Q : F ≃ₗᵢ[ℝ] F) (b : F)
    (h : ∀ᶠ y in 𝓝 x, g y = Q (f y) + b) :
    ∀ᶠ y in 𝓝 x, chartDerivativeFrame p d g y =
      Q.toLinearIsometry.toContinuousLinearMap.comp (chartDerivativeFrame p d f y) := by
  let e := chartAt E p
  have he : ∀ᶠ y in 𝓝 (e x), (g ∘ e.symm) y = Q ((f ∘ e.symm) y) + b := by
    have ht : Tendsto e.symm (𝓝 (e x)) (𝓝 x) := by
      simpa [e.left_inv hx] using (e.continuousAt_symm (e.map_source hx)).tendsto
    exact ht.eventually h
  have hc (k : Fin m) := eventuallyEq_directionalColumn Q b he (d k)
  filter_upwards [(e.continuousAt hx).tendsto.eventually (Filter.eventually_all.mpr hc)] with y hy
  ext v
  change columnOperator _ v = Q (columnOperator _ v)
  simp only [columnOperator_apply, map_sum, map_smul]
  exact Finset.sum_congr rfl fun k _ ↦ congrArg (v k • ·) (hy k)

/-- On a preconnected boundaryless smooth manifold, local motions on a dense set
extend to one motion if the first and second derivatives span the target at
every point. The derivatives in the spanning condition use the chart at that
point. Standard first and second coordinate partials are among these columns. -/
theorem exists_motion_of_dense_local_motion_of_spanning_derivatives
    [IsManifold 𝓘(ℝ, E) ∞ M] [PreconnectedSpace M] [FiniteDimensional ℝ F]
    {f g : M → F} {good : Set M}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ f) (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ g)
    (hd : Dense good)
    (hspan : ∀ p : M, Submodule.span ℝ (range (fun d : E ⊕ E × E ↦
      directionalColumn d (f ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤)
    (hgood : ∀ x ∈ good, ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ᶠ y in 𝓝 x, g y = Q (f y) + b) :
    ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x, g x = Q (f x) + b := by
  classical
  choose d hdinv using fun p ↦ exists_invertible_columnOperator _ (hspan p)
  let B := fun p ↦ chartDerivativeFrame p (d p) f
  let C := fun p ↦ chartDerivativeFrame p (d p) g
  have hB (p : M) : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, (Fin (Module.finrank ℝ F) → ℝ) →L[ℝ] F)
      ∞ (B p) (chartAt E p).source := contMDiffOn_chartDerivativeFrame hf p (d p)
  have hC (p : M) : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, (Fin (Module.finrank ℝ F) → ℝ) →L[ℝ] F)
      ∞ (C p) (chartAt E p).source := contMDiffOn_chartDerivativeFrame hg p (d p)
  have hpatch (p : M) : ∃ U : Set M, IsOpen U ∧ p ∈ U ∧
      U ⊆ (chartAt E p).source ∧ ∀ x ∈ U, (B p x).IsInvertible := by
    have hp := (chartAt E p).open_source.mem_nhds (mem_chart_source E p)
    have hi : (B p p).IsInvertible := hdinv p
    have hu := ((hB p).continuousOn.continuousAt hp).tendsto.eventually hi.eventually_nhds
    obtain ⟨U, hU, hUo, hpU⟩ := mem_nhds_iff.mp (inter_mem hp hu)
    exact ⟨U, hUo, hpU, fun x hx ↦ (hU hx).1, fun x hx ↦ (hU hx).2⟩
  choose U hU hp hsrc hinv using hpatch
  apply exists_motion_of_dense_frames U B C hU (fun x ↦ ⟨x, hp x⟩) hd
    (fun p ↦ ((hB p).mono (hsrc p)).of_le (by norm_cast))
    (fun p ↦ ((hC p).mono (hsrc p)).of_le (by norm_cast)) hinv
    (hf.of_le (by norm_cast)) (hg.of_le (by norm_cast))
  intro x hx
  obtain ⟨Q, b, hm⟩ := hgood x hx
  exact ⟨Q, b, hm, fun p hp ↦ eventuallyEq_chartDerivativeFrame p (d p) (hsrc p hp) Q b hm⟩

/-- Coordinate version of the spanning criterion. Choosing the coordinate basis as
`axes` tests only the first and second coordinate partials in each marked chart. -/
theorem exists_motion_of_dense_local_motion_of_spanning_coordinate_partials
    [IsManifold 𝓘(ℝ, E) ∞ M] [PreconnectedSpace M] [FiniteDimensional ℝ F]
    {ι : Type*} (axes : ι → E) {f g : M → F} {good : Set M}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ f) (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ g)
    (hd : Dense good)
    (hspan : ∀ p : M, Submodule.span ℝ
      (range (fun i ↦ directionalColumn (.inl (axes i)) (f ∘ (chartAt E p).symm) (chartAt E p p)) ∪
       range (fun ij : ι × ι ↦ directionalColumn (.inr (axes ij.1, axes ij.2))
         (f ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤)
    (hgood : ∀ x ∈ good, ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ᶠ y in 𝓝 x, g y = Q (f y) + b) :
    ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x, g x = Q (f x) + b := by
  apply exists_motion_of_dense_local_motion_of_spanning_derivatives hf hg hd _ hgood
  intro p
  apply top_unique
  rw [← hspan p]
  apply Submodule.span_mono
  rintro v (⟨i, rfl⟩ | ⟨ij, rfl⟩)
  · exact ⟨.inl (axes i), rfl⟩
  · exact ⟨.inr (axes ij.1, axes ij.2), rfl⟩

end GenericRigidity
