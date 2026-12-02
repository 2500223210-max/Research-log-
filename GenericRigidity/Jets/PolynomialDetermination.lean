module

public import GenericRigidity.Jets.Taylor

/-! Finite determination of multivariate real polynomials by derivatives at any point. -/

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial

variable {ι : Type*}

noncomputable def derivativeWord (P : MvPolynomial ι ℝ) : List ι → MvPolynomial ι ℝ
  | [] => P
  | i :: l => derivativeWord (pderiv i P) l

@[simp] theorem derivativeWord_zero (l : List ι) :
    derivativeWord (0 : MvPolynomial ι ℝ) l = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simpa [derivativeWord] using ih

/-- Substitution of the translated coordinate variables. -/
noncomputable def shift (x : ι → ℝ) : MvPolynomial ι ℝ →ₐ[ℝ] MvPolynomial ι ℝ :=
  aeval (fun i => X i + C (x i))

@[simp] theorem shift_C (x : ι → ℝ) (a : ℝ) : shift x (C a) = C a := by simp [shift]
@[simp] theorem shift_X (x : ι → ℝ) (i : ι) : shift x (X i) = X i + C (x i) := by simp [shift]

theorem shift_neg_shift (x : ι → ℝ) (P : MvPolynomial ι ℝ) : shift (-x) (shift x P) = P := by
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq => simp [hp, hq]
  | mul_X P i hp => simp [hp, add_assoc]

theorem eval_zero_shift (x : ι → ℝ) (P : MvPolynomial ι ℝ) : eval 0 (shift x P) = eval x P := by
  simp only [eval_zero]
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq => simp [hp, hq]
  | mul_X P i hp => simp [hp]

theorem pderiv_shift (i : ι) (x : ι → ℝ) (P : MvPolynomial ι ℝ) :
    pderiv i (shift x P) = shift x (pderiv i P) := by
  classical
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq => simp [hp, hq]
  | mul_X P j hp => by_cases h : j = i <;> simp [hp, h]

theorem derivativeWord_shift (x : ι → ℝ) (P : MvPolynomial ι ℝ) (l : List ι) :
    derivativeWord (shift x P) l = shift x (derivativeWord P l) := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih => simp [derivativeWord, pderiv_shift, ih]

theorem totalDegree_shift_le (x : ι → ℝ) (P : MvPolynomial ι ℝ) :
    (shift x P).totalDegree ≤ P.totalDegree := by
  classical
  conv_lhs => rw [P.as_sum, map_sum]
  apply totalDegree_finsetSum_le
  intro α hα
  change (aeval (fun i => X i + C (x i) : ι → MvPolynomial ι ℝ) (monomial α (P.coeff α))).totalDegree ≤ _
  rw [aeval_monomial]
  refine (totalDegree_mul _ _).trans ?_
  simp only [algebraMap_eq, totalDegree_C, Nat.zero_add]
  refine (totalDegree_finsetProd _ _).trans ((Finset.sum_le_sum ?_).trans (le_totalDegree hα))
  intro i _
  refine (totalDegree_pow _ _).trans ?_
  have h : (X i + C (x i) : MvPolynomial ι ℝ).totalDegree ≤ 1 :=
    (totalDegree_add _ _).trans (by simp)
  simpa [Nat.mul_comm] using Nat.mul_le_mul_left (α i) h

/-- Product of component factorials for a general finite variable type. -/
def exponentFactorial [Fintype ι] (α : ι →₀ ℕ) : ℕ := ∏ i, (α i).factorial

private theorem exponentFactorial_add_single [Fintype ι] (α : ι →₀ ℕ) (i : ι) :
    exponentFactorial (α + Finsupp.single i 1) = exponentFactorial α * (α i + 1) := by
  classical
  unfold exponentFactorial
  rw [← Finset.mul_prod_erase Finset.univ _ (Finset.mem_univ i),
      ← Finset.mul_prod_erase Finset.univ (fun j => (α j).factorial) (Finset.mem_univ i)]
  have h : ∀ j ∈ Finset.univ.erase i,
      ((α + Finsupp.single i 1 : ι →₀ ℕ) j).factorial = (α j).factorial := by
    intro j hj
    simp [Finsupp.single_eq_of_ne (Finset.ne_of_mem_erase hj)]
  rw [Finset.prod_congr rfl h]
  simp [Nat.factorial_succ, Nat.mul_comm, Nat.mul_assoc]

theorem eval_zero_derivativeWord [Fintype ι] [DecidableEq ι] (P : MvPolynomial ι ℝ) (l : List ι) :
    eval 0 (derivativeWord P l) =
      (exponentFactorial (l : Multiset ι).toFinsupp : ℝ) * P.coeff (l : Multiset ι).toFinsupp := by
  induction l generalizing P with
  | nil => simp [derivativeWord, eval_zero, constantCoeff_eq, exponentFactorial]
  | cons i l ih =>
    have he : ((i :: l : List ι) : Multiset ι).toFinsupp =
        (l : Multiset ι).toFinsupp + Finsupp.single i 1 := by
      change (i ::ₘ (l : Multiset ι)).toFinsupp = _
      rw [← Multiset.singleton_add, map_add, Multiset.toFinsupp_singleton, add_comm]
    rw [derivativeWord, ih, he, coeff_pderiv, exponentFactorial_add_single]
    push_cast
    ac_rfl

theorem polynomial_eq_zero_of_derivativeWord [Fintype ι] (P : MvPolynomial ι ℝ) (x : ι → ℝ)
    (d : ℕ) (hP : P.totalDegree ≤ d)
    (h : ∀ l : List ι, l.length ≤ d → eval x (derivativeWord P l) = 0) : P = 0 := by
  classical
  have hz : shift x P = 0 := by
    ext α
    change (shift x P).coeff α = 0
    by_contra hne
    have hd := (le_totalDegree (mem_support_iff.mpr hne)).trans ((totalDegree_shift_le x P).trans hP)
    have he : ((α.toMultiset.toList : Multiset ι)).toFinsupp = α :=
      Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
    have hw := h α.toMultiset.toList (by simpa [Finsupp.card_toMultiset, Function.id_def] using hd)
    rw [← eval_zero_shift x, ← derivativeWord_shift, eval_zero_derivativeWord, he] at hw
    have hpos : 0 < exponentFactorial α :=
      Finset.prod_pos fun _ _ => Nat.factorial_pos _
    exact (mul_ne_zero (Nat.cast_ne_zero.mpr hpos.ne') hne) hw
  rw [← shift_neg_shift x P, hz, map_zero]

/-- In standard finite coordinate space these formal words evaluate to actual
iterated coordinate Fréchet derivatives from the jet interface. -/
theorem coordinatePartials_eq_eval_derivativeWord {n : ℕ} (P : MvPolynomial (Fin n) ℝ)
    (l : List (Fin n)) :
    coordinatePartials (fun x => eval x P) l = fun x => eval x (derivativeWord P l) := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih => simpa only [coordinatePartials, fderiv_eval_single, derivativeWord] using ih (pderiv i P)

end GenericRigidity.Jets
