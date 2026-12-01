# Dense motion gluing and exceptional-symbol algebra

Session 20261201-1946-e4cbbadd; branch lean-global-gluing-20261201-1946-e4cbbadd.

- task_key: lean-dense-motion-gluing-and-exceptional-symbol
- task_type: implementation
- fixed coordination input: b52eb4c8b694dd35e5acd546be7b85e9e52b7b56
- observed main: c713617e4980869f8d6fe55b5250f2b26b25518d
- paper: 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1
- environment: Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842; no lake update.

## Actual team and ownership

The user requested three Astra-6.2 subagents. Three actual gpt-6.2-astra agents were started; they share this session and are not independent Danus sessions.

| Owner | Module | Scope |
| --- | --- | --- |
| /root/dense_derivative | GenericRigidity/Gluing/DenseDerivative.lean | Continuous derivative vanishes globally if zero on dense subset; local and global constancy |
| /root/derivative_frames | GenericRigidity/Gluing/Frames.lean | Reconstruction from bases/spanning derivative columns; continuity extends agreement and orthogonality |
| /root/exceptional_symbol | GenericRigidity/Exceptional/PolynomialSymbol.lean | Polynomial multiplication gives highest-order row independence, and if completed coefficient-map surjectivity |
| Root | GenericRigidity/Gluing/LocalToGlobal.lean, GlobalGluing.lean | Integrate dense local motions to a global motion, audit, bundle and own session logs |

All paths above are below gromov-generic-rigidity/lean. The corresponding interface and report files are owned in research/20261201-1946-e4cbbadd. Root owns workers/20261201-1946-e4cbbadd, global_memory/20261201-1946-e4cbbadd, and build/audit reports in research/20261201-1946-e4cbbadd. Only root commits and pushes.

## Proposed interfaces and prerequisites

Before cross-module use, fix exact Lean signatures in the corresponding *-interface.md files. Analytic input: standard C1/ContMDiff maps on a boundaryless real manifold, a dense subset, and vanishing of the actual derivative there. Output: zero derivative everywhere and pairwise constancy under PreconnectedSpace. Frame input: a finite basis of the target, corresponding image columns, and dense-set identities; output: unique reconstructed continuous linear map and extension of inner-product preservation. Assembly should expose all remaining derivative-frame hypotheses explicitly and not pretend to prove generic avoidance. The exceptional-symbol module starts with a nonzero finitely supported polynomial and proves injectivity in the coefficients of the linear factor; finite-dimensional duality can give surjectivity of the contracted highest-order coordinates. No competing ordinary Jet type is introduced.

Scope stays all smooth maps, fixed source, arbitrary comparison, global ambient motion, no compactness assumption. The actual stage theorems will be intermediate implications with their precise analytic hypotheses, not the full generic rigidity theorem. No transversality or semialgebraic codimension statement is assumed established.

## Coordination observations

Read the required rules in order, all Danus organization documents/templates, coordination README/COORDINATION/REUSE/blueprint, the full fixed English manuscript, latest coordinator SESSION/TASK/HANDOFF and plan, and session 20261201-1941-58c705c4 registration at origin/lean-jet-algebra-20261201-1941-58c705c4. That session owns Jets/Basic, Taylor, Metric, ScalarModel and JetAlgebra; we avoid them. Coordinator owns topology, Pullback, Statement, Congruence, shared root import, CI and blueprint; we avoid them. Historical revocations concern three earlier citation endpoints, not the present manuscript input. No fact-graph admission is claimed.

Registration is not a lock. Do not infer inactivity from silent records. Refresh remote branches before publication and reuse; preserve disputes and prior files. A public import bundle will be compiled directly, then through an isolated entry-point test. The coordinator retains the shared root import table; integration request will specify its one required import.

## Validation and delivery

