# Extraction of the principal metric symbol

New module: `GenericRigidity.Jets.MetricSymbol`; imports frozen `MetricVariation`.

```lean
def covectorPower (ξ : Fin n → ℝ) (α : MultiIndex n) : ℝ := ∏ i, ξ i ^ α i
def symbolMultiplier (K : ℕ) (ξ x : Fin n → ℝ) : (Fin n → ℝ) → ℝ
def metricPrincipalSymbol (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) (b : Sym2 (Fin n) → ℝ) : ℝ
theorem metricLinearization_multiplier_on {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) (B : SymmetricField n)
    (hB : ∀ z, ContDiffOn ℝ ∞ (B z) U) :
    metricLinearization P m (fun z y => symbolMultiplier K ξ x y * B z y) x =
      metricPrincipalSymbol P m ξ (fun z => B z x)
```

The multiplier is an explicit translated Taylor polynomial. Its derivatives below K vanish and its top derivatives are ξ^α, the ordinary jet of ℓ^K/K!, so no extra factorial remains in the extracted symbol. The formula should include K=0. A separate geometric input is required for the tangent and Hessian annihilation identities.
