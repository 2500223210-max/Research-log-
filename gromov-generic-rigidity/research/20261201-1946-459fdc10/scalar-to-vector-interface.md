# Combining scalar derivative data

`GenericRigidity.Local.ScalarToVector` uses the namespace `GenericRigidity.LocalRigidity`.
At a fixed point x, choose a basis β of the real normed source and finite target coordinates
coord from G to a tuple of scalars. At each target coordinate j, a single continuous
linear functional on F matches the derivatives along every word of basis vectors for
orders 1 through D. `exists_jet_match_of_scalar_basis_matches` turns those rows into a
single continuous linear map F → G matching every tuple of directions for the same
range of orders. It requires g of class Cᴰ at x. The input needs no differentiability
of the choice as x varies.

`exists_jet_match_of_scalar_affine_jets` takes a scalar affine function for each component
and equality of its actual derivative evaluations with those of the scalar comparison
component along all basis words in the positive degree range. It assumes both maps
are Cᴰ at x. Euclidean target coordinates can be instantiated with
`EuclideanSpace.equiv`. Passing D=3 gives the exact pointwise hypothesis in FromJets.

The additional `basisWordJet D b u x` records every order from zero through D,
evaluated on each word in b. `exists_jet_match_of_scalar_jet_span b fCoord gCoord hf hg hspan`
requires each scalar component jet of g to lie in the span of the jet of one and the
component jets of f. It recovers each row directly from span membership. Its output is
the same simultaneous vector match. The types permit any tuple index admitting the
supplied continuous linear equivalence. In the manuscript both tuple index sets are finite.
