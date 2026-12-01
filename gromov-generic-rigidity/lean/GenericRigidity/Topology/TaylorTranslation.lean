module

public import GenericRigidity.Jets.PolynomialDetermination

/-! # Moving the center of Taylor jet coordinates -/

@[expose] public section

open scoped ContDiff BigOperators

namespace GenericRigidity.Whitney

variable {n q s : ℕ}

/-- The vector of coordinate Taylor polynomials with factorial-normalized coefficients,
evaluated at the supplied coordinate vector. -/
noncomputable def taylorValue (u : Jets.OrdinaryJet n q s) (x : Fin n → ℝ) : Fin q → ℝ :=
  fun a => MvPolynomial.eval x (Jets.taylorPolynomial u a)

/-- The vector-valued polynomial direction for one component and one multi-index. -/
noncomputable def taylorDirection (j : Fin q × Jets.JetIndex n s)
    (x : Fin n → ℝ) : Fin q → ℝ :=
  Pi.single j.1 (MvPolynomial.eval x
    (MvPolynomial.monomial j.2.val (1 / (Jets.multiFactorial j.2.val : ℝ))))

theorem contDiff_taylorDirection (j : Fin q × Jets.JetIndex n s) :
    ContDiff ℝ ∞ (taylorDirection j) := by
  apply contDiff_pi.mpr
  intro a
  by_cases ha : a = j.1
  · subst a
    simpa [taylorDirection] using Jets.contDiff_eval
      (MvPolynomial.monomial j.2.val (1 / (Jets.multiFactorial j.2.val : ℝ)))
  · simpa [taylorDirection, Pi.single_eq_of_ne ha] using
      (contDiff_const (c := (0 : ℝ)) : ContDiff ℝ ∞ (fun _ : Fin n → ℝ => (0 : ℝ)))

/-- These coordinate directions sum to the Taylor polynomial for every ordinary jet. -/
theorem sum_taylorDirection (u : Jets.OrdinaryJet n q s) (x : Fin n → ℝ) :
    ∑ j : Fin q × Jets.JetIndex n s, u j.1 j.2 • taylorDirection j x = taylorValue u x := by
  classical
  funext a
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, taylorDirection,
    taylorValue, Jets.taylorPolynomial, map_sum, MvPolynomial.eval_monomial, Fintype.sum_prod_type]
  simp [Pi.single_apply, div_eq_mul_inv, mul_assoc]

