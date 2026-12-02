module

public import GenericRigidity.Topology.Defs

public section

open Set
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem mem_chartNeighborhood_self (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (r : ℕ) (tests : Set (ChartTest E M)) :
    f ∈ chartNeighborhood E M F f r tests := by
  intro t _ x _ k _
  simpa only [sub_self, norm_zero] using t.radius_pos

theorem isOpen_chartNeighborhood_strong (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (r : ℕ) (tests : Set (ChartTest E M))
    (h : LocallyFinite (fun t : tests => t.val.carrier)) :
    (strongTopology E M F).IsOpen (chartNeighborhood E M F f r tests) :=
  TopologicalSpace.GenerateOpen.basic _ ⟨f, r, tests, h, rfl⟩

theorem isOpen_chartNeighborhood_weak (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (r : ℕ) (tests : Set (ChartTest E M)) [_root_.Finite tests] :
    (weakTopology E M F).IsOpen (chartNeighborhood E M F f r tests) :=
  TopologicalSpace.GenerateOpen.basic _ ⟨f, r, tests, inferInstance, rfl⟩

/-- Each weakly open set is strongly open. Lean orders topologies by
reverse inclusion of the open sets. -/
theorem strongTopology_le_weakTopology : strongTopology E M F ≤ weakTopology E M F := by
  apply TopologicalSpace.generateFrom_anti
  rintro U ⟨f, r, tests, h, rfl⟩
  let : _root_.Finite tests := h
  exact ⟨f, r, tests, locallyFinite_of_finite _, rfl⟩

/-- On a compact source, weak and strong smooth topologies agree. -/
theorem strongTopology_eq_weakTopology [CompactSpace M] :
    strongTopology E M F = weakTopology E M F := by
  apply le_antisymm strongTopology_le_weakTopology
  apply TopologicalSpace.generateFrom_anti
  rintro U ⟨f, r, tests, h, rfl⟩
  let : Fintype tests := h.fintypeOfCompact (fun t => t.val.nonempty)
  exact ⟨f, r, tests, inferInstance, rfl⟩

/-- Increasing the order of derivative control gives a finer topology. -/
theorem strongTopologyAtOrder_antitone : Antitone (strongTopologyAtOrder E M F) := by
  intro k r hkr
  apply TopologicalSpace.generateFrom_anti
  rintro U ⟨f, j, tests, hjk, h, rfl⟩
  exact ⟨f, j, tests, hjk.trans hkr, h, rfl⟩

/-- The strong smooth topology is the coarsest topology containing all finite-order
strong topologies on smooth maps. In Lean's topology order this is an infimum. -/
theorem strongTopology_eq_iInf_atOrder :
    strongTopology E M F = ⨅ r : ℕ, strongTopologyAtOrder E M F r := by
  apply le_antisymm
  · apply le_iInf
    intro r
    apply TopologicalSpace.generateFrom_anti
    rintro U ⟨f, k, tests, _, h, rfl⟩
    exact ⟨f, k, tests, h, rfl⟩
  · apply le_generateFrom
    rintro U ⟨f, r, tests, h, rfl⟩
    have hop : (strongTopologyAtOrder E M F r).IsOpen (chartNeighborhood E M F f r tests) :=
      TopologicalSpace.GenerateOpen.basic _ ⟨f, r, tests, le_rfl, h, rfl⟩
    exact (TopologicalSpace.le_def.mp (iInf_le (strongTopologyAtOrder E M F) r)) _ hop

/-- In a smooth chart, evaluating a derivative of any fixed order at a point
of its domain is continuous in the weak smooth topology. -/
theorem continuous_chartDerivative_weak (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) {x : M} (hx : x ∈ e.source) (k : ℕ) :
    Continuous[weakTopology E M F, inferInstance] (fun f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ =>
      iteratedFDeriv ℝ k (fun y => f (e.symm y)) (e x)) := by
  let := weakTopology E M F
  apply continuous_iff_continuousAt.mpr
  intro f
  apply Metric.continuousAt_iff'.mpr
  intro ε hε
  let t : ChartTest E M := ⟨e, he, {x}, isCompact_singleton, singleton_nonempty x,
    singleton_subset_iff.mpr hx, ε, hε⟩
  have hop : IsOpen (chartNeighborhood E M F f k {t}) := isOpen_chartNeighborhood_weak f k ({t} : Set (ChartTest E M))
  have hnhds := hop.mem_nhds (mem_chartNeighborhood_self f k {t})
  filter_upwards [hnhds] with g hg
  rw [dist_eq_norm]
  exact hg t (mem_singleton t) x (mem_singleton x) k le_rfl

/-- Evaluation at a source point is continuous in the weak smooth topology. -/
theorem continuous_eval_weak [IsManifold 𝓘(ℝ, E) ∞ M] (x : M) :
    Continuous[weakTopology E M F, inferInstance]
      (fun f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ => f x) := by
  let := weakTopology E M F
  have h := continuous_chartDerivative_weak (F := F) (chartAt E x)
    (IsManifold.chart_mem_maximalAtlas (I := 𝓘(ℝ, E)) x) (mem_chart_source E x) 0
  have hc := (continuousMultilinearCurryFin0 ℝ E F).continuous.comp h
  simpa only [Function.comp_def, continuousMultilinearCurryFin0_apply,
    iteratedFDeriv_zero_apply, (chartAt E x).left_inv (mem_chart_source E x)] using hc

/-- Evaluation at a source point is continuous in the strong smooth topology. -/
theorem continuous_eval_strong [IsManifold 𝓘(ℝ, E) ∞ M] (x : M) :
    Continuous[strongTopology E M F, inferInstance]
      (fun f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ => f x) :=
  continuous_iff_le_induced.mpr (strongTopology_le_weakTopology.trans
    (continuous_iff_le_induced.mp (continuous_eval_weak (E := E) (F := F) x)))

end GenericRigidity.Whitney
