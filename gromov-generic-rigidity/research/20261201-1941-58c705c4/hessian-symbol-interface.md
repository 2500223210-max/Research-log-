# Hessian symbol under first-derivative matching

New module `GenericRigidity.Jets.HessianSymbol` depends on MetricSymbol. For a scalar component u=Gᵃ and a smooth field A along F, define the symmetric residual
Hᵢⱼ = (∂ⱼ∂ᵢu + ∂ᵢ∂ⱼu − ∑ᵦ Aᵦ(∂ⱼ∂ᵢFᵦ+∂ᵢ∂ⱼFᵦ))/2.
The immediate target is
```lean
theorem metricPrincipalSymbol_hessianMatched_on {F G A : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U) (hA : ContDiffOn ℝ ∞ A U)
    (hm : ∀ i j, Set.EqOn (smoothMetric F i j) (smoothMetric G i j) U)
    (a : Fin q) (hmatch : ∀ i, Set.EqOn (gradientPair F A i) (coordDeriv i (fun y => G y a)) U)
    (ξ : Fin n → ℝ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K F x) ξ
      (fun b => hessianResidual F A (fun y => G y a) b x) = 0
```
Matching of first derivatives is a genuine extra input at this stage. Differentiate that equality on the chart, compare the tangent variation W=φA with the single-component variation of G, and extract the remaining tensor. A next module will construct a canonical tangent choice A from the inverse metric and compare the residual with the covariant Hessian.
