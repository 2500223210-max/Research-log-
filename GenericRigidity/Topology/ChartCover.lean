module

public import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! # Countable locally finite compact chart covers -/

@[expose] public section

open Set Filter Function
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

universe u

variable (ι E : Type*) (M : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M]

/-- Compact chart blocks with covering interiors and locally finite larger open
neighborhoods. Even the closures of the larger neighborhoods are compact and
stay in their designated smooth charts. -/
structure CompactChartCover where
  chart : ι → OpenPartialHomeomorph M E
  compatible : ∀ i, chart i ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M
  block : ι → Set M
  compact_block : ∀ i, IsCompact (block i)
  outer : ι → Set M
  open_outer : ∀ i, IsOpen (outer i)
  block_subset_outer : ∀ i, block i ⊆ outer i
  compact_closure_outer : ∀ i, IsCompact (closure (outer i))
  closure_outer_subset_source : ∀ i, closure (outer i) ⊆ (chart i).source
  locallyFinite_outer : LocallyFinite outer
  interiors_cover : ⋃ i, interior (block i) = univ

variable {ι E M}

theorem CompactChartCover.locallyFinite_block (C : CompactChartCover ι E M) :
    LocallyFinite C.block := C.locallyFinite_outer.subset C.block_subset_outer

theorem CompactChartCover.block_subset_source (C : CompactChartCover ι E M) (i : ι) :
    C.block i ⊆ (C.chart i).source :=
  (C.block_subset_outer i).trans (subset_closure.trans (C.closure_outer_subset_source i))

/-- Hausdorff second-countable finite-dimensional real manifolds admit countable
compact chart blocks, including on the empty source. -/
theorem exists_countable_compactChartCover [FiniteDimensional ℝ E] [T2Space M]
    [SecondCountableTopology M] [IsManifold 𝓘(ℝ, E) ∞ M] :
    ∃ ι : Type u, Countable ι ∧ Nonempty (CompactChartCover ι E M) := by
  let : LocallyCompactSpace M := Manifold.locallyCompact_of_finiteDimensional 𝓘(ℝ, E)
  obtain ⟨ι, B, hB⟩ := SmoothBumpCovering.exists_isSubordinate 𝓘(ℝ, E)
    (isClosed_univ : IsClosed (univ : Set M))
    (U := fun x => (chartAt E x).source) (fun x _ => chart_source_mem_nhds E x)
  have hcount : Countable ι := countable_univ_iff.mp
    (B.locallyFinite.countable_univ (fun i => (B i).nonempty_support))
  let K (i : ι) := {x : M | B i x = 1}
  have hclosed (i : ι) : IsClosed (K i) := isClosed_eq (B i).continuous continuous_const
  have hsub (i : ι) : K i ⊆ support (B i) := by
    intro x hx
    exact fun hzero => one_ne_zero ((show B i x = 1 from hx).symm.trans hzero)
  refine ⟨ι,hcount,⟨{
    chart := fun i => chartAt E (B.c i)
    compatible := fun i => IsManifold.chart_mem_maximalAtlas _
    block := K
    compact_block := fun i => (B i).hasCompactSupport.of_isClosed_subset
      (hclosed i) ((hsub i).trans subset_closure)
    outer := fun i => support (B i)
    open_outer := fun i => (B i).isOpen_support
    block_subset_outer := hsub
    compact_closure_outer := fun i => (B i).hasCompactSupport
    closure_outer_subset_source := hB
    locallyFinite_outer := B.locallyFinite
    interiors_cover := ?_ }⟩⟩
  apply iUnion_eq_univ_iff.mpr
  intro x
  obtain ⟨i, h⟩ := B.eventuallyEq_one' x (mem_univ x)
  exact ⟨i, mem_interior_iff_mem_nhds.mpr h⟩

