module

public import GenericRigidity.Exceptional.PolynomialBadSet
public import GenericRigidity.Exceptional.JetTower

/-! # Actual ordinary-jet avoidance on compact chart blocks

Density of the nonzero locus is first proved on arbitrary open portions of charts.
The strong-openness theorem uses ordinary coordinates obtained from fixed continuous
linear equivalences, so the manifold and target keep their original normed models.
-/

@[expose] public section

open Set MvPolynomial
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

variable {n q s : ℕ}

section TopologicalChart

variable {M : Type*} [TopologicalSpace M]

/-- Closed-fiber avoidance on any open portion of a coordinate chart forces
density of the polynomial's nonzero locus there. The portion need not be connected. -/
theorem subset_closure_nonzero_of_chart_avoidance
    (e : OpenPartialHomeomorph M (Fin n → ℝ)) (f : M → Fin q → ℝ)
    (hf : ContDiffOn ℝ ∞ (fun y => f (e.symm y)) e.target)
    {U : Set M} (hU : IsOpen U) (hUs : U ⊆ e.source)
    (r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ℕ)
    {a : ℝ} (ha : a ≠ 0) (hend : r m = C a)
    (havoid : ∀ j < m, ∀ x ∈ U,
      Function.uncurry (jetAt (s + 1) (fun y => f (e.symm y)) (e x)) ∉
        criticalBadFiber (r j) (r (j + 1))) :
    U ⊆ closure (U ∩ {x |
      eval (Function.uncurry (jetAt s (fun y => f (e.symm y)) (e x))) (r 0) ≠ 0}) := by
  let V := e.target ∩ e.symm ⁻¹' U
  have hV : IsOpen V := e.isOpen_inter_preimage_symm hU
  have hd := subset_closure_nonzero_of_polynomial_avoidance hV
    (hf.mono (inter_subset_left : V ⊆ e.target)) r m ha hend (by
      intro j hj y hy
      have h := havoid j hj (e.symm y) hy.2
      simpa only [e.right_inv hy.1] using h)
  intro x hx
  have hxs := hUs hx
  have hxV : e x ∈ V := ⟨e.map_source hxs, by
    change e.symm (e x) ∈ U
    simpa only [e.left_inv hxs] using hx⟩
  have hp : x ∈ e.source ∩ e ⁻¹' closure (V ∩ {y |
      eval (Function.uncurry (jetAt s (fun z => f (e.symm z)) y)) (r 0) ≠ 0}) :=
    ⟨hxs, hd hxV⟩
  rw [e.preimage_closure] at hp
  have hnear : x ∈ closure (U ∩ e ⁻¹' (V ∩ {y |
      eval (Function.uncurry (jetAt s (fun z => f (e.symm z)) y)) (r 0) ≠ 0})) :=
    hU.inter_closure ⟨hx, hp.2⟩
  refine closure_mono ?_ hnear
  rintro y ⟨hy, hy'⟩
  exact ⟨hy, hy'.2⟩

/-- The good locus in an open portion of a chart is open, by actual jet smoothness. -/
theorem isOpen_nonzero_on_chart
    (e : OpenPartialHomeomorph M (Fin n → ℝ)) (f : M → Fin q → ℝ)
    (hf : ContDiffOn ℝ ∞ (fun y => f (e.symm y)) e.target)
    {U : Set M} (hU : IsOpen U) (hUs : U ⊆ e.source)
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) :
    IsOpen (U ∩ {x |
      eval (Function.uncurry (jetAt s (fun y => f (e.symm y)) (e x))) R ≠ 0}) := by
  have hc := (contDiffOn_eval_jetAt e.open_target hf R).continuousOn.comp
    (e.continuousOn.mono hUs) (fun x hx => e.map_source (hUs hx))
  exact hc.isOpen_inter_preimage hU isOpen_ne

