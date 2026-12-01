# Finite graph-jet kernel and exact dimension

Owned code: lean/GenericRigidity/Algebra/FiniteJetKernel.lean, SHA256 13d3ad8b51f1dd463061e7b846e862c7bde45f4b803016ec6a91f4f5231dc0fc.
Inputs: Jets/FiniteDeterminacy.lean SHA256 96c876f6dfaf5536dba3f46594166f8d1e5a5f709b205eec16c29d266fffd3e8 and Algebra/ScalarDimension.lean SHA256 aae91997b4d4ea0b2db7e7256fff4b80af85863326d161607a136390acde0888. Session 20261201-1945-36fe445b, pinned article 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. The scope is the local coordinate calculation on the explicit polynomial graph for k=n−2≥0, target N=n(n+1)/2−1, D=n+2; there is no moving-source, genericity, or comparison-map quantifier in this algebraic assertion.

## Result

The input is an ordinary scalar D-jet at a chosen c in ℝⁿ. Its unique Taylor representative U is translated into the original coordinates, then variables are renamed to the graph indexing. All those steps are linear; graphJetRepresentative_apply asserts definitional equality to the existing bounded-degree jet equivalence's value. finiteGraphResidual forms a pair of blocks of actual ordinary derivatives through n=D−2: one block for each repeated partial of U and the last for L U. The explicit evaluation identity finiteGraphResidual_apply describes every coordinate using partialWord and chart evaluation. The kernel is mathlib's LinearMap.ker of that linear map, independently of the previously identified polynomial solutions.

finite_graph_jet_iff supplies the kernel membership criterion. On the polynomial side every solution has squarefree support, hence degree ≤n≤D and a well-defined inverse jet under graphJetEquiv. finiteGraphKernelEquiv restricts representation to a **linear equivalence** between the actual finite residual kernel and solutionSpace. finrank_finiteGraphKernel applies its finrank equality to give n(n+1)/2=N+1 at every marked point c. The manuscript uses the special point c=ones and a surrounding chart where the geometric scalar constraints are equivalent to the displayed graph differential equations. The finite algebraic result at arbitrary c does not assert this geometric equivalence there.

## Reproduction

From gromov-generic-rigidity/lean using Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842:
```sh
export PATH=/workspace/scratch/671119e70aa9/lean-4.36.0-linux/bin:$PATH
lake build GenericRigidity.Algebra.FiniteJetKernel
lake env lean ../research/20261201-1945-36fe445b/finite-jet-kernel/Audit.lean
```
Build passed warning-free (4473 jobs). Axiom replay passed for all 17 public declarations, using at most propext, Classical.choice and Quot.sound; see axioms.txt. The replay additionally checks dim=3 and dim=6 at the all-ones point for k=0 and k=1. No sorry/admit/custom axiom is present. This is an author checkpoint, pending separate statement review.

## Implementation and boundaries

A direct recursive composition of pderiv as a linear map and aeval computes genuine ordinary partial words by the coordinatePartial_eval theorem. This bypasses any need to assert unrestricted linearity of differentiating arbitrary functions where a derivative could be undefined. Lean's exposed public definitions need accessible helpers; the earlier private helper attempt was corrected by exporting the linear maps and checking every associated public declaration. The inverse uses graphJetEquiv on the degree-bounded representative directly, so another bounded-degree submodule type or independently constructed jet inverse was unnecessary.

No theorem in this module asserts that for every smooth representative with jet J the prolonged residual of that representative agrees with the tested residual of the Taylor representative. Such invariance uses a jet-level variable-coefficient Leibniz calculation including multiplication by graph coordinates and shifting the point, through D−2. This is separate from exactness on ordinary jets equipped with their unique Taylor representatives, which is proved. The smooth row-system equivalence at the graph, the linear elimination of E_f(u), rational dependence on jᴰf and generic rank-minor persistence remain unproved here. Neither original global rigidity nor the general finite scalar kernel follows solely from this file.
