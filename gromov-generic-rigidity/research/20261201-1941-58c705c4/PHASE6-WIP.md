# Stage6 validation snapshot — not a completed checkpoint

This snapshot is explicitly a work-in-progress validation input. The complete target remains unproved. Primary branch lean-jet-algebra-20261201-1941-58c705c4 is fixed at806d420; the same session uses lean-jet-check-20261201-1941-58c705c4 to run the unchanged pinned CI on new proof candidates. No force push, root-table/CI/blueprint change, foreign source edit, sorry, admit or custom axiom is introduced.

The preceding dependency-root run46664969145 passed6430 jobs and1841 imported project declarations. The local joint attempt was interrupted exit130 amid prolonged import silence and heavy system-wide paging; it was never counted as passed. JointPolynomial finished naturally before an attempted interruption and passed4915 jobs plus its9-name standard-only audit. Compiler results must be distinguished from static reviews.

## Candidate sources

Seven modules have individual successful local build/axiom reports: NormalPolynomial, GramImmersion, JointPolynomial, GraphPencilKernel, GraphNormalWeights, GenericElimination and ScalarJetRecovery. Their inclusion in a new aggregate is still to be checked. Seven modules are uncompiled proof candidates: GraphDimensions, PencilClearing, GenericPencil, ResidualElimination, FiniteJetConditions, CoordinateFrame and PolynomialMotion.

The polynomial construction uses constant model-normal weights and normalization by one fixed nonzero real Gram determinant. Each condition is a genuine polynomial in standard ordinary jet coordinates. Independently witnessed conditions are lifted to a single finite order and multiplied. The intended final local endpoint uses standard pullbackMetric equality, an arbitrary smooth comparison map and an actual smooth chart, and concludes a local LinearIsometryEquiv plus translation. The draft does not assume a local rigidity certificate. Independent semantic reviews are saved with exact source blobs. These intentions are not marked proved until CI and statement review both pass.

The discarded LocalPolynomialEvaluation prototype is excluded: the already published Exceptional.contDiffOn_eval_jetAt is exactly the needed local smoothness result. Its source and the standard pullback coordinate bridge were read at fixed versions before reuse. The latest closed-fiber proof was separately reviewed but is not silently imported into this snapshot.

## Next step

Read actual remote compilation diagnostics, repair only the owning team's source files, rerun pinned lake build and the full imported-project axiom audit, then compare the checked commit blobs against this manifest. Successful results will be transferred to the primary work branch only with exact source identity and an explicit receipt. Continue into the closed-fiber avoidance and full global theorem; do not end work at this checkpoint.
