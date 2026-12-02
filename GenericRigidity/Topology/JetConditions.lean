module

public import GenericRigidity.Topology.Neighborhoods
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Open conditions on ordinary derivatives in charts

The finite tuple consists of ordinary continuous multilinear derivatives, with
order zero included. The target product contains arbitrary multilinear maps;
no symmetry or independence of these ambient coordinates is assumed.
-/

@[expose] public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The finite product of ambient multilinear derivative spaces through order r. -/
abbrev DerivativeTuple (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (r : ℕ) :=
  (k : Fin (r+1)) → ContinuousMultilinearMap ℝ (fun _ : Fin k.val => E) F

/-- A chart point together with the finite list of derivatives of a smooth map there.
Its geometric interpretation requires the point to lie in the chart source. -/
noncomputable def derivativesInChart (e : OpenPartialHomeomorph M E) (r : ℕ)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (x : M) : E × DerivativeTuple E F r :=
  (e x, fun k => iteratedFDeriv ℝ k.val (fun y => f (e.symm y)) (e x))

theorem continuousOn_derivativesInChart (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) (r : ℕ)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
    ContinuousOn (derivativesInChart e r f) e.source := by
  exact e.continuousOn.prodMk (continuousOn_pi.mpr fun k =>
    continuousOn_chartDerivative f e he k.val)

private theorem exists_derivative_condition_neighborhood {ι : Type*} (r : ℕ) (e : ι → OpenPartialHomeomorph M E)
    (he : ∀ i, e i ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) (K : ι → Set M)
    (hK : ∀ i, IsCompact (K i)) (hdom : ∀ i, K i ⊆ (e i).source) (hlf : LocallyFinite K)
    (U : ι → Set (E × DerivativeTuple E F r)) (hU : ∀ i, IsOpen (U i))
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (hf : ∀ i, MapsTo (derivativesInChart (e i) r f) (K i) (U i)) :
    ∃ S : Set (ChartTest E M), LocallyFinite (fun j : S => j.val.carrier) ∧
      (_root_.Finite ι → S.Finite) ∧ chartNeighborhood E M F f r S ⊆
      {f | ∀ i, MapsTo (derivativesInChart (e i) r f) (K i) (U i)} := by
  classical
  have hc (i : ι) : IsCompact (derivativesInChart (e i) r f '' K i) :=
    (hK i).image_of_continuousOn ((continuousOn_derivativesInChart (e i) (he i) r f).mono (hdom i))
  have hm (i : ι) := (hc i).exists_thickening_subset_open (hU i)
    (image_subset_iff.mpr (hf i))
  let δ (i : ι) := (hm i).choose
  have hδ (i : ι) : 0 < δ i := (hm i).choose_spec.1
  let I := {i | (K i).Nonempty}
  let t (i : I) : ChartTest E M := ⟨e i, he i, K i, hK i, i.prop, hdom i, δ i, hδ i⟩
  have ht : LocallyFinite (fun j : range t => j.val.carrier) :=
    LocallyFinite.of_comp_surjective rangeFactorization_surjective
      (hlf.comp_injective (Subtype.val_injective : Function.Injective ((↑) : I → ι)))
  refine ⟨range t, ht, ?_, ?_⟩
  · intro _
    exact finite_range _

  intro g hg i x hx
  let j : I := ⟨i, ⟨x,hx⟩⟩
  apply (hm i).choose_spec.2
  apply Metric.mem_thickening_iff.mpr
  refine ⟨derivativesInChart (e i) r f x, ⟨x,hx,rfl⟩, ?_⟩
  change max (dist (e i x) (e i x)) (dist (derivativesInChart (e i) r g x).2
    (derivativesInChart (e i) r f x).2) < δ i
  rw [dist_self, max_lt_iff]
  refine ⟨hδ i, (dist_pi_lt_iff (hδ i)).mpr ?_⟩
  intro k
  rw [dist_eq_norm]
  exact hg (t j) ⟨j,rfl⟩ x hx k.val (Nat.le_of_lt_succ k.isLt)

/-- On a locally finite family of compact chart sets, prescribe any open condition
on the base coordinate and derivatives through a fixed finite order. The smooth maps
satisfying all the conditions form a strongly open set. -/
theorem isOpen_derivativesInChart_strong {ι : Type*} (r : ℕ) (e : ι → OpenPartialHomeomorph M E)
    (he : ∀ i, e i ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) (K : ι → Set M)
    (hK : ∀ i, IsCompact (K i)) (hdom : ∀ i, K i ⊆ (e i).source) (hlf : LocallyFinite K)
    (U : ι → Set (E × DerivativeTuple E F r)) (hU : ∀ i, IsOpen (U i)) :
    (strongTopology E M F).IsOpen
      {f | ∀ i, MapsTo (derivativesInChart (e i) r f) (K i) (U i)} := by
  let := strongTopology E M F
  apply isOpen_iff_mem_nhds.mpr
  intro f hf
  obtain ⟨S, hS, _, hs⟩ := exists_derivative_condition_neighborhood r e he K hK hdom hlf U hU f hf
  exact (nhds_basis_strong f).mem_iff.mpr ⟨(r,S), hS, hs⟩

/-- Finite families of open conditions on compact chart sets are weakly open. -/
theorem isOpen_derivativesInChart_weak {ι : Type*} [Finite ι] (r : ℕ) (e : ι → OpenPartialHomeomorph M E)
    (he : ∀ i, e i ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) (K : ι → Set M)
    (hK : ∀ i, IsCompact (K i)) (hdom : ∀ i, K i ⊆ (e i).source)
    (U : ι → Set (E × DerivativeTuple E F r)) (hU : ∀ i, IsOpen (U i)) :
    (weakTopology E M F).IsOpen
      {f | ∀ i, MapsTo (derivativesInChart (e i) r f) (K i) (U i)} := by
  let := weakTopology E M F
  apply isOpen_iff_mem_nhds.mpr
  intro f hf
  obtain ⟨S, _, hS, hs⟩ := exists_derivative_condition_neighborhood r e he K hK hdom
    (locallyFinite_of_finite K) U hU f hf
  exact (nhds_basis_weak f).mem_iff.mpr ⟨(r,S), (hS inferInstance).to_subtype, hs⟩

/-- Simultaneous avoidance of chartwise closed exceptional sets is strongly open. -/
theorem isOpen_avoid_closed_derivativesInChart {ι : Type*} (r : ℕ) (e : ι → OpenPartialHomeomorph M E)
    (he : ∀ i, e i ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) (K : ι → Set M)
    (hK : ∀ i, IsCompact (K i)) (hdom : ∀ i, K i ⊆ (e i).source) (hlf : LocallyFinite K)
    (Z : ι → Set (E × DerivativeTuple E F r)) (hZ : ∀ i, IsClosed (Z i)) :
    (strongTopology E M F).IsOpen
      {f | ∀ i, ∀ x ∈ K i, derivativesInChart (e i) r f x ∉ Z i} :=
  isOpen_derivativesInChart_strong r e he K hK hdom hlf (fun i => (Z i)ᶜ)
    (fun i => (hZ i).isOpen_compl)

/-- A continuous function of the finite derivative tuple may be tested against a
closed exceptional set in any topological space. Both the test and its target
may depend on the chart index. -/
theorem isOpen_avoid_closed_of_continuous {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] (r : ℕ) (e : ι → OpenPartialHomeomorph M E)
    (he : ∀ i, e i ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) (K : ι → Set M)
    (hK : ∀ i, IsCompact (K i)) (hdom : ∀ i, K i ⊆ (e i).source) (hlf : LocallyFinite K)
    (A : ∀ i, E × DerivativeTuple E F r → Y i) (hA : ∀ i, Continuous (A i))
    (Z : ∀ i, Set (Y i)) (hZ : ∀ i, IsClosed (Z i)) :
    (strongTopology E M F).IsOpen
      {f | ∀ i, ∀ x ∈ K i, A i (derivativesInChart (e i) r f x) ∉ Z i} :=
  isOpen_avoid_closed_derivativesInChart r e he K hK hdom hlf (fun i => A i ⁻¹' Z i)
    (fun i => (hZ i).preimage (hA i))

end GenericRigidity.Whitney
