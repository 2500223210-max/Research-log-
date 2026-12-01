# Polynomial relation existence

Root-owned module: `GenericRigidity/Jets/PolynomialRelation.lean`.

Expected generic statement for finite types `ι` and `κ`:

```lean
theorem exists_polynomial_relation
    [Fintype ι] [Fintype κ] (f : ι → MvPolynomial κ ℝ)
    (h : Fintype.card κ < Fintype.card ι) :
    ∃ P : MvPolynomial ι ℝ, P ≠ 0 ∧ MvPolynomial.aeval f P = 0
```

The proof uses mathlib's algebraic-independence definition and the transcendence degree of a polynomial ring. This is an alternative proof of the elementary polynomial-dependence step in Section 1, not an assumption of it. To specialize to metric jets, the target must contain each symmetric coefficient once; ordered-pair duplication would introduce irrelevant symmetry relations. The nonzero highest-order derivative after least-order/least-degree selection remains a separate proof obligation.
