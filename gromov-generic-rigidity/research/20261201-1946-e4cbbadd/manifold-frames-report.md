# Reconstruction from actual derivative columns on a manifold

Session `20261201-1946-e4cbbadd`. Blueprint `lem:glue`, specifically local construction of the field from coordinate derivatives. Fixed English paper `98f2a08cd9771f65dffec2af562e912dc3ec6385`, TeX blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`, paragraph “Extending the motion”. Baseline `b52eb4c8b694dd35e5acd546be7b85e9e52b7b56`. Lean 4.36.0 and mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

## Statement and argument

Let f,g be C³ maps from a boundaryless C³ real manifold into the same finite-dimensional real normed space. In a fixed source chart at c, the column family consists of all evaluations of the first Fréchet derivative of f ∘ (chartAt E c).symm and of its second Fréchet derivative in pairs of fixed directions. If the target is spanned at x in this chart, the module constructs a C¹ operator field near x. For any fixed affine isometry germ g = Qf + b at a point of that neighborhood, the value of the field is Q.

The argument explicitly transfers the germ through the chart inverse using its continuity and the chart's left inverse. It proves C³ regularity of the chart representative at every point of the open chart target. The first and second column regularity and germ transport then follow from `GenericRigidity.Gluing.DerivativeTransport`. Applying `exists_frameMap_of_spanning_on` from `GenericRigidity.Gluing.Frames` selects the finite basis at x, extends its invertibility, and builds the C¹ operator from the selected columns. The final theorem applies pointwise with the preferred chart; `exists_reconstruction_in_chart` allows arbitrary centers on a cover and requires only one successful chart at each point.

## Scope and verification

No connectedness, compactness, or density of a family of maps enters this local theorem. For the article, a finite-dimensional Euclidean target in its dimension range is a special case. The result applies to a fixed pair on the source and to actual affine-motion germs, does not require proximity, and introduces no reparametrization or topology on the space of maps. It does not assert the metric implies local motions, generic existence of full span, equality of derivative spans under every coordinate change, or equality of the directional span to that of an explicit finite array of partial derivatives. The locally selected-chart form allows a proof of gluing without first invoking chart invariance. Global constancy is handled by the coordinator's separate integration; this file only supplies the reconstruction hypothesis.

`lake build GenericRigidity.Gluing.ManifoldFrames` completed successfully with 5031 jobs. Kernel dependency inspection via `#print axioms` on all six declarations in the built module returned exactly `[propext, Classical.choice, Quot.sound]` for each. No custom axiom or proof placeholder was used. Independent review status is separate from this author's build and statement check.

## Interface v2 and final audit

A review of the integration distinguished its v1 `chartAt E c` witness from an arbitrary chart of the maximal smooth atlas. On coordinator request, generalized all local steps to any open partial homeomorphism e of M into E with e in the C³ maximal atlas. The chart and inverse are C³ at every valid source/target point by their maximal-atlas membership. The source is open, allowing the same proof of derivative transport, continuity and local reconstruction there. The theorem now works directly with any chosen cover of such charts; no invariance theorem for coordinate second derivatives is imported or asserted. The v1 results and their types remain in place as specializations using the preferred chart's membership certificate.

The final module has SHA-256 `30eac52fa919a061e13861fb4654e263a52188ee73847a8a33bbda8060caee46`. The final successful 5031-job build had no warnings. A fresh `#print axioms` on all 11 public declarations (the six v1 declarations plus five v2 declarations) gave only `propext`, `Classical.choice`, and `Quot.sound`. The final scope retains the local-rigidity, rank-avoidance, finite-jet adapter and genericity dependencies identified above.
