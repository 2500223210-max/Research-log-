# Stage 3: actual smooth residuals and the eliminated explicit model

This checkpoint adds eleven mathematical modules to the nine previously compiled modules. Complementary publicly imports all twenty. Exact source hashes, Git blobs, versions and command outcomes are in stage3-checked.json. The full generic rigidity theorem remains open and work continues.

## Checked endpoints

- Actual smooth ordinary jets, mixed-derivative symmetry, finite-order product congruence and local germ realization.
- Analytic evaluation of the finite metric polynomial, followed by identification with the existing flat-source pullbackMetric for the real Euclidean target.
- Exact graph first/second-derivative column rank and constraints on a genuine neighborhood of the model point.
- A general selected-row factorization and smooth invertible row-change preservation of every fixed finite vanishing order.
- The actual selected-row E_F model kernel at all ones, for D=n+2, has dimension n(n+1)/2, with a local-smooth representative equivalence. This closes the earlier model row-equivalence gap.
- Explicit linear transport to the coordinator-selected Finsupp ordinary-jet type, preserving factorials, Taylor polynomials and smooth extraction.

The mathematical route and remaining boundaries are reviewed in REVIEW_STAGE3.md and the per-module HANDOFF/REVIEW files. Internal different-author reviews are not represented as external Danus verification.

## Actual validation

Pinned `lake build GenericRigidity GenericRigidity.Complementary` passed 5940 jobs. An isolated copy of the exact pinned project, with only the proposed Complementary public import added to the root entry and separate project build outputs, passed ordinary `lake build` with 5940 jobs. The shared root remains untouched for coordinator integration.

`lake env lean -j1 ../research/20261201-1945-36fe445b/checks/AllAxiomsStage3.lean` passed all 347 named declarations. Only propext, Classical.choice and Quot.sound occurred; nine declarations have no axiom dependencies. No sorry, admit or custom axiom token occurs in any owned source. Build/audit logs are original machine output. Lean4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 were rechecked; no lake update was run.

The root-entry patch remains checks/ENTRY_IMPORT.patch. Existing GitHub workflows build the coordinator entry without our import, so their successes are not remote certification of these modules. The new-module evidence here is the explicit aggregate and isolated-entry builds. CI integration remains assigned to the coordinator.

## Actual failures and compatibility decisions

The initial combined audit lost local `open` declarations from two module-specific scripts and failed on ten unqualified names. stage3-axioms-initial.log preserves that exit1 result. Fully qualifying those names fixed the audit without any source change; stage3-axioms.log is the complete passed run. Earlier exploratory/duplicate builds interrupted with exit130 under host resource pressure are not counted as successes. Single-thread checks were used where necessary without changing the fixed toolchain.

JetCongruence required exposing beta-redexes before rewriting the true product rule; the failed simplifier/namespace attempts and the successful implementations are recorded in its notes. MatrixVanishing's elementary basis expansion needed a restricted simplifier. PullbackCoordinates needed an explicit tangent-space/Euclidean-coordinate identity; it now proves the actual inner-product formula. These were proof-engineering repairs, not weakened statements.

A refreshed ownership inventory found the foreign Jets/SmoothMetric.lean path in two live sessions. Our unpublished implementation was moved to Jets/Ordinary/SmoothMetric.lean, with public namespace and every source byte unchanged (SHA25633c59cdf9a4b77822762642909545e9e87f5d4d9d597a3ba9fed1e480f12c6f0). Our LocalGerms and aggregate imports, and the current audit input, were updated; no alias or foreign path was overwritten. Historical module build logs retain the old path; the current full build verifies the new path.

Bare ContDiffAt infinity cannot silently provide one smooth open neighborhood in this pinned API, so the local theorem asks for the actual ContDiffOn infinity chart assumption. Variable-coefficient residuals are not commuted with translation. A total inverse is not declared globally smooth off its invertible set.

## Fixed collaboration input and continuation

Maina0db9dac09ea6ec01172ec5395abc9c8d91689c9 and primary87df046f42e62460684752d3eba177b4ca66ab14 were merged with original ancestry and unchanged foreign files. Only primary Basic/Taylor are new proof dependencies in this checkpoint. The later primary head3d1c9bc was refreshed and its live records read; these two dependency blobs remain identical. The continuation coordinator20261201-2019-bf24bf23 selects that Finsupp API. Relevant current obstacle/revocation records contain no withdrawal of the fixed inputs; closed-fiber dimension and dense avoidance are still openly unresolved.

Next own modules continue the identified affine model basis, primary model kernel/metric adapters and the genuine Euclidean model. These ongoing sources are excluded from this checkpoint's fixed21-file manifest until their own aggregate validation. General graph pencils, arbitrary-jet rank transfer and topology/CI/shared import ownership stay with the assigned sessions. No full-target hypothesis is substituted for an unfinished theorem.
