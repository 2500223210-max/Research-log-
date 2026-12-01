# Chart transfer of pullback metric equality

The coefficient-constancy collaborator reviewed the coordinator's
`GenericRigidity/Local/Charts.lean` at Git blob be08560c0c0d4e71d307ef46ddec681f93917769
and SHA-256 91b325c16ead391acc30d5b246f6035b15120a2c322b920112eb791aea957614.
The reference manuscript is 98f2a08cd9771f65dffec2af562e912dc3ec6385, TeX blob
00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, Sections 3 and 4. The shared pullback
definition was checked directly in `GenericRigidity/Pullback.lean`, blob
ca1796c3f7ffc4f4b43797c81b6950af7b3af4ae.

The first theorem starts with equality of the continuous bilinear forms on each
manifold tangent space given by composing the real inner product with both
vector-valued manifold derivatives. For a differentiable parametrization e,
the chain rule identifies the derivatives of both coordinate maps with their
manifold derivatives applied to the same transported tangent vector. The
canonical isomorphism from the tangent space of the normed parameter space
recovers the source directions v and w. Evaluating the actual pullback equality
on those vectors gives the ordinary Gram identity. This argument also applies
if either differential is singular, and the two targets may be different.

The second theorem restricts to an open coordinate region inside the inverse
chart's domain. C³ regularity of the inverse partial homeomorphism there and
smoothness of both given maps ensure their coordinate representatives are C³.
The assumption on the original manifold's metric yields all directional Gram
identities in these coordinates by the first theorem. Applied at the chart
center, the local Euclidean theorem uses full two-jet rank only there and
pointwise matching throughout this neighborhood. The resulting equality
on a neighborhood in the model is pulled back to a neighborhood in M by the
partial homeomorphism with the center membership proof. The arbitrary extensions
of partial chart functions outside their domains do not affect a derivative or
the resulting germ.

The last theorem applies the preceding result at every point of the supplied
dense set; the coordinate neighborhoods and comparisons may vary with the
point. Full two-jet rank is supplied at every center of the ambient source.
These are the distinct requirements in Section 4. The cited globalization
theorem then glues the local motions on a preconnected source. No compactness,
connectedness of the dense set, genericity or closeness of the comparison map
is assumed. An empty source has no center hypotheses to discharge, and the
global conclusion is valid there. The fixed manifold parametrization is
preserved throughout.

The local and global implications are correct conditional on these explicit
hypotheses. The chart theorem does not establish the finite-jet condition for
arbitrary maps with the same metric, nor the existence of an open dense
family of f with the required rank and a dense set of matches.

With Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842, an
independent source re-elaboration from the exact Charts blob exited 0. The
initial legacy import probe was stopped at the coordinator's request after
several minutes with no output during concurrent resource contention. A
replacement import file used `module`, `public import GenericRigidity.Local.Charts`,
and `public section`. Its bounded single-thread command exited 0 and printed
the complete types and axiom dependencies of all three public theorems:
`inner_fderiv_comp_eq_of_pullbackMetric_eq`,
`exists_local_motion_of_pointwise_matches_chart`, and
`exists_global_motion_of_dense_matches_charts`. Each reported exactly
propext, Classical.choice and Quot.sound. This is a cross-author review of
the stated chart implications at a fixed source version.
