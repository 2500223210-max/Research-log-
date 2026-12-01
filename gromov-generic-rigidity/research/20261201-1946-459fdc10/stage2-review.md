# Stage 2: the manuscript's chosen atlas charts

## Proved interface

`GenericRigidity.Globalization.exists_global_motion_of_dense_atlas` accepts a real charted source M with PreconnectedSpace, a finite-dimensional real normed target F, C3 maps f,g, and a dense set D of actual local Euclidean-motion germs. For every x, its hcover input asks for any containing chart in the maximal C3 atlas whose first/second ordinary derivative columns of f span F. The conclusion is `∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b`.

The chart need not be chartAt, and the choice need not vary continuously. The chart's inverse is C3 by maximal-atlas membership. A local uniqueness theorem proves uniqueness of the whole pair (Q,b), then the connectedness lemma glues those germs. This directly uses the charts in the avoidance cover; no unproved second-order coordinate-change rank argument is needed. The more general supplied-chart theorem assumes smoothness of each selected inverse explicitly. Both are actual proofs.

## Correspondence with the fixed manuscript

This closes the conditional global-motion step (blueprint lem:glue) of manuscript 98f2a08cd9771f65dffec2af562e912dc3ec6385 / blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. It still requires upstream construction of a dense local-motion set and full derivative rank at every point. The final generic rigidity theorem, open density, the local jet argument, exceptional-set dimension and jet-to-derivative identification remain separate proof obligations.

Empty and noncompact sources are allowed; no nonemptiness or CompactSpace assumption was added. The comparison map is arbitrary subject to the explicit local-germ input. No assumption says that a global motion already exists. No modification of Whitney topology, source parametrization, target dimension range, pullback metric or old research was made.

## Independent checks and concrete applications

The three declarations in ChartGluing.lean were checked at Git blob e40275a08c66f883ca6d77e7a8d13950df6cddba. Two actual other authors recompiled and reviewed them, in addition to root's assembled-entry check. Their reports are dense-report.md and frames-report.md. MotionDerivatives' author also independently reviewed the root GlobalMotion proof, and recorded the exact type and axiom output. These are internal cross-author checks, not a claim of external fact admission.

Two retained Lean application files demonstrate that the manuscript hypotheses feed the theorem:

- checks/paper-cover-euclidean.lean uses E=EuclideanSpace ℝ (Fin n), F=EuclideanSpace ℝ (Fin q), Euclidean coordinate basis directions, C∞ maps and an indexed smooth chart cover with rank known only on the individual inner pieces. Smooth maximal-atlas membership is lowered from ∞ to 3.
- checks/paper-cover-unordered.lean uses a finite model-space basis and full rank of only the first derivatives plus second derivatives i≤j. These columns are a subset of the theorem's ordered-pair columns, so span monotonicity suffices; no new symmetry hypothesis is required.

Both are the actual successful probes retained by their authors and rerun at the committed paths. Their companion logs include exact commands and exit status zero.

## Build and axiom evidence

All 28 public declarations of the six-file public bundle pass the standard transitive-axiom allowlist: only propext, Classical.choice and Quot.sound. Completed code contains no sorry, admit or custom axiom. audit-stage2.lean imports the main GenericRigidity entry, not just a leaf module; signatures-stage2.lean records all explicit types.

The isolated integration copy is the latest checked coordinator code a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497 with the six owned files and one added root import. Actual pinned default `lake build` completed successfully (5870 jobs). The later 1010705 coordination/main snapshot changes documentation only relative to that code. sources-stage2.json fixes every code blob/SHA256. validation-stage2.json, build-stage2.log, axioms-stage2.log and signatures-stage2.log give actual local evidence. No new-code cloud CI success is asserted.

## Integration request

Cherry-pick or merge this session's owned code and records, add `public import GenericRigidity.Globalization` to the coordinator-owned root entry, and rerun pinned default build/CI. entry-import.patch is the one-line proposal against the latest coordinator entry, already exercised in the isolated build. GenericRigidity.Globalization itself imports all five implementation modules. Optionally extend the targeted cache list with Mathlib.Analysis.Calculus.ContDiff.FiniteDimension if needed; pinned local source compilation already succeeded.

A precise blueprint link can use `GenericRigidity.Globalization.exists_global_motion_of_dense_atlas` for lem:glue, with the application check documenting the cover/rank interpretation. The coordinator owns both that link and completion flags; none was changed on this branch.

## Failures and remaining work

No counterexample or unresolved error was found in the checked conditional-gluing statements. Stage 1 records the actual failed elaborations and their corrections. The chart-selection issue was a genuine integration boundary in the first endpoint and is closed by the new atlas theorem. Current next work is upstream: show the formal ordinary-jet rank means the directional derivative rank used here; produce dense local motion germs and everywhere rank from closed-jet avoidance. These are not proved by this checkpoint.
