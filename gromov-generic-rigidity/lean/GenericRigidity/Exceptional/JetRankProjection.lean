module

public import GenericRigidity.Exceptional.RankPerturbations
public import GenericRigidity.Jets.Taylor
public import Mathlib.LinearAlgebra.Pi

/-!
# First and second derivative rows in an ordinary jet

Each row selects the jet coordinate indexed by its derivative multiset.
The coordinates of all other orders are independent of these rows.
-/

@[expose] public section

namespace GenericRigidity

open Jets

/-- A row selects either one coordinate derivative or an unordered pair. -/
def derivativeRowMultiset {n : ℕ} : DerivativeRows n → Multiset (Fin n)
  | .inl i => {i}
  | .inr ij => ij.toMultiset

private theorem sym2_toMultiset_injective {n : ℕ} :
    Function.Injective (Sym2.toMultiset : Sym2 (Fin n) → Multiset (Fin n)) := by
  intro p q
  refine Sym2.inductionOn₂ p q fun a b c d h => ?_
  change a ::ₘ ({b} : Multiset (Fin n)) = c ::ₘ {d} at h
  rcases Multiset.cons_eq_cons.mp h with ⟨rfl, heq⟩ | ⟨_, t, hb, hd⟩
  · have hbd : b = d := by simpa using heq
    subst d
    rfl
  · have ht : t = 0 := by
      have hcard := congrArg Multiset.card hb
      simpa using hcard
    subst t
    have hbc : b = c := by simpa using hb
    have hda : d = a := by simpa using hd
    subst c
    subst d
    exact Sym2.eq_swap

private theorem derivativeRowMultiset_injective {n : ℕ} :
    Function.Injective (derivativeRowMultiset (n := n)) := by
  rintro (i | p) (j | q) h
  · have hij : i = j := by simpa [derivativeRowMultiset] using h
    rw [hij]
  · simpa [derivativeRowMultiset, Sym2.card_toMultiset] using congrArg Multiset.card h
  · simpa [derivativeRowMultiset, Sym2.card_toMultiset] using congrArg Multiset.card h
  · have hpq := sym2_toMultiset_injective h
    rw [hpq]

private theorem order_derivativeRowMultiset_le {n s : ℕ} (hs : 2 ≤ s) (r : DerivativeRows n) :
    order (derivativeRowMultiset r).toFinsupp ≤ s := by
  have horder : order (derivativeRowMultiset r).toFinsupp =
      (derivativeRowMultiset r).card := by
    have hfun : (fun (_ : Fin n) => @id ℕ) = (fun _ k => k) := by
      funext i k
      exact id_eq k
    rw [order, ← hfun, Multiset.toFinsupp_sum_eq]
  rw [horder]
  cases r with
  | inl i => exact (Nat.le_succ 1).trans hs
  | inr ij => simpa [derivativeRowMultiset, Sym2.card_toMultiset] using hs

/-- The first- and second-order derivative rows pick distinct coordinates of a jet. -/
@[no_expose]
noncomputable def derivativeRowJetIndex {n s : ℕ} (hs : 2 ≤ s) :
    DerivativeRows n ↪ JetIndex n s where
  toFun r := ⟨(derivativeRowMultiset r).toFinsupp, order_derivativeRowMultiset_le hs r⟩
  inj' := fun _ _ h => derivativeRowMultiset_injective
    (Multiset.toFinsupp.injective (congrArg Subtype.val h))

@[simp]
theorem derivativeRowJetIndex_val {n s : ℕ} (hs : 2 ≤ s) (r : DerivativeRows n) :
    (derivativeRowJetIndex hs r).val = (derivativeRowMultiset r).toFinsupp := by
  rfl

/-- Restrict an ordinary jet to the first and second derivative rows, with target
components as columns. -/
noncomputable def jetDerivativeRows {n q s : ℕ} (hs : 2 ≤ s) :
    OrdinaryJet n q s →ₗ[ℝ] (DerivativeRows n → Fin q → ℝ) where
  toFun u r a := u a (derivativeRowJetIndex hs r)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- A row of the restriction of an actual jet is the ordinary coordinate partial