/-- Chartwise polynomial descent can be different on every member of the cover.
No compatibility of the local polynomials is required. -/
theorem open_dense_chart_good_locus {ι : Type*}
    (e : ι → OpenPartialHomeomorph M (Fin n → ℝ)) (f : M → Fin q → ℝ)
    (hf : ∀ i, ContDiffOn ℝ ∞ (fun y => f ((e i).symm y)) (e i).target)
    (U : ι → Set M) (hU : ∀ i, IsOpen (U i)) (hUs : ∀ i, U i ⊆ (e i).source)
    (hcover : ∀ x, ∃ i, x ∈ U i)
    (r : ι → ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ι → ℕ)
    (a : ι → ℝ) (ha : ∀ i, a i ≠ 0) (hend : ∀ i, r i (m i) = C (a i))
    (havoid : ∀ i j, j < m i → ∀ x ∈ U i,
      Function.uncurry (jetAt (s + 1) (fun y => f ((e i).symm y)) (e i x)) ∉
        criticalBadFiber (r i j) (r i (j + 1))) :
    IsOpen (⋃ i, U i ∩ {x |
      eval (Function.uncurry (jetAt s (fun y => f ((e i).symm y)) (e i x))) (r i 0) ≠ 0}) ∧
    Dense (⋃ i, U i ∩ {x |
      eval (Function.uncurry (jetAt s (fun y => f ((e i).symm y)) (e i x))) (r i 0) ≠ 0}) := by
  constructor
  · exact isOpen_iUnion fun i => isOpen_nonzero_on_chart (e i) f (hf i) (hU i) (hUs i) (r i 0)
  · intro x
    obtain ⟨i, hi⟩ := hcover x
    apply closure_mono (subset_iUnion _ i)
    exact subset_closure_nonzero_of_chart_avoidance (e i) f (hf i) (hU i) (hUs i)
      (r i) (m i) (ha i) (hend i) (havoid i) hi

end TopologicalChart

section OriginalNormedModels

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Write a source chart in fixed finite real coordinates while retaining its source. -/
noncomputable def chartInLinearCoordinates (A : E ≃L[ℝ] (Fin n → ℝ))
    (e : OpenPartialHomeomorph M E) : OpenPartialHomeomorph M (Fin n → ℝ) :=
  e.trans A.toHomeomorph.toOpenPartialHomeomorph

@[simp] theorem chartInLinearCoordinates_source (A : E ≃L[ℝ] (Fin n → ℝ))
    (e : OpenPartialHomeomorph M E) : (chartInLinearCoordinates A e).source = e.source := by
  simp [chartInLinearCoordinates]

@[simp] theorem chartInLinearCoordinates_apply (A : E ≃L[ℝ] (Fin n → ℝ))
    (e : OpenPartialHomeomorph M E) (x : M) : chartInLinearCoordinates A e x = A (e x) := rfl

@[simp] theorem chartInLinearCoordinates_symm_apply (A : E ≃L[ℝ] (Fin n → ℝ))
    (e : OpenPartialHomeomorph M E) (y : Fin n → ℝ) :
    (chartInLinearCoordinates A e).symm y = e.symm (A.symm y) := rfl

variable [ChartedSpace E M]

