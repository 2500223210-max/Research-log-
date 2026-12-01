# Polynomial parameters for moving marked points

Checked locally available origin branch TASK/COORDINATION records and source paths. No PolynomialParameters path claim found. Primary Taylor realization, Ordinary.PrimaryAdapter and Ordinary.FiniteDeterminacy supply the normalized parameter and polynomial recovery. The topology and avoidance constructions have separate owners.

All names below are in GenericRigidity.Jets.Ordinary. Write U for GenericRigidity.Jets.OrdinaryJet n q s and E for Fin n → ℝ.

* parameterPolynomial (u : U) (x : E) : Fin q → ℝ, evaluating the unshifted Taylor polynomial.
* contDiff_parameterPolynomial : ContDiff ℝ ∞ (fun z : U × E => parameterPolynomial z.1 z.2).
* parameterJetEquiv (n q s : ℕ) (c : E) : U ≃L[ℝ] U.
* parameterJetEquiv_apply (c : E) (u : U) : parameterJetEquiv n q s c u = GenericRigidity.Jets.jetAt s (parameterPolynomial u) c.
* fderiv_jetAt_parameterPolynomial (c : E) (u : U) : fderiv ℝ (fun v : U => GenericRigidity.Jets.jetAt s (parameterPolynomial v) c) u = (parameterJetEquiv n q s c).toContinuousLinearMap.

Arbitrary dimensions n,q and order s. The same coefficient parameter family serves every marked point; the parameter linear equivalence depends on c.
