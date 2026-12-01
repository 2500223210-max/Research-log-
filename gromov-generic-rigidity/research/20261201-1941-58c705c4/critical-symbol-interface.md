# Highest-order critical symbol — interface v1

Owner: root. New module Jets/CriticalSymbol.lean, separate from the frozen stage-3 sources. Inputs: ordinary coordinates from Truncation, actual polynomial total derivatives from TotalDerivative, and unchanged Exceptional/PolynomialSymbol at external code 28b24da0c21cf549b73fc80a2096cf5b749af80d, incorporated at e643240e522e821929661ec245832ed259c046ac.

For a polynomial P in the order-s map jet, lower coordinates u, and target component a, define its top-order symbol by the homogeneous polynomial

```
Σ (α : JetIndex n s), monomial α.val
  (if order α.val = s then eval u (pderiv (a, α) P) else 0).
```

Prove its stated coefficients and homogeneity. A nonzero chosen top-order coefficient makes this polynomial nonzero. The external polynomial-symbol theorem then gives surjectivity on the exact order-(s+1) coordinate block. The intended final bridge identifies this contraction with the change of the actual totalDerivative polynomials under variations of only that fresh block of component a, keeping every lower coordinate fixed.

Also prove naturality of total derivatives under increasing the finite jet order. This permits a polynomial with actual order t below its ambient truncation to be handled without inventing independent nonsymmetric derivatives. Codimension and semialgebraic closure-dimension claims remain separate.

## Interface correction v2

The fixed external symbolContraction body is opaque in Lean4.36 modules and has no public computation theorem. Its surjectivity theorem is valid but cannot identify the imported expression with our explicit coordinate sum. We preserve the external source and prove a local concrete criticalSymbolPairing computation lemma and surjectivity, following and crediting its dual-polynomial proof. Downstream fresh-coordinate formulas use this exposed local pairing. No result assumes an unproved equality to the opaque definition; both express the same mathematical sum, but their formal equality is not claimed. Initial attempts to unfold the external definition failed at elaboration and were not counted as proofs.