/-- A genuinely smooth map has a smooth representative in any compatible chart
and any fixed continuous linear source/target coordinates. -/
theorem contDiffOn_chartInLinearCoordinates
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
    ContDiffOn ℝ ∞ (fun y => B (f ((chartInLinearCoordinates A e).symm y)))
      (chartInLinearCoordinates A e).target := by
  intro y hy
  have hy' : A.symm y ∈ e.target := by
    exact hy.2
  have hf : ContDiffAt ℝ ∞ (fun z => f (e.symm z)) (A.symm y) :=
    ((f.contMDiff _).comp _ (contMDiffAt_symm_of_mem_maximalAtlas he hy')).contDiffAt
  exact ((B.contDiff.contDiffAt).comp y
    (hf.comp y A.symm.contDiff.contDiffAt)).contDiffWithinAt

/-- The dense-good-points implication in the original manifold and target models,
with all finite-coordinate conversions exhibited in the formula. -/
theorem subset_closure_nonzero_of_chart_avoidance_in_coordinates
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    {U : Set M} (hU : IsOpen U) (hUs : U ⊆ e.source)
    (r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ℕ)
    {a : ℝ} (ha : a ≠ 0) (hend : r m = C a)
    (havoid : ∀ j < m, ∀ x ∈ U,
      Function.uncurry (jetAt (s + 1) (fun y => B (f (e.symm (A.symm y))))
        (A (e x))) ∉ criticalBadFiber (r j) (r (j + 1))) :
    U ⊆ closure (U ∩ {x |
      eval (Function.uncurry (jetAt s (fun y => B (f (e.symm (A.symm y)))) (A (e x))))
        (r 0) ≠ 0}) := by
  simpa only [chartInLinearCoordinates_apply, chartInLinearCoordinates_symm_apply] using
    subset_closure_nonzero_of_chart_avoidance (chartInLinearCoordinates A e)
      (fun x => B (f x)) (contDiffOn_chartInLinearCoordinates A B e he f) hU
      (by simpa only [chartInLinearCoordinates_source] using hUs) r m ha hend havoid

/-- Actual compatible chart data produce an open dense good locus on the whole
source, including a noncompact or empty source. -/
theorem open_dense_chart_good_locus_in_coordinates {ι : Type*}
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (e : ι → OpenPartialHomeomorph M E)
    (he : ∀ i, e i ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (U : ι → Set M) (hU : ∀ i, IsOpen (U i)) (hUs : ∀ i, U i ⊆ (e i).source)
    (hcover : ∀ x, ∃ i, x ∈ U i)
    (r : ι → ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ι → ℕ)
    (a : ι → ℝ) (ha : ∀ i, a i ≠ 0) (hend : ∀ i, r i (m i) = C (a i))
    (havoid : ∀ i j, j < m i → ∀ x ∈ U i,
      Function.uncurry (jetAt (s + 1) (fun y => B (f ((e i).symm (A.symm y))))
        (A (e i x))) ∉ criticalBadFiber (r i j) (r i (j + 1))) :
    IsOpen (⋃ i, U i ∩ {x |
      eval (Function.uncurry (jetAt s (fun y => B (f ((e i).symm (A.symm y))))
        (A (e i x)))) (r i 0) ≠ 0}) ∧
    Dense (⋃ i, U i ∩ {x |
      eval (Function.uncurry (jetAt s (fun y => B (f ((e i).symm (A.symm y))))
        (A (e i x)))) (r i 0) ≠ 0}) := by
  simpa only [chartInLinearCoordinates_apply, chartInLinearCoordinates_symm_apply] using
    open_dense_chart_good_locus (fun i => chartInLinearCoordinates A (e i))
      (fun x => B (f x)) (fun i => contDiffOn_chartInLinearCoordinates A B (e i) (he i) f)
      U hU (fun i => by simpa only [chartInLinearCoordinates_source] using hUs i)
      hcover r m a ha hend havoid

/-- Closed ordinary-jet avoidance in fixed linear coordinates is open at the
common finite order. The original model and target norms are unchanged. -/
theorem isOpen_ordinaryJet_avoidance_strongAtOrder {ι : Type*} (s : ℕ)
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (c : ι → Whitney.ChartTest E M) (hc : LocallyFinite (fun i => (c i).carrier))
    (Z : ι → Set ((Fin q × JetIndex n s) → ℝ)) (hZ : ∀ i, IsClosed (Z i)) :
    (Whitney.strongTopologyAtOrder E M F s).IsOpen
      {f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ | ∀ i x, x ∈ (c i).carrier →
        Function.uncurry (jetAt s (fun y => B (f ((c i).chart.symm (A.symm y))))
          (A ((c i).chart x))) ∉ Z i} := by
  let φ : DerivativeTower E F s → (Fin q × JetIndex n s) → ℝ :=
    fun d => Function.uncurry (ordinaryJetProjectionInCoordinates s A B d)
  have hφ : Continuous φ := continuous_pi fun z =>
    (continuous_apply z.2).comp ((continuous_apply z.1).comp
      (ordinaryJetProjectionInCoordinates s A B).continuous)
  have hop := isOpen_avoidance_observations_strongAtOrder s c hc (fun _ => φ)
    (fun _ => hφ) Z hZ
  convert hop using 1
  ext f
  constructor <;> intro h i x hx
  · simpa only [φ, ordinaryJetProjectionInCoordinates_chartDerivativeTower s A B
      (c i).chart (c i).compatible f ((c i).subset_source hx)] using h i x hx
  · simpa only [φ, ordinaryJetProjectionInCoordinates_chartDerivativeTower s A B
      (c i).chart (c i).compatible f ((c i).subset_source hx)] using h i x hx

/-- The same actual ordinary-jet condition is open in the strong smooth topology. -/
theorem isOpen_ordinaryJet_avoidance_strong {ι : Type*} (s : ℕ)
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (c : ι → Whitney.ChartTest E M) (hc : LocallyFinite (fun i => (c i).carrier))
    (Z : ι → Set ((Fin q × JetIndex n s) → ℝ)) (hZ : ∀ i, IsClosed (Z i)) :
    (Whitney.strongTopology E M F).IsOpen
      {f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ | ∀ i x, x ∈ (c i).carrier →
        Function.uncurry (jetAt s (fun y => B (f ((c i).chart.symm (A.symm y))))
          (A ((c i).chart x))) ∉ Z i} := by
  have hle : Whitney.strongTopology E M F ≤ Whitney.strongTopologyAtOrder E M F s := by
    rw [Whitney.strongTopology_eq_iInf_atOrder]
    exact iInf_le _ s
  exact TopologicalSpace.le_def.mp hle _
    (isOpen_ordinaryJet_avoidance_strongAtOrder s A B c hc Z hZ)

end OriginalNormedModels

end GenericRigidity.Exceptional
