# Variable row multipliers and finite-order residuals

Manuscript comparison: fixed English source 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Section 2 “How many derivatives suffice,” where multiplication by the smooth row change and its inverse preserves the prolonged zero equations through D−2. The domain here is an open patch in a real n-dimensional coordinate space and s is arbitrary; for the graph choose n=k+2, s=D−2=k+2. There is no compactness or connectedness hypothesis. No mapping space topology or genericity conclusion enters this local calculus implication.

The residual and multiplier are genuine point-dependent smooth functions on an open neighborhood of the marked point c. VanishesThrough observes reals by bounded linear forms and tests each word of coordinate derivatives of length ≤s, including the value. For a finite basis, testing the coordinate functionals suffices. In a finite product row space the same test is computed by the canonical multi-index derivative of each component. The Fin-indexed corollary returns equality of the canonical scalar-array jet to zero. Only equality of the zero tests is asserted; actual transformed jets may contain derivatives of the row multiplier.

For the forward implication each scalar observation of A(x)θ(x) is a finite sum of smooth variable coefficients times input coordinate functions, so the ordinary product rule applies. LocalGerms supplies globally smooth representatives of the scalar germs when using the pinned global SameDerivatives.sum and .mul_left rules; the jets of the original functions agree by germ locality. For the reverse implication invertibility of A(c) gives an open subneighborhood on which A(x) is invertible. Operator inversion is smooth there, and the inverse-composed residual equals the original as a germ. This avoids an assumption that A must be invertible or its totalized inverse smooth outside the patch. Arbitrary finite-dimensional real normed spaces V and W are allowed, so the graph output can be encoded by a chosen basis or a family on Var k ⊕ Unit. For the forward direction W need not be finite-dimensional.

To apply this after Algebra.RowElimination, identify the residual ψ as a germ of Aθ, prove smoothness on the chosen open frame patch, and establish the equivalent row operator at c. The abstract row-elimination result determines A as C restricted to the remaining columns; it does not by itself supply all of those differential/geometric inputs. The theorem does not choose a block row selector, prove the existence of a good-jet rank minor or prove global rigidity. On the preferred 58c primary Finsupp encoding, a later adapter identifies the relevant jet zero test with ours. The core matrix theorem on scalar observations is independent of how the finite input jet is represented.

## Frozen source and verification

Source SHA256 ae3668f5b1b5072c58e015c4b84780f48146bcc3cd725f4294e4a4e2cd4543d4. Pinned dependencies include JetCongruence SHA256 409786b0770e0daf20f65e5b7ab6821095f2f64f24ac8479c0b7e4279e4b620d and LocalGerms SHA256 da8957dad656a7a93737e42347df1a0f51c46ed82d4ed7c0c7622af12f9f24cf. Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

From gromov-generic-rigidity/lean:

```sh
lake build GenericRigidity.Jets.MatrixVanishing
lake env lean ../research/20261201-1945-36fe445b/matrix-vanishing/Audit.lean
lake env lean ../research/20261201-1945-36fe445b/matrix-vanishing/LocalTest.lean
sha256sum GenericRigidity/Jets/MatrixVanishing.lean
```

Pinned build succeeded (5905 jobs). Audit.txt records the actual audits of all 11 public declarations; only the standard allowed axioms occur. LocalTest.lean independently instantiates the statement at c=1 for multiplication by x₀, which is singular at zero, and an arbitrary scalar residual assumed smooth only on the positive half-space. The finite-jet zero predicates agree at c through every finite order. The proof uses pointwise invertibility at c exactly as asserted. The root aggregate build, coordinator integration, cross-author statement review and the separate primary jet encoding adapter have their own ownership.
