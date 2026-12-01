# Generic elimination on a principal open set

The transfer takes the order (2+d) ordinary map jet at one point and the actual polynomial prolongation matrix. Its two model hypotheses are nonsingularity of the selected second derivative chart and equality of the scalar solution kernel with the span of the constant and component jets. At all other jets in this chart, independence follows from the selected derivative rows and inclusion follows from EliminationKernel's Taylor realization and analytic prolongation. Applying the external polynomial minor persistence theorem to these data produces one polynomial, nonzero at the specified model, on whose nonvanishing set both the chart determinant and the kernel conclusion hold.

The source's second theorem specializes the transfer to the all-ones graph jet of GraphKernel blob 9433a5244ce34441924866400bc2d5aae466e20b and discharges both model hypotheses. Only enumerations of the source and target coordinates are needed. It covers k=0. The order of tested map jets is 2+(k+2), and all matrices are obtained by evaluation of the actual prolonged matrix. The nonzero polynomial is supplied existentially by a rank minor. Density and global rigidity are separate conclusions.

Verified with the preserved merged PolynomialRank blob 50fc0eb62bef92cc1b66e4dea4c7faa190289666, Lean 4.36.0 and the pinned mathlib. Single-threaded lake build GenericRigidity.Local.GenericElimination passed (5933 jobs) on source 7115ec26252d151fb1ee972415aa51b676a427f4.

All 2 public declarations were individually checked with #print axioms. Each lists exactly propext, Classical.choice and Quot.sound.
