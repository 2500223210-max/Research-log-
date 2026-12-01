# Simultaneous polynomial conditions at different ordinary jet orders

Module Jets/JointPolynomial.lean. Fix a finite index type ι, orders t : ι → ℕ, hs : ∀ i, t i ≤ s, and p : (i : ι) → MvPolynomial (JetVariable n q (t i)) ℝ. Define jetPolynomialLift (h : k ≤ s) (P : MvPolynomial (JetVariable n q k) ℝ) := rename (includeJetVariable h) P. Define jointJetPolynomial hs p := ∏ i, jetPolynomialLift (hs i) (p i). Export:

* jetPolynomialLift_ne_zero_iff h P equates nonvanishing as a polynomial with P ≠ 0;
* jointJetPolynomial_ne_zero_iff hs p equates nonvanishing as a polynomial with ∀ i, p i ≠ 0;
* eval_jointJetPolynomial_ne_zero_iff hs p w tests each factor against the restriction of one fixed numerical s-jet w;
* eval_jointJetPolynomial_jetAt_ne_zero_iff hs p F x tests each lower-order polynomial against jetAt (t i) F x;
* exists_smooth_jointJet_nonzero hs p hp realizes the product and all factors simultaneously at zero on a globally smooth map, allowing the individual nonzero-polynomial proofs to have different witnesses.

Use the existing general simultaneous-nonvanishing result for one variable type and the existing Taylor realization. The product with an empty family is one. No topological generic-map assumption.

For products written explicitly instead of through a dependent family, export eval_jetPolynomialLift h P w : eval w (jetPolynomialLift h P) = eval (w ∘ includeJetVariable h) P and eval_jetPolynomialLift_jetAt h P F x : eval (Function.uncurry (jetAt s F x)) (jetPolynomialLift h P) = eval (Function.uncurry (jetAt k F x)) P.
