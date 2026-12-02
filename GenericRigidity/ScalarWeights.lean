module

public import Mathlib.Tactic.Ring

public section

namespace GenericRigidity

/-- The zero weights in the case a = 0 of the polynomial graph calculation. -/
theorem weight_zero (d : ℤ) :
    d * (d - 1) = 0 ↔ d = 0 ∨ d = 1 := by
  rw [mul_eq_zero, sub_eq_zero]

/-- The zero weights in the case (a,b) = (1,0). -/
theorem weight_one_zero (d : ℤ) :
    d * (d - 1) - d = 0 ↔ d = 0 ∨ d = 2 := by
  have h : d * (d - 1) - d = d * (d - 2) := by ring
  rw [h, mul_eq_zero, sub_eq_zero]

/-- The zero weights in the case (a,b) = (1,1). -/
theorem weight_one_one (d : ℤ) :
    d * (d - 1) - d + 1 = 0 ↔ d = 1 := by
  have h : d * (d - 1) - d + 1 = (d - 1) * (d - 1) := by ring
  rw [h, mul_eq_zero, sub_eq_zero, or_self]

end GenericRigidity