private theorem taylorPolynomial_coordinates (P : Fin q → MvPolynomial (Fin n) ℝ)
    (hP : ∀ a, (P a).totalDegree ≤ s) (a : Fin q) :
    Jets.taylorPolynomial (fun a α => Jets.polynomialCoordinate (P a) α.val :
      Jets.OrdinaryJet n q s) a = P a := by
  let u : Jets.OrdinaryJet n q s := fun a α => Jets.polynomialCoordinate (P a) α.val
  change Jets.taylorPolynomial u a = P a
  ext β
  by_cases hβ : Jets.order β ≤ s
  · rw [Jets.coeff_taylorPolynomial u a ⟨β,hβ⟩]
    change (Jets.multiFactorial β : ℝ) * (P a).coeff β / (Jets.multiFactorial β : ℝ) = _
    exact mul_div_cancel_left₀ _ (Nat.cast_ne_zero.mpr (Jets.multiFactorial_pos β).ne')
  · have hz (Q : MvPolynomial (Fin n) ℝ) (hd : Q.totalDegree ≤ s) : Q.coeff β = 0 := by
      by_contra hne
      exact hβ ((MvPolynomial.le_totalDegree (MvPolynomial.mem_support_iff.mpr hne)).trans hd)
    rw [hz _ (Jets.totalDegree_taylorPolynomial u a), hz _ (hP a)]

/-- The ordinary coefficients of the same Taylor polynomial when the origin is moved
to z. All coordinates, including values, are retained. -/
noncomputable def translateJet (z : Fin n → ℝ) (u : Jets.OrdinaryJet n q s) :
    Jets.OrdinaryJet n q s := fun a α =>
  Jets.polynomialCoordinate (Jets.shift z (Jets.taylorPolynomial u a)) α.val

theorem taylorPolynomial_translateJet (z : Fin n → ℝ) (u : Jets.OrdinaryJet n q s) (a : Fin q) :
    Jets.taylorPolynomial (translateJet z u) a = Jets.shift z (Jets.taylorPolynomial u a) :=
  taylorPolynomial_coordinates _ (fun a =>
    (Jets.totalDegree_shift_le _ _).trans (Jets.totalDegree_taylorPolynomial u a)) a

theorem jetAt_taylorValue_eq_translateJet (z : Fin n → ℝ) (u : Jets.OrdinaryJet n q s) :
    Jets.jetAt s (taylorValue u) z = translateJet z u := by
  funext a α
  have h0 := congrFun (congrFun (Jets.jetAt_taylorPolynomial (translateJet z u)) a) α
  change Jets.coordinatePartials (fun y => MvPolynomial.eval y (Jets.taylorPolynomial u a))
    α.val.toMultiset.toList z = _
  change Jets.coordinatePartials (fun y => MvPolynomial.eval y
    (Jets.taylorPolynomial (translateJet z u) a)) α.val.toMultiset.toList 0 = _ at h0
  rw [Jets.coordinatePartials_eq_eval_derivativeWord] at h0 ⊢
  dsimp only at h0 ⊢
  rw [taylorPolynomial_translateJet, Jets.derivativeWord_shift, Jets.eval_zero_shift] at h0
  exact h0

@[simp] theorem translateJet_neg_translateJet (z : Fin n → ℝ) (u : Jets.OrdinaryJet n q s) :
    translateJet (-z) (translateJet z u) = u := by
  funext a α
  change Jets.polynomialCoordinate (Jets.shift (-z) (Jets.taylorPolynomial (translateJet z u) a))
    α.val = u a α
  rw [taylorPolynomial_translateJet, Jets.shift_neg_shift]
  exact Jets.polynomialCoordinate_taylorPolynomial u a α

/-- At each center the true ordinary-jet map has the explicit inverse given by
translating polynomial coordinates in the opposite direction. -/
theorem surjective_jetAt_taylorValue (n q s : ℕ) (z : Fin n → ℝ) :
    Function.Surjective (fun u : Jets.OrdinaryJet n q s => Jets.jetAt s (taylorValue u) z) := by
  intro w
  refine ⟨translateJet (-z) w, ?_⟩
  dsimp only
  rw [jetAt_taylorValue_eq_translateJet]
  simpa only [neg_neg] using translateJet_neg_translateJet (-z) w

private noncomputable def derivativeWordLinear (l : List (Fin n)) :
    MvPolynomial (Fin n) ℝ →ₗ[ℝ] MvPolynomial (Fin n) ℝ :=
  match l with
  | [] => LinearMap.id
  | i :: rest => (derivativeWordLinear rest).comp (MvPolynomial.pderiv i).toLinearMap

private theorem derivativeWordLinear_apply (l : List (Fin n)) (P : MvPolynomial (Fin n) ℝ) :
    derivativeWordLinear l P = Jets.derivativeWord P l := by
  induction l generalizing P with
  | nil => rfl
  | cons i rest ih => exact ih (MvPolynomial.pderiv i P)

private theorem translateJet_apply_eq_sum (z : Fin n → ℝ) (u : Jets.OrdinaryJet n q s)
    (a : Fin q) (β : Jets.JetIndex n s) :
    translateJet z u a β = ∑ α : Jets.JetIndex n s, u a α *
      MvPolynomial.eval z (Jets.derivativeWord
        (MvPolynomial.monomial α.val (1 / (Jets.multiFactorial α.val : ℝ))) β.val.toMultiset.toList) := by
  rw [← jetAt_taylorValue_eq_translateJet]
  change Jets.coordinatePartials (fun y => MvPolynomial.eval y (Jets.taylorPolynomial u a))
    β.val.toMultiset.toList z = _
  rw [Jets.coordinatePartials_eq_eval_derivativeWord]
  dsimp only
  have hp : Jets.taylorPolynomial u a = ∑ α : Jets.JetIndex n s,
      u a α • MvPolynomial.monomial α.val (1 / (Jets.multiFactorial α.val : ℝ)) := by
    simp only [Jets.taylorPolynomial, MvPolynomial.smul_monomial, smul_eq_mul, div_eq_mul_inv, one_mul]
  rw [hp, ← derivativeWordLinear_apply, map_sum, map_sum]
  apply Finset.sum_congr rfl
  intro α _
  rw [map_smul, derivativeWordLinear_apply, MvPolynomial.smul_eq_C_mul, map_mul, MvPolynomial.eval_C]

/-- The translated jet and its inverse depend smoothly on both the center and the
jet parameter. Each scalar component is a finite sum of polynomial functions of z
times linear coordinate functions of u. -/
theorem contDiff_translateJet (n q s : ℕ) :
    ContDiff ℝ ∞ (fun p : (Fin n → ℝ) × Jets.OrdinaryJet n q s => translateJet p.1 p.2) := by
  apply contDiff_pi.mpr
  intro a
  apply contDiff_pi.mpr
  intro β
  simp only [translateJet_apply_eq_sum]
  apply ContDiff.sum
  intro α _
  apply ContDiff.mul
  · fun_prop
  · exact (Jets.contDiff_eval _).comp contDiff_fst

end GenericRigidity.Whitney
