module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.Topology.Instances.Real.Lemmas

public section

/-!
# The closed rank-deficient locus

In the global step of generic metric rigidity, the rows of the derivative matrix
are the first and second coordinate derivatives. Failure of those rows to span
the target is expressed by failure of full column rank. We use the Gram
determinant to show that this rank condition is closed, and also show directly
that the common zero locus of the full-column-size minors is closed.
-/

namespace GenericRigidity

open Module

variable {rows cols : Type*} [Fintype cols] [DecidableEq cols]

/-- The matrices whose full-column-size minors all vanish. -/
def rankDeficientByMinors : Set (Matrix rows cols ℝ) :=
  {A | ∀ i : cols ↪ rows, (A.submatrix i id).det = 0}

theorem isClosed_rankDeficientByMinors :
    IsClosed (rankDeficientByMinors (rows := rows) (cols := cols)) := by
  have hminor (i : cols ↪ rows) :
      Continuous (fun A : Matrix rows cols ℝ => (A.submatrix i id).det) :=
    (continuous_id.matrix_submatrix i id).matrix_det
  have hclosed : IsClosed (⋂ i : cols ↪ rows, {A : Matrix rows cols ℝ |
      (A.submatrix i id).det = 0}) :=
    isClosed_iInter fun i => isClosed_eq (hminor i) continuous_const
  convert hclosed using 1
  ext A
  simp only [rankDeficientByMinors, Set.mem_iInter, Set.mem_ofPred_eq]

variable [Fintype rows]

/-- The Gram determinant vanishes precisely when the matrix loses column rank. -/
theorem gram_det_eq_zero_iff_rank_lt (A : Matrix rows cols ℝ) :
    (A.transpose * A).det = 0 ↔ A.rank < Fintype.card cols := by
  have hsurj (B : Matrix cols cols ℝ) :
      Function.Surjective B.mulVec ↔ B.rank = Fintype.card cols := by
    rw [← Matrix.coe_mulVecLin, ← LinearMap.range_eq_top, Matrix.rank, ← Module.finrank_pi ℝ]
    exact ⟨fun h => by rw [h, finrank_top], Submodule.eq_top_of_finrank_eq⟩
  have hfull : (A.transpose * A).det ≠ 0 ↔ A.rank = Fintype.card cols := by
    rw [← Matrix.rank_transpose_mul_self A, ← hsurj,
      Matrix.mulVec_surjective_iff_isUnit, Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero]
  constructor
  · intro hzero
    exact lt_of_le_of_ne (Matrix.rank_le_card_width A) (fun h => hfull.mpr h hzero)
  · intro hlt
    by_contra hne
    exact (ne_of_lt hlt) (hfull.mp hne)

/-- Rectangular real matrices of deficient column rank form a closed set. -/
theorem isClosed_rankDeficient :
    IsClosed {A : Matrix rows cols ℝ | A.rank < Fintype.card cols} := by
  have hgram : Continuous (fun A : Matrix rows cols ℝ => (A.transpose * A).det) :=
    (continuous_id.matrix_transpose.matrix_mul continuous_id).matrix_det
  have hclosed : IsClosed {A : Matrix rows cols ℝ | (A.transpose * A).det = 0} :=
    isClosed_eq hgram continuous_const
  convert hclosed using 1
  ext A
  exact (gram_det_eq_zero_iff_rank_lt A).symm

/-- Pulling the rank-deficient set back along a continuous matrix of jet
coordinates gives a closed exceptional set in the jet space. -/
theorem isClosed_rankDeficient_preimage {X : Type*} [TopologicalSpace X]
    {J : X → Matrix rows cols ℝ} (hJ : Continuous J) :
    IsClosed {x : X | (J x).rank < Fintype.card cols} :=
  (isClosed_rankDeficient (rows := rows) (cols := cols)).preimage hJ

/-- The jets whose first and second derivative rows fail to span the target
form a closed set whenever the derivative matrix depends continuously on the jet. -/
theorem isClosed_not_spanning_rows {X : Type*} [TopologicalSpace X]
    {J : X → Matrix rows cols ℝ} (hJ : Continuous J) :
    IsClosed {x : X | Submodule.span ℝ (Set.range (J x).row) ≠ ⊤} := by
  convert isClosed_rankDeficient_preimage hJ using 1
  ext x
  change Submodule.span ℝ (Set.range (J x).row) ≠ ⊤ ↔ (J x).rank < Fintype.card cols
  constructor
  · intro h
    apply lt_of_le_of_ne (Matrix.rank_le_card_width (J x))
    intro heq
    apply h
    apply Submodule.eq_top_of_finrank_eq
    rwa [Module.finrank_pi ℝ, ← Matrix.rank_eq_finrank_span_row]
  · intro hlt htop
    rw [Matrix.rank_eq_finrank_span_row, htop, finrank_top, Module.finrank_pi ℝ] at hlt
    exact (lt_irrefl _) hlt

end GenericRigidity
