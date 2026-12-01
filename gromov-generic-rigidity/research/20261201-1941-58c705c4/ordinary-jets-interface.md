# Ordinary jet interface

Module `GenericRigidity.Jets.Basic`, namespace `GenericRigidity.Jets`.

```lean
abbrev MultiIndex (n : ℕ) := Fin n →₀ ℕ
def order {n : ℕ} (α : MultiIndex n) : ℕ := α.sum fun _ k => k
abbrev JetIndex (n s : ℕ) := {α : MultiIndex n // order α ≤ s}
abbrev OrdinaryJet (n q s : ℕ) := Fin q → JetIndex n s → ℝ
```

All coordinates are ordinary derivatives, including order zero. The polynomial realization uses coefficients divided by the product of component factorials. Polynomial arguments are local coordinates translated so the jet center is the origin.
