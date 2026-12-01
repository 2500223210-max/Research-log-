# Scalar dimension interface v1
Before coding, fix the following types in GenericRigidity.ScalarModel, importing the fixed ScalarModel.lean (SHA256 57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5). k = n-2 ranges over all naturals.
```lean
theorem card_graphExponents (k : ℕ) :
    Nat.card (graphExponents (k := k)) = 3 + 3*k + k.choose 2
theorem finrank_solutionSpace (k : ℕ) :
    Module.finrank ℝ (solutionSpace k) = 3 + 3*k + k.choose 2
theorem finrank_solutionSpace_eq_target_succ (k : ℕ) :
    Module.finrank ℝ (solutionSpace k) = (k+2)*(k+3)/2
```
Use coordinate 0/1 indicators and classify the existing support predicate without changing it, with types for subsets of fixed cardinality; use the existing basis of restrictSupport. Numerical formula includes k=0 and k=1 by construction.
