# Finite ordinary metric coordinate interface v1

Fixed inputs: stage-1 published a14665f9279663657b4a04e735eb835655d1db75, especially Ordinary.lean and MetricPolynomial.lean at the hashes in checks/stage1-checked.json. Root owns the new Jets/MetricJet.lean module; no stage-1 source will change.

In namespace GenericRigidity.Jets:

```lean
noncomputable def boundedCoordinateEquiv (n q s : ℕ) :
  MetricPolynomial.coordinatesThrough (n := n) (q := q) s ≃ (Fin q × MultiIndex n s)
theorem card_boundedCoordinates (n q s : ℕ) :
  Fintype.card (MetricPolynomial.coordinatesThrough (n := n) (q := q) s) =
    q * (n+s).choose n
theorem length_directions (alpha : MultiIndex n s) :
  (directions alpha).length = ∑ i, alpha.val i
noncomputable def metricJetPolynomial (alpha : MultiIndex n s) (i j : Fin n) :
  MvPolynomial (Fin q × MultiIndex n (s+1)) ℝ
noncomputable def formalMetricJet (J : OrdinaryJet n q (s+1)) :
  Fin n → Fin n → MultiIndex n s → ℝ
```

Use exact supported-subalgebra equivalence and renaming, not an opaque existence choice. Prove symmetry, and compare evaluation with the all-order formal metric expression on arbitrary coordinate assignments agreeing with the finite jet. This is a finite polynomial formula for the **formal** ordinary metric jet; it is not yet an analytic identification with f*delta for arbitrary smooth f. Prove the finite source dimension through the established OrdinaryJet coordinate array, while not asserting finite-dimensionality of the whole polynomial ring.
