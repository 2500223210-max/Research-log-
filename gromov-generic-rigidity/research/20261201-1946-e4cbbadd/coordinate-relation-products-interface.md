# Free coordinates and polynomial dependence — proposed interface v1

Root owns `Exceptional/CoordinateRelationProducts.lean`. Its fixed dependency is
the checked `AlgebraicClosureDimension.HasCoordinateRelations` predicate and the
ordinary-closure dimension theorem. No topology, transversality or shared module
is changed.

For a finite free-coordinate type κ and finite constrained-coordinate type ι,
if `HasCoordinateRelations d S`, then
`{z : κ ⊕ ι → ℝ | (fun i => z (.inr i)) ∈ S}` has coordinate relations in
degree-of-freedom bound `Fintype.card κ + d`. Every tuple of one more coordinates
contains at least d+1 constrained coordinates. The nonzero relation for those
coordinates extends by injective polynomial renaming.

Consequently the ordinary closure of this product coordinate set has Hausdorff
dimension at most `Fintype.card κ + d`. This adds source variables to exceptional
fiber bounds without presupposing a smooth stratification. It does not itself
assert density of any family of maps.

Initially uncompiled; only successful declarations enter the checked bundle.
