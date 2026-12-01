# Stage 6: explicit jet translation, same-chain gluing and finite tests

Work is active; the full generic rigidity theorem remains unproved. Fixed inputs remain coordinator33b5523, Lean4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Stage5 a897bc6968f0e4d8911031181109c26e014457fc passed observed GitHub workflow46660090275, verify job142686982838, including all-imported-project axiom and blueprint gates.

## Proved source contracts

TranslatedJetAvoidance proves Dense {a | for every x in u, uncurry(b(x)+translateJet(x,a)) avoids B}. Here u is arbitrary, b is differentiable on u, q>0 and B has the previously proved coordinate relations at ambient-minus-(n+1). The recovery formula translateJet(-x)(curry(j)-b(x)) is explicitly differentiable on the incidence set and recovers a. This proves actual parameter density for an explicit algebraic jet field. It does not yet identify that field with the global compactly supported Taylor family.

FromCombinedAvoidance defines the concrete combined chart-test avoidance set at one common finite order and proves its openness in the existing strong finite-order and smooth topologies. Terminal nonzero chain constants force an open dense polynomial-good source locus; the other summand forces first/second rank at every carrier point. On a preconnected manifold, actual local motion germs on this good locus give one global linear isometry and translation. No source compactness or nonemptiness is imposed.

An independent review found an integration limitation in the first existential wrapper: it exported only the chain length, start and terminal data, which would not identify independently chosen chains in a later density proof. A stronger compatible sibling now selects each chart chain once and also exports its coordinate relations for the exact same combined fiber. The old seven declarations are unchanged. This repairs witness transport, not a false theorem. The stronger sibling has the paper's maximal-target assumption d+2=n(n+1)/2.

FinitePencilTests selects exactly finrank(E/H) distinct members of any family of real linear functionals with common kernel H, proves them linearly independent and preserves their common kernel. Indices always retain their original meaning. If they are restricted covectors, selected tests stay in that restriction; if they are coefficients they remain coefficients. This is a generic linear-algebra consumer, not the missing identification of the actual generic Hessian pencil kernel.

## Validation

Three new modules add11 named declarations, bringing the manifest to38 implementation modules and258 public named declarations. The actual unmodified coordinator root imports them through the owned GlobalGluing bundle. Plain pinned lake build passed6308 jobs, exit0. The centralized axiom audit is still running while this record is prepared; the final audit outcome is recorded in checked-sources-stage6.json only after successful completion.

Actual failed attempts are retained. TranslatedJetAvoidance first had an untyped product projection and then a composition elaboration timeout; typed maps and a private recovery-input lemma resolved both without changing the mathematical statement or heartbeat limit. FinitePencilTests first failed typeclass inference at Basis.span; extracting finiteness directly from linear independence fixed it. Its final local-instance spelling cleanup rebuilt cleanly.

The first standalone axiom audit was interrupted while loading under legacy import, then the module import with one thread was also interrupted before completion. Neither emitted a theorem rejection or passed evidence. A prematurely checked empty audit log caused only a failed external count assertion; no manifest was marked passed. An accidentally overlapping next-stage build was interrupted with exit130 to restore the serialized queue. The retained empty output logs and execution record distinguish interruptions from compiler rejections. The final attempt uses module/public import and two threads, without changing any logical input.

## Semantic review and next work

Distinct-author reports: independent-translated-jet-avoidance-review.md, frame-author-from-combined-avoidance-review.md, frame-author-finite-pencil-tests-review.md. Root separately checked the full paper's global extension and combined-fiber argument. Shared dependency authorship is explicitly disclosed in those notes; no independent Danus acceptance is fabricated.

Next-stage NonemptyChartCover and CombinedWhitneyAssembly are excluded from this checkpoint. They prune genuinely empty blocks (retaining nonempty blocks with empty interior), convert the same cover to chart tests, and consume the existing locally finite approximation theorem with an explicit supported single-block approximation premise. Coordinator TaylorIncidence/LocalAdditivity/actual one-block construction ownership is untouched. Main generic local metric rigidity and the actual final strong-density application still need completion. The same three Astra-6.2 collaborators and root continue.

### Audit execution update before publication

The standalone audit with the Lake import-artifact map and a smaller Lake-managed11-declaration delta probe were also interrupted before diagnostic output returned. Several thread snapshots waited in folio_wait_bit_common; these observations indicate sustained file-page I/O waits, not a Lean proof rejection. The final logical gate will be the normal pinned CI all-imported-project axiom audit on the exact published source. Stage6 is published as locally compiled, source-reviewed work awaiting that gate, not as a completed axiom audit. Historical247-source evidence stays unchanged.

### Newly observed full-proof candidate

The independent bridge check branch advanced to71d3ad5aa1f0e0d1bdb33f4e1895bdd11e53a7d0. Its actual ordinary entry imports an unconditional GenericRigidity.genericMetricRigidity proving the unchanged target. Three actual Astra-6.2 collaborators independently traced the full statement/global assembly, local metric/Hessian/model kernel, and closed-fiber/strong-density paths without finding a missing hypothesis. Reports full-main-scope-review.md, full-main-local-review.md and full-main-density-review.md contain exact source identities and explicitly do not claim a fresh kernel build. This candidate will be integrated/rebuilt/audited separately before any full-completion claim.
