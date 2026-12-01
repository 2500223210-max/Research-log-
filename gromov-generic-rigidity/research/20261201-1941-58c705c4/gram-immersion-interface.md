# From the Gram denominator to an immersion point

In GenericRigidity.Jets.GramImmersion, importing NormalPolynomial, use the following three equivalences:

* gram_det_ne_zero_iff_injective (J : Matrix (Fin q) (Fin n) ℝ) : (Jᵀ * J).det ≠ 0 ↔ Function.Injective J.mulVec.
* eval_normalJetDenominator_ne_zero_iff (Y : OrdinaryJet n q 2) : eval (Function.uncurry Y) (normalJetDenominator n q) ≠ 0 ↔ Function.Injective (twoJetJacobian Y).mulVec.
* eval_normalJetDenominator_jetAt_ne_zero_iff_on (hU : IsOpen U) (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U) : eval (Function.uncurry (jetAt 2 F x)) (normalJetDenominator n q) ≠ 0 ↔ Function.Injective (fderiv ℝ F x).

Also export the last equivalence directly under DifferentiableAt ℝ F x, the weaker pointwise hypothesis needed to express J in terms of the actual derivative. No restrictions on n and q are required.

For construction of a joint polynomial, also export twoJetJacobian_surjective : Function.Surjective (twoJetJacobian (n := n) (q := q)) and normalJetDenominator_ne_zero (hq : n ≤ q) : normalJetDenominator n q ≠ 0. The witness has a Jacobian with leading identity block.
