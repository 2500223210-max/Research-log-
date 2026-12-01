# Actual affine basis of the eliminated model kernel

Owned lean/GenericRigidity/Algebra/ModelKernelSpan.lean SHA256 3f92d9247bcfa1645c748e4a09feb8543407e5a20afe7b11e18520a6aaf19e16. Frozen endpoint Algebra/ModelElimination.lean c17b5892b5bc8ea49eccb8efd6322d3c09ecda0aa42a6105caf5cd7f2517eaca; frozen geometry Algebra/GraphGeometry.lean 30182bc7e834834a0a03599a46f997e1da087c731b8b45e7ba8726d7c9824015. Fixed paper commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, text blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, scalar equations and “How many derivatives suffice.” Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842, session 20261201-1945-36fe445b.

For the explicit graph F, n=k+2, D=n+2 and N=n(n+1)/2−1, affineGraphJet is the family of the actual order-D derivative jets at ones of the functions 1, F¹,…,Fᴺ. Its Option index distinguishes the constant from the actual graph component. It uses the existing graphScalarJet of graphEval; these are derivative jets in the absolute graph coordinates with ordinary factorial normalization only in the inverse Taylor representative. There is no replacement of actual components by generators with assumed cardinality.

affineGraphPolynomial_mem checks the component solutions using graphPolynomial_solves and differentiates the constant. The degree bound of all such polynomials implies representative_affineGraphJet: the Taylor representative of each generator recovers that exact graph polynomial. Consequently the jets lie in the eliminated kernel.

affineGraphJets_linearIndependent applies the linear representative map to any zero linear combination of these jets. Applying linear evaluations of first and second derivatives at ones eliminates the constant and yields a zero combination of the actual graph derivative columns. Their independence forces every component coefficient to vanish; evaluation of the original polynomial identity then forces the constant coefficient to vanish. finrank_span_eq_card gives dimension N+1 for their span; the previous exact eliminated-kernel dimension upgrades inclusion to eliminatedJetKernel_eq_span. At k=0 the graph has the two horizontal coordinates A,B, no vertical coordinates, and the actual basis consists of 1,A,B. The audit checks cardinality three, independence, and span equality in this case.

exists_affineGraphJet_of_vanishes_on applies that equality to any scalar real function u smooth on any open neighborhood of ones whose genuine eliminated residual vanishes there at the marked point through order D−2. The conclusion gives a constant b and component coefficients a with jᴰu=b jᴰ1+∑aᵢjᴰFⁱ at ones. These coefficients are unique by the proved linear independence. The theorem concerns agreement at a fixed finite jet, not equality of arbitrary smooth functions on an open set or across different centers. No generic rank transfer, global smooth mapping topology, or result about arbitrary graph jets is asserted. The primary jet adapter is maintained separately.

## Replay

From the lean directory with the pinned toolchain bin first on PATH:
```sh
lake build GenericRigidity.Algebra.ModelKernelSpan
lake env lean ../research/20261201-1945-36fe445b/model-kernel-span/Audit.lean
```
Targeted build completed (5913 jobs) with no new warnings. All eight public declarations audited successfully with only standard propext, Classical.choice, Quot.sound or subsets. Direct k=0 examples compiled. See axioms.txt. No sorry/admit/custom axiom. The initial simplifier normalized the derivative readout to derivativeColumn before detecting the constant's zero derivative; the final proof explicitly computes derivativeColumn of the constant. No frozen module was edited and no aggregate build was run.
