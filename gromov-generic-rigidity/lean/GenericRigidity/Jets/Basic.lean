module

public import Mathlib.Algebra.Order.Antidiag.FinsuppEquiv
public import Mathlib.Data.Nat.Choose.Sum
public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.Dimension.Constructions

/-! Ordinary coordinate jets at a fixed source point, including the value. -/

@[expose] public section

namespace GenericRigidity.Jets

abbrev MultiIndex (n : ℕ) := Fin n →₀ ℕ

def order {n : ℕ} (α : MultiIndex n) : ℕ := α.sum fun _ k => k

abbrev JetIndex (n s : ℕ) := {α : MultiIndex n // order α ≤ s}

abbrev OrdinaryJet (n q s : ℕ) := Fin q → JetIndex n s → ℝ

/-- Split the bounded list of derivative indices by exact order. -/
def indexByOrder (n s : ℕ) : JetIndex n s ≃
    (Σ k : Fin (s+1), ↥((Finset.univ : Finset (Fin n)).finsuppAntidiag k.val)) where
  toFun α := ⟨⟨order α.val, Nat.lt_succ_of_le α.property⟩, α.val,
    Finset.mem_finsuppAntidiag'.2 ⟨rfl, Finset.subset_univ _⟩⟩
  invFun x := ⟨x.2.val, by
    have h := (Finset.mem_finsuppAntidiag'.1 x.2.property).1
    exact h.le.trans (Nat.le_of_lt_succ x.1.isLt)⟩
  left_inv _ := rfl
  right_inv := by
    rintro ⟨⟨k,hk⟩,⟨α,hα⟩⟩
    obtain ⟨rfl, _⟩ := Finset.mem_finsuppAntidiag'.1 hα
    rfl

noncomputable instance (n s : ℕ) : Fintype (JetIndex n s) :=
  Fintype.ofEquiv _ (indexByOrder n s).symm

theorem card_jetIndex (n s : ℕ) :
    Fintype.card (JetIndex n s) = (n + s).choose n := by
  rw [Fintype.card_congr (indexByOrder n s), Fintype.card_sigma]
  simp only [Fintype.card_coe, Finset.card_finsuppAntidiag_nat_eq_multichoose,
    Finset.card_univ, Fintype.card_fin]
  rw [Fin.sum_univ_eq_sum_range, Nat.sum_range_multichoose, Nat.add_comm]

theorem finrank_ordinaryJet (n q s : ℕ) :
    Module.finrank ℝ (OrdinaryJet n q s) = q * (n + s).choose n := by
  change Module.finrank ℝ (Fin q → JetIndex n s → ℝ) = _
  rw [Module.finrank_pi_fintype]
  simp [card_jetIndex]

end GenericRigidity.Jets
