# Stage 3 — actual smooth jets and a finite critical family

This is an intermediate checkpoint during active work. The user requires continuing until the complete formalization is proved or they stop the task. No main-theorem completion is claimed.

## New mathematical results

- SmoothJet identifies ordinary coordinate words with standard iterated Fréchet derivatives, proves symmetry under permutations, and proves the actual jet-coordinate derivative shift.
- SmoothMetric transports finite Taylor matching through sums, products and differentiation. Its full multiindex Leibniz formula and metric-jet formula apply to arbitrary globally smooth Euclidean maps at every center, without immersion or analyticity assumptions.
- Truncation and TotalDerivative implement finite ordinary-jet inclusions and the polynomial total derivative, then identify it with the actual source derivative of the evaluated jet polynomial.
- TopOrderRelation proves that a relation at the least possible metric-jet order has a partial derivative in precisely that highest-order block which survives polynomial substitution. The existence input is the previously proved relation theorem. The claim that this least order is positive remains separate.
- GraphDerivatives proves linear independence of the explicit vertical Hessians and of the first/second derivative columns of the graph at the all-ones point, including k=0.
- PolynomialDescent constructs a finite chain of highest-assigned-order nonzero partial derivatives ending in a nonzero constant, with length bounded by total degree.
- PolynomialAvoidance constructs a finite family of closed critical jet sets for any nonzero jet polynomial and proves that each smooth map avoiding that family has a dense nonzero locus in every open coordinate domain. No total-derivative compatibility is left as an assumption.

## Reuse and fixed versions

Coordination remains 1010705ba72f34279b16ed3fb4cb489eb26f80db. The latest main is 8329c57d82e55c8982d2005d97825b64ce93c8c4, which adds the coordinator's resumed session 20261201-2019-bf24bf23. Its SESSION/TASK/HANDOFF and classified events were read; it owns the new Whitney projection and target-reduction modules. No conflicting source or revocation was introduced. The previous own code checkpoint is 051c0bf39cb3e888c8a4df2e1ee64739193cf2dc. External session 20261201-1946-e4cbbadd was incorporated through an unchanged, history-preserving merge of e643240e522e821929661ec245832ed259c046ac. The checked critical-chain and polynomial-symbol sources were read fully and rebuilt locally before reuse. No external records or source were edited. The contemporaneous alternate Jets/Metric implementation was not copied over this session's existing module.

The fixed paper publication is 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Lean remains 4.36.0 and mathlib remains fc4f59e577feb1a4956671bc04ac18aaaf8cd842; no lake update was run.

## Validation status

The per-module commands and actual failed elaborations are in the corresponding reports. The combined project+JetAlgebra+GlobalGluing build and the isolated actual-entry build both passed (6140 jobs). The full audit covers 230 explicit public declarations: 172 from this session, including 64 additions, plus 58 unchanged external declarations. Every reported axiom is one of propext, Classical.choice and Quot.sound. All 18 owned source blobs agree between the primary tree, isolated entry, and checks3/manifest.json. Interrupted resource-contended attempts are recorded separately and are not counted as passes. Publication SHA is appended to the active HANDOFF after GitHub returns it. The coordinator-owned root, CI, and blueprint are unchanged in the published working branch. Entry integration is tested in an isolated worktree with the proposed imports.

## Work continuing after this checkpoint

The three original Astra-6.2 subagents remain assigned to actual proof work in distinct new modules: MetricZeroOrder for positivity of least relation order; LocalSmoothJet/Prolongation for local chart domains and invariance of prolonged equations under smooth invertible row changes; GraphConstraints for the exact pointwise graph Hessian constraints. Root continues the highest-order critical-symbol/finite-coordinate bridge and integration. Semialgebraic dimension, strong-topology avoidance, the metric variation/common-symbol argument, and local rigidity remain material gaps. They are not replaced by target assumptions or weaker statements.

## Stage-3 publication confirmation

Checked source commit: **f4e0ff83c9b223911e6e3ae03e3aa1de6540d75d**; exact tree1dc6d73a11760b4e83d952cd064b741da92a2ab1. Remote branch fetched and matched against the local checked tree. The parents preserve own87df046 and external e643240 history. Latest main a0db9dac and coordination1010705 registrations/events were read; there was no relevant new revocation. Draft PR #1 remains the integration vehicle. The shared import table remains coordinator-owned; its proposed imports were actually built in the isolated entry worktree. Work continues; no complete theorem is claimed.
