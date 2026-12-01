# Primary Finsupp jet adapter: frozen interface

Only immutable primary import GenericRigidity.Jets.Taylor (including its Basic dependency); local import GenericRigidity.Jets.SmoothCoordinates. Fixed primary branch 87df046f42e62460684752d3eba177b4ca66ab14, source blobs in ../pullback-coordinates/PRIMARY_ADAPTER.md. New declarations live in GenericRigidity.Jets.Ordinary and full primary names remain under GenericRigidity.Jets.
```lean
def primaryIndexEquiv (n s : ℕ) : GenericRigidity.Jets.JetIndex n s ≃ MultiIndex n s
def primaryJetEquiv (n q s : ℕ) : GenericRigidity.Jets.OrdinaryJet n q s ≃ₗ[ℝ] OrdinaryJet n q s
theorem primaryIndex_multiFactorial (α : GenericRigidity.Jets.JetIndex n s) :
  multiFactorial (primaryIndexEquiv n s α) = GenericRigidity.Jets.multiFactorial α.val
theorem taylorPolynomial_primaryJetEquiv (u : GenericRigidity.Jets.OrdinaryJet n q s) (a : Fin q) :
  taylorPolynomial (primaryJetEquiv n q s u) a = GenericRigidity.Jets.taylorPolynomial u a
theorem coordinatePartials_eq_partialWord (w : List (Fin n)) (hf : ContDiff ℝ ∞ f) :
  GenericRigidity.Jets.coordinatePartials f w = partialWord w f
theorem primaryJetEquiv_jetAt (s : ℕ) (hf : ContDiff ℝ ∞ f) (c : Fin n → ℝ) :
  primaryJetEquiv n q s (GenericRigidity.Jets.jetAt s f c) = smoothJetAt s f c
```
The index map preserves every coordinate and exact exponent; the jet linear equivalence precomposes each scalar target component with the inverse index map. No source other than this module and owned notes edited. No foreign metric, scalar, Dimension or aggregate import in this layer.
