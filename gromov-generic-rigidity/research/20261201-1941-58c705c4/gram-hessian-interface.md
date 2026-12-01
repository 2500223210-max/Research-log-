# Canonical tangent gradient lift and the second symbol identity

New module `GenericRigidity.Jets.GramHessian` imports HessianSymbol. Write J=∂F with q rows and n columns and M=JᵀJ. On the open subset where det M≠0, define tangentGradientField F u = J M⁻¹ du. Prove its local smoothness and Jᵀ(tangentGradientField)=du. This removes the matching-field input from HessianSymbol. Intended output:
```lean
theorem metricPrincipalSymbol_hessian_on {F G : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U)
    (hinj : Function.Injective (fderiv ℝ F x))
    (hm : ∀ i j, Set.EqOn (smoothMetric F i j) (smoothMetric G i j) U)
    (a : Fin q) (ξ : Fin n → ℝ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K F x) ξ
      (fun b => hessianResidual F (tangentGradientField F (fun y => G y a)) (fun y => G y a) b x) = 0
```
The residual is written in Euclidean coordinate derivatives and inverse-Gram projection. Comparison with the intrinsic Levi-Civita connection is a separate statement.
