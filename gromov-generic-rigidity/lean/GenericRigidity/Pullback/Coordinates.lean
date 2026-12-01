module

public import GenericRigidity.Pullback
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Geometry.Manifold.MFDeriv.Atlas

public section

open ChartedSpace Set
open scoped Manifold ContDiff

namespace GenericRigidity

variable {E V M F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup V] [NormedSpace ℝ V] [TopologicalSpace M] [ChartedSpace E M]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [NormedAddCommGroup G] [InnerProductSpace ℝ G]

private theorem fderiv_comp_param (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    {p : V → M} {x : V} (hp : MDifferentiableAt 𝓘(ℝ, V) 𝓘(ℝ, E) p x) (v : V) :
    fderiv ℝ ((f : M → F) ∘ p) x v = mvfderiv 𝓘(ℝ, E) f (p x)
      (mfderiv 𝓘(ℝ, V) 𝓘(ℝ, E) p x ((NormedSpace.fromTangentSpace (𝕜 := ℝ) x).symm v)) := by
  have h := mvfderiv_comp_apply x (f.contMDiff.mdifferentiableAt (by simp)) hp
    ((NormedSpace.fromTangentSpace (𝕜 := ℝ) x).symm v)
  rw [mvfderiv_eq_fderiv] at h
  exact h

/-- Equal induced forms give equal ordinary derivative inner products in every
parametrization differentiable at the point. No immersion assumption is needed. -/
theorem inner_fderiv_comp_eq_of_pullbackMetric_eq
    {f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯} {g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯}
    (hfg : pullbackMetric f = pullbackMetric g)
    {p : V → M} {x : V} (hp : MDifferentiableAt 𝓘(ℝ, V) 𝓘(ℝ, E) p x) (v w : V) :
    inner ℝ (fderiv ℝ ((f : M → F) ∘ p) x v) (fderiv ℝ ((f : M → F) ∘ p) x w) =
      inner ℝ (fderiv ℝ ((g : M → G) ∘ p) x v) (fderiv ℝ ((g : M → G) ∘ p) x w) := by
  simp only [fderiv_comp_param _ hp]
  exact (pullbackMetric_eq_iff f g).mp hfg _ _ _

/-- Equality of pullback tensors is equivalent to equality of the derivative
inner products on the targets of all compatible smooth charts. -/
theorem pullbackMetric_eq_iff_chart_inner [IsManifold 𝓘(ℝ, E) ∞ M]
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯) :
    pullbackMetric f = pullbackMetric g ↔
      ∀ c ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M, ∀ x ∈ c.target, ∀ v w : E,
        inner ℝ (fderiv ℝ ((f : M → F) ∘ c.symm) x v) (fderiv ℝ ((f : M → F) ∘ c.symm) x w) =
        inner ℝ (fderiv ℝ ((g : M → G) ∘ c.symm) x v) (fderiv ℝ ((g : M → G) ∘ c.symm) x w) := by
  constructor
  · intro hfg c hc x hx v w
    exact inner_fderiv_comp_eq_of_pullbackMetric_eq hfg
      ((contMDiffAt_symm_of_mem_maximalAtlas hc hx).mdifferentiableAt (by simp)) v w
  · intro hc
    funext z
    let c := chartAt E z
    have hz := mem_chart_source E z
    have hx : c z ∈ c.target := c.map_source hz
    let y := c z
    have hp : MDifferentiableAt 𝓘(ℝ, E) 𝓘(ℝ, E) c.symm y :=
      mdifferentiableAt_atlas_symm (chart_mem_atlas E z) hx
    have he : c.symm.MDifferentiable 𝓘(ℝ, E) 𝓘(ℝ, E) :=
      (mdifferentiable_of_mem_atlas (chart_mem_atlas E z)).symm
    have hpoint : pullbackMetric f (c.symm y) = pullbackMetric g (c.symm y) := by
      apply ContinuousLinearMap.ext
      intro v
      apply ContinuousLinearMap.ext
      intro w
      obtain ⟨v', rfl⟩ := he.mfderiv_surjective hx v
      obtain ⟨w', rfl⟩ := he.mfderiv_surjective hx w
      have hh := hc c (IsManifold.subset_maximalAtlas (chart_mem_atlas E z)) y hx
        (NormedSpace.fromTangentSpace (𝕜 := ℝ) y v') (NormedSpace.fromTangentSpace (𝕜 := ℝ) y w')
      simp only [fderiv_comp_param _ hp, ContinuousLinearEquiv.symm_apply_apply] at hh
      exact hh
    have hinv : c.symm y = z := c.left_inv hz
    rwa [hinv] at hpoint

