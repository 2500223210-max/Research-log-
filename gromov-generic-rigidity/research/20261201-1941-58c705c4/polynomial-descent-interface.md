# Finite polynomial derivative descent — interface v1

Input: the fixed paper, Section 4, “Making the good points dense”, and the compiled `Jets/RelationDerivative.lean` at code commit 051c0bf39cb3e888c8a4df2e1ee64739193cf2dc. Source ownership: root, `GenericRigidity/Jets/PolynomialDescent.lean`. No dependency on another session's unmerged exceptional-set module.

For any variable type `ι`, real polynomial `P : MvPolynomial ι ℝ`, and assigned order `level : ι → ℕ`, prove:

```lean
theorem exists_maximal_pderiv
    (level : ι → ℕ) (P : MvPolynomial ι ℝ)
    (hP : P ≠ C (P.coeff 0)) :
    ∃ i, pderiv i P ≠ 0 ∧
      ∀ j, pderiv j P ≠ 0 → level j ≤ level i

theorem exists_polynomial_descent
    (level : ι → ℕ) (P : MvPolynomial ι ℝ) (hP : P ≠ 0) :
    ∃ (m : ℕ) (R : ℕ → MvPolynomial ι ℝ) (c : ℝ),
      m ≤ P.totalDegree ∧ R 0 = P ∧ c ≠ 0 ∧ R m = C c ∧
      ∀ j < m, ∃ i,
        R (j + 1) = pderiv i (R j) ∧ pderiv i (R j) ≠ 0 ∧
        ∀ k, pderiv k (R j) ≠ 0 → level k ≤ level i
```

The choice is maximal among all variables of the polynomial, which in particular is maximal among those belonging to the chosen component. This is a permissible specialization of the paper's choice. The polynomial has only finitely many variables even if the ambient variable type is infinite. The terminal constant is nonzero, and no relation or avoidance hypothesis is assumed. The degree bound supplies a finite chain suitable for the independently owned critical-zero argument.

The geometric total derivative compatibility, codimension of the closed exceptional sets, and generic avoidance are separate obligations. This module does not prove them. Its output is a real derivative chain, not an assumption that such a chain exists.
