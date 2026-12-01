# Second checked code checkpoint

Session `20261201-1945-36fe445b`, branch `lean-jet-kernel-gluing-20261201-1945-36fe445b`, draft PR #2. This report concerns the ten exact owned source blobs in `stage2-checked.json`: nine mathematical modules and one public aggregate, 1732 source lines. The code publication commit is `e31ed878fe9fcc406a344d02ff1ff1c6155f3de1`; the subsequently fetched commit has exactly the compiled/audited source blobs, verified before the final metadata annotation. The earlier code checkpoint is `a14665f9279663657b4a04e735eb835655d1db75`.

## Fixed inputs and ownership

Lean 4.36.0; mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, checked against the actual package checkout. No `lake update`. Paper publication `98f2a08cd9771f65dffec2af562e912dc3ec6385`, blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`, including the complete proofs and prerequisites of the ordinary-jet, explicit-kernel and motion-extension portions. Refreshed main and coordination are `1010705ba72f34279b16ed3fb4cb489eb26f80db`. The coordinator's root entry, Topology, Pullback, Statement, Congruence, toolchain and manifest are byte-identical to that snapshot.

Exactly three actual `gpt-6.2-astra` subagents implemented ordinary jets/finite determinacy, scalar kernel/dimension, and dense gluing/frame fields. Root implemented the formal metric polynomial/finite-coordinate bridge and performed publication and integration checks. Different-author internal reviews are linked below. These are not fabricated independent Danus sessions; mathematical conclusions remain `unverified` for that separate acceptance process.

## Proved statements and exact scope

### Ordinary jets and polynomial realization

`GenericRigidity.Jets.Ordinary.OrdinaryJet n q s` is the ordinary derivative array indexed by multiindices of total degree at most s. Its real dimension is `q * (n + s).choose n`. The factorial-normalized Taylor construction has exact coefficient recovery. At every center c, every such array is realized by a smooth polynomial map, with the prescribed derivatives for **every ordering** of each multiindex. The derivative is mathlib's actual `deriv` along a coordinate-update line, not a newly assumed formal derivative.

`FiniteDeterminacy` proves that actual derivatives through degree s at any marked point determine every polynomial of total degree at most s, with a two-sided Taylor reconstruction. The graph-coordinate equivalence explicitly reindexes `Fin k ⊕ Bool` as `Fin (k+2)`. Translation retains the original absolute-coordinate differential operator; no assertion that its variable coefficients commute with translation is made.

### Explicit scalar system and the finite jet kernel

`GenericRigidity.Algebra.ScalarModel` uses actual `MvPolynomial.pderiv`. Its operator L equals the manuscript's unordered-pair expression, including the factor 2. Pure second-derivative equations force squarefree support. The remaining Euler operator is diagonal on monomials with eigenvalue `d*(d-1)-a*d+a*b`; the zero-weight cases are classified. A concrete seven-family bijection counts the resulting kernel basis as `3 + 3*k + choose(k,2) = (k+2)*(k+3)/2`, including k=0 and k=1.

The new `GenericRigidity.Jets.Ordinary.finiteGraphResidual k c` is an actual **linear map on arbitrary scalar ordinary (k+4)-jets** at c. It tests the ordinary derivatives through k+2 of the repeated partials and L residual of the unique Taylor representative. Its definition does not refer to the desired solution space. Degree bounds and finite determination prove its kernel criterion. The genuine linear equivalence `finiteGraphKernelEquiv` identifies mathlib's `LinearMap.ker` with the polynomial solution subspace. Hence, for every natural k and every center c,

```
Module.finrank ℝ (LinearMap.ker (finiteGraphResidual k c))
  = (k + 2) * (k + 3) / 2
