module

public import GenericRigidity.Local.DiagonalPolynomialKernel

/-! The weighted mixed Hessian equation acts diagonally on monomial coefficients. -/

@[expose] public section

open MvPolynomial

namespace GenericRigidity.Local

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The polynomial associated to a weighted mixed-Hessian equation. -/
noncomputable def weightedHessianPolynomial
    (w : ι → ι → ℝ) (P : MvPolynomial ι ℝ) : MvPolynomial ι ℝ :=
  ∑ i, ∑ j, w i j • (X i * X j * pderiv i (pderiv j P))

theorem coeff_weightedHessianPolynomial
    (w : ι → ι → ℝ) (hdiag : ∀ i, w i i = 0)
    (P : MvPolynomial ι ℝ) (a : ι →₀ ℕ) :
    coeff a (weightedHessianPolynomial w P) =
      (∑ i, ∑ j, w i j * (a i : ℝ) * (a j : ℝ)) * coeff a P := by
  simp only [weightedHessianPolynomial, coeff_sum, coeff_smul, smul_eq_mul, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  by_cases hij : i = j
  · subst j
    simp [hdiag i]
  · have he : X i * X j * pderiv i (pderiv j P) =
        X i * pderiv i (X j * pderiv j P) := by
      simp [pderiv_X_of_ne (Ne.symm hij), mul_assoc]
    rw [he, coeff_X_mul_pderiv, coeff_X_mul_pderiv]
    ring

/-- The weighted mixed-Hessian equation cannot create any new monomials. -/
theorem support_weightedHessianPolynomial_subset
    (w : ι → ι → ℝ) (hdiag : ∀ i, w i i = 0) (P : MvPolynomial ι ℝ) :
    (weightedHessianPolynomial w P).support ⊆ P.support := by
  intro a ha
  have hne := MvPolynomial.mem_support_iff.mp ha
  rw [coeff_weightedHessianPolynomial w hdiag] at hne
  exact MvPolynomial.mem_support_iff.mpr (mul_ne_zero_iff.mp hne).2

/-- The weighted mixed-Hessian operator preserves the upper bound on total degree. -/
theorem totalDegree_weightedHessianPolynomial_le
    (w : ι → ι → ℝ) (hdiag : ∀ i, w i i = 0) (P : MvPolynomial ι ℝ) :
    (weightedHessianPolynomial w P).totalDegree ≤ P.totalDegree :=
  totalDegree_le_of_support_subset (support_weightedHessianPolynomial_subset w hdiag P)

end GenericRigidity.Local
