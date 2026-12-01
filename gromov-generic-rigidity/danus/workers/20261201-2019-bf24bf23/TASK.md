# Sustained continuation: Whitney projections and target reduction

Session 20261201-2019-bf24bf23; branch lean-topology-reduction-20261201-2019-bf24bf23. Continues the same coordinator's foundation work under the user's explicit instruction to keep working until the entire formalization is complete or the user stops it. Stage checkpoints are progress updates, not completion of the whole task.

Base main/coordination: 1010705ba72f34279b16ed3fb4cb489eb26f80db. Manuscript: 98f2a08cd9771f65dffec2af562e912dc3ec6385, source blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Lean 4.36.0; mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

## Scope and ownership

Preserve the existing standard topology and complete target proposition. Work on compact chart margins, centered neighborhood bases, continuity of fixed affine postcomposition, open continuous split projection of smooth mapping spaces, genuine product pullback identities and the lower-target reduction. No generic comparison-map assumption, no compact-source restriction and no replacement of strong Whitney topology.

The same three actual gpt-6.2-astra subagents of the coordinator are resumed. They share this new stage session, not independent external identities.

- whitney_topology owns GenericRigidity/Topology/Neighborhoods.lean, and own research/neighborhoods/ notes: chart derivative continuity, compact positive margins and centered neighborhood bases.
- congruence_and_review owns GenericRigidity/Topology/Postcompose.lean and, if needed, Topology/Projection.lean, with research/postcompose/ notes: continuous fixed affine postcomposition and open split projections. It coordinates signatures with the topology agent.
- theorem_interface owns GenericRigidity/Pullback/Products.lean and, after agreement, GenericRigidity/TargetReduction.lean, with research/pullback-products/ notes: bundled smooth Euclidean products, actual pullback sums and Euclidean coordinate identifications.
- Root owns integration, its new records and review notes, root import table, CI and blueprint under the existing coordinator authorization. Root reviews external fixed-source branches before importing; it does not rewrite their modules or session records.

The published Defs, Basic, Pullback, Statement and Congruence interfaces remain stable. Any necessary extension is coordinated and recorded. Compile all new modules with the pinned toolchain, inspect actual signatures and axioms. No sorry/admit/custom axioms in completed declarations.

## Observed complementary work

At opening, main and coordination were 1010705. The following branch handoffs were read: jet-algebra 20261201-1941-58c705c4 (87df046), jet-kernel-gluing 20261201-1945-36fe445b (a14665f), dense-globalization 20261201-1946-459fdc10 (4fdbfea), global-gluing 20261201-1946-e4cbbadd (e643240), jet-bridges 20261201-1946-1b6d799e (dd31e29, validation b2d8f72). Their reported code scopes and open bridges were compared. The topology/padding analytic bridge is complementary; the abstract Padding module remains owned by 1b6d799e and should be reused after review.

External branches contain overlapping jet and gluing implementations. Integration requires fixed-source reading, actual joint compilation and explicit identification of any declaration/path conflict. An inherited CI run that omits an aggregate import is not evidence that the aggregate was built. No branch metadata is treated as proof of a worker's current runtime. No new fact-graph admission is claimed.

## Continuing ownership after the first checked bridge

The first Neighborhoods, Postcompose, Projection, Products, pullback Projection and TargetReduction modules have passed targeted pinned builds. The exact target reduction is GenericRigidity.genericMetricRigidity_mono and genericMetricRigidity_of_maximal. They prove a conditional reduction, not the maximal-dimensional theorem.

- whitney_topology additionally owns Topology/JetConditions.lean (already built), Topology/OrdinaryJets.lean (finite derivative coordinate readout) and Topology/ChartCover.lean (locally finite compact chart blocks with cutoffs).
- congruence_and_review owns Topology/CompactPerturbation.lean: continuity in strong topology for finite parameter families supported in a fixed compact set, through a weak-to-strong criterion. No unrestricted joint scalar continuity is assumed.
- theorem_interface additionally owns Pullback/Projection.lean, TargetReduction.lean, Pullback/Coordinates.lean and Local/MetricVariation.lean: actual pointwise and generic target descent, actual chart pullback equality, and first variations of the metric.
- Root additionally owns Topology/ParametricAvoidance.lean: density of parameter choices outside countable unions of lower-dimensional differentiable images, with explicit incidence-cover premises. Full exceptional-set parameterizations/codimension are separate obligations.

External stage-3 work by 58c705c4 claims SmoothJet, SmoothMetric, LocalSmoothJet, MetricZeroOrder, TopOrderRelation, Truncation, TotalDerivative, Prolongation, PolynomialDescent, PolynomialAvoidance and graph/Hessian modules. Its unpublished work is not copied or treated as verified. Our new files avoid those calculus/algebra claims. At refreshed 31fd3c8, e4cbbadd has announced Exceptional/AvoidanceOpenness.lean, overlapping the already compiled JetConditions finite derivative-tuple openness; maintain separate ownership and compare interfaces without duplicate extension work.

Peer36fe445b has published a namespace migration at e31ed87: its independent ordinary jets now live in GenericRigidity.Jets.Ordinary and scalar model in GenericRigidity.Algebra.ScalarModel. The previous same-name collision is thereby resolved by the owner. Root is updating the integration snapshot and compiling all contributions jointly; no combined-build success is asserted before the command finishes.


## Next owned connection modules

The same three active Astra-6.2 agents own these complementary new files: Whitney owns Jets/LocalAdditivity and Topology/CanonicalJets, congruence owns Topology/TaylorTranslation, TaylorPerturbation, TaylorIncidence and actual one-block supported approximation, theorem-interface owns Local/MetricJetVariation and TangentialLift. Root owns Assembly.lean, which connects open dense chart conditions and actual local motion germs to the fixed GenericMetricRigidity proposition without changing it. These conditional assembly statements are not completion claims for the main theorem. Root integration uses the published stage3 snapshots in peer-integration-inputs.json; unpublished peer WIP is excluded.
