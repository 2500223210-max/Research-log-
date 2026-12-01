# Algebraic chart dimension

The module converts the coordinates and polynomial identities of each algebraic rational chart into projective-coordinate relations via AlgebraicProjectionRelations, combines the relations across a finite family by multiplication and restriction, and applies AlgebraicClosureDimension to the ordinary closure. The simple-root condition refers to the derivative in the one polynomial coordinate u. No condition on the rank, continuity, global uniqueness of u or regularity of b is used. Coefficients are ordinary multivariate real polynomials in k variables. An empty patch family can cover only an empty set.

This supplies the final dimension deduction once the jet-specific chart equations and finite cover are exhibited. It supplies neither the minors for that cover nor their polynomial identities. Compiling and axiom auditing are pending in the serialized root queue.

The coordinator's pinned target build accepted AlgebraicChartDimension in 1.8 seconds, and rebuilt both mathematical dependencies (5965 jobs; algebraic-chart-attempt1.log). Source SHA256 ecf302ce15eb58a84e5018c945fbd960867d468f5b08114968b00f4bb0dbc975, Git blob 3a960c80efe4cc28df90b8a1cfa0edb286943203. No diagnostics in this module. The printed axiom audit is separate.

The central axioms-stage4.log records only propext, Classical.choice and Quot.sound for AlgebraicRationalChart.coordinateRelations, AlgebraicRationalChart.dimH_closure_le, dimH_closure_le_of_algebraic_rational_cover.
