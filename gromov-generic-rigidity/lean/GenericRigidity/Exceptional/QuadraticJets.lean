module

public import GenericRigidity.Exceptional.RankPerturbations
public import GenericRigidity.Jets.Taylor

/-!
# The derivative rows of a quadratic perturbation

The coefficients are indexed by the first-derivative rows and by the
unordered second-derivative rows. The factor one half compensates for
counting both orders of a pair in the quadratic term.
-/

@[expose] public section

namespace GenericRigidity

open scoped BigOperators ContDiff

/-- The linear and quadratic perturbation associated with the coefficient rows. -/
noncomputable def quadraticPerturbation {n q : ℕ}
    (A : Matrix (DerivativeRows n) (Fin q) ℝ) (x : Fin n → ℝ) (a : Fin q) : ℝ :=
  (∑ i, x i * A (.inl i) a) +
    (1 / 2 : ℝ) * ∑ i, ∑ j, x i * x j * A (.inr (Sym2.mk i j)) a

/-- Each component is a polynomial in the source coordinates. -/
theorem contDiff_quadraticPerturbation {n q : ℕ}
    (A : Matrix (DerivativeRows n) (Fin q) ℝ) :
    ContDiff ℝ ∞ (quadraticPerturbation A) := by
  unfold quadraticPerturbation
  fun_prop

private theorem fderiv_linear_sum {n : ℕ} (c : Fin n → ℝ) (x : Fin n → ℝ)
    (i : Fin n) :
    fderiv ℝ (fun y => ∑ j, y j * c j) x (Pi.single i 1) = c i := by
  have h := HasFDerivAt.fun_sum (u := (Finset.univ : Finset (Fin n)))
    (fun j _ => (hasFDerivAt_apply j x (𝕜 := ℝ)).mul_const (c j))
  rw [h.fderiv]
  simp [ContinuousLinearMap.sum_apply, Pi.single_apply]

private theorem fderiv_quadratic_sum {n : ℕ} (H : Fin n → Fin n → ℝ)
    (hH : ∀ i j, H i j = H j i) (x : Fin n → ℝ) (k : Fin n) :
    fderiv ℝ (fun y => (1 / 2 : ℝ) * ∑ i, ∑ j, y i * y j * H i j)
        x (Pi.single k 1) = ∑ j, x j * H k j := by
  have h := (HasFDerivAt.fun_sum (u := (Finset.univ : Finset (Fin n))) (fun i _ =>
    HasFDerivAt.fun_sum (u := (Finset.univ : Finset (Fin n))) (fun j _ =>
      ((hasFDerivAt_apply i x (𝕜 := ℝ)).fun_mul
        (hasFDerivAt_apply j x (𝕜 := ℝ))).mul_const (H i j)))).const_mul (1 / 2 : ℝ)
  rw [h.fderiv]
  simp only [ContinuousLinearMap.smul_apply, smul_eq_mul, ContinuousLinearMap.sum_apply,
    ContinuousLinearMap.add_apply, ContinuousLinearMap.proj_apply]
  let e : Fin n → ℝ := Pi.single k 1
  change (1 / 2 : ℝ) * (∑ i, ∑ j, H i j * (x i * e j + x j * e i)) = _
  have hsplit : (∑ i, ∑ j, H i j * (x i * e j + x j * e i)) =
      (∑ i, ∑ j, H i j * (x i * e j)) + (∑ i, ∑ j, H i j * (x j * e i)) := by
    simp only [mul_add, Finset.sum_add_distrib]
  rw [hsplit]
  have hleft : (∑ i, ∑ j, H i j * (x i * e j)) =
      ∑ i, x i * H k i := by
    simp [e, Pi.single_apply, mul_ite, hH _ k, mul_comm]
  have hright : (∑ i, ∑ j, H i j * (x j * e i)) =
      ∑ j, x j * H k j := by
    rw [Finset.sum_comm]
    simp [e, Pi.single_apply, mul_ite, mul_comm]
  rw [hleft, hright]
  ring

/-- The first coordinate partial is the corresponding translated row entry. -/
theorem coordinatePartials_quadraticPerturbation_single {n q : ℕ}
    (A : Matrix (DerivativeRows n) (Fin q) ℝ) (x : Fin n → ℝ) (a : Fin q) (i : Fin n) :
    Jets.coordinatePartials (fun y => quadraticPerturbation A y a) [i] x =
      translateQuadraticRows x A (.inl i) a := by
  change fderiv ℝ (fun y => quadraticPerturbation A y a) x (Pi.single i 1) = _
  unfold quadraticPerturbation
  rw [fderiv_fun_add (by fun_prop) (by fun_prop)]
  simp only [ContinuousLinearMap.add_apply, fderiv_linear_sum, translateQuadraticRows]
  rw [fderiv_quadratic_sum _ (fun j k => by rw [Sym2.eq_swap (a := j) (b := k)])]

/-- The second coordinate partial is the constant unordered Hessian row entry. -/
theorem coordinatePartials_quadraticPerturbation_pair {n q : ℕ}
    (A : Matrix (DerivativeRows n) (Fin q) ℝ) (x : Fin n → ℝ) (a : Fin q) (i j : Fin n) :
    Jets.coordinatePartials (fun y => quadraticPerturbation A y a) [i, j] x =
      translateQuadraticRows x A (.inr (Sym2.mk i j)) a := by
  change fderiv ℝ (fun y => Jets.coordinatePartials (fun z => quadraticPerturbation A z a) [i] y)
    x (Pi.single j 1) = _
  simp only [coordinatePartials_quadraticPerturbation_single, translateQuadraticRows]
  rw [fderiv_const_add]
  exact fderiv_linear_sum _ _ _

end GenericRigidity
