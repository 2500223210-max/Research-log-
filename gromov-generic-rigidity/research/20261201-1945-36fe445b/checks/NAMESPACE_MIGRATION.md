# Namespace compatibility change, before implementation

New remote inventory found concurrent jet/scalar implementations after our initial scoped registration. Read their latest SESSION/TASK/HANDOFF and classification events, fixed to the refs in CONCURRENT_INTERFACES.md. No proof from another branch is adopted here, and no other owned file will change. Direct declaration-name collisions prevent importing both implementations even where the types coincide.

Chosen change on this session's files only:

| Old namespace | New namespace | Owned files |
| --- | --- | --- |
| GenericRigidity.Jets | GenericRigidity.Jets.Ordinary | Jets/Ordinary, Jets/FiniteDeterminacy, Jets/MetricJet, Algebra/FiniteJetKernel |
| GenericRigidity.ScalarModel | GenericRigidity.Algebra.ScalarModel | Algebra/ScalarModel, Algebra/ScalarDimension |

GenericRigidity.Jets.MetricPolynomial and the Global files retain their namespaces. File paths remain unchanged. Importers of the stage-1 API at a14665f9 should qualify the migrated declarations under the new namespaces; the old fixed commit remains available. No aliases are retained at the colliding old names because that would reproduce the integration failure. All statements and proof terms otherwise stay the same. Source hashes and targeted/aggregate audits are rerun after migration. Older stage reports retain their historical hashes/names and the current handoff points to the migration map and final audit.

The earlier 1941 jet-algebra team and the 1946 jet-bridges team also both own different files named Jets/Metric.lean. This session does not decide between their implementations or modify those files. Coordinator must select/adapt those APIs before importing both other bundles. Our bounded-function multiindices and the 1941 Finsupp multiindices have an explicit natural equivalence, but no cross-branch adaptor is claimed proved here.

Overlap is now classified as an explicitly independent implementation and cross-check candidate. Our distinctive completed extension is a standard LinearMap.ker on arbitrary ordinary jet inputs with a proved linear equivalence and exact model-kernel dimension; our marked-chart global propagation is an independent implementation. Avoid further parallel work on already-covered algebra/globalization until the coordinator consolidates the interfaces. No silence is treated as ownership transfer.

## Executed and checked

Migration executed before the stage-2 aggregate and isolated-entry builds; both passed (5904 jobs). All 157 current-name axiom reports passed. Two actual different-author reviewers reversed only the substitutions and recovered every frozen source hash exactly. See `stage2-checked.json` and the two NAMESPACE_REVIEW reports for current hashes and review scope. Recorded 2026-12-01T12:17:54.165214+00:00.

## Final pre-publication refresh by root

The last fetch advanced the jet-bridges implementation to `dd31e2924b7a5c2cc4f8d8a454965b9aaf05bc61` and its validation branch to `b2d8f72fa4969dd8af21984c82b605708c89bb38`. Root read the complete changed SESSION/TASK/HANDOFF, SOURCE_EVIDENCE and three classified events, plus the exact Lean diff. The owner has now renamed `Jets/Metric.lean` to `Jets/MetricLeibniz.lean` and moved that module's declarations to `GenericRigidity.Jets.Leibniz`; this resolves its previously reported path/name collision with the 1941 branch. Our namespace migration is still needed for the independent 1941 jet/scalar declarations. No new dispute/revocation affects our fixed sources. External CI evidence is reported by that session only; no foreign code is incorporated or used as a new proof dependency here. A multi-branch combined import remains untested. Earlier fixed-ref reports are historical and remain unchanged.
