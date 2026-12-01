# Explicit graph polynomial system, compiler-checked checkpoint

Owned module: lean/GenericRigidity/Algebra/ScalarModel.lean.
SHA256: 57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5.
Session 20261201-1945-36fe445b; pinned article commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, scalar equations through the multiaffine classification. Pinned code base b52eb4c8b694dd35e5acd546be7b85e9e52b7b56 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842, Lean 4.36.0. No independent mathematical review is claimed.

Scope: k = n-2 is an arbitrary natural, including 0. This result concerns a real polynomial algebra on n = k+2 chart coordinates (x_i,A,B) of the explicit graph for q=N=n(n+1)/2-1. It imposes no proximity or immersion assumptions on a polynomial. It concerns neither the global mapping-space topology nor a varying comparison map or coordinate reparametrization.

## Checked results
- L uses genuine formal pderiv with coordinate multipliers. L_eq_unordered verifies the article's 2 times i<j formula, including its signs and the AB term. Mixed differentiation commutes.
- coeff_mixed identifies every coefficient of a coordinate-weighted mixed derivative, via the product rule and X_mul_pderiv_monomial. coeff_L and L_monomial establish eigenvalue d(d-1)-ad+ab for squarefree exponents. The ordered horizontal pair sum is d(d-1).
- weight_eq_zero_iff and kernel_iff classify squarefree support. For a=0 the allowed horizontal degrees are 0,1 and b is arbitrary; for a=1,b=0 they are 0,2; for a=b=1 only 1 occurs. These give 1,B,x_i,Bx_i; A,Ax_ix_j (distinct i,j); and ABx_i. For k=0 only 1,A,B occur.
- diagonal_iff shows annihilation by all repeated partial derivatives is equivalent to squarefree support, including the converse. graph_system_iff combines it with L. mem_solutionSpace and solutionSpace_eq_span characterize the full polynomial kernel as the real span of exactly the monic monomials indexed by those exponent patterns. finiteGraphExponents and finiteSolutionSpace establish finite dimension; the latter reuses mathlib's basisRestrictSupport.
- The original interface is preserved. The extra public declarations have their types in the module; additive interface stages are recorded in INTERFACE.md.

## Replay
From gromov-generic-rigidity/lean:
```sh
export PATH=/workspace/scratch/671119e70aa9/lean-4.36.0-linux/bin:$PATH
lake build GenericRigidity.Algebra.ScalarModel
lake env lean ../research/20261201-1945-36fe445b/scalar-kernel/Audit.lean
```
First command completed warning-free (3155 jobs); second exited 0, with 26 audited public declarations. Full output in axioms.txt. Only propext, Classical.choice, Quot.sound or subsets occur. No sorry/admit/custom axiom.

## Boundaries and failure paths
The graph operator was not replaced by a diagonal definition. Initial direct simplification over erase re-expanded the sum into all pairs and its diagonal; the working proof first factors coefficients, then rewrites the horizontal sum at the outer level. To transfer the result to the article's finite jets one must still turn pointwise vanishing of Taylor coefficients through D-2 into the polynomial identities, bound total degree, equate the graph PDE with the eliminated system via a smooth invertible matrix, and prove rank persistence on a generic jet chart. The exact cardinal identity for dim=N+1 is not formalized here. No conclusions about smooth functions on a box, arbitrary target dimensions, or generic global rigidity follow solely from this module.
