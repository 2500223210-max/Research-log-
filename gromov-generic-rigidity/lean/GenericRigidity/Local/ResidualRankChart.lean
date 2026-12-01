module

public import GenericRigidity.Local.PolynomialResidual
public import GenericRigidity.Local.RankMinorWitness

/-! Transfer a prolonged residual kernel bound at a model jet to a nonempty jet chart. -/

public section

open MvPolynomial GenericRigidity.Jets

namespace GenericRigidity.Local

variable {n q d e : ℕ} {r : Type*} [Fintype r] [DecidableEq r]

/-- The cleared residual as a linear map on the scalar jet. -/
@[expose]
noncomputable def prolongedResidualAt
    (rows : Fin q ⊕ r → List (Fin n)) (u : OrdinaryJet n q d) :
    (JetIndex n d → ℝ) →ₗ[ℝ] (r × JetIndex n e → ℝ) :=
  ((prolongedResidualPolynomialMatrix (e := e) rows).map
    (MvPolynomial.eval (Function.uncurry u))).mulVecLin

/-- A kernel bound at a single model jet holds on a nonempty principal open
jet chart. An auxiliary condition already satisfied at the model can be kept
nonvanishing on the chart. -/
theorem exists_prolongedResidualRankChart
    (rows : Fin q ⊕ r → List (Fin n)) (model : OrdinaryJet n q d) (k : ℕ)
    (Q : MvPolynomial (Fin q × JetIndex n d) ℝ)
    (hQ : MvPolynomial.eval (Function.uncurry model) Q ≠ 0)
    (hmodel : Module.finrank ℝ (prolongedResidualAt (e := e) rows model).ker ≤ k) :
    ∃ P : MvPolynomial (Fin q × JetIndex n d) ℝ,
      P ≠ 0 ∧ MvPolynomial.eval (Function.uncurry model) P ≠ 0 ∧
      ∀ u : OrdinaryJet n q d, MvPolynomial.eval (Function.uncurry u) P ≠ 0 →
        MvPolynomial.eval (Function.uncurry u) Q ≠ 0 ∧
        Module.finrank ℝ (prolongedResidualAt (e := e) rows u).ker ≤ k := by
  let A := prolongedResidualPolynomialMatrix (d := d) (e := e) rows
  let M := evalPolynomialMatrix A (Function.uncurry model)
  obtain ⟨row, col, hminor⟩ := exists_nonzero_rankMinor M
  let P := Q * rankMinorPolynomial A row col
  have hP : MvPolynomial.eval (Function.uncurry model) P ≠ 0 := by
    rw [show P = Q * rankMinorPolynomial A row col from rfl, map_mul, eval_rankMinorPolynomial]
    exact mul_ne_zero hQ hminor
  have hcard : Fintype.card (JetIndex n d) - M.rank ≤ k := by
    have he := LinearMap.finrank_range_add_finrank_ker M.mulVecLin
    have hd : M.rank + Module.finrank ℝ (prolongedResidualAt (e := e) rows model).ker =
        Fintype.card (JetIndex n d) := by
      simpa [Matrix.rank, M, A, prolongedResidualAt, evalPolynomialMatrix] using he
    omega
  refine ⟨P, fun he => hP (by rw [he, map_zero]), hP, ?_⟩
  intro u hu
  have hne : MvPolynomial.eval (Function.uncurry u) Q ≠ 0 ∧
      ((evalPolynomialMatrix A (Function.uncurry u)).submatrix row col).det ≠ 0 := by
    simp only [P, map_mul, eval_rankMinorPolynomial, mul_ne_zero_iff] at hu
    exact hu
  refine ⟨hne.1, ?_⟩
  exact (finrank_ker_le_of_minor_det_ne_zero
    (evalPolynomialMatrix A (Function.uncurry u)) row col hne.2).trans hcard

end GenericRigidity.Local
