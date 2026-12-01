# Genuine smooth graph residuals

Namespace GenericRigidity.Jets.Ordinary. Input publication e31ed878fe9fcc406a344d02ff1ff1c6155f3de1. Lean 4.36.0/mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Fixed English proof at 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, especially the scalar equations and “How many derivatives suffice”.

## Scope and proof structure

For k≥0 and n=k+2, the domain is ℝⁿ in standard coordinates, the scalar equation is that of the explicit graph in target dimension N=n(n+1)/2−1, and D=k+4=n+2. The smooth map here is a single real-valued coordinate function u defined on all of ℝⁿ. The comparison takes every mixed coordinate derivative through order n of each diagonal residual and of L. The coefficients of L are the absolute coordinates at the variable point, including the factors in x_i x_j, A x_i and AB. The Taylor displacement x−c occurs only in evaluating the jet representative.

- graphPartial_eval follows the graphCoordinates renaming through pderiv and identifies the result with an actual univariate coordinate derivative. smoothGraphL_eval commutes the complete genuine operator with polynomial evaluation. The unordered-pair identity uses symmetry of the second derivative of a smooth function.
- The arbitrary-word Taylor identity at any c follows from translating the evaluation of the unique representative back to the origin and recovering the factorial-normalized ordinary coordinates. For arbitrary smooth u, equality of derivative counts gives a permutation of words; smooth mixed-partial symmetry gives equality for each ordering.
- The fixed coefficient multipliers are smooth; Leibniz in JetCongruence transfers equality of derivatives through order D for u and v to equality through order n of the mixed graph terms. Finite sums and differences preserve that agreement. In particular the residuals agree with those of the jet representative.
- The set of jets of smooth u with vanishing prolonged residual at c is characterized by the standard kernel of the established finiteGraphResidual linear map. Conversely every kernel jet has even a polynomial representative satisfying the graph equations on all of ℝⁿ. With the preceding finrank_finiteGraphKernel, the real dimension is N+1, including k=0. No generic rank or full rigidity claim follows.
- A local open-domain chart or germ, the variable invertible row change to the eliminated E_F system, and rational rank transfer for generic jets remain separate. This file uses global smoothness of u; extending germ-level results would require a local congruence or a smooth extension near c. No smooth extension theorem is presumed.

## Validation record

Frozen source SHA256 66911560a2eb3d413b88bc341d40deff142856c9426e411683207c19dc6e9b66. Frozen prerequisite hashes: SmoothCoordinates 6289cab6c98828e96f10d5ce58b4d84cd229663a1c286ac676c33066b29e622f, JetCongruence 409786b0770e0daf20f65e5b7ab6821095f2f64f24ac8479c0b7e4279e4b620d. The new code reuses the coordinator's finite smooth sum/product congruence lemmas. The full pinned build completed warning-free (4583 jobs), and the axiom replay exited 0 on all 25 public declarations. Each reports only the permitted standard axioms or subsets. No sorry/admit/custom axiom. Replay also elaborated the k=0 special case and the all-ones marked point for arbitrary k. This is a checked author checkpoint, pending external statement review.

From the lean directory:
```sh
export PATH=/workspace/scratch/671119e70aa9/lean-4.36.0-linux/bin:$PATH
lake build GenericRigidity.Algebra.SmoothResidual
lake env lean ../research/20261201-1945-36fe445b/smooth-residual/Audit.lean
```
See axioms.txt. The initial first-order partial-reindexing and centered representative identities passed intermediate direct Lean checks. A later SmoothCoordinates-only probe was interrupted during dependency rebuild at coordinator request. The final complete build and replay above supersede that attempt.
