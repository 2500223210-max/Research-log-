module

public import GenericRigidity.Exceptional.RankGenericity
public import GenericRigidity.Exceptional.TranslatedJetAvoidance
public import GenericRigidity.Gluing.CombinedWhitneyAssembly

/-! # Strong density for one combined exceptional fiber on all chart blocks -/

@[expose] public section

open Set GenericRigidity.Jets GenericRigidity.Exceptional
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Gluing

/-- A single descent chain with the coordinate relations of the combined bad fiber
gives strong open dense avoidance on the entire countable compact chart cover. -/
theorem isOpen_dense_combinedCoverAvoidance_constant
    {n d s : ℕ} {ι E M F : Type*} [Countable ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] [T2Space M] [SecondCountableTopology M]
    [IsManifold 𝓘(ℝ, E) ∞ M] [NormedAddCommGroup F] [NormedSpace ℝ F]
    (hs : 2 ≤ s+1) (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin (d+1) → ℝ))
    (C : Whitney.CompactChartCover ι E M)
    (r : ℕ → MvPolynomial (Fin (d+1) × JetIndex n s) ℝ) (m : ℕ)
    (hrel : HasCoordinateRelations (Fintype.card (Fin (d+1) × JetIndex n (s+1)) - (n+1))
      (combinedBadFiber hs r m)) :
    (Whitney.strongTopology E M F).IsOpen (combinedCoverAvoidance hs A B C (fun _ => r) (fun _ => m)) ∧
      @Dense _ (Whitney.strongTopology E M F) (combinedCoverAvoidance hs A B C (fun _ => r) (fun _ => m)) := by
  let bad : Set (OrdinaryJet n (d+1) (s+1)) := Function.uncurry ⁻¹' combinedBadFiber hs r m
  have hflat : Continuous (fun u : OrdinaryJet n (d+1) (s+1) => Function.uncurry u) :=
    continuous_pi fun j => (continuous_apply j.2).comp (continuous_apply j.1)
  have hbad : IsClosed bad := (isClosed_combinedBadFiber hs r m).preimage hflat
  have H := C.isOpen_dense_avoidsClosedOrdinaryJets A B.symm bad hbad
    (fun K _ base hb => dense_avoiding_translatedJet (Nat.succ_pos d) base hb
      (by simpa only [Fintype.card_prod, Fintype.card_fin, card_jetIndex] using hrel))
  let O := {f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ | ∀ i x, x ∈ C.block i →
    Whitney.rankOrdinaryJetReadout A B.symm (Whitney.derivativesInChart (C.chart i) (s+1) f x).2 ∉ bad}
  have he : O = combinedCoverAvoidance hs A B C (fun _ => r) (fun _ => m) := by
    ext f
    change (∀ i x, x ∈ C.block i → _) ↔ ∀ i x, x ∈ C.block i → _
    constructor <;> intro h i x hx
    · have h' := h i x hx
      rw [Whitney.rankOrdinaryJetReadout_derivativesInChart_eq_jetAt A B.symm f
        (C.chart i) (C.compatible i) (C.block_subset_source i hx)] at h'
      exact h'
    · rw [Whitney.rankOrdinaryJetReadout_derivativesInChart_eq_jetAt A B.symm f
        (C.chart i) (C.compatible i) (C.block_subset_source i hx)]
      exact h i x hx
  change (Whitney.strongTopology E M F).IsOpen O ∧ @Dense _ (Whitney.strongTopology E M F) O at H
  rwa [he] at H

end GenericRigidity.Gluing
