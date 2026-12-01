# Handoff — checked jet, algebra and motion bridges

Session 20261201-1946-1b6d799e. Worker branch `lean-jet-bridges-20261201-1946-1b6d799e`. Coordinator session 20261201-1931-3f6a109a.

- Implementation commit `bab8edf480a9b6d63337bd2b1eeff009d3eab960`. Validation commit `b2d8f72fa4969dd8af21984c82b605708c89bb38`.
- Integrated foundation `1010705ba72f34279b16ed3fb4cb489eb26f80db`, observed on both main and lean-formalization-20261201.
- Paper commit `98f2a08cd9771f65dffec2af562e912dc3ec6385`, TeX blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`.
- Lean `4.36.0`, mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. No Lake dependency update.
- Pinned verification: https://github.com/2500223210-max/Research-log-/actions/runs/46644334390 passed `lake build` through the ordinary project entry and the 40-theorem transitive axiom audit. SOURCE_EVIDENCE.json records the checked declarations and the eight exact Git blobs shared by the implementation branch and validation commit.

## What each module proves

| Module | Checked mathematical scope | Remaining connection |
| --- | --- | --- |
| `Jets.Coordinates` | Bounded ordinary multi-index arrays, surjective truncation, factorial normalization, an equivalence with centered component polynomials of bounded total degree, and dimension \(q\binom{n+s}{s}\). | Differentiate the polynomial to identify the array with actual ordinary partial derivatives. Add change of center and chart/germ compatibility. |
| `Jets.MetricLeibniz` | Finite multi-index Leibniz formula for iterates of algebra derivations, and polynomial evaluation for the metric formula. | Construct the smooth coordinate derivations and identify the shifted derivative values. Reindex to finite ordinary jet arrays and the symmetric metric coordinates. |
| `Jets.RelationDimension` | Strict input/output dimension inequality for \(K+1>nN\), a nonzero polynomial relation via transcendence degree, and least-order selection for a family of polynomial maps. | Instantiate the finite metric map above. Show positive least order and nonzero pullback of a highest-order partial. The common metric symbol and Hessian span still require proofs. |
| `ScalarKernel` | For squarefree monomials, determines the zero set of \(d(d-1)-ad+ab\) and the coefficient kernel of the resulting diagonal operator. Includes empty horizontal index set. | Derive the actual mixed differential operator on polynomial coefficients, pass from finite Taylor equations to the coefficient kernel, and prove the generic prolonged rank minor. |
| `Exceptional.Rank` | Closedness of real rank deficiency and the exact failure-to-span row locus, including for continuous matrix fields. | Prove the rank-locus codimension and the semialgebraic closure dimensions of the other bad jet strata. |
| `Glue.Frames` | Uniqueness on spanning derivative frames, continuation of continuous identities from a dense set, and one affine formula on a connected open chart from a supplied smooth coefficient field and dense local affine formulas. | Select local derivative frames, prove smoothness of the field by matrix inversion, then glue the chart fields on the manifold. |
| `Padding` | Projection is open by covering continuous sections, projects open dense sets under continuity and surjectivity, and cancels common padding from equal \(\ell^2\) chord lengths. | Prove continuity of Whitney projection and each fixed-padding section. Apply the coordinator's checked `exists_motion_of_common_padding` after producing the ambient padded motion and identifying target coordinate product. |

## Failure history

- Local `git clone` and Elan's 4.36 download failed at DNS resolution. Initial non-pinned smoke checks used the cached Lean 4.29.0-rc1 environment.
- Pinned runs 46640758047 and 46640789745 found a `dsimp` that makes no progress on 4.36 and two coordinate subtype/exponent simplifications that leave goals. Run 46643079386 additionally showed that switching `Coordinates.lean` directly to the module system hides the subtype definition during elaboration and loses a transitive proof import. The field and exponent equalities are explicit in the final code. Run 46643544778 then compiled every individual module but rejected a legacy non-module import through the public bundle. The final coordinate module explicitly exposes the subtype and imports the ordered finite-product lemma.
- No claim of completion for the main rigidity proposition or any larger blueprint node. In particular, finite-parameter avoidance is still a candidate.

## Concurrent work and integration

The following overlaps were visible when the external worker branches were refreshed. Existing files on their branches are untouched. The original scratch `Jets/Metric.lean` was renamed to `Jets/MetricLeibniz.lean` with declarations under `GenericRigidity.Jets.Leibniz` because session 20261201-1941-58c705c4 owns the concrete `Jets/Metric.lean` and its `metricJet` name. Our abstract derivation Leibniz theorem supplies an independent bridge toward that session's concrete polynomial API. Coordinate/Taylor, scalar coefficient kernel and chart gluing overlap mathematically with that session and sessions 20261201-1945-36fe445b, 20261201-1946-459fdc10 and 20261201-1946-e4cbbadd. Their published stronger conditional statements should be read before selecting a shared jet representation or gluing API. This branch does not depend on their unmerged declarations.

`GenericRigidity.JetBridges` imports all seven modules. The validation branch additionally imports the bundle through the standard `GenericRigidity.lean` entry and runs the axiom script. The coordinator owns the permanent entry and blueprint. Useful independent additions for selective integration are the rank-closedness theorem, abstract Leibniz theorem, transcendence-degree argument and covering-section projection theorem.

Next priority is to connect the chosen finite metric jet array to genuine smooth chart derivatives, then supply the common metric symbol. In parallel, the rank-locus codimension and continuity of fixed-padding sections for the strong Whitney topology remain available as separate tasks. The full rigidity target and its hypotheses remain the ones in the coordinator's Statement.lean.
