# Section 3 coefficient constancy

The public namespace is `GenericRigidity.LocalRigidity`, in
`GenericRigidity.Local.CoefficientConstancy`.
For an open set in a normed real source and maps into normed real targets,
`MatchesThroughThreeOn s f g A` means that at every point and every order
one through three, each evaluation of the iterated Fréchet derivative of
`g` equals `A x` applied to that evaluation for `f`. In these comparisons
the coefficient is held fixed at the evaluation point.

`exists_affine_of_matchesThroughThreeOn` takes directions, openness,
preconnectedness, order-three smoothness of both maps, differentiability
of the linear-map field, this matching, and the span of the first and
second derivative columns at every point. It obtains constants `C,b`
with `A x = C ∧ g x = C (f x) + b` throughout the set. The coefficient
regularity has no continuity-of-derivative requirement. The empty set
is covered. The same result applies to scalar rows or to a vector-valued
field all at once.

The matched jets and rank are explicit inputs. Their derivation from the
prolonged scalar equations belongs to the earlier finite-jet argument.
Orthogonality is the subsequent metric argument.
