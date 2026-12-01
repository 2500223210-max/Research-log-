module

public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Tactic.Ring

public section

namespace GenericRigidity.Jets

/-- The exact dimension threshold for the metric jet map when the number of
metric components is one more than the target dimension. -/
theorem metric_dimension_gap_iff (n N j : ℕ) :
    N * (n + j + 1).choose n < (N + 1) * (n + j).choose n ↔ n * N < j + 1 := by
  have hpos : 0 < (n + j).choose n := Nat.choose_pos (Nat.le_add_right _ _)
  have hrec : (n + j).choose n * (n + j + 1) =
      (n + j + 1).choose n * (j + 1) := by
    have h := Nat.choose_mul_succ_eq (n + j) n
    simpa [Nat.add_assoc] using h
  have hleft : N * (n + j + 1).choose n * (j + 1) =
      (N * (n + j + 1)) * (n + j).choose n := by
    rw [mul_assoc, ← hrec]
    ring
  have hright : (N + 1) * (n + j).choose n * (j + 1) =
      ((N + 1) * (j + 1)) * (n + j).choose n := by ring
  calc
    N * (n + j + 1).choose n < (N + 1) * (n + j).choose n
      ↔ N * (n + j + 1).choose n * (j + 1) <
          (N + 1) * (n + j).choose n * (j + 1) :=
        (Nat.mul_lt_mul_right (Nat.succ_pos j)).symm
    _ ↔ N * (n + j + 1) < (N + 1) * (j + 1) := by
      rw [hleft, hright, Nat.mul_lt_mul_right hpos]
    _ ↔ n * N < j + 1 := by
      have h₁ : N * (n + j + 1) = n * N + N * (j + 1) := by ring
      have h₂ : (N + 1) * (j + 1) = (j + 1) + N * (j + 1) := by ring
      rw [h₁, h₂, Nat.add_lt_add_iff_right]

/-- A concrete order where the number of metric jet coordinates exceeds the
number of map jet coordinates. -/
theorem metric_dimension_gap (n N : ℕ) :
    N * (n + n * N + 1).choose n < (N + 1) * (n + n * N).choose n := by
  exact (metric_dimension_gap_iff n N (n * N)).2 (Nat.lt_succ_self _)

end GenericRigidity.Jets