Run pinned lake build each stage; audit all delivered declaration axioms for sorryAx/custom axioms, and separately review mathematical correspondence. No completed declaration may use sorry/admit/custom axioms. Build success alone is not proof of the entire manuscript. Store precise commits, actual logs, failures and next steps in HANDOFF. No shared blueprint completion flags will be edited by this session.

## Ownership and interface extensions during implementation

DenseDerivative's author also owns Gluing/DerivativeTransport.lean (actual first/second derivative transport and C1 regularity). Frames' author also owns Gluing/ManifoldFrames.lean (actual C3 chart derivatives and local reconstruction), preserving previous signatures. Root also owns Gluing/GlobalMotion.lean for the concrete geometric result. PolynomialSymbol's author also owns Exceptional/DenseNonvanishing.lean for the critical-zero chain argument for a fixed avoiding map. All accompanying interface/review notes remain in this session's research directory.

## Refreshed cooperation snapshot

Refreshed main is 53084a5a35f6f381ce21b4fe450ac3a037f0521d and coordination a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497. The coordinator's new foundation files were merged without changes. Sessions 20261201-1946-459fdc10 (Globalization/*), 20261201-1945-36fe445b (Global/DenseGluing), and 20261201-1946-1b6d799e (Glue/Frames) registered overlapping gluing ingredients in disjoint paths near the same time. Their registrations and current events were read. This session keeps its independently checked implementation, focuses its final contribution on actual manifold chart derivatives through the complete global-motion implication, and additionally supplies exceptional-symbol surjectivity and critical-chain density. The coordinator may compare/choose reusable results; no claim to their paths or declarations is made. No new dispute or revocation affecting these inputs was found at this refresh.

One integration qualification identified by two actual reviewers was that chartAt-based reconstruction alone did not accept arbitrary maximal-atlas charts as input. The author is extending the interface to arbitrary smooth OpenPartialHomeomorph charts with explicit atlas membership while retaining the v1 signatures. This is recorded as interface work, not an implicit assumption.

## Resumed continuation: exceptional jets and open avoidance

The user explicitly resumed this same session and requested continued work until the full formalization is complete or they stop it. The previous compiled checkpoint remains valid; its completed runtime state referred only to that past stage. The current runtime is active.

Main and coordination were refreshed to 1010705ba72f34279b16ed3fb4cb489eb26f80db. Related branches, latest worker TASK/HANDOFF/classified events and historical revocations were read. No relevant new revocation was found. Ordinary jet dependencies are merged unchanged with original parent history from 87df046f42e62460684752d3eba177b4ca66ab14 (code 051c0bf39cb3e888c8a4df2e1ee64739193cf2dc). Their ownership is not transferred.

New owned files and contracts:
- exceptional_symbol: Exceptional/PolynomialDescent.lean. A nonzero characteristic-zero multivariate polynomial admits a finite chain of nonzero partial derivatives ending at a nonzero constant. Each selected variable has maximal derivative order among the occurring variables of its chosen target component.
- dense_derivative: Exceptional/TotalDerivative.lean. Actual ordinary jets from the pinned Jets.Basic/Taylor API respect differentiation and ordering; a polynomial total derivative evaluates to the actual coordinate derivative along a smooth map. This closes a known gap in that dependency; it does not modify its modules.
- derivative_frames: Exceptional/AugmentedSymbol.lean. The already proved surjective highest-order block plus a nonzero low-order dR direction gives joint surjectivity of (dR,dD_iR), with rank n+1. Concrete coefficient specialization must keep the lower/highest-order roles explicit.
- root: Exceptional/AvoidanceOpenness.lean. For a fixed finite order, closed-fiber avoidance over a locally finite family of compact compatible chart blocks is open in the existing strong Whitney topology. This is an application of the fixed topology, not a redefinition. A derivative-tower representation is to be linked to ordinary finite jets explicitly.

All three are the same actual gpt-6.2-astra collaborators. Exact declaration types are frozen in module-specific interface notes before cross-use. Shared root, CI, topology, blueprint and other workers' modules remain untouched. Compiler checking, mathematical correspondence, final genericity, and pending coordinator import remain distinct.