private theorem sum_fderiv_components_eq_inner {q : ℕ} {u : V → EuclideanSpace ℝ (Fin q)}
    {x : V} (hu : DifferentiableAt ℝ u x) (v w : V) :
    ∑ a, fderiv ℝ (fun y => u y a) x v * fderiv ℝ (fun y => u y a) x w =
      inner ℝ (fderiv ℝ u x v) (fderiv ℝ u x w) := by
  rw [PiLp.inner_apply]
  apply Finset.sum_congr rfl
  intro a _
  let L : EuclideanSpace ℝ (Fin q) →L[ℝ] ℝ := PiLp.proj 2 (fun _ : Fin q => ℝ) a
  have hderiv : fderiv ℝ (fun y => u y a) x = L.comp (fderiv ℝ u x) :=
    (L.hasFDerivAt.comp x hu.hasFDerivAt).fderiv
  rw [hderiv, Real.inner_apply]
  rfl

/-- In ordinary `Fin n → ℝ` parameters the metric coefficients are the sums of
products of first partial derivatives of the Euclidean target components. -/
theorem coordinate_metric_eq_of_pullbackMetric_eq {n q r : ℕ}
    {f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯}
    {g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin r)), EuclideanSpace ℝ (Fin r)⟯}
    (hfg : pullbackMetric f = pullbackMetric g)
    {p : (Fin n → ℝ) → M} {x : Fin n → ℝ}
    (hp : MDifferentiableAt 𝓘(ℝ, Fin n → ℝ) 𝓘(ℝ, E) p x) (i j : Fin n) :
    ∑ a, fderiv ℝ (fun y => f (p y) a) x (Pi.single i 1) *
      fderiv ℝ (fun y => f (p y) a) x (Pi.single j 1) =
    ∑ a, fderiv ℝ (fun y => g (p y) a) x (Pi.single i 1) *
      fderiv ℝ (fun y => g (p y) a) x (Pi.single j 1) := by
  have hf := (f.contMDiff.mdifferentiableAt (by simp) |>.comp x hp).differentiableAt
  have hg := (g.contMDiff.mdifferentiableAt (by simp) |>.comp x hp).differentiableAt
  exact (sum_fderiv_components_eq_inner hf _ _).trans
    ((inner_fderiv_comp_eq_of_pullbackMetric_eq hfg hp _ _).trans
      (sum_fderiv_components_eq_inner hg _ _).symm)

/-- Read a chart of a Euclidean-model manifold in ordinary real coordinate tuples. -/
@[expose] noncomputable def ordinaryChartParam {n : ℕ} (c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))) :
    (Fin n → ℝ) → M := fun y => c.symm (WithLp.toLp 2 y)

/-- On its chart target the ordinary tuple parametrization is differentiable. -/
theorem mdifferentiableAt_ordinaryChartParam {n : ℕ} [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    {c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))}
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target) :
    MDifferentiableAt 𝓘(ℝ, Fin n → ℝ) 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) (ordinaryChartParam c) x :=
  ((contMDiffAt_symm_of_mem_maximalAtlas hc hx).mdifferentiableAt (by simp)).comp x
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).symm.differentiableAt.mdifferentiableAt

/-- An equality on the open chart target, in the ordinary coordinate convention
used for partial derivatives and metric jets. -/
theorem eqOn_chart_metric_coefficients {n q r : ℕ} [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    {f : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯}
    {g : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin r)), EuclideanSpace ℝ (Fin r)⟯}
    (hfg : pullbackMetric f = pullbackMetric g)
    {c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))}
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M) (i j : Fin n) :
    let p := ordinaryChartParam c
    EqOn (fun x => ∑ a, fderiv ℝ (fun y => f (p y) a) x (Pi.single i 1) *
        fderiv ℝ (fun y => f (p y) a) x (Pi.single j 1))
      (fun x => ∑ a, fderiv ℝ (fun y => g (p y) a) x (Pi.single i 1) *
        fderiv ℝ (fun y => g (p y) a) x (Pi.single j 1))
      (WithLp.toLp 2 ⁻¹' c.target) := by
  dsimp only
  intro x hx
  exact coordinate_metric_eq_of_pullbackMetric_eq hfg (mdifferentiableAt_ordinaryChartParam hc hx) i j

end GenericRigidity
