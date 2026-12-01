# Exact count and dimension, stage 2

Lean module: GenericRigidity/Algebra/ScalarDimension.lean; SHA256 aae91997b4d4ea0b2db7e7256fff4b80af85863326d161607a136390acde0888. Dependency GenericRigidity/Algebra/ScalarModel.lean remained at 57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5. Session 20261201-1945-36fe445b; paper commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Toolchain Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

For all k≥0, the existing graphExponents are in bijection with the horizontal index subsets in the following seven families. This is an internal computational encoding of the already proved graph differential-equation kernel. The map constructs the actual exponent Finsupp with horizontal exponents the membership indicators and the two vertical exponents fixed. Injectivity extracts the triple (a,b,d) to identify the tag and reads individual horizontal exponents to recover the subset. Surjectivity takes all indices with m(x_i)=1; squarefreeness gives every coordinate back, and graphIndex gives one of the seven tags.

| monomial | (a,b,d) | count |
| --- | --- | --- |
| 1 | (0,0,0) | 1 |
| B | (0,1,0) | 1 |
| x_i | (0,0,1) | k |
| Bx_i | (0,1,1) | k |
| A | (1,0,0) | 1 |
| Ax_ix_j, i<j | (1,0,2) | choose(k,2) |
| ABx_i | (1,1,1) | k |

card_graphExponents gives 3+3k+choose(k,2). finrank_solutionSpace applies mathlib's actual monomial basis of restrictSupport to this count. finrank_solutionSpace_eq_target_succ gives (k+2)(k+3)/2=N+1 for the graph target N=n(n+1)/2−1, n=k+2. In particular the scalar polynomial kernel of the full graph equations in ScalarModel now has the exact manuscript dimension. No generic smooth map, proximity, domain topology, or global connectedness assumptions enter this algebraic computation.

## Checks

From the project lean directory:
```sh
export PATH=/workspace/scratch/671119e70aa9/lean-4.36.0-linux/bin:$PATH
lake build GenericRigidity.Algebra.ScalarDimension
lake env lean ../research/20261201-1945-36fe445b/scalar-dimension/Audit.lean
```
Both exit 0. Build completed warning-free (3289 jobs). The three public theorems depend only on propext, Classical.choice and Quot.sound. The audit also compiles direct instantiations k=0,1,2, with dimensions 3,6,10. The owned source has no sorry/admit/custom axiom. No independent statement review is claimed.

## Proof engineering and mathematical boundaries

Dependent sigma pairs obstructed raw `decide` on exponent bounds when a subset witness remained in the goal. The final source decides the two universally bounded projections of the closed Fin 7 signature table and transfers those bounds to the chosen tag. The dimension proof uses Pascal's recurrence, then choose_two_right; it avoids division/subtraction mistakes at k=0.

The finite D-jet transfer remains separate: bounded-degree jet injectivity at the all-ones point, total-degree control under double pderiv, and degree ≤n of a squarefree polynomial yield the graph's polynomial kernel at truncation D=n+2. The smooth invertible row equivalence with the E_F system and rank-minor persistence on a generic jet chart remain further steps. The dimension of the polynomial kernel alone proves none of those transfer statements.