in the order chosen by the corresponding derivative multiset. -/
theorem jetDerivativeRows_jetAt {n q s : ℕ} (hs : 2 ≤ s)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) (r : DerivativeRows n) (a : Fin q) :
    jetDerivativeRows hs (jetAt s f x) r a =
      coordinatePartials (fun y => f y a) (derivativeRowMultiset r).toList x := by
  change coordinatePartials (fun y => f y a)
    (derivativeRowJetIndex hs r).val.toMultiset.toList x = _
  rw [derivativeRowJetIndex_val, Multiset.toFinsupp_toMultiset]

/-- The first-derivative rows use the corresponding singleton derivative. -/
theorem jetDerivativeRows_jetAt_inl {n q s : ℕ} (hs : 2 ≤ s)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) (i : Fin n) (a : Fin q) :
    jetDerivativeRows hs (jetAt s f x) (.inl i) a =
      coordinatePartials (fun y => f y a) [i] x := by
  rw [jetDerivativeRows_jetAt, derivativeRowMultiset, Multiset.toList_singleton]

/-- Symmetry lets an unordered second-derivative row use either ordering of
the coordinate partials. -/
theorem jetDerivativeRows_jetAt_inr {n q s : ℕ} (hs : 2 ≤ s)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) (i j : Fin n) (a : Fin q)
    (hsym : coordinatePartials (fun y => f y a) [i, j] x =
      coordinatePartials (fun y => f y a) [j, i] x) :
    jetDerivativeRows hs (jetAt s f x) (.inr (Sym2.mk i j)) a =
      coordinatePartials (fun y => f y a) [i, j] x := by
  have hlen : (Sym2.mk i j).toMultiset.toList.length = 2 := by
    rw [← Multiset.coe_card, Multiset.coe_toList, Sym2.card_toMultiset]
  obtain ⟨k, l, hlist⟩ := List.length_eq_two.mp hlen
  have hpair : Sym2.mk k l = Sym2.mk i j := by
    apply sym2_toMultiset_injective
    change (↑([k, l] : List (Fin n)) : Multiset (Fin n)) = _
    rw [← hlist, Multiset.coe_toList]
  rw [jetDerivativeRows_jetAt, derivativeRowMultiset, hlist]
  rcases Sym2.eq_iff.mp hpair with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · exact hsym.symm

private noncomputable def derivativeRowSumEquiv {n s : ℕ} (hs : 2 ≤ s) :
    DerivativeRows n ⊕ {j : JetIndex n s // j ∉ Set.range (derivativeRowJetIndex hs)} ≃
      JetIndex n s := by
  classical
  exact (Equiv.sumCongr
    (Equiv.ofInjective (derivativeRowJetIndex hs) (derivativeRowJetIndex hs).injective)
    (Equiv.refl _)).trans (Equiv.sumCompl (· ∈ Set.range (derivativeRowJetIndex hs)))

private def swapJetCoordinates {n q s : ℕ} :
    OrdinaryJet n q s ≃ₗ[ℝ] (JetIndex n s → Fin q → ℝ) where
  toFun u j a := u a j
  invFun u a j := u j a
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Split the jet into its derivative row matrix and the remaining coordinates. -/
@[no_expose]
noncomputable def jetDerivativeRowsSplit {n q s : ℕ} (hs : 2 ≤ s) :
    OrdinaryJet n q s ≃ₗ[ℝ] (DerivativeRows n → Fin q → ℝ) ×
      ({j : JetIndex n s // j ∉ Set.range (derivativeRowJetIndex hs)} → Fin q → ℝ) :=
  swapJetCoordinates.trans
    ((LinearEquiv.piCongrLeft ℝ (fun _ => Fin q → ℝ) (derivativeRowSumEquiv hs)).symm.trans
      (LinearEquiv.sumArrowLequivProdArrow _ _ ℝ _))

@[simp]
theorem jetDerivativeRowsSplit_fst {n q s : ℕ} (hs : 2 ≤ s)
    (u : OrdinaryJet n q s) :
    (jetDerivativeRowsSplit hs u).1 = jetDerivativeRows hs u := by
  rfl

/-- Every derivative row matrix extends to a full ordinary jet. -/
theorem jetDerivativeRows_surjective {n q s : ℕ} (hs : 2 ≤ s) :
    Function.Surjective (jetDerivativeRows (n := n) (q := q) hs) := by
  intro A
  use (jetDerivativeRowsSplit hs).symm (A, 0)
  rw [← jetDerivativeRowsSplit_fst, LinearEquiv.apply_symm_apply]

end GenericRigidity
