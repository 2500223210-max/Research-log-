# Recovering the derivative frame from the selected chart

The proof uses the external ordinaryToWord_jetAt_on theorem to read the scalar components of the ordinary first and second rows as first and second iterated Fréchet derivatives on coordinate directions. The two ordered Hessian directions present no conflict with the symmetric ordinary row because representing an unordered pair by either ordering gives a valid word and the range of the external derivative columns includes both orders. The nonzero determinant implies that the rows selected from the jet matrix span the whole target coordinate space. Pulling these vectors back through the coordinate isomorphism gives the full target derivative span.

Source coordinates are transported by the Fréchet chain rule for continuous linear equivalences. The direct local-motion corollary consumes the ordinary scalar-jet spans and the common metric on the open source domain; its only independence input is the chart determinant at the center. It uses the previously published OrdinaryRigidity theorem for the motion step.

The implementation currently awaits its serialized verification slot.

The frozen first validation draft also includes exists_local_motion_of_selectedDet_and_ordinary_jet_span_chart, applying the external chart-level criterion directly to standard pullback-metric equality. No local build was started. Validation is delegated to the pinned remote CI because of shared host resource contention.

The pre-CI static signature review made the source directions explicit in the chart consumer, avoiding an unconstrained finite index type. Updated source e685291d0effc816e38e9c595f41bc419a558afd.
