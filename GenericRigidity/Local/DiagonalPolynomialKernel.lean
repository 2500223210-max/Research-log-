module

public import Mathlib.Data.Real.Basic
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Tactic.Ring

/-! Diagonal Hessian equations force polynomial solutions to be multiaffine. -/

@[expose] public section

open MvPolynomial

namespace GenericRigidity.Local

variable {ι : Type*} [DecidableEq ι]

/-- The weighted derivative `X_i ∂_i` acts diagonally on the coefficient array. -/
theorem coeff_X_mul_pderiv (P : MvPolynomial ι ℝ) (a : ι →₀ ℕ) (i : ι) :
    coeff a (X i * pderiv i P) = (a i : ℝ) * coeff a P := by
  induction P using MvPolynomial.induction_on' with
  | monomial m c =>
    rw [X_mul_pderiv_monomial, coeff_smul]
    by_cases h : m = a
    · subst m
      simp [nsmul_eq_mul]
    · simp [coeff_monomial, h]
  | add P Q hp hq =>
    simp [mul_add, hp, hq]

/-- Squaring each coordinate derivative detects every exponent greater than one. -/
theorem exponent_le_one_of_diagonalHessian_zero
    (P : MvPolynomial ι ℝ) (h : ∀ i, pderiv i (pderiv i P) = 0)
    {a : ι →₀ ℕ} (ha : a ∈ P.support) (i : ι) : a i ≤ 1 := by
  have hEuler : X i * pderiv i (X i * pderiv i P) =
      X i * pderiv i P := by
    simp [h i]
  have he := congrArg (coeff a) hEuler
  simp only [coeff_X_mul_pderiv] at he
  have hf : (a i : ℝ) * ((a i : ℝ) - 1) * coeff a P = 0 := by
    calc
      _ = (a i : ℝ) * ((a i : ℝ) * coeff a P) - (a i : ℝ) * coeff a P := by ring
      _ = 0 := sub_eq_zero.mpr he
  have hcoef := MvPolynomial.mem_support_iff.mp ha
  have hz := (mul_eq_zero.mp hf).resolve_right hcoef
  rcases mul_eq_zero.mp hz with hz | ho
  · have hv : a i = 0 := by exact_mod_cast hz
    omega
  · have hv : a i = 1 := by exact_mod_cast (sub_eq_zero.mp ho)
    omega

/-- A polynomial satisfying the diagonal Hessian equations has degree at most
the number of variables. -/
theorem totalDegree_le_card_of_diagonalHessian_zero [Fintype ι]
    (P : MvPolynomial ι ℝ) (h : ∀ i, pderiv i (pderiv i P) = 0) :
    P.totalDegree ≤ Fintype.card ι := by
  rw [MvPolynomial.totalDegree]
  apply Finset.sup_le
  intro a ha
  calc
    _ ≤ ∑ i ∈ a.support, 1 := by
      apply Finset.sum_le_sum
      intro i _
      exact exponent_le_one_of_diagonalHessian_zero P h ha i
    _ = a.support.card := by simp
    _ ≤ Fintype.card ι := Finset.card_le_univ _

/-- A formal partial derivative lowers a positive total-degree bound by one. -/
theorem totalDegree_pderiv_le_sub_one [Fintype ι]
    (P : MvPolynomial ι ℝ) (i : ι) :
    (pderiv i P).totalDegree ≤ P.totalDegree - 1 := by
  have he : pderiv i P =
      ∑ a ∈ P.support, pderiv i (monomial a (coeff a P)) := by
    rw [← map_sum]
    exact congrArg (pderiv i) P.as_sum
  rw [he]
  apply totalDegree_finsetSum_le
  intro a ha
  by_cases hi : a i = 0
  · simp [pderiv_monomial, hi]
  · have hsum : (a - Finsupp.single i 1).sum (fun _ e => e) + 1 =
        a.sum (fun _ e => e) := by
      have h := congrArg (fun b : ι →₀ ℕ => ∑ j, b j) (Finsupp.sub_add_single_one_cancel hi)
      simpa [Finsupp.sum_fintype, Finsupp.single_apply, Finset.sum_add_distrib] using h
    have hd : a.sum (fun _ e => e) ≤ P.totalDegree := le_totalDegree ha
    rw [pderiv_monomial]
    apply (totalDegree_monomial_le _ _).trans
    omega

end GenericRigidity.Local
