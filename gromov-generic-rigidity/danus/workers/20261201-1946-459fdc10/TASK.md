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
