# Scalar-target local motion

No competing exact Local/ScalarTarget source or task found in the fetched remote branch registries. Namespace GenericRigidity.Local.ScalarTarget. E is a real normed vector space (finite-dimensional Euclidean charts included).

* local_motion_of_fderiv_products (hU : IsOpen U) (hc : c∈U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) (hm : ∀ x∈U, ∀ v w, fderiv ℝ g x v * fderiv ℝ g x w = fderiv ℝ f x v * fderiv ℝ f x w) (hn : fderiv ℝ f c ≠ 0) : ∃ r>0, Metric.ball c r ⊆ U ∧ ∃ ε b : ℝ, (ε=1 ∨ ε= -1) ∧ ∀ x∈Metric.ball c r, g x = ε * f x + b.
* local_motion_of_pullbackMetric for bundled flat smooth scalar f,g, same U,c and hn, assuming Set.EqOn (pullbackMetric g) (pullbackMetric f) U, with identical conclusion.

Choose v with df_c(v)≠0. Squared rows give dg_c(v)=ε df_c(v) for a sign. By derivative continuity, dg(v)+ε df(v) stays nonzero in a ball. Equality of squares and cancellation fix that same sign there and force df(v)≠0. Pairing v with every w identifies the whole covector dg=ε df. Apply the mean value theorem on the convex ball to obtain the constant offset. No comparison-map immersion, closeness, or general-target statement.

The actual tensor field has a dependent codomain TangentSpace at x. The bundled signature therefore spells pointwise equality on U as ∀ x ∈ U, pullbackMetric g x = pullbackMetric f x. This is the intended EqOn quantifier without trying to coerce a dependent section to a nondependent function.