/-- A cutoff equals one on a neighborhood of the entire compact block and has
compact support inside the chart. Its nonzero set is contained in the larger
open neighborhood. -/
theorem CompactChartCover.exists_cutoff [FiniteDimensional ℝ E] [T2Space M]
    [SecondCountableTopology M] [IsManifold 𝓘(ℝ, E) ∞ M]
    (C : CompactChartCover ι E M) (i : ι) :
    ∃ χ : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ), ℝ⟯,
      (∀ᶠ x in 𝓝ˢ (C.block i), χ x = 1) ∧ support χ ⊆ C.outer i ∧
      HasCompactSupport χ ∧ tsupport χ ⊆ (C.chart i).source ∧ ∀ x, χ x ∈ Icc (0 : ℝ) 1 := by
  let : LocallyCompactSpace M := Manifold.locallyCompact_of_finiteDimensional 𝓘(ℝ, E)
  obtain ⟨χ, hχ, hzero, hr⟩ := exists_contMDiffMap_one_nhds_of_subset_interior
    𝓘(ℝ, E) (n := ⊤) (C.compact_block i).isClosed
    ((C.open_outer i).interior_eq.symm ▸ C.block_subset_outer i)
  have hs : support χ ⊆ C.outer i := by
    intro x hx
    by_contra h
    exact hx (hzero x h)
  exact ⟨χ,hχ,hs,(C.compact_closure_outer i).of_isClosed_subset isClosed_closure
    (closure_mono hs),(closure_mono hs).trans (C.closure_outer_subset_source i),hr⟩

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Extend a smooth function from chart coordinates to a global smooth map
agreeing with it near the compact block. The extension has compact support
inside the chart and vanishes off the designated larger open set. -/
theorem CompactChartCover.exists_extension [FiniteDimensional ℝ E] [T2Space M]
    [SecondCountableTopology M] [IsManifold 𝓘(ℝ, E) ∞ M] (C : CompactChartCover ι E M)
    (i : ι) (h : E → F) (hh : ContDiffOn ℝ ∞ h (C.chart i).target) :
    ∃ g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
      (g : M → F) =ᶠ[𝓝ˢ (C.block i)] (h ∘ C.chart i) ∧ support g ⊆ C.outer i ∧
      HasCompactSupport g ∧ tsupport g ⊆ (C.chart i).source := by
  obtain ⟨χ, hχ, hout, hcompact, hsource, _⟩ := C.exists_cutoff i
  let g (x : M) := χ x • h (C.chart i x)
  have hs : support g ⊆ support χ := support_smul_subset_left _ _
  have ht : tsupport g ⊆ tsupport χ := closure_mono hs
  have hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ g := by
    intro x
    by_cases hx : x ∈ tsupport χ
    · have hxs := hsource hx
      have hh' := hh.contMDiffOn.contMDiffAt
        ((C.chart i).open_target.mem_nhds ((C.chart i).map_source hxs))
      exact χ.contMDiff.contMDiffAt.smul
        (hh'.comp x (contMDiffAt_of_mem_maximalAtlas (C.compatible i) hxs))
    · exact contMDiffAt_of_notMem (fun h => hx (ht h)) ∞
  refine ⟨⟨g,hg⟩, ?_, hs.trans hout, hcompact.of_isClosed_subset isClosed_closure ht,
    ht.trans hsource⟩
  filter_upwards [hχ] with x hx
  change χ x • h (C.chart i x) = h (C.chart i x)
  rw [hx, one_smul]

/-- Equality near a compact block transports through the inverse chart to
equality of every finite-order derivative at every point of the block. -/
theorem CompactChartCover.iteratedFDeriv_extension {C : CompactChartCover ι E M}
    {i : ι} {g : M → F} {h : E → F}
    (hg : g =ᶠ[𝓝ˢ (C.block i)] (h ∘ C.chart i)) {x : M} (hx : x ∈ C.block i) (k : ℕ) :
    iteratedFDeriv ℝ k (g ∘ (C.chart i).symm) (C.chart i x) =
      iteratedFDeriv ℝ k h (C.chart i x) := by
  have hxs := C.block_subset_source i hx
  have hxt := (C.chart i).map_source hxs
  have hy : ContinuousAt (C.chart i).symm (C.chart i x) :=
    (C.chart i).symm.continuousAt hxt
  have ht : Tendsto (C.chart i).symm (𝓝 (C.chart i x)) (𝓝 x) := by
    simpa only [(C.chart i).left_inv hxs] using hy.tendsto
  have he : g ∘ (C.chart i).symm =ᶠ[𝓝 (C.chart i x)] h := by
    filter_upwards [(hg.filter_mono (nhds_le_nhdsSet hx)).comp_tendsto ht,
      (C.chart i).open_target.mem_nhds hxt] with y he hy
    change g ((C.chart i).symm y) = h y
    exact he.trans (congrArg h ((C.chart i).right_inv hy))
  exact (he.iteratedFDeriv ℝ k).eq_of_nhds

end GenericRigidity.Whitney
