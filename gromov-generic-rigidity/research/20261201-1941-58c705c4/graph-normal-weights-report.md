# GraphNormalWeights verification

## Declarations

`modelNormalWeights`, `modelMap_fderiv_injective`, `modelNormalWeights_vecMul_jacobian`, `modelNormalWeights_vecMul_normalProjector`, `modelPencilBasis_eq_weighted_residual`, `model_normalJetDenominator_ne_zero`, `model_normalHessianNumerator_weights`.

## Relation to Section 2

For each vertical coordinate the fixed ambient covector is the explicit normal at the all-ones graph jet. Its row kills the full Jacobian of the smooth target-reindexed graph, hence acts identically on the Gram normal projection. Paired with the projected true mixed second derivative, it yields the corresponding vertical Hessian, now expressed as an explicit real linear combination of the q actual component residuals. The same fixed combination of the universal polynomial numerators evaluates to the model Hessian times the nonzero model Gram determinant. The all-points injectivity of the actual reindexed graph differential follows by taking its horizontal coordinate components. These provide concrete model constants in the parameter polynomial rank argument.

## Frozen verification

Source blob `971bd104481c8995c57fd3afc3911553175897fe`. With Lean 4.36 and LEAN_NUM_THREADS=1, `lake build GenericRigidity.GraphNormalWeights` succeeded (6105 jobs). `lake env lean -j1 ScalarProbeGraphNormalWeightsAudit.lean` audited all seven public declarations. The axiom union was propext, Classical.choice and Quot.sound.
