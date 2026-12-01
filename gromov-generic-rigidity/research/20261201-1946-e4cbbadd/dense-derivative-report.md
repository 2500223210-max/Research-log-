# Analytic extension in the global motion proof

Session 20261201-1946-e4cbbadd. Fixed source: generic-metric-rigidity.tex at revision 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. This is part of blueprint lem:glue, specifically the extension of dQ = 0 and the deduction of one constant value. The local-motion argument in the preceding section supplies local equalities with constant matrices only after the scalar-symbol and spanning arguments.

## Proof and statement review

In an open chart target U the Fréchet derivative is continuous on U. Equality to zero on U ∩ s extends over U by mathlib's Hausdorff equalizer lemma. The real mean value theorem makes the map constant on neighborhoods in U. For a manifold point x choose e = chartAt E x. The local inverse pulls s back to a relatively dense set in e.target: e.symm.preimage_closure and the openness of the chart target give the needed closure inclusion. The manifold chain rule applied to f ∘ e.symm transfers zero derivatives to the chart. Pull back the resulting chart neighborhood of e x and use e.left_inv in e.source. This works without comparing tangent coordinates at distinct points. Preconnectedness then yields equality of the field at any two points. Constant fields on a dense collection of germs are a corollary, with no equality of the constants on different good components assumed beforehand.

The domain may be noncompact or empty, and no second countability or finite dimension is needed. The codomain is any real normed vector space; this includes Euclidean translations and spaces of linear operators. There is no restriction on n, q or codimension for this analytic implication. The source model is exactly mathlib's boundaryless 𝓘(ℝ,E), the same model used by the project. The C¹ and zero derivative assumptions concern the actual field on M, not a choice of independent values on a dense subset. No mapping-space topology, genericity or ambient congruence is claimed by this module.

## Checks

Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. From the project's lean folder, `lake build GenericRigidity.Gluing.DenseDerivative` succeeded, 5089 jobs, with no warnings. An importing Lean file invoked `#print axioms` on each of the seven declarations in the module. Each reported exactly propext, Classical.choice and Quot.sound. No placeholder proofs or custom axioms. These checks cover the declarations, not all hypotheses of lem:glue.

During implementation the chart chain rule produced a manifold derivative rather than a Fréchet derivative. Rewriting with mfderiv_eq_fderiv on the vector model converted the result. Using only the atlas import in Lean's module system left a composition theorem unexposed; importing the public normed-space smoothness and derivative modules resolved it.

To use the analytic result for the paper, construct C¹ fields from the chosen derivative frames, show they equal the local motions on the good set, identify overlapping frame fields, and obtain orthogonality and the single translation. Those geometric facts and the upstream existence/density of good points are separate inputs.
