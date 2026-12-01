# Scalar manifold local germ

Fixed pullback coordinates at coordinator 33b5523dc4709e2c9c72c82eea97a9a23e98461c. Namespace GenericRigidity.Local.ScalarManifold. E a real normed space, M a smooth manifold without boundary charted over E; I=𝓘(ℝ,E), f and g bundled smooth real-valued maps.

* local_signed_motion_in_chart (f g) (hfg : pullbackMetric f = pullbackMetric g) (x : M) (hn : mvfderiv I f x ≠ 0) (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas I ∞ M) (hx : x ∈ e.source) : ∃ ε b : ℝ, (ε=1 ∨ ε= -1) ∧ ∀ᶠ y in 𝓝 x, g y = ε*f y+b.
* local_signed_motion (f g) hfg x hn : same conclusion, taking chartAt E x.

Use the chart derivative isomorphism and chain rule to preserve nonvanishing. Coordinator pullbackMetric_eq_iff_chart_inner gives the actual derivative-product equality on e.target. Apply ScalarTarget in the open chart image and transport the signed equality back by continuity and the chart inverse identity. No global finite-cover, compactness, connectivity, target dimension >1 or additional comparison regularity assumptions.
