import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

namespace GenericRigiditySmoke

/-- Smoke test for the Lean compiler and the pinned mathlib dependency. -/
theorem binomial_square (x y : ℝ) :
    (x + y)^2 = x^2 + 2*x*y + y^2 := by
  ring

end GenericRigiditySmoke
