module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
public import Mathlib.Geometry.Manifold.ContMDiff.Atlas
public import Mathlib.Geometry.Manifold.PartitionOfUnity
public import Mathlib.Topology.Algebra.Support
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.NhdsSet

/-! Lift a linear family of coordinate perturbations to a smooth family supported
in one compact part of a chart. -/

@[expose] public section

namespace GenericRigidity.Exceptional

open Set Filter Function
open scoped ContDiff Manifold Topology

variable {E M F P : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [AddCommMonoid P] [Module ℝ P]

noncomputable section

/-- Multiply a coordinate family by a cutoff whose support stays inside the chart.
The values of the totalized chart outside its source have no effect. -/
def liftChartFamily
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (χ : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ), ℝ⟯) (hχ : tsupport (χ : M → ℝ) ⊆ e.source)
    (A : P →ₗ[ℝ] (E → F)) (hA : ∀ p, ContDiff ℝ ∞ (A p)) :
    P →ₗ[ℝ] C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ where
  toFun p := ⟨fun x => χ x • A p (e x), by
    apply contMDiff_of_tsupport
    intro x hx
    have hx' : x ∈ e.source := hχ (tsupport_smul_subset_left (χ : M → ℝ)
      (A p ∘ e) hx)
    exact χ.contMDiff.contMDiffAt.smul
      ((hA p).contDiffAt.contMDiffAt.comp x (contMDiffAt_of_mem_maximalAtlas he hx'))⟩
  map_add' p q := by
    ext x
    change χ x • A (p + q) (e x) = χ x • A p (e x) + χ x • A q (e x)
    simp only [map_add, Pi.add_apply, smul_add]
  map_smul' r p := by
    ext x
    change χ x • A (r • p) (e x) = r • (χ x • A p (e x))
    simpa only [map_smul, Pi.smul_apply] using smul_comm (χ x) r (A p (e x))

@[simp] theorem liftChartFamily_apply
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (χ : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ), ℝ⟯) (hχ : tsupport (χ : M → ℝ) ⊆ e.source)
    (A : P →ₗ[ℝ] (E → F)) (hA : ∀ p, ContDiff ℝ ∞ (A p)) (p : P) (x : M) :
    liftChartFamily e he χ hχ A hA p x = χ x • A p (e x) := rfl

/-- One compactly supported smooth linear family realizes the given coordinate family
simultaneously near a prescribed compact subset of a compatible chart. -/
theorem exists_chartPerturbation
    [FiniteDimensional ℝ E] [T2Space M] [SecondCountableTopology M]
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    {K : Set M} (hK : IsCompact K) (hKe : K ⊆ e.source)
    (A : P →ₗ[ℝ] (E → F)) (hA : ∀ p, ContDiff ℝ ∞ (A p)) :
    ∃ L : Set M, IsCompact L ∧ L ⊆ e.source ∧
      ∃ Φ : P →ₗ[ℝ] C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
        (∀ p, tsupport (Φ p : M → F) ⊆ L) ∧
        (∀ᶠ x in 𝓝ˢ K, ∀ p, Φ p x = A p (e x)) ∧
        (∀ x ∈ K, ∀ᶠ y in 𝓝 (e x), ∀ p, Φ p (e.symm y) = A p y) := by
  letI : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace E M
  obtain ⟨L, hL, hKi, hLe⟩ := exists_compact_between hK e.open_source hKe
  obtain ⟨χ, h1, h0, _⟩ :=
    exists_contMDiffMap_one_nhds_of_subset_interior 𝓘(ℝ, E) hK.isClosed hKi (n := ⊤)
  have hχL : tsupport (χ : M → ℝ) ⊆ L := by
    apply hL.isClosed.closure_subset_iff.mpr
    intro y hy
    by_contra hn
    exact hy (h0 y hn)
  let Φ := liftChartFamily e he χ (hχL.trans hLe) A hA
  refine ⟨L, hL, hLe, Φ, ?_, ?_, ?_⟩
  · intro p
    exact (tsupport_smul_subset_left (χ : M → ℝ) (A p ∘ e)).trans hχL
  · filter_upwards [h1] with x hx p
    simp only [Φ, liftChartFamily_apply, hx, one_smul]
  · intro x hx
    have htarget : e x ∈ e.target := e.map_source (hKe hx)
    have hc := (e.continuousAt_symm htarget).tendsto
    rw [e.left_inv (hKe hx)] at hc
    have hone : ∀ᶠ y in 𝓝 (e x), χ (e.symm y) = 1 :=
      hc.eventually (h1.filter_mono (nhds_le_nhdsSet hx))
    filter_upwards [hone, e.open_target.mem_nhds htarget] with y hy hyt p
    simp only [Φ, liftChartFamily_apply, hy, one_smul, e.right_inv hyt]

end
end GenericRigidity.Exceptional



