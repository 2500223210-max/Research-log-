module

public import GenericRigidity.Local.EliminatedRows

/-! A polynomial row system annihilating the model columns factors through
the determinant-cleared residual without denominators. -/

@[expose] public section

namespace GenericRigidity.Local

variable {K p r t : Type*} [CommRing K] [Fintype p] [Fintype r]
  [DecidableEq p] [DecidableEq r]

/-- Concatenate the pivot and complementary columns of a row operator. -/
def joinColumnBlocks (D₀ : Matrix t p K) (D₁ : Matrix t r K) : Matrix t (p ⊕ r) K :=
  fun i => Sum.elim (D₀ i) (D₁ i)

/-- Multiplying a model row operator by the pivot determinant factors it
through the cleared eliminated rows. This identity holds over any commutative ring. -/
theorem smul_joinColumnBlocks_eq_mul_eliminatedRowsNumerator
    (A : Matrix p p K) (B : Matrix r p K)
    (D₀ : Matrix t p K) (D₁ : Matrix t r K)
    (h : D₀ * A + D₁ * B = 0) :
    A.det • joinColumnBlocks D₀ D₁ = D₁ * eliminatedRowsNumerator A B := by
  have hh := congrArg (fun M : Matrix t p K => M * A.adjugate) h
  change (D₀ * A + D₁ * B) * A.adjugate = 0 * A.adjugate at hh
  rw [Matrix.zero_mul, Matrix.add_mul, Matrix.mul_assoc D₀ A A.adjugate,
    Matrix.mul_adjugate, Matrix.mul_smul, Matrix.mul_one] at hh
  have hD : A.det • D₀ = -(D₁ * (B * A.adjugate)) := by
    rw [← Matrix.mul_assoc]
    exact eq_neg_of_add_eq_zero_left hh
  ext i j
  cases j with
  | inl j =>
    have hentry := congrFun (congrFun hD i) j
    change A.det * D₀ i j = -(∑ a, D₁ i a * (B * A.adjugate) a j) at hentry
    change A.det * D₀ i j = ∑ a, D₁ i a * (-(B * A.adjugate) a j)
    rw [hentry, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [mul_neg]
  | inr j =>
    change A.det * D₁ i j = _
    simp [eliminatedRowsNumerator, Matrix.mul_apply, mul_ite, mul_comm]

/-- The same factorization on an arbitrary derivative column. -/
theorem smul_joinColumnBlocks_mulVec_eq
    (A : Matrix p p K) (B : Matrix r p K)
    (D₀ : Matrix t p K) (D₁ : Matrix t r K)
    (h : D₀ * A + D₁ * B = 0) (u : p ⊕ r → K) :
    A.det • (joinColumnBlocks D₀ D₁).mulVec u =
      D₁.mulVec ((eliminatedRowsNumerator A B).mulVec u) := by
  rw [← Matrix.smul_mulVec, Matrix.mulVec_mulVec,
    smul_joinColumnBlocks_eq_mul_eliminatedRowsNumerator A B D₀ D₁ h]

end GenericRigidity.Local
