# Metric jet polynomial interface

Module `GenericRigidity.Jets.Metric`, namespace `GenericRigidity.Jets`. Dependency on the coordinated ordinary jet API in `GenericRigidity.Jets.Basic`.

```lean
abbrev JetVariable (n q s : ℕ) := Fin q × JetIndex n s
def splitWeight {n : ℕ} (β γ : MultiIndex n) : ℕ
def metricJetPoly {n : ℕ} (q s : ℕ) (i j : Fin n) (α : JetIndex n s) :
    MvPolynomial (JetVariable n q (s+1)) ℝ
def metricJet {n q s : ℕ} (u : OrdinaryJet n q (s+1)) (i j : Fin n)
    (α : JetIndex n s) : ℝ
```

Sum over target components and all pairs β + γ = α, with weight ∏ₖ choose(βₖ+γₖ, βₖ). Factors are coordinates at β+eᵢ and γ+eⱼ. Evaluation `eval_metricJetPoly` matches the numerical Leibniz expression. Polynomial theorems `metricJetPoly_isHomogeneous`, `metricJetPoly_totalDegree_le`, and `metricJetPoly_comm` target homogeneous degree two, total degree at most two, and symmetry. The finite polynomial variable type uses exactly order ≤ s+1. An analytic identification with the actual iterated derivatives of smooth pullbacks is a separate bridge.

The polynomial-input bridge additionally imports `GenericRigidity.Jets.Taylor`. Its signatures are
```lean
def polynomialMapJet {n q : ℕ} (s : ℕ) (f : Fin q → MvPolynomial (Fin n) ℝ) :
    OrdinaryJet n q s
def polynomialMetric {n q : ℕ} (f : Fin q → MvPolynomial (Fin n) ℝ) (i j : Fin n) :
    MvPolynomial (Fin n) ℝ
theorem metricJet_polynomialMap {n q s : ℕ} (f : Fin q → MvPolynomial (Fin n) ℝ)
    (i j : Fin n) (α : JetIndex n s) :
    metricJet (polynomialMapJet (s+1) f) i j α =
      polynomialCoordinate (polynomialMetric f i j) α.val
```

The canonical family for algebraic dependence descends to unordered pairs:
```lean
abbrev MetricVariable (n s : ℕ) := Sym2 (Fin n) × JetIndex n s
def metricJetFamily {n : ℕ} (q s : ℕ) :
    MetricVariable n s → MvPolynomial (JetVariable n q (s+1)) ℝ
theorem card_metricVariable (n s : ℕ) :
    Fintype.card (MetricVariable n s) = (n+1).choose 2 * (n+s).choose n
```
Dependency: `Mathlib.Data.Sym.Card`. Swapped pairs give the same index by construction; all diagonal pairs are included.
