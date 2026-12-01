# Checked implementation checkpoint

Session 20261201-1946-e4cbbadd; branch lean-global-gluing-20261201-1946-e4cbbadd. Initial code base b52eb4c8b694dd35e5acd546be7b85e9e52b7b56. Current integration input a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497 was merged without edits to coordinator-owned files. Main observed 53084a5a35f6f381ce21b4fe450ac3a037f0521d. Paper commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, source blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 are unchanged.

## Concrete global motion theorem

`GenericRigidity.Gluing.exists_global_motion_of_dense_local_motion_in_smooth_atlas` proves the conditional gluing step in the paper's paragraph **Extending the motion**. On a preconnected boundaryless smooth real manifold M, let f,g be smooth maps into a finite-dimensional real normed space F. At every point assume that, in some compatible smooth chart containing it, the actual first and second directional derivatives of f span F. Assume a dense set s such that, at every x in s, g agrees in a neighborhood with Q f+b for one local linear isometric equivalence Q and translation b. The conclusion supplies one Q and one b valid for every x in M. For a Euclidean target Q is an orthogonal transformation. The C3 version `exists_global_motion_of_dense_local_motion_in_atlas` proves the same implication at finite regularity.

The theorem does not assume a global matrix field, a chosen global frame, overlap compatibility, constancy, immersion, compactness, connectedness of s, or genericity/closeness of g. It includes empty sources through PreconnectedSpace. It uses actual chart derivatives, with every inverse chart evaluated inside its open target. The sampled-column lemma gives a direct implication from a spanning finite list of partial derivatives to the all-directions formulation.

The proof chain is explicit: transport first and second derivatives through an affine germ; select a finite basis from spanning derivative columns at a point; keep that selection fixed on a neighborhood; use openness of invertibility and smooth inversion to reconstruct a C1 operator field; identify it with local Q wherever a motion germ exists; extend agreement on overlaps by density and continuity; glue the operator fields; prove their manifold derivatives vanish on the dense set; use C1 regularity to extend zero derivatives, and preconnectedness to obtain one constant operator. Apply the same argument to g−Qf. Norm preservation extends by continuity and finite dimensionality produces a linear isometric equivalence.

The displayed hypotheses are inputs to this gluing theorem. Deriving local motion from equality of pullback metrics, and proving generic full span/dense good points, remain upstream tasks. This code is not a proof of GenericMetricRigidity.

## Highest derivative coefficient block

`GenericRigidity.Exceptional.orderSymbolContraction_surjective` proves that a nonzero homogeneous polynomial A of degree t yields a surjective coefficient map on variations of exactly degree t+1:

    v ↦ (sum over beta of coeff(A,beta) * v(beta + e_i))_i.

`symbol_mul_linearForm_injective` proves the paper's polynomial cancellation argument directly. This is the rank-n block of the exceptional-jet calculation. It is not a semialgebraic codimension theorem. The extra independent dR_j direction, the identification with derivatives of ordinary jet polynomials, and dimension preservation under semialgebraic closure remain separate.

## Density of good points for a fixed map

The six theorems in Exceptional/DenseNonvanishing formalize the finite critical-zero chain argument. If the terminal member is nowhere zero and a zero value with zero actual manifold derivative forces the next member to vanish, the initial nonzero locus is dense. The fiber wrapper takes closure in the actual fiber J and requires explicit compatibility of total-derivative coordinates with mfderiv. Local versions assemble over arbitrary open covers, and continuity makes the union of local good loci open. No density of an avoiding family in a Whitney mapping space is inferred.

## Machine evidence and independent correspondence checks

