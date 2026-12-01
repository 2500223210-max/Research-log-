# Ordinary jets, metric polynomials and the scalar model

- session_id: 20261201-1941-58c705c4
- task_key: lean-ordinary-jets-metric-polynomial-scalar-model
- task_type: implementation
- branch: lean-jet-algebra-20261201-1941-58c705c4
- fixed code base: b52eb4c8b694dd35e5acd546be7b85e9e52b7b56
- main observed: c713617e4980869f8d6fe55b5250f2b26b25518d
- paper commit: 98f2a08cd9771f65dffec2af562e912dc3ec6385
- paper blob: 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1
- environment: Lean 4.36.0; mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. No lake update.

## Scope and expected declarations

This team implements complementary algebra for Sections 1 and 2 of the fixed paper. The full paper and all current Lean coordination files were read before assigning work. No dependency on any unproved topology, local rigidity, transversality or codimension assertion will be introduced. This is not a proof of the main theorem.

1. Ordinary jets: finite multiindices with order bounded by s, ordinary derivative coordinates, factorial-normalized Taylor polynomials, exact polynomial realization and dimension results where proved. Proposed initial coordinates are Fin n →₀ ℕ, degree the sum of entries, and jets Fin q → {α // degree α ≤ s} → ℝ. Exact shared interface version will be recorded in ordinary-jets-interface.md before dependencies are used.
2. Metric jets: explicit universal polynomials giving the ordinary Leibniz formula for derivatives of ∑a (∂i fᵃ)(∂j fᵃ), with correct binomial factors and finite input order s+1. Prove evaluation/symmetry/quadratic properties; the smooth-derivative bridge is a separate obligation unless actually proved.
3. Scalar model: polynomial differential operator L from the graph, its monomial eigenvalues d(d−1)−ad+ab, and zero modes for every k=n−2 including k=0. Prove only the kernel statements actually obtained; do not label the D-jet prolongation or the smooth PDE bridge complete prematurely.

Each implementation starts with an owned interface note containing exact types and prerequisites. These definitions are independent of Whitney topology and the final rigidity predicate.

## File ownership within this team

- /root/ordinary_jets, gpt-6.2-astra: lean/GenericRigidity/Jets/Basic.lean, Jets/Taylor.lean; research/20261201-1941-58c705c4/ordinary-jets-interface.md and ordinary-jets-report.md.
- /root/metric_jets, gpt-6.2-astra: lean/GenericRigidity/Jets/Metric.lean; metric-jets-interface.md and metric-jets-report.md in the same research directory.
- /root/scalar_model, gpt-6.2-astra: lean/GenericRigidity/ScalarModel.lean; scalar-model-interface.md and scalar-model-report.md.
- Root: lean/GenericRigidity/JetAlgebra.lean (public import bundle), Jets/Dimension.lean (exact source/target dimension threshold), Jets/PolynomialRelation.lean (finite polynomial-dependence step), this session's Danus files, research/20261201-1941-58c705c4 build/audit logs, mathematical review and integration patch proposal.

All three are actual subagents sharing this session. They do not impersonate independent Danus workers. Root alone commits and pushes the owned file list.

Stage 2 extends ownership without changing the frozen first checkpoint: ordinary_jets owns Jets/PolynomialDetermination.lean and polynomial-determination interface/report; scalar_model owns ScalarJet.lean and scalar-jet interface/report; metric_jets owns Jets/RelationDerivative.lean and relation-derivative interface/report. Root continues to own the public bundle and the session's checkpoint/validation records.

## Coordination and dependencies

COORDINATION.md at b52eb4c assigns Topology, Pullback, Statement, Congruence, GenericRigidity.lean, CI/scripts and blueprint to the coordinator's team. None are owned here. We do not edit or commit those paths. The import proposal is `public import GenericRigidity.JetAlgebra`; the coordinator retains ownership of the shared import table. We will compile our public module with lake build and also test a temporary isolated copy of the project root including that import, without publishing an overwrite of the shared root. Final upstream integration remains the coordinator's action.

The latest 20261201-1931-3f6a109a SESSION/TASK/HANDOFF and plan, article handoff and verification, and legacy revocation log were checked at the above commits. The only recorded legacy revocations concern old citation endpoints, not the present algebraic inputs. No new fact admission is claimed. Refresh main and coordination, check related events and revocations before publication and reuse.

## Acceptance

Actual pinned compilation, explicit axiom reports excluding sorryAx and any custom axioms, exact correspondence review, and honest open gaps. Every stage records failed attempts and next steps. The reviewed paper's target scope remains all smooth maps, arbitrary comparison map, one global motion, noncompact sources, open dense strong Whitney topology. No weakened version will be reported as that target.

## Stage 3 resumed implementation

The user explicitly resumed this same session and requires continuing beyond intermediate checkpoints until the full formalization is completed or the user stops the task. Main and coordination were refreshed at 1010705ba72f34279b16ed3fb4cb489eb26f80db. Other registered branches for jet bridges and globalization were read; their owned paths are not taken over. The overlapping Jets/Metric.lean implementation on 1b6d799e is not imported over our existing source.

- ordinary_jets owns new Jets/SmoothJet.lean and smooth-jet interface/report: actual smooth derivative word compatibility and metric-jet analytic bridge.
- metric_jets owns new Jets/TopOrderRelation.lean and top-order-relation interface/report: highest-block surviving derivative of a least relation, then exact finite-jet truncation compatibility where proved.
- scalar_model owns new GraphDerivatives.lean and graph-derivatives interface/report: explicit graph Hessian independence and first/second derivative rank/kernel.
- Root owns new Jets/PolynomialDescent.lean and polynomial-descent interface/report: finite nonzero polynomial derivative chains terminating at a nonzero constant, with derivative choice maximal in a prescribed order. Root retains bundle and own session records.

Each new module freezes exact signatures before dependent reuse and is compiled with the unchanged pins. The existing checked code commit 051c0bf39cb3e888c8a4df2e1ee64739193cf2dc remains the fixed previous checkpoint. New work will be separately audited and published. No new full theorem or blueprint completion is claimed.

Root additionally owns Jets/TotalDerivative.lean and total-derivative interface/report, for the standard total derivative of finite ordinary-jet polynomials and its actual smooth chain-rule compatibility. This is disjoint from other sessions' Exceptional modules. Exact signatures are frozen in total-derivative-interface.md before implementation.

Root split ordinary coordinate inclusion and raising into Jets/Truncation.lean to keep the algebraic relation work independent of the new analytic imports. The module is compiled, with the exact earlier include/shift signatures.

For reuse of established complementary results, the fixed published external branch 20261201-1946-e4cbbadd at e643240e522e821929661ec245832ed259c046ac was merged with its history preserved. All 45 incoming paths are byte-identical to that parent, and no external source or records were edited. The current HANDOFF/events and the full PolynomialSymbol, DenseNonvanishing and DenseDerivative proofs were read before reuse. Main/coordination remain 1010705. The latest external change only records the already successful PR CI; it introduces no disputed or revoked mathematical input. Local builds/audits of reused modules will be recorded separately. Their ownership remains with that session.

ordinary_jets split its frozen SmoothJet foundation from the continuation module Jets/SmoothMetric.lean, which it additionally owns; the split avoids rebuilding a live unfinished proof while other modules use the compiled shift interface.

Root additionally owns Jets/PolynomialAvoidance.lean and jet-avoidance interface/report: connect the genuine total derivative and finite polynomial descent to the fixed externally checked critical-chain density theorem. This closes the actual-jet compatibility hypothesis only; generic avoidance and codimension remain unproved.

Stage 4 continues in new files while stage 3 is validated and published: Root owns Jets/CriticalSymbol.lean and critical-symbol interface/report, connecting the genuine finite-jet total derivative to the highest-order coefficient surjectivity theorem. metric_jets owns Jets/MetricZeroOrder.lean and its notes. ordinary_jets owns Jets/LocalSmoothJet.lean and Jets/Prolongation.lean with their notes. scalar_model owns GraphConstraints.lean and its notes. Frozen stage-3 files remain unchanged during their aggregate audit.

Refreshed main8329c57 introduces coordinator continuation 20261201-2019-bf24bf23, read in full with its current classified plan/events. Its neighborhood, postcomposition, projection, product-pullback and target-reduction paths remain theirs. Our resumed session remains active. Next assigned new files: ordinary_jets owns ScalarSmoothJet.lean and scalar-smooth-jet notes; metric_jets owns Jets/MetricVariation.lean and metric-variation notes; scalar_model owns GraphElimination.lean and graph-elimination notes. Each must freeze its signatures before cross-dependencies.

Current continuation ownership (after publishing stage 3 at f4e0ff83): ordinary_jets additionally owns Local/JetElimination.lean, Local/KernelTransfer.lean and matching interface/report notes; metric_jets owns Jets/MetricSymbol.lean and notes; scalar_model owns GraphPencil.lean and notes after freezing GraphElimination. Root continues Jets/CriticalSymbol.lean. The exact interfaces are recorded before dependent use. The coordinator's Local/MetricVariation.lean concerns manifold pullback variation and remains theirs; this session's Jets/MetricVariation.lean concerns polynomial relation linearization. External session e4cbbadd's Exceptional/PolynomialDescent, Exceptional/TotalDerivative, Exceptional/AugmentedSymbol and Exceptional/AvoidanceOpenness are observed current claims and are not taken over.

Root additionally owns Jets/PolynomialTruncation.lean and polynomial-truncation notes: prove reduction from a common ambient jet order to the actual maximal occurring order, preserving a surviving top partial. This connects polynomial descent to CriticalSymbol without an artificial highest-ambient-order hypothesis and does not edit external Exceptional/AugmentedSymbol.

Root additionally owns Local/PencilPolynomial.lean and pencil-polynomial notes, constructing the actual Section2 determinant/coefficient-polynomial matrix. The explicit-model intersection stays with scalar_model's GraphPencil; external session459fdc10 owns Local/PolynomialRank, CoefficientConstancy, Orthogonality and FromJets. Those paths are not taken over. Latest external e4cbbadd15ed2eb owns HighestOrderBlock, JetTower, ChartBadSet, RegularLevel, RawCriticalDimension, AlgebraicClosureDimension and RankDimension; those remain theirs. Its new orderSymbolContraction_apply is a compatible published computation lemma, observed after our concrete fixed-old-input bridge compiled; reuse will be fixed by an explicit later merge/review.

Root additionally owns Jets/CriticalTruncation.lean and critical-truncation notes: lift the precise fresh symmetric-coordinate variation from the actual global maximum derivative order to the common ambient jet, fixing all other components/orders. Root also reserves Jets/SymbolPolynomial.lean and its notes for the coefficient-polynomial/nonzero-symbol bridge; metric worker remains focused on Hessian/Gram/normal projection.


Stage5 explicit continuation ownership: metric_jets owns Jets/HessianSymbol.lean, Jets/GramHessian.lean, Jets/NormalHessian.lean and their notes; ordinary_jets owns Local/ProlongedElimination.lean, Local/EliminationKernel.lean and notes; scalar_model owns GraphNormal.lean, GraphMinorRows.lean and notes. Root retains the four new PolynomialTruncation, CriticalTruncation, PencilPolynomial, SymbolPolynomial modules and additionally owns Local/PencilSymbol.lean and pencil-symbol notes: use the actual nonzero common principal symbol to force the actual determinant polynomial to vanish, without assuming its first columns are independent. Shared target, topology, import table and other workers' source paths remain unchanged.

Refreshed main/coordinator33b5523dc4709e2c9c72c82eea97a9a23e98461c has integrated our prior stage3 and the fixed peer bundles; read current COORDINATION, continuation SESSION/TASK/HANDOFF and independent checks. External globalizationd0e87820c7107d3a74c3ec3a73ec9d4941524bf9 publishes PolynomialRank (blob50fc0eb62bef92cc1b66e4dea4c7faa190289666), fully read with its notes. It constructs the genuine rank-minor locus from a model kernel and a proven independent kernel family. Future reuse will follow an explicit unchanged-history merge and joint build. It is observed, not yet an imported dependency of current stage5.


After the frozen stage5 sources: metric_jets owns Jets/NormalPolynomial.lean and notes; ordinary_jets owns Local/GenericElimination.lean and notes; scalar_model owns GraphPencilKernel.lean, GraphNormalWeights.lean and notes (and may split general determinant-kernel lemmas into Local/PencilKernel.lean). Root owns forthcoming Local/PencilClearing.lean and notes for common-denominator scaling and actual substituted coefficient polynomials. These are live separate follow-on files, not part of the completed checks5 manifest.

Stage6 continued ownership: metric_jets additionally owns Jets/GramImmersion.lean and Jets/JointPolynomial.lean; ordinary_jets owns Local/ScalarJetRecovery.lean and Local/CoordinateFrame.lean; scalar_model owns GraphDimensions.lean. Each owns its matching interface/report notes. Root owns Local/GenericPencil.lean and Local/ResidualElimination.lean and their notes. These new paths do not replace any external module. GenericPencil uses constant model-normal weights and a fixed nonzero real normalization to put the model pencil into genuine ordinary two-jet polynomials; it then applies the published PolynomialRank theorem to that actual polynomial matrix. ResidualElimination translates the already proved ordinary derivative matching into the actual selected-row residual, without adding a kernel or local-rigidity hypothesis.

Dependency interface inputs for this continuation are fixed at main/coordinator33b5523dc4709e2c9c72c82eea97a9a23e98461c, globalizationd0e87820c7107d3a74c3ec3a73ec9d4941524bf9 and this session's checked37fbd3ce7daf313caaaa9b0e2ea2764056ac598a. The unchanged-history merge is documented in dependency-merge-stage6.json. This registration does not mark draft declarations as compiled; actual compiler and axiom evidence will be recorded separately in checks6.

Root additionally owns Local/FiniteJetConditions.lean and its interface/report: multiply the ordinary two-jet normal-pencil polynomial, the actual D-jet elimination polynomial, and the surviving metric-symbol coefficient after raising all three to one fixed order. The endpoint supplies selected-row rank and actual scalar D-jet span for every smooth comparison map on an open set of nonzero evaluations. No local-motion certificate or final target is assumed. The order and polynomial depend only on n; map-dependent claims use the standard actual jetAt API. Future local-motion/chart consumers remain separate declarations.

Next disjoint stage6 consumers: metric_jets owns Jets/LocalPolynomialEvaluation.lean and notes (actual local smoothness and open nonzero neighborhoods for ordinary jet polynomial evaluation); ordinary_jets owns Local/PolynomialMotion.lean and notes (coordinate inner-product/pullback bridge and actual motion from the fully constructed polynomial). These depend on the still-live root finite-condition source and must be validated after its source is fixed. scalar_model independently reviews newly published closed exceptional-fiber source at f4f8aeeda605291de79a59c6664b1d59e189883a in this session's own stage6-closed-fiber-review-scalar.md; no external source ownership is transferred or modified.

The provisional LocalPolynomialEvaluation scope is withdrawn before publication: Exceptional.contDiffOn_eval_jetAt already supplies the exact local smoothness theorem on actual primary jet coordinates (fixed blob2bfe998ef77fba3d97dea9d02f717d093ce538bf). Reuse that proof and its ordinary open-preimage corollary. Any local prototype is excluded from completed modules.

During stage6 CI, scalar_model owns the next Local/MaximalBadFiber.lean and notes, only if a fixed-source search confirms no existing exact wrapper: specialize the published combined bad-family theorem to N=n(n+1)/2-1, retaining the actual closed fiber, coordinate-relation/dimension bound and avoiding-map density/rank consequences. The newer external input f4f8aeeda605291de79a59c6664b1d59e189883a is read but not yet locally merged; this remains an uncompiled separate continuation. metric_jets reviews the existing external global assembly and rank bridge in this session's stage7-global-assembly-interface-review-metric.md without taking over any source. The still-active external FromCombinedAvoidance scope remains with its owner.

metric_jets additionally owns Local/PolynomialAtlas.lean and notes, an actual consumer of this team's constructed local polynomial and the fixed external chartTest-rank gluing endpoint. It must discharge all local-motion hypotheses by PolynomialMotion and leave only explicitly stated atlas coverage, full derivative rank and density of that polynomial's actual good points. It does not assert density of maps in strong Whitney topology. Source is separate from all external gluing/avoidance files and remains a draft pending fixed-dependency integration and compilation.

## Completed verification scope

All owned registered implementations through Local/MaximalBadFiber and Local/PolynomialAtlas are included in checked41e121db; actual root build6566 and2695-name transitive audit/full CI passed. The complete original theorem is proved at externaldc246270 with full CI6512/2461. Same three actual Astra-6.2 agents implemented and reviewed the distinct assigned modules. Full source identities, scope, failures and successful gates are in PHASE7.md and FULL_TARGET_VERIFIED.md. No pending mathematical/compiler task remains for the original target in that fixed full proof. Coordinator maintenance adoption and the documented foreign module-path collision remain separately owned organizational work.
