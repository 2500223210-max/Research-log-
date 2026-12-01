module

public import GenericRigidity.Jets.MetricSymbol
public import GenericRigidity.Jets.MetricZeroOrder
public import GenericRigidity.GraphPencil

@[expose] public section
noncomputable section

namespace GenericRigidity.Jets

open MvPolynomial

variable {n q K : ℕ}

/-- The covector polynomial of one independent symmetric-entry component of
the actual principal symbol. -/
def metricSymbolComponent (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (c : Sym2 (Fin n)) : MvPolynomial (Fin n) ℝ :=
  ∑ α : JetIndex n K, monomial α.val
    (if order α.val = K then eval m (pderiv (c, α) P) else 0)

theorem coeff_metricSymbolComponent (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (c : Sym2 (Fin n)) (α : JetIndex n K) :
    (metricSymbolComponent P m c).coeff α.val =
      if order α.val = K then eval m (pderiv (c, α) P) else 0 := by
  classical
  simp [metricSymbolComponent, coeff_monomial, Subtype.coe_inj]

theorem metricSymbolComponent_homogeneous (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (c : Sym2 (Fin n)) :
    (metricSymbolComponent P m c).IsHomogeneous K := by
  classical
  apply IsHomogeneous.sum
  intro α _
  by_cases hα : order α.val = K
  · simp only [ite_eq_left hα]
    exact isHomogeneous_monomial _ hα
  · simp only [ite_eq_right hα, monomial_zero]
    exact isHomogeneous_zero _ _ _

theorem eval_metricSymbolComponent (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (c : Sym2 (Fin n)) (ξ : Fin n → ℝ) :
    eval ξ (metricSymbolComponent P m c) =
      ∑ α : JetIndex n K, if order α.val = K then
        eval m (pderiv (c, α) P) * covectorPower ξ α.val else 0 := by
  classical
  simp only [metricSymbolComponent, map_sum, eval_monomial]
  apply Finset.sum_congr rfl
  intro α _
  rw [Finsupp.prod_fintype _ _ (fun _ => pow_zero _)]
  split <;> simp [covectorPower]

/-- The principal symbol as a linear map from symmetric forms to covector
polynomials, before evaluating the covector. -/
def metricSymbolPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) :
    (Sym2 (Fin n) → ℝ) →ₗ[ℝ] MvPolynomial (Fin n) ℝ where
  toFun b := ∑ c, b c • metricSymbolComponent P m c
  map_add' b d := by simp [add_smul, Finset.sum_add_distrib]
  map_smul' a b := by simp [mul_smul, Finset.smul_sum]

theorem metricSymbolPolynomial_single (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (c : Sym2 (Fin n)) :
    metricSymbolPolynomial P m (Pi.single c 1) = metricSymbolComponent P m c := by
  classical
  simp [metricSymbolPolynomial, Pi.single_apply]

theorem eval_metricSymbolPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (b : Sym2 (Fin n) → ℝ) (ξ : Fin n → ℝ) :
    eval ξ (metricSymbolPolynomial P m b) = metricPrincipalSymbol P m ξ b := by
  classical
  change eval ξ (∑ c, b c • metricSymbolComponent P m c) = _
  simp only [map_sum, smul_eq_C_mul, map_mul, eval_C,
    eval_metricSymbolComponent, Finset.mul_sum]
  unfold metricPrincipalSymbol
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro c _
  apply Finset.sum_congr rfl
  intro α _
  split <;> ring

theorem metricSymbolComponent_ne_zero (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (c : Sym2 (Fin n)) (α : JetIndex n K)
    (hα : order α.val = K) (hP : eval m (pderiv (c, α) P) ≠ 0) :
    metricSymbolComponent P m c ≠ 0 := by
  intro hz
  have hc := congrArg (fun Q : MvPolynomial (Fin n) ℝ => Q.coeff α.val) hz
  apply hP
  simpa [coeff_metricSymbolComponent, hα] using hc

/-- The symbol coefficient is an actual polynomial of the ordinary map jet. -/
def metricSymbolCoefficient (q : ℕ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (v : MetricVariable n K) : MvPolynomial (JetVariable n q (K+1)) ℝ :=
  aeval (metricJetFamily q K) (pderiv v P)

theorem eval_metricSymbolCoefficient (P : MvPolynomial (MetricVariable n K) ℝ)
    (v : MetricVariable n K) (u : JetVariable n q (K+1) → ℝ) :
    eval u (metricSymbolCoefficient q P v) =
      eval (fun w => eval u (metricJetFamily q K w)) (pderiv v P) := by
  change aeval u (aeval (metricJetFamily q K) (pderiv v P)) = _
  rw [comp_aeval_apply]
  rfl

/-- A surviving coefficient makes the symbol nonzero on a dense set of
covectors, using a fixed coordinate test form. -/
theorem dense_metricSymbol_nonzero (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (c : Sym2 (Fin n)) (α : JetIndex n K)
    (hα : order α.val = K) (hP : eval m (pderiv (c, α) P) ≠ 0) :
    Dense {ξ : Fin n → ℝ | metricPrincipalSymbol P m ξ (Pi.single c 1) ≠ 0} := by
  have h := Graph.dense_polynomial_nonzero (metricSymbolComponent P m c)
    (metricSymbolComponent_ne_zero P m c α hα hP)
  simpa only [← metricSymbolPolynomial_single P m c, eval_metricSymbolPolynomial] using h

theorem dense_metricSymbol_nonzero_of_mapJet
    (P : MvPolynomial (MetricVariable n K) ℝ) (c : Sym2 (Fin n)) (α : JetIndex n K)
    (hα : order α.val = K) (u : JetVariable n q (K+1) → ℝ)
    (hu : eval u (metricSymbolCoefficient q P (c, α)) ≠ 0) :
    Dense {ξ : Fin n → ℝ |
      metricPrincipalSymbol P (fun w => eval u (metricJetFamily q K w)) ξ (Pi.single c 1) ≠ 0} := by
  apply dense_metricSymbol_nonzero P _ c α hα
  simpa only [eval_metricSymbolCoefficient] using hu

/-- The maximal-target relation supplies a genuine nonzero ordinary-jet
coefficient polynomial; its witness need not be the graph-model jet. -/
theorem exists_nonzero_metricSymbolCoefficient (n : ℕ) (hn : 2 ≤ n) :
    let N := n * (n+1) / 2 - 1
    ∃ (K : ℕ) (P : MvPolynomial (MetricVariable n K) ℝ) (v : MetricVariable n K),
      0 < K ∧ order v.2.val = K ∧ P ≠ 0 ∧
      aeval (metricJetFamily N K) P = 0 ∧ metricSymbolCoefficient N P v ≠ 0 := by
  obtain ⟨K, hK, _, P, v, hv, hP, he, hd⟩ :=
    exists_positive_least_metricRelation_top_partial n hn
  exact ⟨K, P, v, hK, hv, hP, he, hd⟩

end GenericRigidity.Jets
