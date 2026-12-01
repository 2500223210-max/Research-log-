# Order-zero metric relation interface

New owned module `GenericRigidity.Jets.MetricZeroOrder`. Prove
```lean
theorem no_metricRelation_zero {n q : ℕ} (hq : n ≤ q) : ¬ HasMetricRelation n q 0
```
by evaluating order-zero metric coordinates on arbitrary rectangular Gram matrices, using a polynomial identity in diagonal eigenvalue parameters and the real spectral theorem. Combine with the least-order top-partial theorem to give K≥1 at q=n(n+1)/2−1 for n≥2. Dependencies: TopOrderRelation, Mathlib.Analysis.Matrix.Spectrum, Mathlib.Algebra.MvPolynomial.Funext.
