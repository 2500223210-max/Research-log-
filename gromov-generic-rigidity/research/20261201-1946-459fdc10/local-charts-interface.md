# Standard pullback metric and local chart motion

Root additionally owns `GenericRigidity/Local/Charts.lean` and this note.
Fixed input: coordinator Pullback.lean at 1010705ba72f34279b16ed3fb4cb489eb26f80db,
this session's FromJets v2 (rank only at center), and Globalization/ChartGluing
at the previously published and compiled checkpoint.

`inner_fderiv_comp_eq_of_pullbackMetric_eq` starts from equality of the actual
shared continuous bilinear fields `pullbackMetric f = pullbackMetric g` for
bundled `ContMDiffMap`s. By the genuine manifold chain rule, composing with a
map from a normed real coordinate domain preserves all directional Gram
values wherever that map is manifold differentiable. The targets may differ.
No positive definiteness or immersion assumption is added.

`exists_local_motion_of_pointwise_matches_chart` uses a smooth partial chart,
an open coordinate neighborhood, full first/second derivative rank at the
marked point, and the explicit actual pointwise matching three-jet input.
It returns a genuine manifold germ of a Euclidean motion using the shared
metric equality. The chart need only be smooth in the direction used.

A subsequent global wrapper will combine these local germs with the existing
dense-atlas propagation theorem. Pointwise matching from scalar kernel and
generic-jet avoidance remain separate, unproved inputs at this stage. These
conditional results are not reported as the final generic theorem.

## Implemented global wrapper

`exists_global_motion_of_dense_matches_charts` uses a chosen containing smooth
chart at each point, full derivative rank there, and actual pointwise matching
three-jets on a coordinate neighborhood of each point of a dense set. It
returns one global Q,b using the shared pullback equality. No compactness is
assumed and PreconnectedSpace includes the empty case. All three declarations
are part of the compiled/audited stage3 snapshot.
