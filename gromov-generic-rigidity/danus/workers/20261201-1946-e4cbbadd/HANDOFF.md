# Handoff — checked code ready for publication

Session 20261201-1946-e4cbbadd; branch lean-global-gluing-20261201-1946-e4cbbadd. Registration is on GitHub at 278775d8f0e04f8ef6f572d5245985cd879b52a5. Initial source b52eb4c8b694dd35e5acd546be7b85e9e52b7b56; integrated coordinator input a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497; main refreshed at 53084a5a35f6f381ce21b4fe450ac3a037f0521d.

## Completed and checked

All eight implementation modules are imported by the public bundle GenericRigidity/GlobalGluing.lean. The pinned full project plus bundle build passed (5874 jobs); the exact coordinator entry plus its proposed public import also passed an isolated ordinary lake build (5874 jobs). The unified audit covers 58 declarations; every dependency is in {propext, Classical.choice, Quot.sound}. No sorry, admit or custom axioms are used. checked-sources.json fixes every source blob and SHA-256 and records command exit codes. The initial 44-declaration stage remains separately documented.

The main deliverable is GenericRigidity.Gluing.exists_global_motion_of_dense_local_motion_in_smooth_atlas: for smooth maps on a preconnected boundaryless source, actual first/second derivative span at every point in any compatible chart, together with local motion germs on a dense set, implies one global linear isometry plus translation. The proof constructs the local frames and smooth matrix fields rather than assuming them. C3, preferred-chart and sampled-column variants are also compiled. Empty/noncompact sources are included.

Exceptional.PolynomialSymbol proves the paper's highest-order coefficient map is onto on the exact degree-(t+1) block. Exceptional.DenseNonvanishing proves the finite critical-zero chain argument, its jet-fiber-closure wrapper, and assembly over an open cover for a fixed map. Neither module proves generic avoidance or the closed exceptional sets' codimension.

Independent statement reviews and actual failed approaches are listed in research/20261201-1946-e4cbbadd/PHASE1.md. Arbitrary smooth-atlas integration resolves the initial preferred-chart limitation. No old research or another session's module was edited.

## Publication and integration

The 58-declaration code checkpoint is being published through the authorized GitHub connector because direct git push has no HTTPS credential. The next handoff update will give the remote code SHA and pull-request link. No force push is used.

The coordinator retains GenericRigidity.lean, CI and blueprint. Add public import GenericRigidity.GlobalGluing after reviewing this branch; the exact import has already been compiled in an isolated entry. Shared-root integration is pending, and inherited CI on the root without that import does not verify this bundle. See INTEGRATION.md for suggested blueprint linking. Only lem:glue's conditional step is a completion candidate; do not mark lem:bad or GenericMetricRigidity proved.

## Unfinished dependencies and next steps

1. Connect ordinary jets/total derivatives to the explicit polynomial-symbol and critical-chain interfaces at a fixed shared version.
2. Build the finite polynomial descent ending at a nonzero constant.
3. Establish actual semialgebraic closed-set dimension/codimension and generic avoidance in strong Whitney topology.
4. Formalize the local metric-symbol/scalar-kernel route to local motion germs.
5. Coordinator imports the bundle and runs CI/audit at the final integrated commit.

The complete generic rigidity theorem remains unformalized. Other contemporaneous gluing implementations occupy different paths; this independent implementation and their sources may be compared for reuse without taking over files. The latest read records contained no dispute/revocation invalidating the fixed inputs.