- The initial 44-declaration stage passed a complete axiom audit; fixed hashes and output are preserved in checked-sources-stage1.json and axioms-stage1.log.
- The final audit covers 58 declarations and uses the pinned Lean/mathlib environment. Every audited declaration uses only propext, Classical.choice and Quot.sound. Actual commands, exit codes and source hashes are in checked-sources.json; outputs are in build-stage2.log, axioms-stage2.log and integrated-entry-stage2.log.
- The primary project and the GlobalGluing bundle are built together. A second isolated Lake project uses the coordinator's exact root entry with `public import GenericRigidity.GlobalGluing` appended and runs ordinary `lake build`. This tests real entry-point import integration while preserving the coordinator-owned file.
- independent-symbol-review.md checks the polynomial block and its ordinary-coordinate meaning. independent-gluing-review.md checks dense derivative continuation, frames and the abstract gluing construction. independent-global-motion-review.md checks the actual chart-derivative bridge and final arbitrary-atlas theorem. frame-author-integration-review.md independently checks root integration; its author correctly identifies their own frame code as a dependency, not independently authored work.
- These are actual within-session author-distinct reviews of specified modules. They are not fabricated Danus services or full-paper fact-graph admissions. No shared blueprint flags or facts were written.

## Failed attempts and resolved limitations

Direct shell `git push` had no HTTPS credential. The authorized GitHub connector is used for ordinary branch publication; no credential probing or force update is used. The environment was copied to an isolated pinned dependency tree; no lake update occurred.

The first subtraction proof used a ContMDiff.sub method absent from the imported API. Composing ordinary smooth subtraction with the pair of fields worked after choosing prodMk_space (the vector-space product model), rather than prodMk (the product manifold model). This changed no mathematical hypothesis. The C∞ notation required its standard ContDiff scope. An unused section hypothesis in the sampled-span lemma was removed rather than suppressing the linter.

Two independent reviewers caught that the first chart wrapper quantified only over preferred chartAt charts. The v2 interface accepts arbitrary OpenPartialHomeomorph charts in the maximal atlas. Earlier declaration types remain available as wrappers. The smooth theorem lowers atlas regularity without changing the chosen chart or columns. This integration limitation is resolved; general coordinate-invariance of the span has not been asserted or needed.

Other module-specific attempts and API fixes are recorded in their author reports. The exact versioned scope of every statement is retained rather than promoting a plan or name to a proof.

## Integration and remaining work

The shared GenericRigidity.lean, CI and blueprint are coordinator-owned. This branch delivers GenericRigidity/GlobalGluing.lean; the coordinator should add its public import. The isolated entry import has been tested, but the shared entry modification is still an integration action. CI on an inherited root that does not import the bundle cannot by itself establish these new modules were checked.

Suggested blueprint link for the completed conditional gluing step: `lem:glue` to `GenericRigidity.Gluing.exists_global_motion_of_dense_local_motion_in_smooth_atlas`. The exceptional-symbol and fixed-map density declarations support only parts of `lem:bad`; do not mark that entire node complete. The full main theorem remains open in Lean.

Next mathematical obligations: ordinary jets and total-derivative evaluation must be connected to the exceptional-symbol and critical-chain interfaces; the polynomial descent chain must be built; the closed exceptional sets need genuine dimension bounds/stratification; generic avoidance in the required strong Whitney topology remains unproved. The manuscript's local symbolic/scalar argument must supply the dense local-motion germs. This checkpoint does not assume the candidate finite-parameter replacement for transversality succeeds.

## Published checkpoint

Code commit: `28b24da0c21cf549b73fc80a2096cf5b749af80d`; tree `fed309665eae07b8e7770d7a73a3be3a0463702f`; [draft PR #3](https://github.com/2500223210-max/Research-log-/pull/3). Publication parent `1010705ba72f34279b16ed3fb4cb489eb26f80db` adds only coordinator documentation to the tested foundation source, and was merged before publication. Source blobs on GitHub match the 58-declaration manifest exactly. The branch workflow run 46643170787 succeeded; its inherited entry still does not import the new bundle, so the local isolated entry build is the validation of the integration proposal. See ci-evidence.json and the final HANDOFF for exact boundaries.
