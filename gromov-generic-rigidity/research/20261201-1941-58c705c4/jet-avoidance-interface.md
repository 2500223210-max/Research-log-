# Actual jet critical-chain bridge — interface v1

Owner: root; module `GenericRigidity/Jets/PolynomialAvoidance.lean`. Inputs: this session's compiled PolynomialDescent, Truncation, SmoothJet and TotalDerivative APIs; the unchanged external `Exceptional/DenseNonvanishing.lean` at e643240e522e821929661ec245832ed259c046ac (implementation checkpoint 28b24da0c21cf549b73fc80a2096cf5b749af80d). The reused DenseNonvanishing and its DenseDerivative dependency were read fully and rebuilt with the pins, success 5093 jobs. Their source ownership is unchanged.

The closed critical set of polynomials P,Q on order-s ordinary jet coordinates is the closure, in the finite real coordinate space of order-(s+1) jets, of

```
{v | eval (v ∘ includeJetVariable ...) P = 0 ∧
     eval (v ∘ includeJetVariable ...) Q ≠ 0 ∧
     ∀ i, eval v (totalDerivative i P) = 0}
```

For a finite polynomial chain R with R0=P and terminal nonzero constant, prove that a smooth map whose actual order-(s+1) jet avoids these closed sets on an open U has P(jet f) nonzero on a dense subset of U. The total-derivative hypothesis of the external abstract theorem must be discharged by the actual SmoothJet and chain-rule results, not retained as an assumption.

Using PolynomialDescent, produce such a finite family of closed critical sets for every nonzero P. The theorem remains conditional on their avoidance. It does not assert their codimension, existence of avoiding maps, or open density in mapping space. Those are distinct missing mathematical steps.