```

Writing n=k+2 and N=n(n+1)/2−1 gives exactly N+1. This proves the **explicit model finite residual kernel**, not the full generic finite-kernel lemma. Still required: equality of the residual jet for arbitrary smooth representatives, the invertible row-system bridge to the geometric eliminated operator E_f, rational dependence on map jets, and the generic rank-minor argument.

### Formal metric polynomial map

`GenericRigidity.Jets.MetricPolynomial` defines actual polynomial derivations, proves their commutation and the metric Leibniz formula, and bounds the source-jet order of every iterated formal metric derivative. `Jets.Ordinary.metricJetPolynomial` represents every order-s output coefficient by an `MvPolynomial` in the finite ordinary map-jet coordinates through s+1. Coordinate symmetry and exact renaming/evaluation compatibility with the all-order polynomial expressions are proved.

This is a formal polynomial map. Identification with the actual derivatives of an arbitrary smooth pullback metric, the whole-expression quadratic degree bound, and existence/minimality of a universal algebraic relation are not claimed. Another session has complementary relation machinery; it has not been silently imported or assumed here.

### Dense local motions extend globally

The final two theorems of `Global/FrameFields` take smooth f and g on a preconnected smooth boundaryless real manifold, a dense good set with actual local affine-isometry germs, and spanning first/second derivatives of f in each preferred chart `chartAt E p`. They construct invertible frames from these **actual derivatives**, prove smooth reconstruction using the inverse on its invertible locus, differentiate the affine germs twice, and obtain one global `LinearIsometryEquiv` Q and translation b with `g x = Q (f x) + b` for all x.

The endpoint has no supplied smooth-frame, compatibility, immersion, compactness, closeness, comparator-genericity, or nonemptiness assumption. The local-motion and derivative-spanning premises remain explicit and have not been derived from equal pullback metrics or generic avoidance. For the paper's chosen-cover convention, either use another team's separately checked arbitrary-atlas formulation or prove the first/second derivative-span chart-change bridge. See `frame-fields/INTEGRATION_REVIEW.md` for the precise API comparison, including derivative-order conventions.

## Machine verification

All checks below actually ran after the namespace migration on the exact blobs in `stage2-checked.json`.

| Check | Result | Evidence |
| --- | --- | --- |
| `lake build GenericRigidity GenericRigidity.Complementary` | exit 0, 5904 jobs | `stage2-build.log` |
| Default `lake build` with the proposed entry import in an isolated copy | exit 0, 5904 jobs | `stage2-entry-build.log` |
| `lake env lean .../AllAxiomsStage2.lean` | exit 0; 157 named declarations, 153 reports using only the allowed standard axioms and 4 with none | `stage2-axioms.log`, `stage2-axiom-summary.json` |
| Kernel dimensions at k=0,1 and arbitrary centers; scalar dimension at k=2 | compiled in the current audit | `AllAxiomsStage2.lean` |
| Printed types of ten principal interfaces | exit 0 | `stage2-signatures.log` |
| All ten owned project sources scanned | no standalone sorry, admit or axiom token | `stage2-checked.json` |

The allowed axioms are exactly `propext`, `Classical.choice`, and `Quot.sound`. The independent importing namespace check and statement reviews are in `finite-determinacy/NAMESPACE_REVIEW.md`, `finite-jet-kernel/NAMESPACE_REVIEW.md`, and the per-module REVIEW files. Historical per-module `Audit.lean` inputs and logs retain their pre-migration names and source hashes; replay the **current** `checks/AllAxiomsStage2.lean` against this checkpoint.

The isolated entry test copied the pinned project files and existing local build products, linked the same pinned packages and source directory, used separate build outputs, and added only `public import GenericRigidity.Complementary` to the copied root entry. The root entry rebuilt successfully. This tests the exact proposed import without modifying a coordinator-owned source. `ENTRY_IMPORT.patch` is the reviewable integration action.

## Concurrent interfaces and migration

A full remote branch inventory found registrations not visible in the initial main snapshot. Their latest SESSION/TASK/HANDOFF, classification events and available revocation records were checked before publication. We retain the overlap as an explicitly independent implementation. No other session's claimed file has been taken over, and no outside code is an unstated dependency.

Fourteen exact public name collisions with the earlier jet/scalar branches prompted a namespace-only migration in this session's six owned files: `GenericRigidity.Jets` declarations move under `GenericRigidity.Jets.Ordinary`, and `GenericRigidity.ScalarModel` becomes `GenericRigidity.Algebra.ScalarModel`. File paths remain unchanged. No colliding aliases are retained. Reversing only these namespace/qualification substitutions reproduces all six frozen pre-migration hashes exactly; statement and proof content is unchanged. `NAMESPACE_MIGRATION.md` and the independent audit give the precise map and versioned comparison. At the final pre-publication refresh, the jet-bridges owner resolved the external teams' mutual `Jets/Metric.lean` path/name collision by renaming to `Jets/MetricLeibniz.lean` under `GenericRigidity.Jets.Leibniz` (implementation dd31e2924b7a5c2cc4f8d8a454965b9aaf05bc61, validation b2d8f72fa4969dd8af21984c82b605708c89bb38). The changed records and exact code diff were read; no three-way merged build or external-code reuse is claimed.

## Failures and rejected shortcuts

- Direct Git HTTPS push lacked local credentials. Authorized GitHub connector writes created normal commits and expected-head, non-force branch updates instead. No access controls or credentials were modified.
- Broad simplification of formal derivative commutation exhausted heartbeats; explicit Finsupp addition commutation and generator equality solved the proof. No heartbeat escape or axiom was used.
- An initial combined stage-1 audit failed because namespace opens had been omitted when combining per-module scripts. Fully qualified names fixed the audit harness; the source proofs already compiled. The migrated current audit is separately reproducible.
- `Prod.ext` needed explicit dependent component goals; pinned mathlib exposes the renaming law as `rename_rename`, not `rename_comp`.
- Raw decision tactics on dependent subset witnesses did not close the scalar count; a closed finite signature table and explicit bounds replaced that attempt, preserving k=0.
- A derivative of a variable-coefficient operator cannot be commuted with translation without proof. The implemented finite-determinacy argument reconstructs in absolute coordinates and first obtains squarefreeness before the LU degree bound.
- The total continuous-linear-map inverse can be zero outside the invertible locus. Reconstruction smoothness is used only on a patch whose invertibility is proved from an actual selected frame.
- Continuity plus a dense locally constant locus alone is insufficient for global constancy. The implemented argument uses the checked C¹ derivative-zero propagation theorem.

## Next exact integration work

1. Coordinator reviews `ENTRY_IMPORT.patch`, imports `GenericRigidity.Complementary` in the persistent project entry, and runs pinned CI with cache coverage for all modules. This session's existing remote CI success only covers the unchanged default foundation target.
2. Consolidate ordinary-jet and metric polynomial APIs with the other jet teams. The coordinate-array/Finsupp correspondence is mathematically natural but a cross-branch adaptor has not been proved here. Preserve the namespaced independent implementation until consolidation is explicit.
3. Prove the arbitrary-smooth-representative residual invariance and geometric row-system equivalence. Use the now checked finiteGraphKernelEquiv as the explicit model dimension endpoint, then construct the rank minor for general jets.
4. Complete the local metric-symbol/Hessian recovery argument and the closed-bad-jet codimension/avoidance argument in the actual strong Whitney topology. Finite-parameter perturbations remain a candidate, not a completed substitute for transversality.
5. Feed the actual local motions and derivative-span avoidance into a selected global propagation theorem; handle q below maximal target via a proved target-padding argument. None of these final bridges is hidden in a topology definition or assumed as the desired theorem.

No shared blueprint completion marker is modified. `BLUEPRINT_PROPOSAL.md` separates the checked model subresult from the still-open generic kernel and metric relation nodes. The full open-dense global rigidity theorem remains open.
