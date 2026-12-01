module

public import GenericRigidity.Local.FormalRowJets
public import GenericRigidity.Local.ResidualRankChart

/-! Turn kernel membership of the universal prolonged residual into model row equations. -/

@[expose] public section

open MvPolynomial GenericRigidity.Jets

namespace GenericRigidity.Local

variable {n q d e : ℕ} {r t : Type*} [Fintype r] [DecidableEq r]

private theorem formalPartials_eq_derivativeWord (P : MvPolynomial (Fin n) ℝ)
    (l : List (Fin n)) : formalPartials P l = derivativeWord P l := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih => exact ih (pderiv i P)

/-- A prolonged residual kernel element has its residual polynomial vanish
to every derivative order recorded by the residual. -/
theorem formalVanishingThrough_of_prolongedResidualAt_eq_zero
    (rows : Fin q ⊕ r → List (Fin n)) (F : OrdinaryJet n q d) (u : JetIndex n d → ℝ)
    (h : prolongedResidualAt (e := e) rows F u = 0) (i : r) :
    FormalVanishingThrough (polynomialResidual rows (taylorPolynomial F) (scalarJetTaylor u) i)
      0 e := by
  intro l hl
  let α : JetIndex n e := ⟨(l : Multiset (Fin n)).toFinsupp,
    ((Multiset.toFinsupp_sum_eq _).trans (Multiset.coe_card l)).trans_le hl⟩
  let P := polynomialResidual rows (taylorPolynomial F) (scalarJetTaylor u) i
  have hα := congrFun h (i, α)
  simp only [prolongedResidualAt, Matrix.coe_mulVecLin, Pi.zero_apply,
    eval_prolongedResidualPolynomialMatrix, residualMatrixFromPolynomials_mulVec_taylor] at hα
  have hv : eval 0 (derivativeWord P α.val.toMultiset.toList) = 0 := by
    simpa only [← formalPartials_eq_derivativeWord, eval_zero, P] using hα
  have hequiv : (α.val.toMultiset.toList : Multiset (Fin n)).toFinsupp =
      (l : Multiset (Fin n)).toFinsupp := by
    change (α.val.toMultiset.toList : Multiset (Fin n)).toFinsupp = α.val
    exact Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  rw [eval_zero_derivativeWord, hequiv] at hv
  simpa only [eval_zero_derivativeWord, P] using hv

/-- The pivot derivative block of a centered model map jet. -/
noncomputable def modelPivotRows (rows : Fin q ⊕ r → List (Fin n)) (F : OrdinaryJet n q d) :
    Matrix (Fin q) (Fin q) (MvPolynomial (Fin n) ℝ) :=
  fun i j => formalPartials (taylorPolynomial F j) (rows (.inl i))

/-- The complementary derivative block of a centered model map jet. -/
noncomputable def modelComplementaryRows
    (rows : Fin q ⊕ r → List (Fin n)) (F : OrdinaryJet n q d) :
    Matrix r (Fin q) (MvPolynomial (Fin n) ℝ) :=
  fun i j => formalPartials (taylorPolynomial F j) (rows (.inr i))

/-- Any model row system annihilating the derivative columns has its prolonged
equations satisfied by every Taylor representative in the residual kernel. -/
theorem formalVanishingThrough_modelRows_of_prolongedResidualAt_eq_zero
    (rows : Fin q ⊕ r → List (Fin n)) (F : OrdinaryJet n q d)
    (D₀ : Matrix t (Fin q) (MvPolynomial (Fin n) ℝ))
    (D₁ : Matrix t r (MvPolynomial (Fin n) ℝ))
    (hD : D₀ * modelPivotRows rows F + D₁ * modelComplementaryRows rows F = 0)
    (hdet : eval 0 (modelPivotRows rows F).det ≠ 0)
    (u : JetIndex n d → ℝ) (hu : prolongedResidualAt (e := e) rows F u = 0) (i : t) :
    FormalVanishingThrough ((joinColumnBlocks D₀ D₁).mulVec
      (fun j => formalPartials (scalarJetTaylor u) (rows j)) i) 0 e := by
  apply formalVanishingThrough_modelRows_of_cleared
    (modelPivotRows rows F) (modelComplementaryRows rows F) D₀ D₁ hD _ 0 e hdet ?_ i
  exact formalVanishingThrough_of_prolongedResidualAt_eq_zero rows F u hu

end GenericRigidity.Local