### Continuation scopes after first new proofs compiled

- root additionally owns Exceptional/PolynomialBadSet.lean and ChartBadSet.lean: actual closed ordinary-jet fibers, density of the good locus from their avoidance on arbitrary open chart pieces, and the direct strong-open ordinary-jet version.
- exceptional_symbol additionally owns Exceptional/HighestOrderBlock.lean: identify derivatives of the actual total-derivative polynomial with the highest-order symbol, not a supplied block identity.
- derivative_frames additionally owns Exceptional/JetTower.lean: continuous linear ordinary-coordinate projection from genuine Fréchet derivative towers and its holonomic equality.
- dense_derivative additionally owns Exceptional/RegularLevel.lean: local finite-dimensional regular-level parametrization from the existing analysis implicit function theorem. Mathlib's manifold surjective-derivative-to-submersion implication remains a TODO; no such theorem is assumed.

All prior ownership is preserved. PolynomialSymbol gained only the compatible orderSymbolContraction_apply theorem, with author authorization; its previous definitions and statement types are unchanged.

### Refreshed coordination and next dimension modules

Refreshed main a0db9da (coordinator continuation), bridge695866c, dense-globalization6fb1fe4 and jet-kernel9d26a4e. Main changes were merged unchanged and consist of coordination/worker records. New coordinator Topology/JetConditions and OrdinaryJets mathematically overlap our already implemented AvoidanceOpenness/JetTower. The scopes are explicitly independent fixed-interface applications; neither worker changes the other's file. Our projection is identified with actual Jets.jetAt and transports arbitrary normed source/target coordinates. Reuse/consolidation belongs to the coordinator after publication.

- exceptional_symbol additionally owns Exceptional/RawCriticalDimension.lean: instantiate actual prolonged rank and regular-level Hausdorff dimension on the raw nonclosed critical locus. Closure is not silently substituted.
- dense_derivative additionally owns Exceptional/AlgebraicClosureDimension.lean: investigate the sufficient condition that every d+1-coordinate projection satisfies a nonzero polynomial relation; derive a Hausdorff bound for the closure if proved. The actual exceptional locus meeting that sufficient condition remains a separate algebraic dependence task.
- derivative_frames additionally owns Exceptional/RankDimension.lean: polynomial parametrizations of rank-deficient rectangular matrices by all other columns plus dependence coefficients, followed by a concrete Hausdorff upper bound; retain other workers' Rank closedness file untouched.

Build resource issue: an extra full JetAlgebra bundle build was interrupted with exit130 during unused field-theory dependencies, as concurrent default-thread Lean processes consumed resources. The required default library plus GlobalGluing target was then rebuilt successfully using LEAN_NUM_THREADS=2 (5916 jobs). The complete98-export axiom audit passed with direct pinned Lean -j1 and explicit package LEAN_PATH. All interrupted aggregate/audit invocations are distinguished from the successful checks; no Lean or mathlib version changed.

### Actual-rank bridge and assembled avoidance set

- derivative_frames additionally owns Exceptional/RankJet.lean and RankFrameBridge.lean: lift the matrix rank bound to actual ordinary jet coordinates, then translate first/second jet rank into the existing derivativeColumnsInChart spanning hypothesis. No assumed frame certificate substitutes for the actual jet calculation.
- exceptional_symbol additionally owns Exceptional/AlgebraicProjectionRelations.lean: establish polynomial relations for coordinate projections from explicit algebraic/rational parametrizations; this remains a separate task from the closure-dimension criterion.
- root additionally owns Exceptional/ChartAvoidanceSet.lean: finite unions of the actual closed critical fibers, the concrete map avoidance set, its strong openness at a common finite order, and open dense source good loci for every member. Mapping-space density is not asserted until a separate proof is available.

