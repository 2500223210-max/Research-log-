# Actual closed critical jet dimension — proposed interface v1

Root owns `Exceptional/ClosedCriticalDimension.lean`, checked absent from every
currently fetched remote. Fixed inputs are the stage4 actual total derivatives,
prolonged full-rank theorem and raw critical fiber, together with the pending
`FiniteMinorCover` and `JetEliminationChart` implementation interfaces.

For `R : MvPolynomial (Fin q × JetIndex n s) ℝ`, `a : Fin q`, and
`α : JetIndex n s`, with every occurring variable of component a having order
at most α's order, prove

```
dimH (criticalBadFiber R (pderiv (a, α) R)) ≤
  (q * (n + (s + 1)).choose n - (n + 1) : ℕ)
```

The critical fiber is the already defined ordinary closure of the actual raw
jet locus. The proof must construct a finite cover of that raw locus by charts
with one simple algebraic scalar and rationally eliminated high coordinates;
it may not assume the closure preserves dimension. Index all label-respecting
coordinate equivalences by a finite, possibly empty type. The coordinate
extension theorem produces such a label at every actual raw point from a
selected nonsingular high minor. Thus the empty locus and the exact dimension
subtraction are handled by the same finite-cover statement, without an extra
nonemptiness or ambient-dimension hypothesis.

The stage4 closed-chart criterion is an independently proved input. This new
concrete critical-fiber statement is **not yet proved** in the stage4 manifest.
