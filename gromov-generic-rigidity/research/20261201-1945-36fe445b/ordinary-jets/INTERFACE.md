# Frozen interface v1

Namespace `GenericRigidity.Jets`, with explicit natural-number dimensions and order.
All definitions are local algebra at a marked origin in Euclidean coordinates, with no topology, manifold, immersion or genericity assumptions.

```lean
def MultiIndex (n s : ℕ) := {α : Fin n → ℕ // ∑ i, α i ≤ s}
abbrev OrdinaryJet (n q s : ℕ) := Fin q → MultiIndex n s → ℝ
def exponent (α : MultiIndex n s) : Fin n →₀ ℕ
def multiFactorial (α : MultiIndex n s) : ℕ
noncomputable def taylorPolynomial (J : OrdinaryJet n q s) (a : Fin q) :
  MvPolynomial (Fin n) ℝ
theorem coeff_taylorPolynomial (J : OrdinaryJet n q s) (a : Fin q) (α : MultiIndex n s) :
  (taylorPolynomial J a).coeff (exponent α) = J a α / (multiFactorial α : ℝ)
theorem recover_ordinary_coordinate (J : OrdinaryJet n q s) (a : Fin q) (α : MultiIndex n s) :
  (taylorPolynomial J a).coeff (exponent α) * (multiFactorial α : ℝ) = J a α
theorem taylorPolynomial_injective : Function.Injective (taylorPolynomial (n := n) (q := q) (s := s))
```

Prerequisites: bounded-total-degree indices form a finite type, ordinary functions on Fin n embed in finitely supported exponent vectors, coefficient of a monomial, factorials nonzero in ℝ. Extension targets: dimension by counting multisets with one slack coordinate; comparison to genuine partial derivatives, a separate theorem required for analytic realization.

## v2. Analytic and counting extensions

`card_multiIndex (n s) : Fintype.card (MultiIndex n s) = (n+s).choose n` and `finrank_ordinaryJet (n q s) : Module.finrank ℝ (OrdinaryJet n q s) = q * (n+s).choose n` implement stars and bars by a slack coordinate.

`partialWord (w : List (Fin n)) (f : (Fin n → ℝ) → ℝ) : (Fin n → ℝ) → ℝ` iterates actual univariate `deriv` on coordinate slices, processing directions from the head. Proposed result `partialWord_taylorPolynomial` takes J, a, α and w with `∀ i, w.count i = α.val i` and states the derivative of the evaluated Taylor polynomial at zero equals J a α. A canonical list can be obtained from the multiset of the exponent. This requires a separate polynomial calculus proof.
