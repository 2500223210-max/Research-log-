module

public import GenericRigidity.Local.PolynomialRank
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Analysis.Calculus.ContDiff.Operations

/-! # Eliminating the pivot coordinates of the scalar jet equations

Write the derivative rows in the order given by a nonsingular pivot block and its
complement. The residual matrix has an identity block on the complementary rows.
The adjugate exhibits its coefficients as smooth rational functions on the pivot chart.
-/

public section

namespace GenericRigidity.LocalRigidity

open Matrix
open scoped ContDiff

variable {n t σ : Type*} [Fintype n] [Fintype t] [DecidableEq n] [DecidableEq t]

/-- The normalized equations on the complementary rows. -/
@[expose] noncomputable def rowResidual (B : Matrix n n ℝ) (C : Matrix t n ℝ) : Matrix t (n ⊕ t) ℝ :=
  Matrix.fromCols (-(C * B⁻¹)) 1

/-- The residual subtracts from the complementary input rows the values predicted by the
unique coefficients recovered from the pivot rows. -/
theorem rowResidual_mulVec (B : Matrix n n ℝ) (C : Matrix t n ℝ) (y : n ⊕ t → ℝ) :
    rowResidual B C *ᵥ y = (y ∘ Sum.inr) - C *ᵥ (B⁻¹ *ᵥ (y ∘ Sum.inl)) := by
  simp [rowResidual, Matrix.fromCols_mulVec, Matrix.neg_mulVec, Matrix.mulVec_mulVec,
    sub_eq_add_neg, add_comm]

/-- On the pivot chart, the residual vanishes exactly on the derivative columns' range. -/
theorem rowResidual_ker_eq_range (B : Matrix n n ℝ) (C : Matrix t n ℝ) (h : B.det ≠ 0) :
    (rowResidual B C).mulVecLin.ker = (Matrix.fromRows B C).mulVecLin.range := by
  have hu : IsUnit B.det := isUnit_iff_ne_zero.mpr h
  ext y
  change rowResidual B C *ᵥ y = 0 ↔ ∃ a, Matrix.fromRows B C *ᵥ a = y
  rw [rowResidual_mulVec, sub_eq_zero]
  constructor
  · intro hy
    refine ⟨B⁻¹ *ᵥ (y ∘ Sum.inl), ?_⟩
    rw [Matrix.fromRows_mulVec, Matrix.mulVec_mulVec, B.mul_nonsing_inv hu, Matrix.one_mulVec]
    funext k
    cases k with
    | inl i => rfl
    | inr j => exact congrFun hy.symm j
  · rintro ⟨a, rfl⟩
    simp [Matrix.fromRows_mulVec, Matrix.mulVec_mulVec, B.nonsing_inv_mul hu]

/-- The identity block gives independent residual rows, including an empty complement. -/
theorem rowResidual_rows_independent (B : Matrix n n ℝ) (C : Matrix t n ℝ) :
    LinearIndependent ℝ (rowResidual B C).row := by
  rw [← Matrix.vecMul_injective_iff]
  intro u v he
  funext i
  have h := congrFun he (Sum.inr i)
  simpa [rowResidual, Matrix.vecMul, dotProduct, Matrix.one_apply, Matrix.fromCols] using h

/-- Any equally sized independent system vanishing on the derivative columns is obtained
from the normalized residual by its own invertible block of complementary columns. -/
theorem row_equivalence_of_annihilating_columns
    (B : Matrix n n ℝ) (C : Matrix t n ℝ) (L : Matrix t n ℝ) (R : Matrix t t ℝ)
    (hB : B.det ≠ 0) (hind : LinearIndependent ℝ (Matrix.fromCols L R).row)
    (hvan : (Matrix.fromRows B C).mulVecLin.range ≤ (Matrix.fromCols L R).mulVecLin.ker) :
    IsUnit R ∧ Matrix.fromCols L R = R * rowResidual B C := by
  have hzero : Matrix.fromCols L R * Matrix.fromRows B C = 0 := by
    apply Matrix.toLin'.injective
    rw [Matrix.toLin'_apply', Matrix.toLin'_apply', Matrix.mulVecLin_mul, Matrix.mulVecLin_zero]
    exact LinearMap.range_le_ker_iff.mp hvan
  rw [Matrix.fromCols_mul_fromRows] at hzero
  have hL : L = -(R * (C * B⁻¹)) := calc
    L = (L * B) * B⁻¹ := (B.mul_nonsing_inv_cancel_right L (isUnit_iff_ne_zero.mpr hB)).symm
    _ = -(R * (C * B⁻¹)) := by rw [eq_neg_of_add_eq_zero_left hzero, Matrix.neg_mul, Matrix.mul_assoc]
  have heq : Matrix.fromCols L R = R * rowResidual B C := by
    simp [rowResidual, Matrix.mul_fromCols, Matrix.mul_neg, hL]
  refine ⟨Matrix.linearIndependent_row_iff_isUnit.mp (Matrix.vecMul_injective_iff.mp ?_), heq⟩
  intro v w hvw
  apply (Matrix.vecMul_injective_iff.mpr hind)
  rw [heq]
  simpa [← Matrix.vecMul_vecMul] using congrArg (rowResidual B C).vecMul hvw

