# Smooth residual interface, v1

Base commit e31ed878 (migrated stage 2), Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842, fixed paper commit 98f2a08cd9771f65dffec2af562e912dc3ec6385. Namespace GenericRigidity.Jets.Ordinary. Let E := Fin (k+2) → ℝ, V := GenericRigidity.Algebra.ScalarModel.Var k.

```lean
def smoothGraphL (k : ℕ) (u : E → ℝ) : E → ℝ
def smoothGraphResidual (k : ℕ) (c : E) (u : E → ℝ) :
    (V → GraphResidualList k) × GraphResidualList k
theorem smoothGraphResidual_congr (k : ℕ) (c : E) (u v : E → ℝ)
    (hu : ContDiff ℝ ∞ u) (hv : ContDiff ℝ ∞ v)
    (h : ∀ w : List (Fin (k+2)), w.length ≤ k+4 → partialWord w u c = partialWord w v c) :
    smoothGraphResidual k c u = smoothGraphResidual k c v
```
Smooth graph rows use actual coordinatePartial in absolute coordinate functions, indexing by graphCoordinates k. Final target uses the canonical scalar jet (fun _ α => partialWord (directions α) u c). Frozen signature:
```lean
theorem smoothGraphResidual_eq_finiteGraphResidual (k : ℕ) (c : E) (u : E → ℝ)
    (hu : ContDiff ℝ ∞ u) :
    smoothGraphResidual k c u = finiteGraphResidual k c (fun _ α => partialWord (directions α) u c)
```
Use the finite Taylor realization and the actual all-orders mixed-partial symmetry from SmoothCoordinates (in development), plus Leibniz on smooth factors. No assumption that residuals already agree.

## Incoming dependencies and geometric consequence
SmoothCoordinates supplies indexOfWord and partialWord_perm for genuinely smooth functions. The coordinator owns JetCongruence proving finite-order equality is preserved by smooth sums/products and derivatives; use its checked SameDerivatives API. Add the set equality relating the actual LinearMap.ker to the jets of genuine smooth functions whose *truncated* residuals vanish:
```lean
theorem smoothResidualJets_eq_ker (k : ℕ) (c : GraphDomain k) :
  {J | ∃ u : GraphDomain k → ℝ, ContDiff ℝ ∞ u ∧
    smoothGraphResidual k c u = 0 ∧ graphScalarJet (k+4) c u = J} =
  (LinearMap.ker (finiteGraphResidual k c) : Set (OrdinaryJet (k+2) 1 (k+4)))
```
Absolute position coordinates remain x, not x−c, in the operator.