All interfaces are recorded before cross-use. These are additive new paths; ownership of all existing modules is unchanged. The single-target build queue is serialized because overlapping Lake/Lean import heaps can exceed the shared host memory. Interrupted resource-contended builds are retained as failures, not counted as validation.

### Collision discovered in actual remote code; own paths renamed

A fresh fetch revealed code commit 2da5153ec9c4065a5936a2aa0a63c81468de29e3 on lean-check-jet-bridges-20261201-1946-1b6d799e containing independent Exceptional/RegularLevel.lean and RankDimension.lean modules. Its HANDOFF remained the old registration, so the new code is the relevant evidence. We do not claim or overwrite those paths. Our as-yet unpublished modules are renamed to Exceptional/RegularFiberDimension.lean and Exceptional/MatrixRankDimension.lean. Their namespace GenericRigidity.Exceptional and theorem types are retained; all own dependent imports are updated. The earlier log rank-dimension-attempt2.log records a real passed build before this path-only rename, and the new path will be built again. Prior failed RegularLevel logs are retained as historical evidence. This is a compatibility correction, not a transfer of ownership.

### Concrete elimination and final analytic bridge

After checking all fetched remote trees for path collisions, new scopes are registered: exceptional_symbol owns Exceptional/JetEliminationChart.lean (concrete highest-coordinate split and rational polynomial-minor elimination); dense_derivative owns Exceptional/AlgebraicChartDimension.lean (compose the explicit algebraic/rational chart relation theorem with the proved ordinary-closure dimension criterion, including finite chart covers); derivative_frames owns Gluing/FromOrdinaryJets.lean (compose actual jet rank with the checked derivative-frame global gluing implication). Each interface is recorded before implementation. These intermediate statements do not supply mapping-space density, local metric rigidity, or the main theorem as assumptions disguised as definitions.

Root additionally owns Exceptional/CoordinateRelationProducts.lean, after all-remote path check. Its contract adds arbitrary finite free coordinates to HasCoordinateRelations and proves the corresponding closure-dimension bound. This supports source-variable incidence estimates without assuming a differentiable stratification or disguising map-space density as a hypothesis.

Dense derivative agent additionally owns Exceptional/FiniteMinorCover.lean (finite coordinate minor selection for a full-row-rank rectangular matrix, then the actual highest-order symbol patch cover). Frames agent additionally owns Exceptional/RelationParameterAvoidance.lean (a finite-dimensional parameter-recovery criterion using explicit polynomial coordinate relations, without a smooth stratification hypothesis). All-remote file checks were empty at registration. This is distinct from coordinator-owned global strong-topology ParametricAvoidance and does not claim that an actual global perturbation scheme is complete.

Root additionally owns Exceptional/ClosedCriticalDimension.lean after all-remote path check. It will compose the concrete finite high-coordinate minor cover, actual rational elimination charts, and proved closure criterion to bound the genuine closed critical fiber. The target is the same numerical bound as RawCriticalDimension, now for criticalBadFiber R (pderiv (a,α) R); no closure dimension is claimed until this file compiles and is audited.

### Stage5 extension after actual closed-critical proof checked

The actual ClosedCriticalDimension theorems passed a targeted pinned build; the next aggregate/axiom audit is still pending. Dense agent now owns Exceptional/JetAmbientDimension.lean (zero/first derivative slot injection and source-plus-bad-dimension strict inequality when q>0); exceptional agent owns Exceptional/FiniteBadFamily.lean and CombinedBadSet.lean (select finite critical family before all maps; combine its actual closed fiber with first/second rank deficiency); frames agent owns Exceptional/PolynomialImageRelations.lean (common relations for finite polynomial images and the actual rank-deficient ordinary jet fiber). Each path was checked absent across fetched remote trees and interfaces frozen before use. Coordinator-owned Taylor recovery/global approximation is preserved.

### Stage6 consumer interfaces registered before implementation

