module

public import GenericRigidity.Jets.PolynomialDetermination
public import GenericRigidity.Local.ClearedRowOperations
public import Mathlib.Algebra.MvPolynomial.Rename

/-! Formal derivative vanishing is stable under polynomial row operations,
including cancellation of a factor nonzero at the center. -/

@[expose] public section

open MvPolynomial GenericRigidity.Jets

namespace GenericRigidity.Local

variable {ι : Type*}

/-- Every formal derivative of order at most `d`, including the value, vanishes at the center. -/
def FormalVanishingThrough (P : MvPolynomial ι ℝ) (x : ι → ℝ) (d : ℕ) : Prop :=
  ∀ l : List ι, l.length ≤ d → eval x (derivativeWord P l) = 0

private theorem derivativeWord_add {P Q : MvPolynomial ι ℝ} (l : List ι) :
    derivativeWord (P + Q) l = derivativeWord P l + derivativeWord Q l := by
  induction l generalizing P Q with
  | nil => rfl
  | cons i l ih => simp only [derivativeWord, map_add, ih]

theorem FormalVanishingThrough.add {P Q : MvPolynomial ι ℝ} {x : ι → ℝ} {d : ℕ}
    (hP : FormalVanishingThrough P x d) (hQ : FormalVanishingThrough Q x d) :
    FormalVanishingThrough (P + Q) x d := by
  intro l hl
  simp [derivativeWord_add, hP l hl, hQ l hl]

theorem FormalVanishingThrough.sum {β : Type*} (s : Finset β)
    {P : β → MvPolynomial ι ℝ} {x : ι → ℝ} {d : ℕ}
    (hP : ∀ i ∈ s, FormalVanishingThrough (P i) x d) :
    FormalVanishingThrough (∑ i ∈ s, P i) x d := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    intro l _
    simp
  | insert i s hi ih =>
    rw [Finset.sum_insert hi]
    exact (hP i (Finset.mem_insert_self i s)).add (ih fun j hj =>
      hP j (Finset.mem_insert_of_mem hj))

/-- The product rule preserves vanishing of one factor through the stated order. -/
theorem FormalVanishingThrough.mul_left {P : MvPolynomial ι ℝ}
    {x : ι → ℝ} {d : ℕ} (hP : FormalVanishingThrough P x d) (Q : MvPolynomial ι ℝ) :
    FormalVanishingThrough (Q * P) x d := by
  intro l hl
  have hsmall : FormalVanishingThrough P x l.length := fun m hm => hP m (hm.trans hl)
  clear hP hl d
  induction l generalizing P Q with
  | nil =>
    have hz : eval x P = 0 := hsmall [] le_rfl
    rw [derivativeWord, map_mul, hz, mul_zero]
  | cons i l ih =>
    have hp : FormalVanishingThrough P x l.length := fun m hm =>
      hsmall m (hm.trans (Nat.le_succ _))
    have hpi : FormalVanishingThrough (pderiv i P) x l.length := fun m hm =>
      hsmall (i :: m) (Nat.succ_le_succ hm)
    simp only [derivativeWord, pderiv_mul, derivativeWord_add, map_add]
    rw [ih (pderiv i Q) hp, ih Q hpi, add_zero]

/-- A factor nonzero at the center may be canceled from a prolonged vanishing condition. -/
theorem FormalVanishingThrough.cancel_left {P Q : MvPolynomial ι ℝ}
    {x : ι → ℝ} {d : ℕ} (hQ : eval x Q ≠ 0)
    (hQP : FormalVanishingThrough (Q * P) x d) :
    FormalVanishingThrough P x d := by
  induction d generalizing P with
  | zero =>
    intro l hl
    have he : l = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hl)
    subst l
    exact (mul_eq_zero.mp (by simpa [derivativeWord] using hQP [] le_rfl)).resolve_left hQ
  | succ d ih =>
    have hP : FormalVanishingThrough P x d :=
      ih (fun l hl => hQP l (hl.trans (Nat.le_succ _)))
    intro l hl
    cases l with
    | nil =>
      exact (mul_eq_zero.mp (by simpa [derivativeWord] using hQP [] (by simp))).resolve_left hQ
    | cons i l =>
      have hz : FormalVanishingThrough (Q * pderiv i P) x d := by
        intro m hm
        have h := hQP (i :: m) (Nat.succ_le_succ hm)
        simp only [derivativeWord, pderiv_mul, derivativeWord_add, map_add] at h
        rw [(hP.mul_left (pderiv i Q)) m hm, zero_add] at h
        exact h
      exact ih hz l (Nat.le_of_succ_le_succ hl)

