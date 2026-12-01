module

public import GenericRigidity.Exceptional.FiniteBadFamily
public import GenericRigidity.Exceptional.PolynomialImageRelations
public import GenericRigidity.Exceptional.Rank

/-! # The combined closed exceptional fiber in the maximal target dimension -/

@[expose] public section

open Set MvPolynomial GenericRigidity.Jets
open scoped ContDiff ENNReal

namespace GenericRigidity.Exceptional

variable {n d s : ℕ}

local notation "J" => Fin (d+1) × JetIndex n (s+1)

/-- The actual prolonged critical fibers together with deficient first/second rows. -/
noncomputable def combinedBadFiber (hs : 2 ≤ s+1)
    (r : ℕ → MvPolynomial (Fin (d+1) × JetIndex n s) ℝ) (m : ℕ) : Set (J → ℝ) :=
  criticalChainBadFiber r m ∪ {z | (Matrix.of (fun i a => z (a,firstSecondSelector n hs i))).rank < d+1}

theorem isClosed_combinedBadFiber (hs : 2 ≤ s+1)
    (r : ℕ → MvPolynomial (Fin (d+1) × JetIndex n s) ℝ) (m : ℕ) :
    IsClosed (combinedBadFiber hs r m) := by
  apply (isClosed_criticalChainBadFiber r m).union
  have hc : Continuous (fun z : J → ℝ => Matrix.of (fun i a => z (a,firstSecondSelector n hs i))) :=
    continuous_pi fun i => continuous_pi fun a => continuous_apply _
  simpa only [Fintype.card_fin] using GenericRigidity.isClosed_rankDeficient_preimage hc

/-- Coordinate relations for the union at the weaker of its two codimension bounds. -/
theorem coordinateRelations_combinedBadFiber (hs : 2 ≤ s+1) (htarget : d+2 = n*(n+1)/2)
    (r : ℕ → MvPolynomial (Fin (d+1) × JetIndex n s) ℝ) (m : ℕ)
    (hcrit : HasCoordinateRelations (Fintype.card J - (n+1)) (criticalChainBadFiber r m)) :
    HasCoordinateRelations (Fintype.card J - (n+1)) (combinedBadFiber hs r m) :=
  hcrit.union ((coordinateRelations_firstSecondJetRank n d hs htarget).weaken (by omega))

/-- A single closed fiber selected from R before the map and open set are specified
enforces dense polynomial nonvanishing and full first/second rank everywhere. -/
theorem exists_combined_bad_family (hs : 2 ≤ s+1) (htarget : d+2 = n*(n+1)/2)
    (R : MvPolynomial (Fin (d+1) × JetIndex n s) ℝ) (hR : R ≠ 0) :
    ∃ m ≤ R.totalDegree, ∃ r : ℕ → MvPolynomial (Fin (d+1) × JetIndex n s) ℝ,
      r 0 = R ∧ IsClosed (combinedBadFiber hs r m) ∧
      HasCoordinateRelations (Fintype.card J - (n+1)) (combinedBadFiber hs r m) ∧
      dimH (combinedBadFiber hs r m) ≤ (Fintype.card J - (n+1) : ℕ) ∧
      ∀ (f : (Fin n → ℝ) → Fin (d+1) → ℝ) (U : Set (Fin n → ℝ)),
        IsOpen U → ContDiffOn ℝ ∞ f U →
        (∀ x ∈ U, Function.uncurry (jetAt (s+1) f x) ∉ combinedBadFiber hs r m) →
        U ⊆ closure (U ∩ {x | eval (Function.uncurry (jetAt s f x)) R ≠ 0}) ∧
        ∀ x ∈ U, (Matrix.of (fun i a => jetAt (s+1) f x a (firstSecondSelector n hs i))).rank = d+1 := by
  obtain ⟨m, hm, r, hr, _, _, hcrit, _, hgood⟩ := exists_finite_critical_bad_family R hR
  have hcl := isClosed_combinedBadFiber hs r m
  have hrel := coordinateRelations_combinedBadFiber hs htarget r m (by
    simpa only [Fintype.card_prod, Fintype.card_fin, card_jetIndex] using hcrit)
  refine ⟨m, hm, r, hr, hcl, hrel, ?_, ?_⟩
  · simpa only [hcl.closure_eq] using dimH_closure_le_of_coordinate_relations _ hrel
  · intro f U hU hf hav
    refine ⟨hgood f U hU hf (fun x hx hz => hav x hx (Or.inl hz)), ?_⟩
    intro x hx
    apply le_antisymm
    · simpa only [Fintype.card_fin] using Matrix.rank_le_card_width
        (Matrix.of (fun i a => jetAt (s+1) f x a (firstSecondSelector n hs i)))
    · apply le_of_not_gt
      exact fun h => hav x hx (Or.inr h)

end GenericRigidity.Exceptional
