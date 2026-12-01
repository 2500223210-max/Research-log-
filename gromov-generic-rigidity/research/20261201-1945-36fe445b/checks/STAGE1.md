# Stage 1 verification and integration request

The paper is fixed at 98f2a08cd9771f65dffec2af562e912dc3ec6385 / blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Main and coordination were fetched again before publication. Latest coordination a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497 was merged; coordinator-owned source is unmodified. The latest ownership and HANDOFF were reread. No new relevant dispute/revocation was found; the new fact-graph revocation log is absent and the legacy three bibliography-endpoint revocations remain unchanged.

## Machine checking

Pinned `lake build GenericRigidity GenericRigidity.Complementary` passed, 5894 jobs. It includes latest topology/pullback/statement/congruence foundations and all four new mathematical modules through the owned aggregate. `checks/stage1-build.log` is the raw output. `checks/AllAxioms.lean` tests 88 named declarations; raw output and the parsed standard-axiom allowlist summary are adjacent. All succeeded, with no dependency outside propext, Classical.choice, Quot.sound. The source hashes are frozen in stage1-checked.json. Completed source contains no sorry, admit or custom axiom.

The first aggregate audit harness copied unqualified names from an opened-namespace input without copying the open command; Lean correctly rejected those unresolved names. The harness was changed to fully qualified names and rerun successfully. This was not a proof failure. Direct git push failed because no local HTTPS username credential was available; publication uses the user's authorized GitHub connector instead. No force push is used.

## Mathematical correspondence

- Ordinary: exact finite derivative coordinates and dimension, factorial-normalized polynomial, genuine coordinate-line differentiation, arbitrary marked point and every order realizing a multi-index. Independent different-author review: dense-gluing/REVIEW_ORDINARY.md.
- ScalarModel: genuine pderiv formula, ordered/unordered-pair equivalence, multiaffine eigenvalue and all cases, repeated-diagonal derivatives equivalent to squarefree support, full polynomial system kernel and finite-dimensional solution space. Independent review: ordinary-jets/REVIEW_SCALAR.md. Exact N+1 count and finite-jet transfer are not yet proved.
- DenseGluing: continuous equality/closed-constraint propagation; C1 derivative extension; one global affine isometry conditional on smooth local frame fields identified with good local motions. Independent review: scalar-kernel/REVIEW_GLUING.md. Constructing these fields from derivatives is not yet proved.
- MetricPolynomial: ordinary formal total derivatives, metric polynomial expression and finite-order support. Independent review: dense-gluing/REVIEW_METRIC.md. No analytic jet-map or universal-relation theorem yet.

All reviews name the actual different author within this session. None is represented as an external referee or Danus service result. The main theorem remains unproved; the completed conditional and algebraic lemmas do not weaken its intended target or modify its topology.

## Coordinator action

This session owns `GenericRigidity.Complementary`, which publicly imports all four modules. Please add `public import GenericRigidity.Complementary` to the owned project entry, and extend the CI cache inputs with the imports used by these modules (especially MvPolynomial.PDeriv, RingTheory.MvPolynomial.Basic, Data.Sym.Card, LinearAlgebra.Dimension.Constructions, Analysis.Calculus.MeanValue, Geometry.Manifold.ContMDiff.NormedSpace). Root entry and CI ownership is retained by coordinator 20261201-1931-3f6a109a. Current CI, even if green, does not yet check the new modules via its default target. No blueprint green flags were changed by this session.

Stage 2 is proceeding in separately owned FiniteDeterminacy, ScalarDimension and FrameFields modules. Stage-1 source is frozen for review.

Final refresh before publication: main advanced to 1010705ba72f34279b16ed3fb4cb489eb26f80db, merging the identical a70eb47 code and the coordinator's final handoff. Read its SESSION, HANDOFF, plan and event diffs; no new relevant dispute or revocation. Stage 1 is merged with this main revision; the checked code remains unchanged. Source ownership is not transferred by the coordinator's stage completion.
