# Candidate general-q assembly and global motion

Pinned remote head `lean-check-integrated-local-20261201-2029-4f0f24f0` at `aa6ab8886b787f918e81f3fd9cf4bbb1be43c164` via ls-remote and read from the corresponding Git objects. In this tree the assembly is GenericRigidity/GenericRigidityAssembly.lean at blob `436195c51b81701d8c91f3f68066ca2c5fc70ffe`. The formerly unbalanced hcover binder in a prior candidate is closed at this ref.

| Source | Git blob |
|---|---|
| GenericRigidity.lean | 260d47e03c7c3e2c1b24e0b8ea4f4ea2d3cecbba |
| GenericMetricRigidity.lean | e6ec66075cc48281e632e1fc48a30c806d21a402 |
| Statement.lean | 0156580830ed833621c9f3d50cea21e72ab02276 |
| Global/LocalMotionFields.lean | dd9ea926a6e12098f610107312add15355b70ed5 |
| Gluing/GlobalMotion.lean | 826a497a4b18e9cd045c4801e83d39949885b314 |
| TargetReduction.lean | 59d619c56b61d2c60931e01ad4a409b94842942d |

The public entry goes through BridgeLocalRigidity, which publicly imports GenericMetricRigidity at line 79. The final declaration returns the exact Statement predicate; its blob matches this working project's Statement byte for byte. The proof introduces all dimension bounds, obtains a nonzero polynomial and its local implication, uses maximal-target assembly, and projects to q. The two intermediate maximal-target declarations have hypotheses; the outer theorem application supplies them. This matches the scalar specialization's interface and uses the original topology and class assumptions.

At the maximal target the proposed good set intersects the strong-open dense everywhere-spanning and polynomial-avoidance mapping loci. Each selected f has a dense subset of source points with polynomial nonvanishing in explicit chart coordinates. An interior block supplies a compatible spanning chart at every point. The proof introduces arbitrary g only after f is selected. Source-fixed equality of pullbacks gives equality of induced coefficients on the chart target. Chart motion yields an inner-product-preserving map for the Euclidean output; finite-dimensional injectivity implies surjectivity. The pointwise Pi-coordinate equivalence is used to read entries and transfer spans. The target isometry is constructed in the L² space itself. In the Hessian bridge the list [i,j] contributes the nested directional derivative applied first to v j then to v i as required by the iterated derivative convention.

The smooth atlas version converts its charts to C³, obtains local reconstruction from spanning first/second derivative columns, glues C¹ fields on overlaps by dense equality, and applies dense derivative vanishing and preconnectedness to both the linear and translation fields. Its empty branch supplies identity and zero without choosing a source point. On a nonempty source one fixed point supplies a single Q,b for every x. The projection to smaller q uses openness, continuity and surjectivity of the projection on the strong mapping spaces. A selected lift supplies its complementary coordinates as common padding for an arbitrary comparison g. No source diffeomorphism, compactness, genericity of g, or global frame assumption enters the public statement.

No semantic difference in the main spec or additional class-level requirement appeared in these proof paths. Kernel acceptance of all candidate dependencies at this exact commit remains a separate integration check; this review compared source only. The working project's independently verified q=1 theorem and the candidate's general-q source are distinct results with distinct verification records.
