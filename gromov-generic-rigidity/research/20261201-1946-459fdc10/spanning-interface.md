# Persistence of the order-two span

Namespace `GenericRigidity.LocalRigidity`. The file is `GenericRigidity/Local/SpanningNeighborhood.lean`.

* `eventually_span_eq_top_of_continuousAt V hV hspan` obtains full column span near x from full span at x and continuity at x of every column. The target is a finite-dimensional normed real vector space. The parameter source is any topological space.
* `exists_open_derivativeColumn_span directions hs hf hx hspan` provides an open neighborhood contained in the given patch on which every first/second derivative column family spans. Inputs are openness, C³ regularity on the patch and full span at the center.

This is the local openness of full rank used when passing from a center good jet to a neighborhood. It does not give a codimension estimate, transversality, or density.
