module

public import GenericRigidity.Gluing.DerivativeTransport
public import GenericRigidity.Gluing.Frames
public import Mathlib.Geometry.Manifold.ContMDiff.Atlas

/-! # First and second derivative frames in a fixed source chart -/

@[expose] public section

open Set Filter IsManifold
open scoped Topology Manifold

namespace GenericRigidity.Gluing

variable {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace M] [ChartedSpace E M]

section AtlasChart

/-- The first and second chart derivatives along fixed coordinate directions. On the chart
source, the Euclidean derivatives of the coordinate representative are well defined locally. -/
noncomputable def derivativeColumnsInChart (e : OpenPartialHomeomorph M E) (f : M → F)
    (a : E ⊕ (E × E)) (y : M) : F :=
  let fc := f ∘ e.symm
  match a with
  | .inl v => fderiv ℝ fc (e y) v
  | .inr (v,w) => fderiv ℝ (fderiv ℝ fc) (e y) v w

/-- A manifold C³ map has a C³ coordinate representative on the open chart target. -/
theorem contDiffAt_atlasRepresentative {f : M → F} (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (e : OpenPartialHomeomorph M E)
    (he : e ∈ maximalAtlas 𝓘(ℝ, E) 3 M) {z : E} (hz : z ∈ e.target) :
    ContDiffAt ℝ 3 (f ∘ e.symm) z := by
  have hchart : ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, E) 3 e.symm z :=
    contMDiffAt_symm_of_mem_maximalAtlas he hz
  exact ((hf _).comp z hchart).contDiffAt

