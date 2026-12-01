# Dense local motions and global continuation

Session: 20261201-1946-459fdc10; task_key: lean-dense-motion-globalization; task_type: implementation.
Branch: lean-dense-globalization-20261201-1946-459fdc10. Fixed code input: b52eb4c8b694dd35e5acd546be7b85e9e52b7b56. Main observed: c713617e4980869f8d6fe55b5250f2b26b25518d.
Paper: commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1.
Environment: Lean 4.36.0; mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Do not run lake update.

## Scope

Implement the analytic and linear-algebraic ingredients of Section 4, paragraph Extending the motion, and the derivative identities it uses from Section 3. The complete fixed manuscript and its proof dependencies were read. The input is a dense set of points where actual local Euclidean motions exist, together with everywhere-spanning first/second derivative vectors; proving that those inputs hold generically remains separate. No Whitney topology or main theorem definition is owned here. The eventual global theorem must allow a noncompact boundaryless connected smooth source and one arbitrary smooth comparison map. Euclidean coordinate lemmas are intermediate statements and will be labelled as such.

## File ownership and three Astra-6.2 tasks

1. /root/frame_extension: lean/GenericRigidity/Globalization/Frames.lean. Basis/subset selection from spanning finite derivative columns; uniqueness and reconstruction of linear maps; smooth/continuous field expressions from a local invertible frame. Exact signatures in research/20261201-1946-459fdc10/frames-interface.md, report in frames-report.md.
2. /root/dense_constancy: lean/GenericRigidity/Globalization/DenseConstancy.lean. Extend derivative-zero identities from a dense set for C1 maps, then constancy on preconnected open coordinate sets; manifold-friendly locality and empty-source handling where possible. Signatures/report in dense-interface.md and dense-report.md.
3. /root/motion_derivatives: lean/GenericRigidity/Globalization/MotionDerivatives.lean. First/second derivative transport for actual local affine isometries, recovery of a constant linear map from an invertible derivative frame, and dense extension of orthogonality. Signatures/report in motion-interface.md and motion-report.md.
4. Root: lean/GenericRigidity/Globalization.lean public import bundle and lean/GenericRigidity/Globalization/GlobalMotion.lean for integration; this session's records, review, build/axiom evidence, and proposed import patch.

All agents are actual collaborators in this session, not fabricated external reviewers. Root alone commits and pushes. Shared files GenericRigidity.lean, COORDINATION.md, CI/scripts, blueprint, Topology, Pullback, Statement and Congruence remain owned by the coordinator. New modules will be checked through a temporary isolated root import during pinned lake build; the final import-table change is proposed for coordinator integration, not committed as an overwrite.

## Declaration contract before cross-dependency

Each task records exact Lean declaration types and required library prerequisites before another task uses them. Prefer mathlib linear/continuous linear maps, ContinuousLinearEquiv, basis, fderiv/iteratedFDeriv, ContDiff/ContMDiff and LinearIsometryEquiv. Do not encode the desired conclusion as a hypothesis or invent proof-specific axioms. If an abstraction assumes a supplied frame, explicitly identify the missing construction from derivatives. Shared interface changes require an append-only reason and compatibility note in this session's research files.

## Coordination check

At registration, main c713617e4980869f8d6fe55b5250f2b26b25518d, coordination b52eb4c8b694dd35e5acd546be7b85e9e52b7b56, and jet-algebra branch a2488461f43b62c09441d23c3ae534f42e13ccae were read. Coordinator 20261201-1931-3f6a109a owns topology/pullback/statement/congruence/CI. Session 20261201-1941-58c705c4 owns ordinary jets, metric polynomials and scalar model. No observed registration owns these Globalization files. Session silence is not grounds to take over any path. Current classified records and historical revocation log were checked; the three listed old revocations concern citation endpoints, not a new gluing theorem. Refresh main/coordination and related logs before each publication or reuse.

## Acceptance

Actual pinned compilation and axiom audit, no sorry/admit/custom axiom in completed declarations. Record separately machine checking and correspondence with the manuscript. Do not mark the full global gluing lemma complete while the local frame construction or manifold patching is open. Do not mark main theorem proved. Preserve all unresolved gaps, failed proof routes and exact next steps. Only owned paths may be staged and no force pushes.

## Scope refinement after concurrent registrations

The next refresh discovered independent registrations 20261201-1946-e4cbbadd at 278775d8f0e04f8ef6f572d5245985cd879b52a5 and 20261201-1945-36fe445b at c34d7effa795384f67bf4e43f05e2650d6d00206. Both include dense-gluing ingredients in different owned paths. Their registrations and classified plan records were read. This session keeps its distinct Globalization directory as an explicitly independent implementation and verification of the complete dense-motion continuation implication. No competing path is taken over, and no uncompiled result of those sessions is used. The coordinator may select or consolidate APIs after comparing fixed compiled statements. The exceptional-polynomial work of e4cbbadd is complementary and remains theirs.

