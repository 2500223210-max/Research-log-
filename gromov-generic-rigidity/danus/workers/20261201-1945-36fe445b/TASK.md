# Complementary Lean implementation

Session: 20261201-1945-36fe445b. Task key: `lean-ordinary-jet-scalar-kernel-dense-gluing`.
Main observed: `c713617e4980869f8d6fe55b5250f2b26b25518d`.
Coordination branch/base: `lean-formalization-20261201` / `b52eb4c8b694dd35e5acd546be7b85e9e52b7b56`.
Implementation branch: `lean-jet-kernel-gluing-20261201-1945-36fe445b`.
Paper: `98f2a08cd9771f65dffec2af562e912dc3ec6385`, blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1` (hash checked locally; complete text read).
Lean 4.36.0, mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; no lake update.

## Ownership

Three actual gpt-6.2-astra subagents are requested for this session. They will share this session's branch and registration, without impersonating separate reviewers.

- ordinary_jets: `lean/GenericRigidity/Jets/Ordinary.lean`; corresponding notes under this session's research/ordinary-jets/.
- scalar_kernel: `lean/GenericRigidity/Algebra/ScalarModel.lean`; notes under research/scalar-kernel/.
- dense_gluing: `lean/GenericRigidity/Global/DenseGluing.lean`; notes under research/dense-gluing/.
- root: `lean/GenericRigidity/Complementary.lean`, optionally `lean/GenericRigidity/Jets/MetricPolynomial.lean`, this session's records and research/checks/.

All paths are relative to gromov-generic-rigidity. No ownership of existing Topology, Pullback, Statement, Congruence, root GenericRigidity.lean, CI or blueprint. The coordinator owns integration imports. This team will provide an importable aggregate and exact integration request in HANDOFF, and will build both the default library and the new aggregate. A pending root import will remain explicitly pending.

## Interface version 0: expected declarations, before implementation

1. Ordinary coordinate jets: finite multi-indices `alpha : Fin n -> Nat` with total degree <= s; ordinary derivative data, with factorial-normalized Taylor coefficients in standard `MvPolynomial`. Expected lemmas: finite representation and coordinate projection, exact Taylor coefficient recovery and injectivity, then derivative/Taylor realization as supported by actual mathlib APIs. A formal coefficient identity is not yet smooth derivative realization. Keep these distinctions explicit. No dependencies on shared topology.
2. Scalar model: use standard `MvPolynomial` on variables x_i, A, B and standard polynomial partial derivatives, or explicitly documented coefficient diagonalization before the bridge is proved. Expected identities: on multiaffine monomials, the actual operator `2 sum x_i*x_j*partial_i*partial_j - sum A*x_i*partial_A*partial_i + A*B*partial_A*partial_B` has eigenvalue `d*(d-1)-a*d+a*b`; zero-eigenvalue classification and finite-dimensional kernel statement. Do not present a diagonal surrogate as the differential operator without proving the bridge.
3. Dense gluing: standard normed-space/manifold calculus and continuity. Expected bridge: a C1 map whose derivative vanishes on a dense set has zero derivative everywhere and is constant on a preconnected domain; agreement of continuous local frame fields on a dense subset extends globally. Clearly distinguish these general tools from construction of derivative frames and the full global-motion theorem.
4. Root metric-polynomial task, if time permits: universal finite Leibniz formula in ordinary jet coordinates, with explicit source-order bounds and polynomial evaluation; no claim of algebraic dependence/minimality until proved.

Each agent must freeze precise Lean declaration types and prerequisites in its own notes before making dependent implementations. Interface changes are versioned in these notes. Initial signatures above are intended scopes, not assumptions or completed facts.

## Collaboration review

Read latest main/coordination refs, all required rules, coordinator SESSION/TASK/HANDOFF, coordinator plan events, article handoff, and revocation logs on 2026-12-01. New fact revocation log is absent; legacy revocations concern three older bibliographic endpoints. No currently registered Lean owner claims these new modules. Historic STATUS is not a live progress report. Registration is not a lock and silence never transfers ownership.

## Acceptance and limits

Real pinned compilation, axiom inspection, and paper correspondence are recorded separately. No sorry/admit/custom axioms in completed code. Preserve n >= 2, all target dimensions, arbitrary smooth comparison maps, noncompact sources, and strong Whitney scope in any claimed contribution to the final target. Intermediate algebra and calculus lemmas may be more general, but are not the final theorem. We will not alter old papers or old research directories.

## Stage 2 ownership and input freeze

Stage 1 code is frozen for publication and cross-review. Its code hashes are recorded in checks/stage1-checked.json. The following complementary extensions are assigned to the same actual agents, using the compiled stage-1 declarations as inputs. Their exact Lean types must be frozen in each new notes directory before implementation.

- ordinary_jets additionally owns `lean/GenericRigidity/Jets/FiniteDeterminacy.lean` and `research/20261201-1945-36fe445b/finite-determinacy/`: degree-bounded real polynomial determination from partial derivatives through that degree at an arbitrary marked point; specialize toward the D=n+2 model scalar jet argument. No assumption that a finite jet already satisfies the full polynomial equations.
- scalar_kernel additionally owns `lean/GenericRigidity/Algebra/ScalarDimension.lean` and `research/20261201-1945-36fe445b/scalar-dimension/`: compute the exact cardinality of admitted graph exponents and finrank of the already proved polynomial solution space, including k=0 and k=1.
- dense_gluing additionally owns `lean/GenericRigidity/Global/FrameFields.lean` and `research/20261201-1945-36fe445b/frame-fields/`: construct C1 local fields C composed with B inverse for invertible frames, prove cancellation against local linear isometries, and use the stage-1 gluing theorem. Selection of actual derivative columns must remain a separate premise unless implemented.
- root retains metric polynomial and aggregate ownership. A further standard finite-coordinate identification may be added after freezing its interface in metric-polynomial/INTERFACE.md.

The refreshed integration branch a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497 was merged without modifying the coordinator-owned modules. Its latest handoff and ownership were read. The project build plus Complementary target passed together (5894 jobs).

Root additionally owns `lean/GenericRigidity/Jets/MetricJet.lean` and `research/20261201-1945-36fe445b/metric-jet/` in stage 2. It connects the fixed bounded formal coordinate ring to the existing finite OrdinaryJet coordinates. Exact types and nonclaims are frozen in metric-jet/INTERFACE.md.

Stage-2 completion extension: scalar_kernel additionally owns `lean/GenericRigidity/Algebra/FiniteJetKernel.lean` and `research/20261201-1945-36fe445b/finite-jet-kernel/`. Using frozen FiniteDeterminacy and ScalarDimension, prove the linear finite-jet kernel form and its exact N+1 dimension. Define the tested subspace by the actual truncated graph residual equations on the unique Taylor representative; do not define it by the desired solution-space equality. Freeze the exact linear maps and prerequisites before implementation. General-jet E_f rank transfer and arbitrary smooth representative invariance remain independent obligations.

## Concurrent-interface adjustment

Read newly visible concurrent registrations and events at refs recorded in checks/NAMESPACE_MIGRATION.md and finite-determinacy/CONCURRENT_INTERFACES.md. Overlapping mathematical work is explicitly maintained as independent implementation, not a takeover. Namespace-only migration of our own colliding declarations is specified in NAMESPACE_MIGRATION.md before edits. No other branch source or shared import table is changed.

## Stage 3: active analytic/model bridges

User explicitly instructed sustained work until the full formalization is complete or a stop instruction. Checkpoints are progress records only. Current published input is e31ed878fe9fcc406a344d02ff1ff1c6155f3de1, with the migrated namespaces. Main 8329c57 adds coordinator continuation 20261201-2019-bf24bf23; its full new registration and events were read, and its topology/projection/product/target-reduction ownership is respected. Coordination remains 1010705.

- ordinary_jets owns new `lean/GenericRigidity/Jets/SmoothCoordinates.lean` and `research/20261201-1945-36fe445b/smooth-coordinates/`: genuine fderiv/coordinatePartial identification, smoothness, actual mixed derivative symmetry and ordinary jet extraction from smooth maps.
- scalar_kernel owns new `lean/GenericRigidity/Algebra/SmoothResidual.lean` and `research/20261201-1945-36fe445b/smooth-residual/`: actual variable-coefficient graph differential residual on smooth functions, dependence on the ordinary D-jet and exact agreement with the canonical polynomial residual.
- dense_gluing owns new `lean/GenericRigidity/Algebra/GraphGeometry.lean` and `research/20261201-1945-36fe445b/graph-geometry/`: explicit graph component polynomials and actual evaluated first/second derivative independence at all ones, including empty vertical list k=0.
- root owns new `lean/GenericRigidity/Jets/JetCongruence.lean` and `research/20261201-1945-36fe445b/jet-congruence/`: equality of all actual partial words through a finite order, its algebra and preservation under multiplication by smooth coefficients. Root continues to own the aggregate and session records.

The full paper proofs and their prerequisites are read for these bridges. Exact interfaces are written before implementation. The generic E_f elimination and row equivalence remain distinct obligations; no declaration will assume the target theorem. Frozen stage-2 module files are not changed without a new compatibility record.

Stage-3 extensions, after the preceding core compiled: ordinary_jets additionally owns `Jets/SmoothMetric.lean` and own research/smooth-metric/ to identify this session's formal metric polynomial map with actual smooth derivative-product metrics; root additionally owns `Algebra/RowElimination.lean` and own research/row-elimination/ to prove the abstract block row-system factorization. Interfaces are frozen before source implementation. No coordinator-owned module changes.

## Current coordinator API selection and further owned bridges

Main a0db9dac09ea6ec01172ec5395abc9c8d91689c9 was fetched; its full changed coordinator registration, events and COORDINATION.md were read and merged unchanged. The coordinator selects session58c705c4's Finsupp ordinary jets for the primary pipeline. This session retains its checked independent model proofs and will supply an explicit linear equivalence, rather than silently replacing the selected definitions.

Minimal foreign dependencies reviewed completely by ordinary_jets: at 87df046f42e62460684752d3eba177b4ca66ab14, Jets/Basic.lean blob a3f92886e01930d941024dcdd94ed2e1181cb58d and Jets/Taylor.lean blob9cccd070cd09b31dce4a2196c78b13b85812469a. These immutable sources will be incorporated by an ordinary merge preserving their author history; no foreign file is edited or reassigned. Other files carried by that merge are not treated as new proof inputs merely because they exist in the checkout. Existing root entry remains coordinator-owned.

- ordinary_jets additionally owns `Jets/PullbackCoordinates.lean` (flat finite-jet adapter only; general chart pullback identity belongs to coordinator Pullback/Coordinates) and `Jets/PrimaryAdapter.lean`, plus notes pullback-coordinates/ and primary-adapter/. The latter maps primary Finsupp jets linearly to this session's bounded coordinate arrays, with factorial/Taylor/actual extraction compatibility; exact interface is frozen before coding.
- scalar_kernel additionally owns `Jets/LocalGerms.lean` and `Algebra/ModelElimination.lean`, plus local-germs/ and model-elimination/: actual chart-neighborhood smooth extension and local residual compatibility, then the explicit selected-row model elimination and its prolonged kernel. General arbitrary-map rational prolongation stays with58c.
- dense_gluing additionally owns `Jets/MatrixVanishing.lean` and matrix-vanishing/: a smooth locally invertible row system preserves finite derivative vanishing, with no global smooth inverse assumption.

The abstract RowElimination module and the checked independent graph model are used only through their fixed-source statements. No extra graph/pencil or generic-jet calculus extension is claimed here after the coordinator's allocation. The exact graph model endpoint and generic matrix lemma will connect through the primary-jet adapter.


## Stage 3 checked snapshot and stage 4 continuation

The stage3 manifest freezes twenty mathematical modules plus Complementary. The current SmoothMetric path is `Jets/Ordinary/SmoothMetric.lean`; old `Jets/SmoothMetric.lean` in this TASK is historical and was never published by us. This avoids a live foreign-owned path with no declaration or proof-content change. The current aggregate/default-entry builds and347-name audit passed; sources introduced after that freeze are not covered until the next manifest.

- scalar_kernel owns new `Algebra/ModelKernelSpan.lean` and model-kernel-span/: identify the exact affine graph jet generators, independence and span of the actual E_F kernel; then `Algebra/EuclideanModel.lean` and euclidean-model/: actual bundled Euclidean graph, derivative injection and exact target dimension. These are fixed explicit-model wrappers, not generic rank/pencil work.
- dense_gluing owns new `Algebra/PrimaryModelKernel.lean`, `Algebra/PrimaryModelSpan.lean` and primary-model-kernel/, primary-model-span/: transport actual model residuals, their kernel, local analytic equality and explicit affine generators to the coordinator-selected Finsupp API. Also conducts an independent fixed-source topology/statement review in own records; this grants no ownership of shared definitions.
- ordinary_jets owns new `Jets/MetricCompatibility.lean`, `Jets/PrimaryPullback.lean` and metric-compatibility/, primary-pullback/: prove equality of both finite metric polynomials after variable renaming, then the primary actual bundled pullback derivative and arbitrary-comparison consequence. No general manifold chart file is taken over.

Interfaces are frozen in each notes directory before code dependencies. Exactly the same three actual Astra-6.2 agents remain in use. Root retains publication, aggregate and own records. Full formalization is not complete; the user's instruction requires continuing beyond this checkpoint.


Further finite-parameter adapter scope, frozen before implementation: ordinary_jets owns `Jets/PolynomialParameters.lean` and polynomial-parameters/, for the genuine joint-smooth Taylor family and its fixed-center jet evaluation as a continuous linear equivalence. dense_gluing owns `Jets/JetEvaluation.lean` and jet-evaluation/, for the affine evaluation around an arbitrary smooth background and actual parameter-derivative right inverse. These are finite-dimensional analytic interfaces only; no generic avoidance, strong-topology perturbation or transversality theorem is assumed proved. They do not edit the coordinator's CompactPerturbation or ParametricAvoidance.


## Current actual-entry checkpoint and next owned interfaces

Stage4 fixes37 own source files and466 named public declarations. Coordinator33b5523 is now main/coordination and was merged unchanged; its root imports our aggregate. The actual default entry and whole-project audit passed. Root additionally owns Algebra/ModelCoefficientEquiv.lean and model-coefficients/ for the actual coefficient LinearEquiv and ∃! jet coefficients. scalar_kernel additionally owns Algebra/CanonicalModel.lean, EuclideanSourceModel.lean, ModelWitness.lean and corresponding notes, constructing the full n≥2 standard-Euclidean explicit witness. ordinary_jets additionally owns Jets/PolynomialTrivialization.lean and CoordinatorTaylorAdapter.lean with their notes. dense_gluing additionally owns Jets/BadParameterImage.lean and Exceptional/SaturationClosure.lean with their notes. Precise prior interfaces are recorded before dependent use.

Next-stage scopes, not included in the stage4 manifest:
- scalar_kernel owns Algebra/ModelSpecialization.lean and model-specialization/: explicit specialization of the newly published primary Local/JetElimination to the fixed graph, with actual row/column labels and derived pivot invertibility. Its first dependency is exact primary commit833c2b9c16526a78200609a5dd4a2cb609429310; it is initially compiled in an isolated byte-exact overlay and not yet adopted by the main project. Other workers retain their ModelPivot/polynomial prolongation files.
- dense_gluing owns Exceptional/RegularZeroCover.lean and regular-zero-cover/: the finite regular-piece cover of a polynomial zero locus from a genuine derivative descent; no closure codimension claim. It also owns Global/ScalarRegularLocus.lean and Global/ScalarRigidity.lean plus scalar-rigidity/ for the q=1 conditional dense-regular-locus and global motion consequence of actual derivative-span hypotheses.
- ordinary_jets owns Local/ScalarTarget.lean, Local/ScalarManifold.lean and scalar-target/, scalar-manifold/: actual local signed motion at regular points for real scalar targets, including compatible manifold charts. This is a labelled scalar-target branch, not a replacement for the full n,q theorem.

Root maintains all publication/review records. No other session's implementation is modified. Internal different-author reviews retain their exact scope and do not masquerade as outside-session verification.

### Active Stage5 exact ownership after Stage4 publication

ordinary_jets owns Algebra/PrimaryScalarGerm.lean and Jets/ScalarParameterAvoidance.lean plus primary-scalar-germ/ and scalar-parameter-avoidance/ notes. scalar_kernel owns Algebra/PrimaryRowEquiv.lean, PrimaryEliminatedKernel.lean, PrimaryModelComparison.lean plus their exact interface/review notes. dense_gluing owns Global/EuclideanScalarRigidity.lean, Jets/ScalarCriticalJet.lean, Global/ScalarJetRigidity.lean and their notes. Root owns Complementary import aggregation and its own validation/registration/publication files. Stage4 remains fixed by its checked manifest.

Primary37fbd3c is merged unchanged for Local/JetElimination and the actual numerical evaluatedProlongation API. Its GenericElimination, NormalPolynomial, GraphPencilKernel and PencilClearing work remains its owners'. e4 RankJet/RankFrameBridge/RankDimension are not taken over. Our scalar coordinate splitting and its adapters use the true primary coordinates; they do not claim general critical-set closure dimension or replace the target topology.

Root additionally owns Global/ScalarJetOpenness.lean and Global/ScalarGenericRigidity.lean, with scalar-generic-rigidity/INTERFACE.md fixing exact types before implementation. These specialize the unchanged topology to the actual q=1 main specification; no general q claim. Pending compilation.

## Stage5 final ownership and checked scope

The final56-file list in checks/stage5-checked.json is the explicit owned implementation manifest. ordinary_jets additionally owns Jets/ScalarSupportedAvoidance.lean and Jets/HessianRowExpansion.lean; dense_gluing additionally owns Global/ScalarJetInvariance.lean. Their exact interfaces preceded use and the default entry now compiles them. Root ScalarJetOpenness/ScalarGenericRigidity are no longer pending: complete q=1 specification,6546-job entry,2655-declaration full audit. Generalq is still active. New independent reviews stay under this session's candidate-local-review, candidate-topology-review, candidate-global-review and general-avoidance-review. Proposed isolated fixes for foreign candidate sources are review artifacts only and do not transfer module ownership.
