# Recovering the derivative frame from the selected chart

The proof uses the external ordinaryToWord_jetAt_on theorem to read the scalar components of the ordinary first and second rows as first and second iterated Fréchet derivatives on coordinate directions. The two ordered Hessian directions present no conflict with the symmetric ordinary row because representing an unordered pair by either ordering gives a valid word and the range of the external derivative columns includes both orders. The nonzero determinant implies that the rows selected from the jet matrix span the whole target coordinate space. Pulling these vectors back through the coordinate isomorphism gives the full target derivative span.

Source coordinates are transported by the Fréchet chain rule for continuous linear equivalences. The direct local-motion corollary consumes the ordinary scalar-jet spans and the common metric on the open source domain; its only independence input is the chart determinant at the center. It uses the previously published OrdinaryRigidity theorem for the motion step.

The implementation currently awaits its serialized verification slot.

The frozen first validation draft also includes exists_local_motion_of_selectedDet_and_ordinary_jet_span_chart, applying the external chart-level criterion directly to standard pullback-metric equality. No local build was started. Validation is delegated to the pinned remote CI because of shared host resource contention.

The pre-CI static signature review made the source directions explicit in the chart consumer, avoiding an unconstrained finite index type. Updated source e685291d0effc816e38e9c595f41bc419a558afd.

Remote CI run 46667283926 rejected the first version at three elaboration points. The ordinary-to-word computation was not reduced through the upstream module boundary, the range of vector-multiplication theorem is in the root namespace in pinned mathlib, and membership in the inverse coordinate map's comap needed an explicit ambient submodule. The revised source 77b3a932e317d045a54e8e79296760c990d7f25e imports the upstream definition body for its computation and explicitly uses the comap membership equivalence. Second-run verification pending.

CI2 run 46669257570 at 58474d2d successfully built CoordinateFrame at blob 77b3a932e317d045a54e8e79296760c990d7f25e. Its consumer PolynomialMotion then reached its separate final chart argument. Aggregate CI success and axiom audit were still outstanding at this point.