theorem pderiv_rename_of_equiv {κ : Type*}
    (e : ι ≃ κ) (i : ι) (P : MvPolynomial ι ℝ) :
    pderiv (e i) (rename e P) = rename e (pderiv i P) := by
  classical
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq => simp [hp, hq]
  | mul_X P j h =>
    by_cases hj : j = i
    · subst j
      simp [h]
    · have he : e j ≠ e i := fun hh => hj (e.injective hh)
      simp [h, pderiv_X_of_ne hj, pderiv_X_of_ne he]

private theorem derivativeWord_rename {κ : Type*}
    (e : ι ≃ κ) (P : MvPolynomial ι ℝ) (l : List κ) :
    derivativeWord (rename e P) l = rename e (derivativeWord P (l.map e.symm)) := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih =>
    simp only [derivativeWord, List.map_cons]
    rw [← e.apply_symm_apply i, pderiv_rename_of_equiv, ih]
    simp

/-- Moving the center and relabeling the coordinate variables preserves formal jet vanishing. -/
theorem FormalVanishingThrough.shift_neg_rename {κ : Type*}
    {P : MvPolynomial ι ℝ} {d : ℕ}
    (h : FormalVanishingThrough P 0 d) (e : ι ≃ κ) (x : κ → ℝ) :
    FormalVanishingThrough (shift (-x) (rename e P)) x d := by
  intro l hl
  rw [derivativeWord_shift, derivativeWord_rename]
  let Q := rename e (derivativeWord P (l.map e.symm))
  have hq := eval_zero_shift x (shift (-x) Q)
  rw [show shift x (shift (-x) Q) = Q by simpa only [neg_neg] using shift_neg_shift (-x) Q] at hq
  change eval x (shift (-x) Q) = 0
  rw [← hq]
  change eval 0 (rename e (derivativeWord P (l.map e.symm))) = 0
  rw [eval_rename]
  exact h (l.map e.symm) (by simpa using hl)

private theorem formalVanishingThrough_mulVec {r t : Type*} [Fintype r]
    (D : Matrix t r (MvPolynomial ι ℝ)) {u : r → MvPolynomial ι ℝ}
    {x : ι → ℝ} {d : ℕ} (hu : ∀ i, FormalVanishingThrough (u i) x d) (i : t) :
    FormalVanishingThrough (D.mulVec u i) x d := by
  apply FormalVanishingThrough.sum Finset.univ
  intro j _
  exact (hu j).mul_left (D i j)

/-- Any polynomial model row operator annihilating the graph columns inherits the
prolonged vanishing of the cleared eliminated rows wherever the pivot determinant is nonzero. -/
theorem formalVanishingThrough_modelRows_of_cleared
    {p r t : Type*} [Fintype p] [Fintype r] [DecidableEq p] [DecidableEq r]
    (A : Matrix p p (MvPolynomial ι ℝ)) (B : Matrix r p (MvPolynomial ι ℝ))
    (D₀ : Matrix t p (MvPolynomial ι ℝ)) (D₁ : Matrix t r (MvPolynomial ι ℝ))
    (h : D₀ * A + D₁ * B = 0) (u : p ⊕ r → MvPolynomial ι ℝ)
    (x : ι → ℝ) (d : ℕ) (hdet : eval x A.det ≠ 0)
    (hu : ∀ i, FormalVanishingThrough ((eliminatedRowsNumerator A B).mulVec u i) x d)
    (i : t) :
    FormalVanishingThrough ((joinColumnBlocks D₀ D₁).mulVec u i) x d := by
  apply FormalVanishingThrough.cancel_left hdet
  have hEq := congrFun (smul_joinColumnBlocks_mulVec_eq A B D₀ D₁ h u) i
  change A.det * ((joinColumnBlocks D₀ D₁).mulVec u i) =
    D₁.mulVec ((eliminatedRowsNumerator A B).mulVec u) i at hEq
  rw [hEq]
  exact formalVanishingThrough_mulVec D₁ hu i

end GenericRigidity.Local