After the first integrated theorem compiled, all three peer readers noticed that the preferred chart formulation might require a bridge from the manuscript's chosen cover charts. /root/motion_derivatives additionally owns GenericRigidity/Globalization/ChartGluing.lean, implementing supplied smooth charts and a compatible-atlas corollary. Its exact contracts are appended to motion-interface.md. Root alone will add it to this session's Globalization.lean bundle. This does not modify the shared entry table.

## Resumed sustained work: local motion and generic rank transfer

The user explicitly requests continued work until full formalization or a stop instruction. Previous completed state referred to the conditional-gluing checkpoint, not the whole objective. Runtime is active. The same session/branch retains all prior results and appends new evidence.

Refreshed main8329c57d82e55c8982d2005d97825b64ce93c8c4, coordination1010705ba72f34279b16ed3fb4cb489eb26f80db, jet-algebra87df046, global-gluing31fd3c8, jet-kernel-gluing e31ed87, topology-reduction8329c57 and bridge dd31e29. Latest TASK/HANDOFFs were compared. Universal relations/minimal derivatives already belong to the jet-algebra group; total derivatives, polynomial descent and avoidance openness belong to e4cbbadd; topology/projection/padding belongs to the new coordinator session2019-bf24bf23. No path in those areas is taken over. The shared coordinator foundation code is merged unchanged here to make current APIs available.

Three actual new gpt-6.2-astra agents work on complementary Section3 and finite-kernel transfer inputs:
- /root/local_orthogonality owns lean/GenericRigidity/Local/Orthogonality.lean and orthogonality-interface.md/report.md in this session research directory. Prove that a constant affine relation preserving tangent Gram data has orthogonal linear part when first/second derivative columns span everywhere. Use actual differentiated metric identities and Hessian symmetry, not a certificate of orthogonality.
- /root/local_coefficients owns lean/GenericRigidity/Local/CoefficientConstancy.lean and coefficients-interface.md/report.md. A differentiable coefficient field matching actual derivatives of f,g through order3 has zero derivative under the spanning hypothesis; on preconnected open sets obtain constant affine coefficients.
- /root/polynomial_rank owns lean/GenericRigidity/Local/PolynomialRank.lean and polynomial-rank-interface.md/report.md. From a model matrix's rank choose an actual nonzero polynomial minor and prove rank persistence; with kernel inclusion/independence obtain exact generic kernel span. Polynomial/rational/model-realization hypotheses remain distinguished.
- Root owns lean/GenericRigidity/Local/FromJets.lean and LocalRigidity.lean public bundle, plus integration/review/session records. Root composes pointwise 3-jet linear matching with real frame construction, coefficient constancy and metric orthogonality to produce actual local motion germs. The subsequent local-jet algebra must prove the pointwise matching input; the full theorem is not assumed.

Namespace for these new modules: GenericRigidity.LocalRigidity. Exact signatures are frozen in corresponding interface notes before consumption. Existing Globalization modules, other groups' files and coordinator-owned import/CI/blueprint remain preserved. Root handles git operations, publishes checkpoints, reassigns further open proofs, and does not terminate at module milestones.

## Continuous follow-on ownership after the first local proofs

The same three agents continue without ending the stage. Latest jet-kernel branch 9d26a4e explicitly leaves general E_f elimination and row equivalence open; its new SmoothCoordinates, SmoothResidual, GraphGeometry and JetCongruence ownership was read. Root does not alter those modules.

- local_coefficients additionally owns `lean/GenericRigidity/Local/SpanningNeighborhood.lean` and spanning-interface/report notes: use a finite independent subfamily to prove the actual spanning condition persists near a point, then specialize to first/second derivatives.
- local_orthogonality additionally owns `lean/GenericRigidity/Local/MetricSecondOrder.lean` and metric-second-order-interface/report notes: derive the genuine Koszul second/first inner-product identity from differentiated tangent Gram functions and transfer it across metric equality.
- polynomial_rank additionally owns `lean/GenericRigidity/Local/RowElimination.lean` and row-elimination-interface/report notes: normalize a full-rank column matrix using a selected invertible square block; prove the residual/kernel equivalence and an actual cleared polynomial formula. Model geometry and jet prolongation remain with their registered owners.

Registration/unchanged-foundation merge was published as 6fb1fe4aab0981b4e6c2e67a4199220dd0b5a970. Draft integration PR is https://github.com/2500223210-max/Research-log-/pull/4. These are active ownership notes, not completion claims.

## Further explicit interfaces and owned paths

