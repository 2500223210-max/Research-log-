# Primary metric jet of the bundled flat pullback

Namespace GenericRigidity.Jets.Ordinary. Write P for GenericRigidity.Jets, E for Fin n → ℝ, H q for EuclideanSpace ℝ (Fin q), u(f) for P.jetAt (s+1) (fun x a => f x a) c, and row(f) for fun x => pullbackMetric f x (Pi.single i 1) (Pi.single j 1). For every flat bundled smooth f : E → H q, c : E, i j : Fin n and α : P.JetIndex n s, freeze:

* primaryMetricJet_pullbackMetric_flat : P.metricJet (u(f)) i j α = P.coordinatePartials (row(f)) α.val.toMultiset.toList c
* eval_primaryMetricJetPoly_pullbackMetric_flat : MvPolynomial.eval (Function.uncurry (u(f))) (P.metricJetPoly q s i j α) = P.coordinatePartials (row(f)) α.val.toMultiset.toList c
* primaryMetricJet_eq_of_pullbackMetric_eq_flat : pullbackMetric f = pullbackMetric g → P.metricJet (u(f)) i j α = P.metricJet (u(g)) i j α, for independent target dimensions q and r.

The derivative on the right uses the primary iterated Fréchet coordinate derivatives. Input hypotheses concern smooth bundled maps only. Pullback comparison means equality at every source point (equality at just c would not control derivatives). Dependencies are the frozen MetricCompatibility, PrimaryAdapter and PullbackCoordinates modules. No general chart formula.
