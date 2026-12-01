# Coordinate invariance of the actual scalar critical set

Namespace GenericRigidity. V n = EuclideanSpace ℝ (Fin n). Use chartScalarJet from ScalarJetRigidity; no alternate jet nor topology. The two charts are arbitrary members of the maximal smooth atlas with x in both sources.
* chartScalarJet_mem_critical_iff (f : C∞(M,V 1)) {e d : OpenPartialHomeomorph M (V n)} (he : e ∈ maximalAtlas …) (hd : d ∈ maximalAtlas …) {x} (hxe : x ∈ e.source) (hxd : x ∈ d.source) : chartScalarJet f e x ∈ critical n 2 ↔ chartScalarJet f d x ∈ critical n 2.
* chartAt_avoids_scalarCritical_of_cover (f) (charts : ι → OpenPartialHomeomorph M (V n)) (hcharts : ∀ i, charts i ∈ maximalAtlas …) (h : ∀ x, ∃ i, x ∈ (charts i).source ∧ chartScalarJet f (charts i) x ∉ critical n 2) : ∀ x, chartScalarJet f (chartAt (V n) x) x ∉ critical n 2.

Both charts' scalar coordinate expressions are smooth on the open ordinary chart targets. Characterize membership by zero first Fréchet derivative and zero derivative of the first derivative. Use the Hessian chain rule for the transition (both summands vanish), its inverse, and germ equality near the overlap. e4c's RankFrameBridge and DerivativeTransport were checked: the latter concerns affine postcomposition and does not replace this nonlinear source transition.