Root additionally owns Local/Charts.lean (shared pullback to genuine chart Gram equality and local/global motion wrappers; compiled stage3), Local/HessianRecovery.lean (normal-Hessian representative plus constructed tangent lift gives ordinary first/second matching), their interface/report notes, and this session's evidence.

The same active agents additionally own the following new paths and their matching named interface/report notes under this session's research directory:
- local_coefficients: Local/ScalarToVector.lean, Local/HessianPencil.lean, Local/JetCoordinateEquiv.lean, Local/OrdinaryToWord.lean. Actual scalar finite-word jet span to one vector CLM; independent weighted-pencil polynomial calculation; explicit equivalence between the two published ordinary-jet representations; actual ordinary-jet to word-jet span transfer.
- local_orthogonality: Local/TangentVariation.lean, Local/ComponentVariation.lean, Local/MetricVariationJets.lean, Local/PurePowerJets.lean, Local/MetricSymbolTests.lean. Construct inverse-Gram tangent lift and canonical correction, compute genuine tangent/component variations and all spatial jets, and evaluate the pure-power principal-order tests.
- polynomial_rank: Local/PolynomialProlongation.lean, Local/TruncatedRowEquivalence.lean in addition to RowElimination.lean. Actual polynomial entries of the cleared prolonged residual on factorial-normalized Taylor jets; the truncated quotient unit argument and genuine row-system equivalence at the model.

Coordination refresh: main a0db9dac09ea6ec01172ec5395abc9c8d91689c9, coordinator1010705, primary jet-algebra3d1c9bc24f120f00d380fc9cc2269d733cef6851 (codef4e0ff83), alternate jet-kernel9d26a4e704ec726d140f9ba49c6787352cdd5aaf, exceptional15ed2eb5d778726e734607acadde9fc5968a54e3. Their latest TASK/HANDOFF and new scopes were read. Coordinator now owns Pullback/Coordinates and Local/MetricVariation; primary jet group owns Jets/MetricVariation, Jets/MetricSymbol, GraphPencil, Local/JetElimination and Local/KernelTransfer. Mathematical overlap with some independent LocalRigidity proofs is explicitly acknowledged. No external path is taken over or edited, and no unpublished external proof is assumed. The coordinator may reuse/consolidate the distinct fixed implementations.

The primary pipeline uses Jets.Basic/Taylor with Finsupp indices. PolynomialProlongation uses the independent Ordinary function-index representation; JetCoordinateEquiv explicitly proves the required representation equivalence. Frozen dependency blobs before reuse: primary Basic a3f92886e01930d941024dcdd94ed2e1181cb58d, Taylor9cccd070cd09b31dce4a2196c78b13b85812469a from87df046; alternate Ordinary37a7f08d7838531001e02b42a16f01e1d01c742d from9d26a4e. The dependency authors retain ownership. Before aggregate consumption, root will merge their published history unchanged and run a combined entry build.

## Stage4 checked and stage5 active interfaces

Stage3 published at 2de01dfff17effe4b5418341a715c36493f83d73; all14 owned remote source blobs were checked against the compiled manifest. Published dependency histories were merged unchanged at056a4f2 (primary3d1c9bc) and13559c5 (alternative9d26a4e); every incoming path equals its dependency parent. The stage4 own16 new modules and135 new declarations are fixed by sources-stage4.json; the actual default-entry build passed6052 jobs and the full own193-name axiom audit passed. The shared root entry is changed only in an isolated validation copy.

Additional explicit ownership: local_orthogonality owns Local/RelationSymbol.lean (checked) and Local/PolynomialRelationSymbol.lean (active actual polynomial identity adapter); polynomial_rank owns Local/ModelResidualTranslation.lean (checked) and Local/ModelPivot.lean (active actual independent-column pivot selection and graph instantiation). Root owns Local/OrdinaryRigidity.lean (checked) and Local/NormalHessianSpace.lean (active generic canonical normal-range/component-span adapter), plus corresponding interface/report files. Signature contracts precede dependent use; the live files are excluded from the completed stage4 manifest.

Refreshed main/coordinator33b5523, primary6b48a4bf22553b5d2850da9a9f2e81b687981bb1 and alternate854be95577608ffec3be1871f5e45bb92e232de8 have new published proofs. Their current SESSION/TASK/HANDOFF and classified records were read; the legacy revoked records are unchanged literature endpoints. The primary now owns Local/ProlongedElimination, Local/PencilPolynomial, Jets/HessianSymbol, Jets/GramHessian and GraphNormal. The alternative owns Algebra/ModelKernelSpan, EuclideanModel, PrimaryModelKernel, PrimaryModelSpan and new parameter/readout adapters. All these paths remain theirs. This session's differently named LocalRigidity implementations and cross-API assembly are explicit independent work, not a takeover. New foreign code is not treated as a dependency of stage4 merely because it was observed.
