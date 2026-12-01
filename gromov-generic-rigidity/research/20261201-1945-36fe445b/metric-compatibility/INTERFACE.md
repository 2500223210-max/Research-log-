# Finite metric polynomial compatibility

Fixed primary input Jets/Metric.lean at 87df046f42e62460684752d3eba177b4ca66ab14. Imports are that module, our PrimaryAdapter and Ordinary/SmoothMetric, and mathlib polynomial function extensionality over the infinite field of real numbers. Namespace GenericRigidity.Jets.Ordinary, with P below standing for GenericRigidity.Jets.

* formalMetricJet_primaryJetEquiv (u : P.OrdinaryJet n q (s+1)) (i j : Fin n) (α : P.JetIndex n s) : formalMetricJet (primaryJetEquiv n q (s+1) u) i j (primaryIndexEquiv n s α) = P.metricJet u i j α
* rename_metricJetPolynomial_primary (q : ℕ) (i j : Fin n) (α : P.JetIndex n s) : MvPolynomial.rename (fun v : Fin q × MultiIndex n (s+1) => (v.1, (primaryIndexEquiv n (s+1)).symm v.2)) (metricJetPolynomial (primaryIndexEquiv n s α) i j) = P.metricJetPoly q s i j α

The common realizing map is the primary factorial-normalized Taylor polynomial at zero. Both conclusions quantify over all finite inputs, including zeroth order and empty target families. The second is equality in the real polynomial ring.
