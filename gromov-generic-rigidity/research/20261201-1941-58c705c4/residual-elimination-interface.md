# Residual to actual selected-row elimination

Owner: root, session20261201-1941-58c705c4. Interface version1.

Fixed input: the checked stage5 NormalHessian, JetElimination and ProlongedElimination APIs; stage6 NormalPolynomial's exact ordinary second-row evaluation (source blobd382c9f6644441158d22640853a759e6a6aff573).

`derivativeColumn_scalarJet_on`: on a source-open set where u is smooth, the scalar first/second derivative column obtained from its actual ordinary two-jet has entries `coordDeriv i u x` and `coordDeriv j (coordDeriv i u) x`. This uses the existing smooth-coordinate word interpretation, including symmetry of mixed derivatives.

`eliminatedOnMaps_eq_zero_of_residual_mem`: for any row selector I, actual smooth F,u on open U, x in U, injective fderiv F x, nonzero selectedDet I F x, and scalarResidual F u x in componentHessianSpan F x, prove every actual selected-row elimination residual equals zero at x. Use `exists_ordinary_matching_of_residual_mem`, identify the actual derivative rows, then apply `rowResidual_eq_zero_iff`.

No comparison immersion, prescribed coefficient field, prolonged-kernel equality, or local-rigidity result is assumed. This is the manuscript's passage from equation(ordinary) to E_f(u)=0, with the existing actual jet definitions.

Status at declaration: draft; not yet compiled.
