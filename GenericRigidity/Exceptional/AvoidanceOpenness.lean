module

public import GenericRigidity.Topology.Basic
public import Mathlib.Geometry.Manifold.ContMDiff.Atlas
public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Topology.MetricSpace.Thickening

/-! # Compact closed-jet avoidance is open in the strong Whitney topology

The derivative order is one fixed natural number for the entire locally finite
family. Each compact chart block gets its own positive tolerance. The topology
is the independent, previously defined Whitney topology.
-/

@[expose] public section

open Set Filter
open scoped Topology Manifold ContDiff

namespace GenericRigidity.Exceptional

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The finite product of the actual continuous multilinear derivatives through order r.
This ambient tower does not impose the symmetry relations satisfied by holonomic jets. -/
abbrev DerivativeTower (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (r : ℕ) :=
  (k : Fin (r + 1)) → (E [×k.val]→L[ℝ] F)

/-- All coordinate derivatives, evaluated only on the source of the supplied chart. -/
noncomputable def chartDerivativeTower (r : ℕ) (e : OpenPartialHomeomorph M E)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (x : M) : DerivativeTower E F r :=
  fun k => iteratedFDeriv ℝ k.val (fun y => f (e.symm y)) (e x)

theorem continuousOn_chartDerivativeTower (r : ℕ) (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
    ContinuousOn (chartDerivativeTower r e f) e.source := by
  intro x hx
  apply continuousWithinAt_pi.mpr
  intro k
  have hf : ContDiffAt ℝ ∞ (fun y => f (e.symm y)) (e x) :=
    ((f.contMDiff (e.symm (e x))).comp (e x)
      (contMDiffAt_symm_of_mem_maximalAtlas he (e.map_source hx))).contDiffAt
  exact ((hf.continuousAt_iteratedFDeriv (by simp)).comp
    (e.continuousAt hx)).continuousWithinAt

/-- A compact image avoiding a closed fiber set has a uniform positive distance margin. -/
theorem exists_chartDerivativeTower_margin (r : ℕ) (c : Whitney.ChartTest E M)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (Z : Set (DerivativeTower E F r))
    (hZ : IsClosed Z) (hf : ∀ x ∈ c.carrier, chartDerivativeTower r c.chart f x ∉ Z) :
    ∃ ε > 0, ∀ x ∈ c.carrier, ∀ v : DerivativeTower E F r,
      dist v (chartDerivativeTower r c.chart f x) < ε → v ∉ Z := by
  have hc := c.isCompact.image_of_continuousOn
    ((continuousOn_chartDerivativeTower r c.chart c.compatible f).mono c.subset_source)
  obtain ⟨ε, hε, h⟩ := hc.exists_thickening_subset_open hZ.isOpen_compl (by
    rintro _ ⟨x, hx, rfl⟩
    exact hf x hx)
  exact ⟨ε, hε, fun x hx v hv => h (Metric.mem_thickening_iff.mpr
    ⟨chartDerivativeTower r c.chart f x, ⟨x, hx, rfl⟩, hv⟩)⟩

/-- Closed fiber avoidance over locally finite compact chart blocks is open already
at the common finite derivative order. The original radii of c are immaterial. -/
theorem isOpen_avoidance_strongAtOrder {ι : Type*} (r : ℕ)
    (c : ι → Whitney.ChartTest E M)
    (hc : LocallyFinite (fun i => (c i).carrier))
    (Z : ι → Set (DerivativeTower E F r)) (hZ : ∀ i, IsClosed (Z i)) :
    (Whitney.strongTopologyAtOrder E M F r).IsOpen
      {f | ∀ i x, x ∈ (c i).carrier → chartDerivativeTower r (c i).chart f x ∉ Z i} := by
  classical
  let := Whitney.strongTopologyAtOrder E M F r
  apply isOpen_iff_mem_nhds.mpr
  intro f hf
  choose ε hε hm using fun i => exists_chartDerivativeTower_margin r (c i) f (Z i)
    (hZ i) (hf i)
  let t : ι → Whitney.ChartTest E M := fun i =>
    { c i with radius := ε i, radius_pos := hε i }
  have ht : LocallyFinite (fun u : range t => u.val.carrier) :=
    LocallyFinite.of_comp_surjective (Set.rangeFactorization_surjective (f := t)) hc
  have hop : IsOpen (Whitney.chartNeighborhood E M F f r (range t)) :=
    TopologicalSpace.GenerateOpen.basic _ ⟨f, r, range t, le_rfl, ht, rfl⟩
  refine Filter.mem_of_superset
    (hop.mem_nhds (Whitney.mem_chartNeighborhood_self f r (range t))) ?_
  intro g hg i x hx
  apply hm i x hx
  apply (dist_pi_lt_iff (hε i)).mpr
  intro k
  rw [dist_eq_norm]
  exact hg (t i) (mem_range_self i) x hx k.val (Nat.le_of_lt_succ k.isLt)

/-- The same compact-fiber avoidance condition is open in strong C-infinity topology. -/
theorem isOpen_avoidance_strong {ι : Type*} (r : ℕ)
    (c : ι → Whitney.ChartTest E M)
    (hc : LocallyFinite (fun i => (c i).carrier))
    (Z : ι → Set (DerivativeTower E F r)) (hZ : ∀ i, IsClosed (Z i)) :
    (Whitney.strongTopology E M F).IsOpen
      {f | ∀ i x, x ∈ (c i).carrier → chartDerivativeTower r (c i).chart f x ∉ Z i} := by
  have hle : Whitney.strongTopology E M F ≤ Whitney.strongTopologyAtOrder E M F r := by
    rw [Whitney.strongTopology_eq_iInf_atOrder]
    exact iInf_le _ r
  exact TopologicalSpace.le_def.mp hle _ (isOpen_avoidance_strongAtOrder r c hc Z hZ)

/-- Finitely many compact chart avoidance conditions are open even in the weak
smooth topology, without compactness of the whole source. -/
theorem isOpen_avoidance_weak {ι : Type*} [Finite ι] (r : ℕ)
    (c : ι → Whitney.ChartTest E M)
    (Z : ι → Set (DerivativeTower E F r)) (hZ : ∀ i, IsClosed (Z i)) :
    (Whitney.weakTopology E M F).IsOpen
      {f | ∀ i x, x ∈ (c i).carrier → chartDerivativeTower r (c i).chart f x ∉ Z i} := by
  classical
  let := Whitney.weakTopology E M F
  apply isOpen_iff_mem_nhds.mpr
  intro f hf
  choose ε hε hm using fun i => exists_chartDerivativeTower_margin r (c i) f (Z i)
    (hZ i) (hf i)
  let t : ι → Whitney.ChartTest E M := fun i =>
    { c i with radius := ε i, radius_pos := hε i }
  have hop : IsOpen (Whitney.chartNeighborhood E M F f r (range t)) :=
    Whitney.isOpen_chartNeighborhood_weak f r (range t)
  refine Filter.mem_of_superset
    (hop.mem_nhds (Whitney.mem_chartNeighborhood_self f r (range t))) ?_
  intro g hg i x hx
  apply hm i x hx
  apply (dist_pi_lt_iff (hε i)).mpr
  intro k
  rw [dist_eq_norm]
  exact hg (t i) (mem_range_self i) x hx k.val (Nat.le_of_lt_succ k.isLt)

/-- A continuous finite-jet coordinate map transports any closed fiber condition
to the derivative tower. Each chart may use its own coordinate presentation. -/
theorem isOpen_avoidance_observations_strongAtOrder {ι : Type*} {J : ι → Type*}
    [∀ i, TopologicalSpace (J i)] (r : ℕ) (c : ι → Whitney.ChartTest E M)
    (hc : LocallyFinite (fun i => (c i).carrier))
    (φ : ∀ i, DerivativeTower E F r → J i) (hφ : ∀ i, Continuous (φ i))
    (Z : ∀ i, Set (J i)) (hZ : ∀ i, IsClosed (Z i)) :
    (Whitney.strongTopologyAtOrder E M F r).IsOpen
      {f | ∀ i x, x ∈ (c i).carrier → φ i (chartDerivativeTower r (c i).chart f x) ∉ Z i} :=
  isOpen_avoidance_strongAtOrder r c hc (fun i => (φ i) ⁻¹' Z i)
    (fun i => (hZ i).preimage (hφ i))

/-- Strong smooth version of closed avoidance through continuous jet coordinates. -/
theorem isOpen_avoidance_observations_strong {ι : Type*} {J : ι → Type*}
    [∀ i, TopologicalSpace (J i)] (r : ℕ) (c : ι → Whitney.ChartTest E M)
    (hc : LocallyFinite (fun i => (c i).carrier))
    (φ : ∀ i, DerivativeTower E F r → J i) (hφ : ∀ i, Continuous (φ i))
    (Z : ∀ i, Set (J i)) (hZ : ∀ i, IsClosed (Z i)) :
    (Whitney.strongTopology E M F).IsOpen
      {f | ∀ i x, x ∈ (c i).carrier → φ i (chartDerivativeTower r (c i).chart f x) ∉ Z i} :=
  isOpen_avoidance_strong r c hc (fun i => (φ i) ⁻¹' Z i)
    (fun i => (hZ i).preimage (hφ i))

end GenericRigidity.Exceptional
