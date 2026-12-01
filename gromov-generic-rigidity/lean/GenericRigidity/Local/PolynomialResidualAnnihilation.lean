module

public import GenericRigidity.Local.JetMotion
public import GenericRigidity.Local.PolynomialResidual

/-! The constant jet and all component jets lie in the prolonged residual kernel. -/

public section

open MvPolynomial GenericRigidity.Jets

namespace GenericRigidity.Local

variable {n q d e : ℕ} {r : Type*} [Fintype r] [DecidableEq r]

private theorem eliminatedRowsNumerator_mulVec
    {K p : Type*} [CommRing K] [Fintype p] [DecidableEq p]
    (A : Matrix p p K) (B : Matrix r p K) (u : p ⊕ r → K) :
    (eliminatedRowsNumerator A B).mulVec u =
      A.det • (fun i => u (.inr i)) - (B * A.adjugate).mulVec (fun i => u (.inl i)) := by
  funext i
  simp [eliminatedRowsNumerator, Matrix.mulVec, dotProduct, Fintype.sum_sum_type,
    ← Finset.sum_neg_distrib, sub_eq_add_neg, add_comm]

theorem polynomialResidual_component
    {K : Type*} [CommRing K]
    (rows : Fin q ⊕ r → List (Fin n))
    (F : Fin q → MvPolynomial (Fin n) K) (a : Fin q) :
    polynomialResidual rows F (F a) = 0 := by
  let A : Matrix (Fin q) (Fin q) (MvPolynomial (Fin n) K) :=
    fun i j => formalPartials (F j) (rows (.inl i))
  let B : Matrix r (Fin q) (MvPolynomial (Fin n) K) :=
    fun i j => formalPartials (F j) (rows (.inr i))
  unfold polynomialResidual
  change (eliminatedRowsNumerator A B).mulVec _ = _
  rw [eliminatedRowsNumerator_mulVec]
  have he : (B * A.adjugate).mulVec (A.col a) = A.det • B.col a := by
    funext i
    change ((B * A.adjugate) * A) i a = _
    have hB : B * (1 : Matrix (Fin q) (Fin q) (MvPolynomial (Fin n) K)) = B := Matrix.mul_one B
    rw [Matrix.mul_assoc, Matrix.adjugate_mul, Matrix.mul_smul, hB]
    rfl
  change A.det • B.col a - (B * A.adjugate).mulVec (A.col a) = 0
  rw [he, sub_self]

private theorem formalPartials_zero {K : Type*} [CommSemiring K] (l : List (Fin n)) :
    formalPartials (0 : MvPolynomial (Fin n) K) l = 0 := by
  induction l with
  | nil => rfl
  | cons _ _ ih => simpa [formalPartials] using ih

theorem polynomialResidual_one
    {K : Type*} [CommRing K]
    (rows : Fin q ⊕ r → List (Fin n)) (hne : ∀ i, rows i ≠ [])
    (F : Fin q → MvPolynomial (Fin n) K) :
    polynomialResidual rows F 1 = 0 := by
  unfold polynomialResidual
  have he : (fun i => formalPartials (1 : MvPolynomial (Fin n) K) (rows i)) = 0 := by
    funext i
    have hi := hne i
    cases h : rows i with
    | nil => exact (hi h).elim
    | cons j l => simp [formalPartials, formalPartials_zero]
  rw [he, Matrix.mulVec_zero]

theorem scalarJetTaylor_component (u : OrdinaryJet n q d) (a : Fin q) :
    scalarJetTaylor (u a) = taylorPolynomial u a := by
  simp only [scalarJetTaylor, taylorPolynomial, smul_monomial, smul_eq_mul, div_eq_mul_inv]
  rfl

theorem scalarJetTaylor_constantOneJet :
    scalarJetTaylor (constantOneJet n d) = 1 := by
  classical
  let z : JetIndex n d := ⟨0, by simp [order]⟩
  rw [scalarJetTaylor, Finset.sum_eq_single z]
  · simp [constantOneJet, z, multiFactorial]
  · intro b _ hb
    have h : b.val ≠ 0 := fun he => hb (Subtype.ext he)
    simp [constantOneJet, h]
  · simp

/-- The evaluated universal matrix annihilates every component of the map jet. -/
theorem prolongedResidualPolynomialMatrix_mulVec_component
    (rows : Fin q ⊕ r → List (Fin n)) (u : OrdinaryJet n q d) (a : Fin q) :
    ((prolongedResidualPolynomialMatrix (e := e) rows).map
      (MvPolynomial.eval (Function.uncurry u))).mulVec (u a) = 0 := by
  rw [eval_prolongedResidualPolynomialMatrix]
  funext i
  rw [residualMatrixFromPolynomials_mulVec_taylor, scalarJetTaylor_component,
    polynomialResidual_component, Pi.zero_apply, formalPartials_zero, coeff_zero]
  rfl

/-- The evaluated universal matrix annihilates the constant jet. -/
theorem prolongedResidualPolynomialMatrix_mulVec_one
    (rows : Fin q ⊕ r → List (Fin n)) (hne : ∀ i, rows i ≠ []) (u : OrdinaryJet n q d) :
    ((prolongedResidualPolynomialMatrix (e := e) rows).map
      (MvPolynomial.eval (Function.uncurry u))).mulVec (constantOneJet n d) = 0 := by
  rw [eval_prolongedResidualPolynomialMatrix]
  funext i
  rw [residualMatrixFromPolynomials_mulVec_taylor, scalarJetTaylor_constantOneJet,
    polynomialResidual_one rows hne, Pi.zero_apply, formalPartials_zero, coeff_zero]
  rfl

end GenericRigidity.Local
