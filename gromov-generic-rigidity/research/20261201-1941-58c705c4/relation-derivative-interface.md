# Relation derivative interface

New module `GenericRigidity.Jets.RelationDerivative` in namespace `GenericRigidity.Jets`, depending on the frozen `GenericRigidity.Jets.PolynomialRelation` and `Mathlib.Algebra.MvPolynomial.PDeriv`. The phase-one metric module is unchanged. Planned theorem:

```lean
theorem exists_relation_pderiv_ne_zero {ι κ : Type} (f : ι → MvPolynomial κ ℝ)
    (h : ∃ P : MvPolynomial ι ℝ, P ≠ 0 ∧ aeval f P = 0) :
    ∃ (P : MvPolynomial ι ℝ) (i : ι),
      P ≠ 0 ∧ aeval f P = 0 ∧ aeval f (pderiv i P) ≠ 0
```

Minimize total degree in all variables. Characteristic zero prevents positive integer factors from annihilating a nonzero coefficient. No assumption of finite index types is needed. The selected variable has unspecified jet order; this is not the highest-order symbol assertion.
