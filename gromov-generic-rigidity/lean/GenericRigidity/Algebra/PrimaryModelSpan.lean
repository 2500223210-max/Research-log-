module

public import GenericRigidity.Algebra.PrimaryModelKernel
public import GenericRigidity.Algebra.ModelKernelSpan

/-! Actual affine graph generators of the model kernel in primary Finsupp jet coordinates. -/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.PrimaryModelSpan

open GenericRigidity.Jets.Ordinary ModelElimination GraphGeometry PrimaryModelKernel
open scoped ContDiff

/-- The primary jet at ones of the constant or an actual graph coordinate. -/
def generator {k : ℕ} (j : Option (Component k)) : Jets.OrdinaryJet (k+2) 1 (k+4) :=
  scalarJet (k+4) (fun _ => 1) (graphEval (affineGraphPolynomial j))

theorem transport_generator {k : ℕ} (j : Option (Component k)) :
    primaryJetEquiv _ _ _ (generator j) = affineGraphJet j :=
  scalarJet_transport_on _ isOpen_univ (Set.mem_univ _) _
    (smooth_graphEval _).contDiffOn

theorem generators_linearIndependent (k : ℕ) : LinearIndependent ℝ (generator (k := k)) := by
  apply Fintype.linearIndependent_iff.mpr
  intro a ha
  apply Fintype.linearIndependent_iff.mp (affineGraphJets_linearIndependent k) a
  simpa only [map_sum, map_smul, transport_generator, map_zero] using
    congrArg (primaryJetEquiv (k+2) 1 (k+4)) ha

theorem kernel_eq_span (k : ℕ) :
    LinearMap.ker (PrimaryModelKernel.residual k (fun _ => 1)) =
      Submodule.span ℝ (Set.range (generator (k := k))) := by
  let e := primaryJetEquiv (k+2) 1 (k+4)
  have him : e.toLinearMap '' Set.range (generator (k := k)) = Set.range (affineGraphJet (k := k)) := by
    ext v
    constructor
    · rintro ⟨_,⟨j,rfl⟩,rfl⟩
      exact ⟨j,(transport_generator j).symm⟩
    · rintro ⟨j,rfl⟩
      exact ⟨_,⟨j,rfl⟩,transport_generator j⟩
  ext v
  rw [mem_kernel_iff, ← eliminatedJetKernel_eq_ker, eliminatedJetKernel_eq_span, ← him,
    ← Submodule.map_span]
  constructor
  · rintro ⟨w,hw,he⟩
    exact e.injective he ▸ hw
  · intro hv
    exact ⟨v,hv,rfl⟩

theorem exists_generator_of_vanishes_on {k : ℕ} {U : Set (GraphDomain k)} (hU : IsOpen U)
    (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U)
    (hz : VanishesThrough (k+2) (fun _ => 1) (eliminatedSmooth u)) :
    ∃ (b : ℝ) (a : Component k → ℝ), scalarJet (k+4) (fun _ => 1) u =
      b • generator none + ∑ j, a j • generator (some j) := by
  obtain ⟨b,a,ha⟩ := exists_affineGraphJet_of_vanishes_on hU hc u hu hz
  refine ⟨b,a,(primaryJetEquiv (k+2) 1 (k+4)).injective ?_⟩
  simpa only [scalarJet_transport_on _ hU hc u hu, map_add, map_smul, map_sum,
    transport_generator] using ha

end GenericRigidity.Algebra.PrimaryModelSpan
