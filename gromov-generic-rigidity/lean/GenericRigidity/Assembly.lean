module

public import GenericRigidity.Statement
public import GenericRigidity.Topology.ChartCover
public import GenericRigidity.Gluing.GlobalMotion
public import GenericRigidity.Topology.BlockAvoidance
public import GenericRigidity.Jets.ChartRank
public import GenericRigidity.Topology.GenericPolynomial
public import GenericRigidity.Topology.GenericRank

/-!
# Assembly from local conditions on a compact chart cover

This is a conditional connection theorem. It does not assert that the required
open dense set or local motion criterion exists. The conclusion is the original
`GenericMetricRigidity` proposition, with its fixed strong topology and arbitrary
smooth comparison maps. Relative density is required only in the interiors of
the compact chart blocks, which cover the whole source.
-/

public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity

variable {n q : ℕ} {M ι : Type*}

local notation "E" => EuclideanSpace ℝ (Fin n)
local notation "F" => EuclideanSpace ℝ (Fin q)
local notation "Maps" => C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯

/-- Open dense chart conditions, everywhere-spanning derivative columns, and
actual local motions on relatively dense good subsets imply the full stated
rigidity proposition. No genericity condition is imposed on the comparison map. -/
theorem genericMetricRigidity_of_local_criterion_on_cover
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]
    (C : Whitney.CompactChartCover ι E M) (O : Set Maps)
    (hopen : (Whitney.strongTopology E M F).IsOpen O)
    (hdense : @Dense _ (Whitney.strongTopology E M F) O)
    (good : ι → Maps → Set M)
    (hgood : ∀ f ∈ O, ∀ i, interior (C.block i) ⊆
      closure (interior (C.block i) ∩ good i f))
    (hspan : ∀ f ∈ O, ∀ i, ∀ x ∈ C.block i,
      Submodule.span ℝ (range fun a : E ⊕ (E × E) =>
        Gluing.derivativeColumnsInChart (C.chart i) f a x) = ⊤)
    (hlocal : ∀ f ∈ O, ∀ g : Maps, pullbackMetric g = pullbackMetric f →
      ∀ i, ∀ x ∈ interior (C.block i) ∩ good i f,
        ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, (g : M → F) =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    GenericMetricRigidity n q M := by
  let := Whitney.strongTopology E M F
  intro _ _ _
  refine ⟨O, hopen, hdense, ?_⟩
  intro f hf g hmetric
  have hcover : ∀ x : M, ∃ i, x ∈ interior (C.block i) :=
    iUnion_eq_univ_iff.mp C.interiors_cover
  have hspan' : ∀ x : M, ∃ e : OpenPartialHomeomorph M E,
      e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M ∧ x ∈ e.source ∧
      Submodule.span ℝ (range fun a : E ⊕ (E × E) =>
        Gluing.derivativeColumnsInChart e f a x) = ⊤ := by
    intro x
    obtain ⟨i, hi⟩ := hcover x
    exact ⟨C.chart i, C.compatible i, C.block_subset_source i (interior_subset hi),
      hspan f hf i x (interior_subset hi)⟩
  have hd : Dense (⋃ i, interior (C.block i) ∩ good i f) := by
    intro x
    obtain ⟨i, hi⟩ := hcover x
    exact closure_mono (subset_iUnion (fun i => interior (C.block i) ∩ good i f) i)
      (hgood f hf i hi)
  apply Gluing.exists_global_motion_of_dense_local_motion_in_smooth_atlas
    f.contMDiff g.contMDiff hspan' hd
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  exact hlocal f hf g hmetric i x hi

/-- The analytic genericity and global gluing steps are discharged here. The
remaining inputs are explicit geometric properties of the bad jet fibers and
the local motion criterion. In particular the bad-fiber parametrizations must
actually be supplied with the strict dimension bound; they are not inferred
from a predicate merely named "codimension". -/
theorem genericMetricRigidity_of_parametrized_jet_criterion
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M] [Countable ι]
    (C : Whitney.CompactChartCover ι E M) (r : ℕ)
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (bad : ι → Set (Jets.OrdinaryJet n q r)) (hclosed : ∀ i, IsClosed (bad i))
    {κ : ι → Type*} [∀ i, Countable (κ i)] {D : ∀ i, κ i → Type*}
    [∀ i j, NormedAddCommGroup (D i j)] [∀ i j, NormedSpace ℝ (D i j)]
    [∀ i j, FiniteDimensional ℝ (D i j)]
    (U : ∀ i j, Set (D i j)) (φ : ∀ i j, D i j → Jets.OrdinaryJet n q r)
    (hφ : ∀ i j, DifferentiableOn ℝ (φ i j) (U i j))
    (hcover : ∀ i, bad i ⊆ ⋃ j, φ i j '' U i j)
    (hcodim : ∀ i j, n + Module.finrank ℝ (D i j) <
      Module.finrank ℝ (Jets.OrdinaryJet n q r))
    (hrank : ∀ i, ∀ u : Jets.OrdinaryJet n q r, u ∉ bad i →
      (Jets.firstSecondRows u).rank = q)
    (good : ι → Maps → Set M)
    (hgood : ∀ f : Maps, ∀ i,
      (∀ x ∈ C.block i, Whitney.coordinateJet X Y (C.chart i) r f x ∉ bad i) →
      interior (C.block i) ⊆ closure (interior (C.block i) ∩ good i f))
    (hlocal : ∀ f g : Maps, pullbackMetric g = pullbackMetric f →
      ∀ i, ∀ x ∈ interior (C.block i) ∩ good i f,
        ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, (g : M → F) =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    GenericMetricRigidity n q M := by
  let O : Set Maps := {f | ∀ i, ∀ x ∈ C.block i,
    Whitney.coordinateJet X Y (C.chart i) r f x ∉ bad i}
  obtain ⟨hopen, hdense⟩ := C.isOpen_dense_avoiding_parametrized_fibers
    X Y bad hclosed U φ hφ hcover hcodim
  apply genericMetricRigidity_of_local_criterion_on_cover C O hopen hdense good
  · intro f hf i
    exact hgood f i (hf i)
  · intro f hf i x hx
    exact Jets.derivativeColumnsInChart_span_of_jet_rank X Y (C.chart i)
      (C.compatible i) f (C.block_subset_source i hx) r
      (hrank i _ (hf i x hx))
  · intro f _ g hmetric
    exact hlocal f g hmetric

/-- All genericity and globalization obligations reduce to one concrete
nonzero polynomial implying actual local motion. In particular, neither a
closed exceptional set nor an unproved generic-avoidance hypothesis is an
input. The full first/second derivative rank is imposed independently on a
strongly open dense set. -/
theorem genericMetricRigidity_of_polynomial_local_criterion
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M] [Countable ι]
    (C : Whitney.CompactChartCover ι E M)
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (s : ℕ) (P : MvPolynomial (Jets.JetVariable n q s) ℝ) (hP : P ≠ 0)
    (hlocal : ∀ f g : Maps, pullbackMetric g = pullbackMetric f →
      ∀ i, ∀ x ∈ interior (C.block i),
        MvPolynomial.eval (Function.uncurry
          (Whitney.coordinateJet X Y (C.chart i) s f x)) P ≠ 0 →
        ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, (g : M → F) =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    GenericMetricRigidity n q M := by
  intro hn hq hdim
  let := Whitney.strongTopology E M F
  obtain ⟨O, hO, hdO, hgood⟩ := C.exists_isOpen_dense_jetPolynomial_nonzero
    X Y (by omega) P hP
  let A : Set Maps := {f | ∀ i, ∀ x ∈ C.block i,
    Submodule.span ℝ (range fun a => Gluing.derivativeColumnsInChart (C.chart i) f a x) = ⊤}
  obtain ⟨hA, hdA⟩ := C.isOpen_dense_derivativeColumns_spanning X Y (Nat.le_of_lt hdim)
  have h := genericMetricRigidity_of_local_criterion_on_cover C (O ∩ A)
    ((show IsOpen O from hO).inter (show IsOpen A from hA))
    (hdO.inter_of_isOpen_right hdA hA)
    (fun i f => {x | MvPolynomial.eval (Function.uncurry
      (Whitney.coordinateJet X Y (C.chart i) s f x)) P ≠ 0})
    (fun f hf i => hgood f hf.1 i)
    (fun f hf i x hx => hf.2 i x hx)
    (fun f _ g hg i x hx => hlocal f g hg i x hx.1 hx.2)
  exact h hn hq hdim

end GenericRigidity
