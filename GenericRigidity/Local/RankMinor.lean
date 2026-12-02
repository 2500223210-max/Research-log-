module

public import Mathlib.Data.Real.Basic
public import Mathlib.LinearAlgebra.Dimension.RankNullity
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial

/-! Nonzero polynomial minors give uniform nullity bounds for rational matrix families. -/

@[expose] public section

open MvPolynomial

namespace GenericRigidity.Local

variable {σ r c : Type*}

/-- Evaluate each entry of a polynomial matrix at one jet. -/
def evalPolynomialMatrix (A : Matrix r c (MvPolynomial σ ℝ)) (x : σ → ℝ) : Matrix r c ℝ :=
  A.map (MvPolynomial.eval x)

/-- The determinant of the chosen square submatrix of the numerator matrix. -/
noncomputable def rankMinorPolynomial {k : ℕ}
    (A : Matrix r c (MvPolynomial σ ℝ)) (rows : Fin k → r) (cols : Fin k → c) :
    MvPolynomial σ ℝ :=
  (A.submatrix rows cols).det

@[simp] theorem eval_rankMinorPolynomial {k : ℕ}
    (A : Matrix r c (MvPolynomial σ ℝ)) (rows : Fin k → r) (cols : Fin k → c)
    (x : σ → ℝ) :
    MvPolynomial.eval x (rankMinorPolynomial A rows cols) =
      ((evalPolynomialMatrix A x).submatrix rows cols).det := by
  rw [rankMinorPolynomial, RingHom.map_det]
  rfl

private theorem rank_submatrix_le_of_fintype [Fintype c] {k : ℕ} (A : Matrix r c ℝ)
    (rows : Fin k → r) (cols : Fin k → c) :
    (A.submatrix rows cols).rank ≤ A.rank := by
  have hfinite : A.eRank ≠ ⊤ := by
    have h := A.eRank_le_card_width
    rw [ENat.card_eq_coe_fintype_card] at h
    exact ne_of_lt (h.trans_lt (by simp))
  simpa only [Matrix.eRank_toNat_eq_rank] using
    ENat.toNat_le_toNat (A.eRank_submatrix_le rows cols) hfinite

/-- A nonzero square minor gives the corresponding kernel-dimension bound. -/
theorem finrank_ker_le_of_minor_det_ne_zero [Fintype c] {k : ℕ}
    (A : Matrix r c ℝ) (rows : Fin k → r) (cols : Fin k → c)
    (hdet : (A.submatrix rows cols).det ≠ 0) :
    Module.finrank ℝ A.mulVecLin.ker ≤ Fintype.card c - k := by
  have hrank : k ≤ A.rank := by
    have h := Matrix.rank_of_isUnit _ ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hdet))
    simpa [h] using rank_submatrix_le_of_fintype A rows cols
  have hdim := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  change A.rank + Module.finrank ℝ A.mulVecLin.ker = _ at hdim
  simp at hdim
  omega

/-- A chosen nonzero minor at the model makes the product of that numerator minor
and the common denominator a nonzero polynomial. -/
theorem rankChartPolynomial_ne_zero {k : ℕ}
    (A : Matrix r c (MvPolynomial σ ℝ)) (Q : MvPolynomial σ ℝ)
    (rows : Fin k → r) (cols : Fin k → c) (x₀ : σ → ℝ) (M₀ : Matrix r c ℝ)
    (hQ : MvPolynomial.eval x₀ Q ≠ 0)
    (hclear : evalPolynomialMatrix A x₀ = MvPolynomial.eval x₀ Q • M₀)
    (hdet : (M₀.submatrix rows cols).det ≠ 0) :
    Q * rankMinorPolynomial A rows cols ≠ 0 := by
  intro h
  have he := congrArg (MvPolynomial.eval x₀) h
  rw [map_mul, map_zero, eval_rankMinorPolynomial, hclear] at he
  change _ * (MvPolynomial.eval x₀ Q • M₀.submatrix rows cols).det = 0 at he
  rw [Matrix.det_smul] at he
  exact (mul_ne_zero hQ (mul_ne_zero (pow_ne_zero _ hQ) hdet)) he

/-- At every point of the polynomial chart, the rational matrix has the model nullity bound. -/
theorem finrank_ker_le_on_rankChart [Fintype c] {k : ℕ}
    (A : Matrix r c (MvPolynomial σ ℝ)) (Q : MvPolynomial σ ℝ)
    (rows : Fin k → r) (cols : Fin k → c) (x : σ → ℝ) (M : Matrix r c ℝ)
    (hclear : evalPolynomialMatrix A x = MvPolynomial.eval x Q • M)
    (hchart : MvPolynomial.eval x (Q * rankMinorPolynomial A rows cols) ≠ 0) :
    Module.finrank ℝ M.mulVecLin.ker ≤ Fintype.card c - k := by
  apply finrank_ker_le_of_minor_det_ne_zero M rows cols
  intro h
  apply hchart
  rw [map_mul, eval_rankMinorPolynomial, hclear]
  change _ * (MvPolynomial.eval x Q • M.submatrix rows cols).det = 0
  rw [Matrix.det_smul, h, mul_zero, mul_zero]

end GenericRigidity.Local
