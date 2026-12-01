# Independent finite-parameter and strong-topology assembly review

Root reviewed the complete proofs in the following fixed modules at 59a71ccb05370e3fd202f3d32b9f89f297117122. This is a semantic source review, separate from compiler evidence. The fixed paper is the required published 98f2a08c / blob00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1.

## Mathematical correspondence

The source cover is actually constructed from a smooth bump covering on a Hausdorff second-countable finite-dimensional manifold. Its compact blocks have covering interiors; larger open neighborhoods have compact closures inside compatible charts and form a locally finite family. No compactness of M is assumed. Cutoffs equal one on a neighborhood of an entire block and have support in the designated larger neighborhood, so every derivative of the resulting global perturbation equals that of the coordinate Taylor polynomial there.

The full vector-valued Taylor parameter contains every ordinary coefficient through one fixed finite order. TranslateJet is the actual ordinary jet of that polynomial at a variable center, and translating back gives its explicit inverse. Bad incidences recover parameters by translateJet(-x, w-base(x)). This is differentiable on the source subset times each differentiable chart of the exceptional fiber; its source dimension is at most n+d, strictly below the full parameter dimension. Hausdorff dimension therefore gives dense avoiding parameters. The proof uses the actual fiber cover and actual readout identities, rather than assuming transversality or generic perturbations.

Each finite perturbation family is continuous for the strong topology because all its varying terms have common compact support. Local finiteness makes only finitely many chart tests meet that compact set; all other tests see the same germ. This works for independent positive tolerances and one common finite order across each basic neighborhood. At the global stage, a countable sequence of perturbations stays in the original strong neighborhood and preserves the finitely many earlier open conditions. Its changes are locally finite, so on every compact set it eventually stabilizes as a germ. The resulting map is genuinely smooth and satisfies all conditions; its derivatives on every original compact test equal those of a finite stage. No convergence with uncontrolled derivative order is substituted.

Closedness of the finite bad-fiber union is used separately for strong openness. The rank condition is another strong open dense family at order two. The same chosen finite polynomial descent chain, ending at one nonzero constant, controls dense nonvanishing on each chart-block interior. Intersecting the rank and polynomial families remains open dense. A reference map from this intersection is fixed before arbitrary smooth g is quantified. Standard equality of pullback metrics transports to the local chart formulas, and local motions on the dense locus are combined with everywhere full derivative span to obtain one global orthogonal motion. This review found no semantic gap in this perturbation/assembly chain; it relies on the independent closed-fiber and local-motion reviews for those inputs.

## Actual compiler status and later source

Run46669118424 at this exact head failed only in Global/PolynomialMotion line46: a local notation E conflicted with the named-argument parser. The actual critical-closure and localized-coordinate modules compiled in that run. The transitive axiom and blueprint gates were skipped, so this is not completion of the theorem. Owner commit dc246270d876ee35706cf3fa43d4a02ad2c0ceb0 changes only that module, renaming the local source abbreviation to SourceModel. The five changed lines preserve the declaration's meaning; that newer input requires its own actual successful CI and audit.

No foreign source was changed, no old paper or research record was modified, and no full theorem claim is inferred from the local-only successful CI.

## Exact reviewed source blobs

- `GenericRigidity/Topology/Defs.lean`: `56822542010665689524ed7d4cbdbde5a1fb90fc`
- `GenericRigidity/Topology/ChartCover.lean`: `3d294cc32cc1ab22bf004e22d7a0eca981b0f4ee`
- `GenericRigidity/Topology/CompactPerturbation.lean`: `1e8ebefa0dd0054b5ce6f4c16e7ea23b94494c09`
- `GenericRigidity/Topology/TaylorTranslation.lean`: `78233f9fb803837854336b751761a1775a15a19e`
- `GenericRigidity/Topology/TaylorPerturbation.lean`: `8a128b8ae1f4f5a2235e46c2ad920bfaf32b6073`
- `GenericRigidity/Topology/LocallyFiniteApproximation.lean`: `8eccd57a9083ff78afe5891ea433049b26b5e316`
- `GenericRigidity/Topology/ParametricAvoidance.lean`: `c5f76112d40691137efc7ea1d47ff91eeea311fb`
- `GenericRigidity/Exceptional/RankGenericity.lean`: `0b0feb18d0e42785cf93f11d445afb4baea3f15c`
- `GenericRigidity/Exceptional/PolynomialJetAvoidance.lean`: `5cea998a284a01aad5f0b6da06e806f9bcbe2f3b`
- `GenericRigidity/Exceptional/PolynomialJetGenericity.lean`: `42739342be871bd0ff6fcc45090da0c009cb529f`
- `GenericRigidity/Global/PolynomialMotion.lean`: `df77fb4d6f03f2f4e1a19ddaee76c514fd174799`
- `GenericRigidity/GenericRigidityAssembly.lean`: `feb0f30326c4b29ebae39f5ddcafff035e2ec391`
- `GenericRigidity/GenericMetricRigidity.lean`: `e6ec66075cc48281e632e1fc48a30c806d21a402`
- `GenericRigidity/Statement.lean`: `0156580830ed833621c9f3d50cea21e72ab02276`