Frames agent owns Exceptional/TranslatedJetAvoidance.lean: for a differentiable base jet field b and closed exceptional coordinate relations at cutoff N-(n+1), prove dense avoidance by the explicit affine ordinary-jet family b(x)+Whitney.translateJet x a. Recovery is Whitney.translateJet (-x) (curry w-b(x)); no actual map-jet additivity or strong-topology one-block result is claimed. Those remain coordinator-owned. Dense agent owns Gluing/FromCombinedAvoidance.lean: define the actual combined chart-test avoidance set, prove its strong openness, and derive one global motion from its full-rank/source-density consequences plus local motion germs on the polynomial nonzero locus. Mapping-space density and local rigidity remain distinct inputs. Both use fixed compiled stage5 sources and unchanged published coordinator33b5523 interfaces.

Exceptional-symbol agent additionally owns Local/PencilDeterminant.lean: a general determinant linear form for one-column completions, its kernel equal to the original column span, and a polynomial-valued determinant consumer. The scope is pure generic pencil algebra; existing peer graph/model calculations, rational-Hessian substitution and local rigidity modules remain owned by their authors. Verify latest TASK/path availability before implementation.

Ownership correction before implementation: the tentative PencilDeterminant scope above is withdrawn. Reading the latest primary TASK revealed its prospective Local/PencilPolynomial owner even though the file is not yet published. No code was written or foreign module taken over. Exceptional agent instead owns Local/FinitePencilTests.lean, a narrow finite-dimensional dual-space consumer extracting exactly codim(H) independent tests from a family with common kernel H. It constructs no determinant, graph model or rational Hessian.

### Concrete compact-cover consumers

Root owns Gluing/CombinedWhitneyAssembly.lean: consume coordinator CompactChartCover.isOpen_dense_derivativesInChart_of_local with the actual ordinary-jet readout of the selected combined bad fibers. The single-block supported approximation premise remains explicit until the coordinator-owned TaylorIncidence/one-block construction is published. Dense agent owns Gluing/NonemptyChartCover.lean: prune empty cover blocks by the subtype of nonempty blocks and expose genuine ChartTests, preserving countability/local finiteness/interior coverage, including the empty source. These are consumers of the fixed definitions, not changes to topology, shared root, or one-block ownership.

## Stage7-8 independent full assembly (completed local proof)

Owned additions: Gluing/NonemptyChartCover.lean (dense_derivative), Gluing/CombinedWhitneyAssembly.lean (root), Exceptional/CombinedDensity.lean (derivative_frames), Gluing/MetricRigidity.lean (dense_derivative); all beneath lean/GenericRigidity/. Interfaces are fixed to own2c32fce and peer aa6ab8886b787f918e81f3fd9cf4bbb1be43c164. The constant-chain consumer proves strong openness and density of the exact combined fiber from its actual coordinate relations, using the existing supported Taylor family. The final declaration GenericRigidity.Gluing.genericMetricRigidity (n q : ℕ) (M : Type*) has exactly the old manifold instances and conclusion GenericMetricRigidity n q M, with no final-goal premise. Its maximal helper receives Local.HasDenseLocalMotionPolynomial and the final theorem supplies that premise from the proved graph model. Explicit order lifting and one fixed chain preserve actual charts and all quantifiers. All four additions passed the ordinary default build and full axiom audit before environment loss. Subsequent GitHub reconstruction recovered exact source bytes; independent published CI remains a separate gate.


## Final target completion and handoff

2026-12-01T16:08:11Z: GenericRigidity.Gluing.genericMetricRigidity proves the unchanged full target at 6594ff332b77f2981d3176f32e38acd68c31c397. The ordinary entry passes pinned remote CI 46685638161: 6448 build jobs and 2553 audited declarations in 160 modules. The final proof has no unresolved mathematical input. See PHASE8.md and ci-stage8-evidence.json for exact scope, source identity, actual failures, evidence limits, and the separate within-session semantic-review versus Danus-admission status. Runtime is completed; coordinator merge and blueprint linkage are recorded in the current HANDOFF.
