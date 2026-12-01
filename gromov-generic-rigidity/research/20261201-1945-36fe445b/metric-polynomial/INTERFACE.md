# Metric polynomial interface v1

Fixed input: paper blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, first section (ordinary jets, polynomial metric map) and global section (total derivatives).

This module uses the free ordinary coordinate algebra `MvPolynomial (Fin q × (Fin n →₀ ℕ)) ℝ`. Its variable `(a,alpha)` represents the **ordinary**, unnormalized partial derivative of component a with multi-index alpha. Individual polynomials have finite support. The use of all orders is an auxiliary coordinate ring, not a definition of the smooth mapping-space topology or of the final finite jet type.

Expected Lean declarations, in `GenericRigidity.Jets.MetricPolynomial`:

```lean
abbrev Coordinate (n q : ℕ) := Fin q × (Fin n →₀ ℕ)
abbrev Polynomial (n q : ℕ) := MvPolynomial (Coordinate n q) ℝ
noncomputable def totalDerivative (i : Fin n) :
  Derivation ℝ (Polynomial n q) (Polynomial n q)
@[simp] theorem totalDerivative_X (i : Fin n) (a : Fin q) (alpha : Fin n →₀ ℕ) :
  totalDerivative i (X (a,alpha)) = X (a, alpha + Finsupp.single i 1)
theorem totalDerivative_comm (i j : Fin n) (P : Polynomial n q) :
  totalDerivative i (totalDerivative j P) = totalDerivative j (totalDerivative i P)
noncomputable def metricCoefficient (i j : Fin n) : Polynomial n q
@[simp] theorem eval_metricCoefficient (J : Coordinate n q → ℝ) (i j : Fin n) :
  MvPolynomial.eval J (metricCoefficient i j) =
    ∑ a, J (a, Finsupp.single i 1) * J (a, Finsupp.single j 1)
```

Further intended proofs: symmetry, explicit first total derivative product rule, and finite-order support bounds. Analytic identification with repeated derivatives of an arbitrary smooth map remains a distinct bridge. No assertion of algebraic dependence/minimal-order relation before an actual proof.

Prerequisites: standard mathlib MvPolynomial derivations, Finsupp multiindices, finite sums, commutative ring laws. No pending shared manifold/topology definitions.
