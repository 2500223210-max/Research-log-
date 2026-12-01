# GraphPencilKernel verification

## Declarations

`modelPencilEntries`, `modelPencilBasis`, `modelPencilBasis_apply`, `modelPencilBasis_normal`, `orderedForm`, `orderedForm_injective`, `map_modelPencilBasis_span`, `evaluatedModelPencil`, `eval_modelPencil_det`, `orderedColumn`, `model_mem_pencil_of_eval_eq_zero`, `model_formPencil_kernel`, `model_coefficientMatrix_kernel`, `modelPencilBasis_linearIndependent`, `model_coefficientMatrix_ker_finrank`.

## Relation to Section 2

The input is the explicit model's independent family of r vertical Hessians at the all-ones center in unordered symmetric coordinates. Its a-th element is the pairing of the Euclidean normal projection of the true graph second derivative with the fixed normal corresponding to the a-th vertical unit coordinate. The indexing theorem constructs the full independent symmetric entry set from the torus calculation in GraphMinorRows. The proof works equally for a separate choice of symmetric entry ordering.

For fixed ξ with nonzero coordinates, the span of the evaluated determinant columns in ordered form contains each vertical Hessian and twice each covector tangent basis form. It consequently contains the pencil whose dimension was computed in GraphPencil. At a zero determinant the full column span has dimension at most r+n, which equals the pencil dimension. The final test form therefore belongs to that pencil. The previously proved intersection over all such directions recovers HessianSpace. Encoding this result in independent symmetric entries proves that the actual universal coefficient matrix has precisely the stated kernel and dimension r. Independence and the kernel dimension cover r=0.

The initial direct run exposed a simplification that unfolded one copy of a dependent dimension term. Rewriting only the top dimension keeps the numerical comparison in a common type.

## Frozen verification

Source blob `d8f950dbf633413073803bdf1a9c6dfe135d1642`. With Lean 4.36 and LEAN_NUM_THREADS=1, `lake build GenericRigidity.GraphPencilKernel` succeeded (5907 jobs). `lake env lean -j1 ScalarProbeGraphPencilKernelAudit.lean` audited all 15 public declarations. The axiom union was propext, Classical.choice and Quot.sound.
