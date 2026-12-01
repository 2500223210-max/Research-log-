# Actual local motion from pointwise matching three-jets

Owner: root, session 20261201-1946-459fdc10. Module
`GenericRigidity/Local/FromJets.lean`; namespace `GenericRigidity.LocalRigidity`.
Frozen inputs: coordinator 1010705ba72f34279b16ed3fb4cb489eb26f80db,
Globalization source checkpoint 8fc6c63ad7820a3e6aa1c4796ba995a594d6f2f8,
this session's CoefficientConstancy and Orthogonality v1 interface notes.

The pointwise matching input is explicitly about actual ordinary derivatives:
for each y in an open coordinate domain, there exists a continuous linear map
L such that for every order k = 1, 2, 3 and every k-tuple of directions,
`iteratedFDeriv ℝ k g y v = L (iteratedFDeriv ℝ k f y v)`.
No continuity or smoothness of these choices is assumed. This input must still
be derived from the prolonged scalar equations in the manuscript; it is not
called a proof of the generic rigidity theorem.

`exists_local_matching_field` uses the actual finite spanning-frame construction
to produce an open neighborhood and a C1 field A satisfying
`MatchesThroughThreeOn`. It needs first/second derivative span only at the
center and C3 maps. This is the key removal of any regular-choice assumption.

`exists_local_affine_of_pointwise_matches` restricts that field to a convex ball
and invokes `exists_affine_of_matchesThroughThreeOn` to obtain one constant
linear map and one translation. Initially it assumes derivative span throughout
the input neighborhood. A separately proved openness lemma will replace that
by the rank condition at the center, without changing the matching input.

`exists_local_motion_of_pointwise_matches` further assumes equality of the actual
tangent Gram values on the domain. For a finite-dimensional real inner-product
target it invokes `exists_linearIsometryEquiv_of_affine_metric`, producing a
genuine local germ `g = Q ∘ f + b`, with Q a `LinearIsometryEquiv`.

These are coordinate lemmas with arbitrary normed real source, finite direction
family and finite-dimensional target. There is no compactness, immersion,
nearby-comparison or generic-comparison assumption. No topology is redefined.
Manifold chart transport and the full generic-jet inputs remain explicit steps.

## Compatible v2 extension

SpanningNeighborhood supplies actual openness of the rank condition. The
`exists_local_affine_of_pointwise_matches_at` and
`exists_local_motion_of_pointwise_matches_at` theorems therefore require span
only at x. The v1 neighborhood-span statements remain unchanged. These five
FromJets declarations are compiled and audited in stage3; the Charts module
now supplies the standard pullback and manifold transport described separately.
