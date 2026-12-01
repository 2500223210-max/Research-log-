# Metric jet dimension comparison

Root-owned module: `GenericRigidity/Jets/Dimension.lean`.
Input interface: ordinary jet dimension formula from `Jets/Basic.lean`, fixed on this branch.

Expected statements, for all natural numbers `n N j`:

```lean
theorem metric_dimension_gap_iff (n N j : ℕ) :
  N * (n + j + 1).choose n < (N + 1) * (n + j).choose n ↔ n * N < j + 1

theorem metric_dimension_gap (n N : ℕ) :
  N * (n + n * N + 1).choose n < (N + 1) * (n + n * N).choose n
```

The second theorem chooses the explicit order `j = n*N`. It verifies the exact numerical threshold in Section 1 of the fixed manuscript, without claiming the algebraic-dependence or least-order relation argument complete. Once Basic is built, a finrank corollary compares the actual ordinary-jet spaces with `N` source and `N+1` symmetric metric components.