/-- Polynomial numerator of the normalized residual, with common denominator the pivot
determinant. -/
@[expose] noncomputable def rowResidualNumerator {R : Type*} [CommRing R] (B : Matrix n n R)
    (C : Matrix t n R) : Matrix t (n ⊕ t) R :=
  Matrix.fromCols (-(C * B.adjugate)) (B.det • (1 : Matrix t t R))

omit [Fintype t] in
/-- Evaluating the adjugate numerator clears the pivot denominator. -/
theorem eval_rowResidualNumerator (B : Matrix n n (MvPolynomial σ ℝ))
    (C : Matrix t n (MvPolynomial σ ℝ)) (x : σ → ℝ) (h : (evalMatrix B x).det ≠ 0) :
    evalMatrix (rowResidualNumerator B C) x =
      (evalMatrix B x).det • rowResidual (evalMatrix B x) (evalMatrix C x) := by
  let φ := MvPolynomial.eval x
  have hdet : φ B.det = (evalMatrix B x).det := φ.map_det B
  have hadj : B.adjugate.map φ = (evalMatrix B x).adjugate := φ.map_adjugate B
  have hmul : (C * B.adjugate).map φ = evalMatrix C x * (evalMatrix B x).adjugate := by
    rw [Matrix.map_mul, hadj]
    rfl
  ext i j
  cases j with
  | inl k =>
    change φ (-(C * B.adjugate) i k) = (evalMatrix B x).det * (-(evalMatrix C x * (evalMatrix B x)⁻¹) i k)
    have hentry := congrFun (congrFun hmul i) k
    change φ ((C * B.adjugate) i k) = _ at hentry
    rw [map_neg, hentry, Matrix.inv_def, Ring.inverse_eq_inv, Matrix.mul_smul]
    simp [Matrix.smul_apply, smul_eq_mul, h]
  | inr k =>
    change φ (B.det * (1 : Matrix t t (MvPolynomial σ ℝ)) i k) =
      (evalMatrix B x).det * (1 : Matrix t t ℝ) i k
    by_cases hik : i = k <;> simp [Matrix.one_apply, hik, hdet]

omit [Fintype t] in
/-- The complete residual is represented entrywise by the adjugate numerator divided
by the same determinant in every position. -/
theorem rowResidual_eq_evalFractionMatrix (B : Matrix n n (MvPolynomial σ ℝ))
    (C : Matrix t n (MvPolynomial σ ℝ)) (x : σ → ℝ) (hx : MvPolynomial.eval x B.det ≠ 0) :
    rowResidual (evalMatrix B x) (evalMatrix C x) =
      evalFractionMatrix (rowResidualNumerator B C) (Matrix.of fun _ _ ↦ B.det) x := by
  have hdet : MvPolynomial.eval x B.det = (evalMatrix B x).det := (MvPolynomial.eval x).map_det B
  have hN := eval_rowResidualNumerator B C x (hdet ▸ hx)
  ext i j
  have h := congrFun (congrFun hN i) j
  change MvPolynomial.eval x (rowResidualNumerator B C i j) = (evalMatrix B x).det * _ at h
  change _ = MvPolynomial.eval x (rowResidualNumerator B C i j) / MvPolynomial.eval x B.det
  rw [h, ← hdet]
  field_simp [hx]

/-- Polynomial evaluation is smooth under any finite list of real coordinate parameters. -/
theorem contDiff_eval_polynomial [Fintype σ] (p : MvPolynomial σ ℝ) :
    ContDiff ℝ ∞ fun x : σ → ℝ ↦ MvPolynomial.eval x p := by
  induction p using MvPolynomial.induction_on with
  | C a => simpa using (contDiff_const (c := a) : ContDiff ℝ ∞ fun _ : σ → ℝ ↦ a)
  | add p q hp hq => simpa using hp.add hq
  | mul_X p i hp => simpa using hp.mul (contDiff_apply ℝ (fun _ : σ ↦ ℝ) i)

omit [Fintype t] in
/-- Every coefficient of the normalized scalar operator is smooth on the pivot chart. -/
theorem contDiffOn_rowResidual_entry [Fintype σ] (B : Matrix n n (MvPolynomial σ ℝ))
    (C : Matrix t n (MvPolynomial σ ℝ)) (i : t) (j : n ⊕ t) :
    ContDiffOn ℝ ∞ (fun x ↦ rowResidual (evalMatrix B x) (evalMatrix C x) i j)
      {x | MvPolynomial.eval x B.det ≠ 0} := by
  apply ((contDiff_eval_polynomial (rowResidualNumerator B C i j)).contDiffOn.div
    (contDiff_eval_polynomial B.det).contDiffOn (fun _ hx ↦ hx)).congr
  intro x hx
  exact congrFun (congrFun (rowResidual_eq_evalFractionMatrix B C x hx) i) j

end GenericRigidity.LocalRigidity
