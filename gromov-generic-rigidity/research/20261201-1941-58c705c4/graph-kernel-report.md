# GraphKernel verification

## Declarations

`scalarJet_at_center`, `derivativeWordLinear`, `graphJetMap`, `graphJetMap_apply`, `graphJetMap_image`, `model_kernel_eq_affineJetSpan`.

## Relation to the manuscript

At any coordinate-torus center, the numerical kernel of the determinant-cleared, prolonged graph equations equals the span of the constant jet and all graph component jets. The arbitrary prescribed numerical column is realized at the given center by translating the ordinary factorial-normalized Taylor polynomial. Applying the smooth graph characterization identifies its class with the jet of an actual member of graphSpace. A real-linear evaluation-of-derivatives map sends the explicit polynomial graph generators to the affine jet family, so the class belongs to its numerical span. Conversely the general eliminated polynomial matrix annihilates each such generator wherever the selected square minor is invertible, independently established here for the graph. This identifies the model-minor rank without assuming persistence on nearby general jets. The separate PolynomialRank theorem can consume this model witness together with its own assumptions on the family.

## Frozen verification

Source blob `9433a5244ce34441924866400bc2d5aae466e20b`. With LEAN_NUM_THREADS=1 in the pinned Lean 4.36 package, `lake build GenericRigidity.GraphKernel` succeeded (5925 jobs). A fresh `lake env lean -j1 ScalarProbeGraphKernelAudit.lean` printed dependencies for all 6 public declarations. The axiom union was propext, Quot.sound and Classical.choice.
