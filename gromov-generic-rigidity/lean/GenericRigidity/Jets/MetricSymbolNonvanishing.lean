module

public import GenericRigidity.Jets.MetricSymbol
public import GenericRigidity.Jets.MetricZeroOrder
public import GenericRigidity.GraphPencil
public import Mathlib.Topology.Algebra.MvPolynomial

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets.SymbolNonvanishing

open MvPolynomial Set
open scoped ContDiff
variable {n K : ℕ}

/-- The symbol on one basis tensor, as a polynomial in the covector. -/
def metricSymbolPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (b : Sym2 (Fin n)) : MvPolynomial (Fin n) ℝ :=
  ∑ α : JetIndex n K, monomial α.val
    (if order α.val = K then eval m (pderiv (b, α) P) else 0)

theorem coeff_metricSymbolPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (b : Sym2 (Fin n)) (α : JetIndex n K) :
    (metricSymbolPolynomial P m b).coeff α.val =
      if order α.val = K then eval m (pderiv (b, α) P) else 0 := by
  classical
  simp only [metricSymbolPolynomial, coeff_sum, coeff_monomial, Subtype.coe_inj]
  simp

theorem eval_metricSymbolPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (b : Sym2 (Fin n)) (ξ : Fin n → ℝ) :
    eval ξ (metricSymbolPolynomial P m b) = metricPrincipalSymbol P m ξ (Pi.single b 1) := by
  classical
  rw [metricSymbolPolynomial, map_sum, metricPrincipalSymbol, Fintype.sum_prod_type]
  rw [Finset.sum_eq_single b]
  · apply Finset.sum_congr rfl
    intro α _
    rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _)]
    split <;> simp_all [covectorPower]
  · intro b' _ h
    apply Finset.sum_eq_zero
    intro α _
    simp [h]
  · simp

/-- A surviving top coefficient gives an open dense set of covectors on which
a single fixed basis test already detects the nonzero principal symbol. -/
theorem open_dense_metricPrincipalSymbol_ne_zero
    (P : MvPolynomial (MetricVariable n K) ℝ) (m : MetricVariable n K → ℝ)
    (b : Sym2 (Fin n)) (α : JetIndex n K) (hα : order α.val = K)
    (h : eval m (pderiv (b, α) P) ≠ 0) :
    IsOpen {ξ | metricPrincipalSymbol P m ξ (Pi.single b 1) ≠ 0} ∧
    Dense {ξ | metricPrincipalSymbol P m ξ (Pi.single b 1) ≠ 0} := by
  have hpoly : metricSymbolPolynomial P m b ≠ 0 := by
    intro hz
    apply h
    simpa [coeff_metricSymbolPolynomial, hα] using congrArg (fun p : MvPolynomial (Fin n) ℝ => p.coeff α.val) hz
  simp_rw [← eval_metricSymbolPolynomial]
  exact ⟨isOpen_ne_fun (metricSymbolPolynomial P m b).continuous_eval continuous_const,
    Graph.dense_polynomial_nonzero _ hpoly⟩

/-- Evaluating the highest-order partial after polynomial substitution agrees with its
value at the metric jet of a smooth map on a chart domain. -/
theorem eval_topPartial_metricJet_on {q : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (P : MvPolynomial (MetricVariable n K) ℝ)
    (v : MetricVariable n K) :
    eval (Function.uncurry (jetAt (K+1) F x)) (aeval (metricJetFamily q K) (pderiv v P)) =
      eval (smoothMetricJet K F x) (pderiv v P) := by
  rw [show smoothMetricJet K F x = _ from funext (smoothMetricJet_eq_eval_on hU hx hF)]
  exact comp_aeval_apply _ (aeval (Function.uncurry (jetAt (K+1) F x))) _

/-- An explicit open condition on the ordinary map jet suffices for the symbol to be
nonzero on an open dense set of cotangent directions at the actual smooth map. -/
theorem open_dense_metricPrincipalSymbol_ne_zero_on {q : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (P : MvPolynomial (MetricVariable n K) ℝ)
    (v : MetricVariable n K) (hv : order v.2.val = K)
    (h : eval (Function.uncurry (jetAt (K+1) F x)) (aeval (metricJetFamily q K) (pderiv v P)) ≠ 0) :
    IsOpen {ξ | metricPrincipalSymbol P (smoothMetricJet K F x) ξ (Pi.single v.1 1) ≠ 0} ∧
    Dense {ξ | metricPrincipalSymbol P (smoothMetricJet K F x) ξ (Pi.single v.1 1) ≠ 0} := by
  rw [eval_topPartial_metricJet_on hU hx hF] at h
  exact open_dense_metricPrincipalSymbol_ne_zero P _ _ _ hv h

/-- In the maximal target dimension there is a positive-order universal relation with a
nonzero ordinary map-jet polynomial whose complement ensures generic nonvanishing in ξ. -/
theorem exists_metricRelation_open_dense_symbol (n : ℕ) (hn : 2 ≤ n) :
    let N := n * (n+1) / 2 - 1
    ∃ K, 0 < K ∧ ∃ (P : MvPolynomial (MetricVariable n K) ℝ) (v : MetricVariable n K),
      order v.2.val = K ∧ P ≠ 0 ∧ aeval (metricJetFamily N K) P = 0 ∧
        aeval (metricJetFamily N K) (pderiv v P) ≠ 0 ∧
        ∀ {F : (Fin n → ℝ) → Fin N → ℝ} {U : Set (Fin n → ℝ)}, IsOpen U → ∀ {x}, x ∈ U →
          ContDiffOn ℝ ∞ F U →
          eval (Function.uncurry (jetAt (K+1) F x)) (aeval (metricJetFamily N K) (pderiv v P)) ≠ 0 →
          IsOpen {ξ | metricPrincipalSymbol P (smoothMetricJet K F x) ξ (Pi.single v.1 1) ≠ 0} ∧
          Dense {ξ | metricPrincipalSymbol P (smoothMetricJet K F x) ξ (Pi.single v.1 1) ≠ 0} := by
  obtain ⟨K, hK, _, P, v, hv, hp, he, hd⟩ := exists_positive_least_metricRelation_top_partial n hn
  exact ⟨K, hK, P, v, hv, hp, he, hd,
    fun {_ _} hU {_} hx hF h => open_dense_metricPrincipalSymbol_ne_zero_on hU hx hF P v hv h⟩

end GenericRigidity.Jets.SymbolNonvanishing
