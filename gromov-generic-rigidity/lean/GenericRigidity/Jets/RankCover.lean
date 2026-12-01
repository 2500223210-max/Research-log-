module

public import GenericRigidity.Jets.ChartRank

/-! # Lifting a matrix rank cover to full ordinary jet space -/

@[expose] public section

open Set
open scoped ContDiff

namespace GenericRigidity.Jets

abbrev FirstSecondIndex (n r : ℕ) :=
  {α : JetIndex n r // order α.val = 1 ∨ order α.val = 2}

abbrev OtherJetIndex (n r : ℕ) :=
  {α : JetIndex n r // ¬ (order α.val = 1 ∨ order α.val = 2)}

abbrev RankCoordinates (n q r : ℕ) := FirstSecondIndex n r → Fin q → ℝ
abbrev OtherCoordinates (n q r : ℕ) := OtherJetIndex n r → Fin q → ℝ

/-- The first and second rows and the complementary rows independently specify the full jet. -/
noncomputable def splitRankCoordinates (n q r : ℕ) :
    OrdinaryJet n q r ≃L[ℝ] RankCoordinates n q r × OtherCoordinates n q r := by
  classical
  apply LinearEquiv.toContinuousLinearEquiv
  exact {
    toFun := fun u => (firstSecondRows u, fun α j => u j α.val)
    invFun := fun v j α => if h : order α.val = 1 ∨ order α.val = 2 then v.1 ⟨α,h⟩ j
      else v.2 ⟨α,h⟩ j
    left_inv := fun u => by ext j α; dsimp only; split <;> rfl
    right_inv := fun v => by
      apply Prod.ext
      · ext α j
        exact dite_eq_left α.prop
      · ext α j
        exact dite_eq_right α.prop
    map_add' := fun _ _ => rfl
    map_smul' := fun _ _ => rfl }

@[simp] theorem splitRankCoordinates_fst {n q r : ℕ} (u : OrdinaryJet n q r) :
    (splitRankCoordinates n q r u).1 = firstSecondRows u := rfl

private abbrev exactOrders (n k : ℕ) := ↥((Finset.univ : Finset (Fin n)).finsuppAntidiag k)

private def firstSecondIndexEquiv {n r : ℕ} (hr : 2 ≤ r) :
    FirstSecondIndex n r ≃ exactOrders n 1 ⊕ exactOrders n 2 := by
  classical
  have mem {α : MultiIndex n} {k : ℕ} (h : order α = k) : α ∈
      (Finset.univ : Finset (Fin n)).finsuppAntidiag k :=
    Finset.mem_finsuppAntidiag'.2 ⟨h, Finset.subset_univ _⟩
  have deg {k : ℕ} (α : exactOrders n k) : order α.val = k :=
    (Finset.mem_finsuppAntidiag'.1 α.prop).1
  exact {
    toFun := fun α => if h : order α.val.val = 1 then Sum.inl ⟨α.val.val,mem h⟩
      else Sum.inr ⟨α.val.val,mem (α.prop.resolve_left h)⟩
    invFun := Sum.elim (fun α => ⟨⟨α.val, by have := deg α; omega⟩,Or.inl (deg α)⟩)
      (fun α => ⟨⟨α.val, by have := deg α; omega⟩,Or.inr (deg α)⟩)
    left_inv := fun α => by dsimp only; split <;> rfl
    right_inv := fun a => by
      cases a with
      | inl α => simp [deg α]
      | inr α => simp [deg α] }

/-- The rank matrix has n first derivative rows and n(n+1)/2 symmetric second derivative rows. -/
theorem card_firstSecondIndex {n r : ℕ} (hr : 2 ≤ r) :
    Fintype.card (FirstSecondIndex n r) = n + n * (n + 1) / 2 := by
  rw [Fintype.card_congr (firstSecondIndexEquiv hr), Fintype.card_sum]
  simp [exactOrders, Finset.card_finsuppAntidiag_nat_eq_multichoose,
    Nat.multichoose_eq, Nat.choose_two_right, Nat.mul_comm]

/-- Every parameter chart of a set of first/second matrices gives a parameter chart
of its full jet preimage, by adjoining unrestricted remaining derivative coordinates. -/
theorem lift_rankCoordinates_cover {n q r : ℕ} {ι : Type*} {D : ι → Type*}
    [∀ i, NormedAddCommGroup (D i)] [∀ i, NormedSpace ℝ (D i)] [∀ i, FiniteDimensional ℝ (D i)]
    (bad : Set (RankCoordinates n q r)) (U : ∀ i, Set (D i)) (φ : ∀ i, D i → RankCoordinates n q r)
    (hφ : ∀ i, DifferentiableOn ℝ (φ i) (U i)) (hc : bad ⊆ ⋃ i, φ i '' U i)
    (hd : ∀ i, n + Module.finrank ℝ (D i) < Module.finrank ℝ (RankCoordinates n q r)) :
    ∃ ψ : ∀ i, D i × OtherCoordinates n q r → OrdinaryJet n q r,
      (∀ i, DifferentiableOn ℝ (ψ i) (U i ×ˢ univ)) ∧
      ((fun u : OrdinaryJet n q r => (splitRankCoordinates n q r u).1) ⁻¹' bad ⊆
        ⋃ i, ψ i '' (U i ×ˢ univ)) ∧
      ∀ i, n + Module.finrank ℝ (D i × OtherCoordinates n q r) <
        Module.finrank ℝ (OrdinaryJet n q r) := by
  let S := splitRankCoordinates n q r
  refine ⟨fun i p => S.symm (φ i p.1, p.2), ?_, ?_, ?_⟩
  · intro i
    exact S.symm.differentiable.comp_differentiableOn
      (((hφ i).comp differentiable_fst.differentiableOn mapsTo_fst_prod).prodMk
        differentiable_snd.differentiableOn)
  · intro u hu
    obtain ⟨i,t,ht,he⟩ := mem_iUnion.mp (hc hu)
    exact mem_iUnion.mpr ⟨i, ⟨(t,(S u).2), ⟨ht, mem_univ _⟩, by
      change S.symm (φ i t, (S u).2) = u
      rw [he]; exact S.symm_apply_apply u⟩⟩
  · intro i
    have := hd i
    rw [S.toLinearEquiv.finrank_eq, Module.finrank_prod, Module.finrank_prod]
    omega

/-- The actual matrix rank-deficient fiber pulled back to ordinary jets. -/
def rankDeficientJets (n q r : ℕ) : Set (OrdinaryJet n q r) :=
  {u | (firstSecondRows u).rank < q}

theorem isClosed_rankDeficientJets (n q r : ℕ) : IsClosed (rankDeficientJets n q r) := by
  have hc : Continuous (fun u : OrdinaryJet n q r => firstSecondRows u) := by
    apply continuous_pi
    intro α
    exact continuous_pi fun j => (continuous_apply α.val).comp (continuous_apply j)
  simpa only [rankDeficientJets, Fintype.card_fin] using
    GenericRigidity.isClosed_rankDeficient_preimage hc

/-- The strict rank bound complementary to full chart spanning uses this same bad fiber. -/
theorem firstSecondRows_rank_eq_of_not_mem {n q r : ℕ} {u : OrdinaryJet n q r}
    (hu : u ∉ rankDeficientJets n q r) : (firstSecondRows u).rank = q := by
  have hle := Matrix.rank_le_card_width (firstSecondRows u)
  simpa only [Fintype.card_fin] using le_antisymm hle (by simpa [rankDeficientJets] using hu)

end GenericRigidity.Jets
