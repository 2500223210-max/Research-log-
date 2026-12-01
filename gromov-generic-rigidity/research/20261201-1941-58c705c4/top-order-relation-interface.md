# Top-order relation

Module `GenericRigidity.Jets.TopOrderRelation` depends on `RelationDerivative` and `Truncation`. The following interface fixes the actual target before implementation.

```lean
theorem exists_relation_pderiv_outside_range {ι κ λ : Type}
    (f : ι → MvPolynomial κ ℝ) (e : λ → ι) (he : Function.Injective e)
    (hlow : AlgebraicIndependent ℝ (f ∘ e))
    (h : ∃ P : MvPolynomial ι ℝ, P ≠ 0 ∧ aeval f P = 0) :
    ∃ (P : MvPolynomial ι ℝ) (i : ι), i ∉ Set.range e ∧
      P ≠ 0 ∧ aeval f P = 0 ∧ aeval f (pderiv i P) ≠ 0

def metricVariableLift {n s t : ℕ} (h : s ≤ t) :
    MetricVariable n s → MetricVariable n t

theorem metricJetFamily_lift {n s t : ℕ} (q : ℕ) (h : s ≤ t) (v : MetricVariable n s) :
    metricJetFamily q t (metricVariableLift h v) =
      rename (includeJetVariable (Nat.add_le_add_right h 1)) (metricJetFamily q s v)

def HasMetricRelation (n q s : ℕ) : Prop :=
  ∃ P : MvPolynomial (MetricVariable n s) ℝ, P ≠ 0 ∧ aeval (metricJetFamily q s) P = 0

theorem exists_least_metricRelation_top_partial {n q : ℕ}
    (h : ∃ s, HasMetricRelation n q s) :
    ∃ K, (∀ k < K, ¬ HasMetricRelation n q k) ∧
      ∃ (P : MvPolynomial (MetricVariable n K) ℝ) (v : MetricVariable n K),
        order v.2.val = K ∧ P ≠ 0 ∧ aeval (metricJetFamily q K) P = 0 ∧
          aeval (metricJetFamily q K) (pderiv v P) ≠ 0
```

At least order any nonzero relation uses a variable of that order. Minimizing ordinary total degree at this fixed order forces every nonzero partial of the minimizer to survive pullback, including one in that block. This bypasses weighted-degree machinery. Cases K=0 and K>0 are handled separately; the assertion K≥1 requires order-zero algebraic independence and is a further task.