/-- Each first or second derivative column is C¹ on the fixed chart source. -/
theorem contMDiffOn_derivativeColumnsInChart {f : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f) (e : OpenPartialHomeomorph M E)
    (he : e ∈ maximalAtlas 𝓘(ℝ, E) 3 M) (a : E ⊕ (E × E)) :
    ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) 1 (derivativeColumnsInChart e f a) e.source := by
  intro y hy
  have hf' := contDiffAt_atlasRepresentative hf e he (e.map_source hy)
  have hchart : ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, E) 3 e y :=
    contMDiffAt_of_mem_maximalAtlas he hy
  cases a with
  | inl v =>
    exact ((contDiffAt_firstColumn hf' v).comp_contMDiffAt (hchart.of_le (by decide))).contMDiffWithinAt
  | inr p =>
    exact ((contDiffAt_secondColumn hf' p.1 p.2).comp_contMDiffAt
      (hchart.of_le (by decide))).contMDiffWithinAt

/-- A fixed affine germ transports every first and second column in any chart containing y. -/
theorem derivativeColumnsInChart_of_eventually_affine {f g : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f) (e : OpenPartialHomeomorph M E)
    (he : e ∈ maximalAtlas 𝓘(ℝ, E) 3 M) {y : M} (hy : y ∈ e.source)
    {Q : F →L[ℝ] F} {b : F} (h : g =ᶠ[𝓝 y] fun z => Q (f z) + b) (a : E ⊕ (E × E)) :
    derivativeColumnsInChart e g a y = Q (derivativeColumnsInChart e f a y) := by
  have ht : e y ∈ e.target := e.map_source hy
  have hi : Tendsto e.symm (𝓝 (e y)) (𝓝 y) := by
    simpa only [e.left_inv hy] using (e.symm.continuousAt ht).tendsto
  have h' : (g ∘ e.symm) =ᶠ[𝓝 (e y)] fun z => Q ((f ∘ e.symm) z) + b := h.comp_tendsto hi
  have hf' := contDiffAt_atlasRepresentative hf e he ht
  cases a with
  | inl v =>
    exact DFunLike.congr_fun (fderiv_of_eventually_affine (hf'.differentiableAt (by decide)) h') v
  | inr p =>
    exact secondFDeriv_apply_of_eventually_affine (hf'.of_le (by decide)) h' p.1 p.2

/-- One chart with full span at a point suffices to reconstruct the field near that point.
This form accepts independently selected charts on an open cover. -/
theorem exists_reconstruction_in_atlasChart [FiniteDimensional ℝ F]
    {f g : M → F} (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g)
    {e : OpenPartialHomeomorph M E} (he : e ∈ maximalAtlas 𝓘(ℝ, E) 3 M)
    {x : M} (hx : x ∈ e.source)
    (hspan : Submodule.span ℝ (range fun a : E ⊕ (E × E) => derivativeColumnsInChart e f a x) = ⊤) :
    ∃ A : M → F →L[ℝ] F, ∀ᶠ y in 𝓝 x,
      ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, F →L[ℝ] F) 1 A y ∧
      ∀ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
        (g =ᶠ[𝓝 y] fun z => Q (f z) + b) → A y = Q.toContinuousLinearEquiv := by
  obtain ⟨A, hA⟩ := exists_frameMap_of_spanning_on e.open_source hx
    (contMDiffOn_derivativeColumnsInChart hf e he) (contMDiffOn_derivativeColumnsInChart hg e he)
    hspan
  refine ⟨A, ?_⟩
  filter_upwards [hA, e.open_source.mem_nhds hx] with y hAy hy
  refine ⟨hAy.1, fun Q b h => hAy.2 Q.toContinuousLinearEquiv fun a => ?_⟩
  exact (derivativeColumnsInChart_of_eventually_affine hf e he hy
    (Q := (Q.toContinuousLinearEquiv : F →L[ℝ] F)) h a).symm

end AtlasChart

/-- The first and second chart derivatives along fixed coordinate directions. On the chart
source, the Euclidean derivatives of the coordinate representative are well defined locally. -/
noncomputable def coordinateDerivativeColumns (c : M) (f : M → F)
    (a : E ⊕ (E × E)) (y : M) : F :=
  derivativeColumnsInChart (chartAt E c) f a y

variable [IsManifold 𝓘(ℝ, E) 3 M]

/-- A manifold C³ map has a C³ coordinate representative on the open chart target. -/
theorem contDiffAt_chartRepresentative {f : M → F} (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (c : M) {z : E} (hz : z ∈ (chartAt E c).target) :
    ContDiffAt ℝ 3 (f ∘ (chartAt E c).symm) z :=
  contDiffAt_atlasRepresentative hf (chartAt E c) (chart_mem_maximalAtlas c) hz

/-- Each first or second derivative column is C¹ on the fixed chart source. -/
theorem contMDiffOn_coordinateDerivativeColumns {f : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f) (c : M) (a : E ⊕ (E × E)) :
    ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) 1 (coordinateDerivativeColumns c f a) (chartAt E c).source :=
  contMDiffOn_derivativeColumnsInChart hf (chartAt E c) (chart_mem_maximalAtlas c) a

/-- A fixed affine germ transports every first and second column in any chart containing y. -/
theorem coordinateDerivativeColumns_of_eventually_affine {f g : M → F}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f) (c : M) {y : M} (hy : y ∈ (chartAt E c).source)
    {Q : F →L[ℝ] F} {b : F} (h : g =ᶠ[𝓝 y] fun z => Q (f z) + b) (a : E ⊕ (E × E)) :
    coordinateDerivativeColumns c g a y = Q (coordinateDerivativeColumns c f a y) :=
  derivativeColumnsInChart_of_eventually_affine hf (chartAt E c) (chart_mem_maximalAtlas c) hy h a

/-- One chart with full span at a point suffices to reconstruct the field near that point.
This form accepts independently selected charts on an open cover. -/
theorem exists_reconstruction_in_chart [FiniteDimensional ℝ F]
    {f g : M → F} (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g)
    {c x : M} (hx : x ∈ (chartAt E c).source)
    (hspan : Submodule.span ℝ (range fun a : E ⊕ (E × E) => coordinateDerivativeColumns c f a x) = ⊤) :
    ∃ A : M → F →L[ℝ] F, ∀ᶠ y in 𝓝 x,
      ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, F →L[ℝ] F) 1 A y ∧
      ∀ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
        (g =ᶠ[𝓝 y] fun z => Q (f z) + b) → A y = Q.toContinuousLinearEquiv :=
  exists_reconstruction_in_atlasChart hf hg (chart_mem_maximalAtlas c) hx hspan

/-- Actual chart derivative span at each basepoint reconstructs a C¹ linear field near
every point, capturing the linear part of each local affine isometry germ. -/
theorem exists_local_reconstruction_of_coordinate_span [FiniteDimensional ℝ F]
    {f g : M → F} (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g)
    (hspan : ∀ x, Submodule.span ℝ (range fun a : E ⊕ (E × E) => coordinateDerivativeColumns x f a x) = ⊤)
    (x : M) : ∃ A : M → F →L[ℝ] F, ∀ᶠ y in 𝓝 x,
      ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, F →L[ℝ] F) 1 A y ∧
      ∀ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
        (g =ᶠ[𝓝 y] fun z => Q (f z) + b) → A y = Q.toContinuousLinearEquiv :=
  exists_reconstruction_in_chart hf hg (mem_chart_source E x) (hspan x)

end GenericRigidity.Gluing
