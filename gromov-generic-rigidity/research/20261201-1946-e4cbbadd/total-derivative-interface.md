# Total derivative on ordinary jets

Frozen implementation dependency: GenericRigidity.Jets.Basic/Taylor, branch 87df046f42e62460684752d3eba177b4ca66ab14 (source blobs a3f92886e01930d941024dcdd94ed2e1181cb58d, 9cccd070cd09b31dce4a2196c78b13b85812469a). The alternative coordinate type and metric derivations at dd31e29 are not used. Fixed paper section 4, TeX blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1.

Let Vₛ = Fin q × Jets.JetIndex n s. Export totalDerivative i R : MvPolynomial Vₛ₊₁ ℝ for R : MvPolynomial Vₛ ℝ. It is the sum of the renamed partial ∂R/∂z_(a,α) times X_(a,α+eᵢ). With f : (Fin n → ℝ) → Fin q → ℝ smooth, fderiv_eval_jetAt_single identifies the directional derivative of x ↦ eval (uncurry (Jets.jetAt s f x)) R on Pi.single i 1 with eval (uncurry (Jets.jetAt (s+1) f x)) (totalDerivative i R). The jet's derivative-order list comes directly from Jets.Taylor. Coordinate list permutation invariance for smooth maps is proved using symmetry of second derivatives. No formal coordinate jet is silently treated as holonomic.

The checked open-chart theorem is `fderiv_eval_jetAt_single_on hU hf R hx i`, with `hf : ContDiffOn ℝ ∞ f U`. It has the same derivative equality restricted to x ∈ U. The methods `contDiffOn_jetAt hU hf s` and `contDiffOn_eval_jetAt hU hf R` supply smoothness on that open domain. For finite abstract coordinates, `fderiv_eval_apply R x v` gives the ordinary pderiv Jacobian paired with any fiber variation v. Source hash, compile and audit evidence appear in the report.

Its immediate consumers are the polynomial critical-set density implication and the finite fiber Jacobian calculation. The separate regular-level proof will be tracked in RegularFiberDimension.
