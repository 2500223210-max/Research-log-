module

public import GenericRigidity.GraphDerivatives
public import GenericRigidity.Local.PencilPolynomial
public import Mathlib.Data.Sym.Card

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open ScalarModel

theorem graph_index_cards (n : ℕ) (hn : 2 ≤ n) :
    let k := n-2
    let N := n*(n+1)/2-1
    Fintype.card (Var k) = n ∧ Fintype.card (Vertical k) = N-n ∧
      Fintype.card (Var k ⊕ Vertical k) = N := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  have hp := (graphSpace_finrank k).symm.trans (graphSpace_finrank_eq_metric_count k)
  have hk : 2+k-2 = k := by omega
  have hnk : 2+k = k+2 := Nat.add_comm _ _
  dsimp only
  rw [hk,hnk]
  simp only [Var, Vertical, Selection, Fintype.card_sum, Fintype.card_fin,
    Fintype.card_bool, Fintype.card_finset_len]
  omega

def modelSourceEquiv (n : ℕ) (hn : 2 ≤ n) : Var (n-2) ≃ Fin n :=
  Fintype.equivFinOfCardEq (graph_index_cards n hn).1

def modelVerticalEquiv (n : ℕ) (hn : 2 ≤ n) :
    Vertical (n-2) ≃ Fin (n*(n+1)/2-1-n) :=
  Fintype.equivFinOfCardEq (graph_index_cards n hn).2.1

def modelTargetEquiv (n : ℕ) (hn : 2 ≤ n) :
    (Var (n-2) ⊕ Vertical (n-2)) ≃ Fin (n*(n+1)/2-1) :=
  Fintype.equivFinOfCardEq (graph_index_cards n hn).2.2

theorem model_form_card (n : ℕ) :
    Fintype.card (Sym2 (Fin n)) = n*(n+1)/2 := by
  rw [Sym2.card,Fintype.card_fin,Nat.choose_two_right]
  simp [Nat.mul_comm]

def modelFormEquiv (n : ℕ) (hn : 2 ≤ n) :
    Local.PencilIndex (n*(n+1)/2-1-n) n ≃ Sym2 (Fin n) := by
  apply Fintype.equivOfCardEq
  rw [model_form_card]
  have hs := (graph_index_cards n hn).1
  have hv := (graph_index_cards n hn).2.1
  have ht := (graph_index_cards n hn).2.2
  rw [Fintype.card_sum,hs] at ht
  simp only [Local.PencilIndex,Fintype.card_sum,Fintype.card_fin,Fintype.card_unit]
  omega

theorem exists_model_dimensions (n : ℕ) (hn : 2 ≤ n) :
    let k := n-2
    let N := n*(n+1)/2-1
    ∃ (_ : Var k ≃ Fin n) (_ : Vertical k ≃ Fin (N-n)) (_ : (Var k ⊕ Vertical k) ≃ Fin N),
      Nonempty (Local.PencilIndex (N-n) n ≃ Sym2 (Fin n)) :=
  ⟨modelSourceEquiv n hn,modelVerticalEquiv n hn,modelTargetEquiv n hn,⟨modelFormEquiv n hn⟩⟩


theorem model_order_eq (n : ℕ) (hn : 2 ≤ n) :
    n-2+2 = n ∧ n-2+4 = n+2 := by omega

theorem model_target_predecessor (n : ℕ) (hn : 2 ≤ n) :
    let p := n*(n+1)/2
    ∃ d : ℕ, p-1 = d+1 ∧ d+2 = p := by
  dsimp only
  have h := (graph_index_cards n hn).2.2
  rw [Fintype.card_sum,(graph_index_cards n hn).1] at h
  exact ⟨n*(n+1)/2-2,by omega,by omega⟩

end GenericRigidity.Graph
