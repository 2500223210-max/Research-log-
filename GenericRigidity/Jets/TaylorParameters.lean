module
public import GenericRigidity.Jets.PolynomialDetermination
public section
namespace GenericRigidity.Jets
open MvPolynomial Set
variable {n q s : ℕ}
theorem taylorPolynomial_of_polynomialCoordinates (P : Fin q → MvPolynomial (Fin n) ℝ)
    (hP : ∀ a, (P a).totalDegree ≤ s) (a : Fin q) :
    taylorPolynomial (fun b (α : JetIndex n s) => polynomialCoordinate (P b) α.val) a = P a := by
  classical
  apply MvPolynomial.ext
  intro α
  by_cases h : order α ≤ s
  · have hα := coeff_taylorPolynomial
      (fun b (β : JetIndex n s) => polynomialCoordinate (P b) β.val) a ⟨α, h⟩
    have hne : (multiFactorial α : ℝ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (multiFactorial_pos α).ne'
    rw [hα]
    simp only [polynomialCoordinate]
    exact mul_div_cancel_left₀ _ hne
  · have hd : s < α.sum (fun _ e => e) := Nat.lt_of_not_ge h
    exact (coeff_eq_zero_of_totalDegree_lt ((totalDegree_taylorPolynomial _ a).trans_lt hd)).trans
      (coeff_eq_zero_of_totalDegree_lt ((hP a).trans_lt hd)).symm

end GenericRigidity.Jets
