module

public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Data.Finsupp.Multiset
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Sym.Card
public import Mathlib.LinearAlgebra.Dimension.Constructions

public section

/-!
# Coordinate jets and their Taylor polynomials

In a chart centered at the point of interest, a finite jet has one coordinate
for each target component and each multi-index of total order at most the jet
order. The coordinates used here are raw partial derivatives. The corresponding
Taylor coefficients include the multi-index factorial denominator.
-/

open scoped BigOperators

namespace GenericRigidity

/-- A multi-index in `n` coordinates of total order at most `s`. -/
@[expose] def MultiIndex (n s : ℕ) := {α : Fin n → ℕ // (∑ i, α i) ≤ s}

namespace MultiIndex

variable {n s t : ℕ}

theorem entry_le_order (α : MultiIndex n s) (i : Fin n) : α.1 i ≤ s := by
  exact (Finset.single_le_sum (fun b _ => Nat.zero_le (α.1 b)) (Finset.mem_univ i)).trans α.2

noncomputable instance : Fintype (MultiIndex n s) :=
  Fintype.ofInjective
    (fun α i => (⟨α.1 i, Nat.lt_succ_of_le (entry_le_order α i)⟩ : Fin (s + 1)))
    (by
      intro α β h
      apply Subtype.ext
      funext i
      exact congrArg Fin.val (congrFun h i))

/-- Regard a lower-order multi-index as a higher-order one. -/
def liftOrder (h : s ≤ t) (α : MultiIndex n s) : MultiIndex n t :=
  ⟨α.1, α.2.trans h⟩

noncomputable section

/-- The exponents of the monomial associated to a multi-index. -/
def exponent (α : MultiIndex n s) : Fin n →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm α.1

@[simp] theorem exponent_apply (α : MultiIndex n s) (i : Fin n) :
    α.exponent i = α.1 i :=
  congrFun (Finsupp.equivFunOnFinite.apply_symm_apply α.1) i

theorem exponent_injective : Function.Injective (@exponent n s) := by
  intro α β h
  apply Subtype.ext
  funext i
  simpa using congrArg (fun e : Fin n →₀ ℕ => e i) h

/-- Add the unused order as the first entry to obtain a tuple of total order `s`. -/
def equivExactOrder : MultiIndex n s ≃ {β : Fin (n + 1) → ℕ // (∑ i, β i) = s} where
  toFun α := ⟨Fin.cons (s - ∑ i, α.1 i) α.1, by
    rw [Fin.sum_univ_succ]
    simpa using Nat.sub_add_cancel α.2⟩
  invFun β := ⟨fun i => β.1 i.succ, by
    have h := β.2
    rw [Fin.sum_univ_succ] at h
    change (∑ i : Fin n, β.1 i.succ) ≤ s
    omega⟩
  left_inv α := by
    apply Subtype.ext
    funext i
    simp
  right_inv β := by
    apply Subtype.ext
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · have h := β.2
      rw [Fin.sum_univ_succ] at h
      simp only [Fin.cons_zero]
      omega
    · simp

theorem card_eq_choose : Fintype.card (MultiIndex n s) = (n + s).choose s := by
  classical
  let e := (equivExactOrder (n := n) (s := s)).trans
    (Sym.equivNatSumOfFintype (Fin (n + 1)) s).symm
  rw [Fintype.card_congr e, Sym.card_sym_eq_choose, Fintype.card_fin]
  congr 1
  omega

/-- The product of the factorials of the individual exponents. -/
def factorial (α : MultiIndex n s) : ℝ :=
  ∏ i, ((α.1 i).factorial : ℝ)

theorem factorial_ne_zero (α : MultiIndex n s) : α.factorial ≠ 0 := by
  apply ne_of_gt
  unfold factorial
  apply Finset.prod_pos
  intro i _
  exact_mod_cast Nat.factorial_pos (α.1 i)

end

end MultiIndex

/-- The coordinate space of order-`s` jets for maps from `ℝⁿ` to `ℝ^q`. -/
abbrev JetCoordinates (n q s : ℕ) := Fin q → MultiIndex n s → ℝ

namespace JetCoordinates

variable {n q s t : ℕ}

/-- Forget the coordinates of orders strictly above `s`. -/
def truncate (h : s ≤ t) (J : JetCoordinates n q t) : JetCoordinates n q s :=
  fun a α => J a (α.liftOrder h)

theorem truncate_surjective (h : s ≤ t) :
    Function.Surjective (@truncate n q s t h) := by
  classical
  intro J
  refine ⟨fun a α => if hα : (∑ i, α.1 i) ≤ s then J a ⟨α.1, hα⟩ else 0, ?_⟩
  funext a α
  unfold truncate MultiIndex.liftOrder
  simp only [dite_eq_left α.2]
  all_goals exact congrArg (J a) (Subtype.ext rfl)

noncomputable section

/-- Taylor polynomial for a single target component, in centered variables. -/
def taylorPolynomial (J : JetCoordinates n q s) (a : Fin q) :
    MvPolynomial (Fin n) ℝ :=
  ∑ α : MultiIndex n s, MvPolynomial.monomial α.exponent (J a α / α.factorial)

theorem coeff_taylorPolynomial (J : JetCoordinates n q s) (a : Fin q)
    (α : MultiIndex n s) :
    (J.taylorPolynomial a).coeff α.exponent = J a α / α.factorial := by
  classical
  rw [taylorPolynomial, MvPolynomial.coeff_sum, Finset.sum_eq_single α]
  · simp [MvPolynomial.coeff_monomial]
  · intro β _ hβα
    have h : β.exponent ≠ α.exponent := fun he => hβα (MultiIndex.exponent_injective he)
    simp [MvPolynomial.coeff_monomial, h]
  · simp

/-- The factorial-scaled coefficient recovers the raw jet coordinate. -/
theorem taylorPolynomial_recovers (J : JetCoordinates n q s) (a : Fin q)
    (α : MultiIndex n s) :
    (J.taylorPolynomial a).coeff α.exponent * α.factorial = J a α := by
  rw [coeff_taylorPolynomial, div_mul_cancel₀ _ α.factorial_ne_zero]

theorem taylorPolynomial_injective :
    Function.Injective (@taylorPolynomial n q s) := by
  intro J K h
  funext a α
  rw [← taylorPolynomial_recovers J a α, ← taylorPolynomial_recovers K a α, congrFun h a]

theorem totalDegree_taylorPolynomial_le (J : JetCoordinates n q s) (a : Fin q) :
    (J.taylorPolynomial a).totalDegree ≤ s := by
  apply MvPolynomial.totalDegree_finsetSum_le
  intro α _
  refine (MvPolynomial.totalDegree_monomial_le _ _).trans ?_
  rw [Finsupp.sum_fintype]
  · simpa using α.2
  · intro i
    rfl

/-- Raw coordinates read from a tuple of centered polynomials. -/
def ofTaylorPolynomial (P : Fin q → MvPolynomial (Fin n) ℝ) :
    JetCoordinates n q s :=
  fun a α => (P a).coeff α.exponent * α.factorial

theorem taylorPolynomial_ofTaylorPolynomial
    (P : Fin q → MvPolynomial (Fin n) ℝ) (hP : ∀ a, (P a).totalDegree ≤ s)
    (a : Fin q) : (ofTaylorPolynomial (s := s) P).taylorPolynomial a = P a := by
  classical
  apply MvPolynomial.ext
  intro d
  by_cases hd : (∑ i, d i) ≤ s
  · let α : MultiIndex n s := ⟨fun i => d i, hd⟩
    have hα : α.exponent = d := by
      ext i
      exact MultiIndex.exponent_apply α i
    rw [← hα, coeff_taylorPolynomial, ofTaylorPolynomial,
      mul_div_cancel_right₀ _ α.factorial_ne_zero]
  · rw [taylorPolynomial, MvPolynomial.coeff_sum, Finset.sum_eq_zero]
    · symm
      apply MvPolynomial.coeff_eq_zero_of_totalDegree_lt
      apply (hP a).trans_lt
      change s < d.sum (fun _ e => e)
      rw [Finsupp.sum_fintype]
      · exact Nat.lt_of_not_ge hd
      · intro i
        rfl
    · intro α _
      have h : α.exponent ≠ d := by
        intro he
        apply hd
        have hfun : (fun i => d i) = α.1 := by
          funext i
          rw [← he, MultiIndex.exponent_apply]
        simpa only [hfun] using α.2
      simp [MvPolynomial.coeff_monomial, h]

/-- An order-`s` coordinate jet is equivalent to a tuple of polynomials of degree at most `s`. -/
def equivTaylorPolynomial :
    JetCoordinates n q s ≃ {P : Fin q → MvPolynomial (Fin n) ℝ //
      ∀ a, (P a).totalDegree ≤ s} where
  toFun J := ⟨J.taylorPolynomial, J.totalDegree_taylorPolynomial_le⟩
  invFun P := ofTaylorPolynomial P.1
  left_inv J := by
    funext a α
    exact taylorPolynomial_recovers J a α
  right_inv P := by
    apply Subtype.ext
    funext a
    exact taylorPolynomial_ofTaylorPolynomial P.1 P.2 a

theorem finrank_eq :
    Module.finrank ℝ (JetCoordinates n q s) = q * (n + s).choose s := by
  change Module.finrank ℝ (Fin q → MultiIndex n s → ℝ) = _
  rw [Module.finrank_pi_fintype]
  simp [MultiIndex.card_eq_choose]

end

end JetCoordinates

end GenericRigidity
