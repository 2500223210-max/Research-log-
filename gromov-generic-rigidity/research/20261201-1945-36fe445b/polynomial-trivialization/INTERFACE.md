# Moving-center polynomial inverse

No existing PolynomialTrivialization source or prior claim in locally fetched source and ownership records. Import JetEvaluation for the affine jet formula. Names live in GenericRigidity.Jets.Ordinary. Write E = Fin n → ℝ, F = Fin q → ℝ, U = Jets.OrdinaryJet n q s.

* contDiff_primaryJetAt (s) (hf : ContDiff ℝ ∞ f) : ContDiff ℝ ∞ (Jets.jetAt s f)
* contDiff_parameterJetEquiv_apply : ContDiff ℝ ∞ (fun z : E × U => parameterJetEquiv n q s z.1 z.2)
* contDiff_parameterJetEquiv_symm_apply : ContDiff ℝ ∞ (fun z : E × U => (parameterJetEquiv n q s z.1).symm z.2)
* solveParameter (s : ℕ) (f : E → F) (z : U × E) : U
* jetAt_solveParameter (s) (hf : ContDiff ℝ ∞ f) (J : U) (c : E) : Jets.jetAt s (f + parameterPolynomial (solveParameter s f (J,c))) c = J
* solveParameter_jetAt (s) hf (u : U) (c : E) : solveParameter s f (Jets.jetAt s (f + parameterPolynomial u) c,c) = u
* contDiff_solveParameter (s) hf : ContDiff ℝ ∞ (solveParameter s f)

The inverse is translation by -c, and joint smoothness will follow by expanding the linear parameter in a finite basis with smooth translated polynomial jets as columns.
