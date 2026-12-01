# Transporting ordinary jet span to tensor evaluations

Input primary SmoothJet is at 3d1c9bc, blob 62015ab851f578f5e62d3b57633cd57e475c2027.
Taylor is unchanged from the reviewed 87df046f, blob 9cccd070cd09b31dce4a2196c78b13b85812469a.
The word-jet consumer is Local/ScalarToVector at blob 5c0456bb37264c05a4b9c22cde7d7425c5528f7d.

The map `LocalRigidity.ordinaryToWord n D` linearly pulls back a function on
bounded multiindices to a function on bounded-length words. Its evaluation on
an extracted ordinary component jet agrees with `basisWordJet` of that scalar
component in the source coordinate basis. `ordinaryToWord_jetAt_on` uses
smoothness on an open coordinate patch containing the center.
`basisWordJet_mem_span_of_ordinary_jet_span` transports membership in the
ordinary jet span of one and the components of f to membership in their word
jet span, as required by `exists_jet_match_of_scalar_jet_span`. This module
works on the normed tuple coordinate space used by the primary extraction API.

`exists_jet_match_of_ordinary_jet_span fCoord gCoord hU hf hg hx hspan` applies the
word-span result to give one ambient continuous linear map on all derivative tensors.
`exists_jet_match_of_ordinary_jet_span_in_coordinates c fCoord gCoord hU hf hg hx hspan`
also permits any continuous linear coordinate isomorphism c from the source model to
the tuple model. Its conclusion is stated on the original source, and its input jet
arrays are those of the component maps precomposed with c.symm at c x. Consequently a
manifold chart modeled on the real finite Euclidean space can use its native source
model and the primary ordinary jet extractor simultaneously.

Integration update: `exists_global_smooth_germ_of_contDiffOn hU hf hx` is public and
works for any finite-dimensional real normed source and any real normed target.
Its output `∃ g, ContDiff ℝ ∞ g ∧ f =ᶠ[𝓝 x] g` allows consumers of globally smooth
metric relations to apply them to unextended chart representatives via germ equality.
