# GraphMinorRows verification

## Declarations

`pivotPair`, `pivotPair_injective`, `modelRows`, `complementPair`, `complementPair_injective`, `pivotPair_ne_complementPair`, `pivotPair_or_complementPair`, `modelComplement`, `modelComplement_bijective`, `modelComplementEquiv`, `modelMap`, `modelMap_contDiff`, `smoothCoordinate_row_first`, `smoothCoordinate_row_second`, `modelMatrix`, `modelMatrix_first`, `modelMatrix_second`, `modelMatrix_mulVec_first`, `modelMatrix_mulVec_second`, `model_selectedDet_ne_zero`, `rowHessian`, `model_selectedCoeffs`, `complementIndices`, `model_rowResidual`, `model_eliminatedOnMaps`, `model_evaluatedProlongation_kernel_iff`.

## Relation to the manuscript

Section 2 uses all (n) first rows, each distinct ordinary pair row, the (B,i) rows and the (A,i) rows as a square Jacobian minor. In this implementation unordered pairs are elements of Sym2, so duplicated ordered Hessian entries cannot contribute a spurious rank. The complementary rows consist of all (n) diagonals and the mixed (A,B) entry. The ordinary derivative matrix at a genuine graph jet sends each numerical coefficient column to the same first and second derivative sums as GraphElimination. The earlier matching-coefficient uniqueness then proves nonsingularity wherever every graph coordinate is nonzero. The matrix-selected inverse and the explicit graph inverse agree there, and the actual complement residual equality holds on smooth coordinate domains. After prolonging through (k+2), the general polynomial matrix kills the jet of a smooth scalar precisely when that jet agrees through (k+4) with a graph polynomial. All theorems permit (k=0). The separate GraphKernel module handles arbitrary numerical scalar columns.

The first direct check exposed an unreduced lambda in the row embedding injection, an unordered-pair simplification and an unexpanded let in the endpoint rewrite. Explicit pattern matching and a direct transitive iff proof resolved those elaboration issues.

## Frozen verification

Source blob `54b43da8a0f967861ee03d63a97842a01eb2147b`. With LEAN_NUM_THREADS=1 in the pinned Lean 4.36 package, `lake build GenericRigidity.GraphMinorRows` succeeded (5893 jobs). A fresh `lake env lean -j1 ScalarProbeGraphMinorRowsAudit.lean` printed dependencies for all 26 public declarations. The axiom union was propext, Quot.sound and Classical.choice.
