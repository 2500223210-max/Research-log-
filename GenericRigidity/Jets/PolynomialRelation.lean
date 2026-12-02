module

public import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
public import Mathlib.Basic.Real.Basic
public import GenericRigidity.Jets.Dimension
public import GenericRigidity.Jets.Metric

public section

namespace GenericRigidity.Jets

/-- More polynomial functions than source coordinates satisfy a nonzero
polynomial relation. This is an identity in the source polynomial ring. -/
theorem exists_polynomial_relation {ι κ : Type} [Fintype ι] [Fintype κ]
    (f : ι → MvPolynomial κ ℝ) (h : Fintype.card κ < Fintype.card ι) :
    ∃ P : MvPolynomial ι ℝ, P ≠ 0 ∧ MvPolynomial.aeval f P = 0 := by
  classical
  have hnot : ¬ AlgebraicIndependent ℝ f := by
    intro hind
    have hc := hind.cardinalMk_le_trdeg
    have hle : Fintype.card ι ≤ Fintype.card κ := by
      simpa using hc
    exact (Nat.not_le_of_gt h) hle
  rw [algebraicIndependent_iff] at hnot
  push Not at hnot
  obtain ⟨P, hp, hn⟩ := hnot
  exact ⟨P, hn, hp⟩

/-- A formal polynomial relation holds after every real evaluation of its
source coordinates. -/
theorem eval_polynomial_relation {ι κ : Type} (f : ι → MvPolynomial κ ℝ)
    (P : MvPolynomial ι ℝ) (h : MvPolynomial.aeval f P = 0) (x : κ → ℝ) :
    MvPolynomial.eval (fun i => MvPolynomial.eval x (f i)) P = 0 := by
  have hx := congrArg (MvPolynomial.aeval x) h
  rw [MvPolynomial.comp_aeval_apply, map_zero] at hx
  simpa only [MvPolynomial.aeval_eq_eval] using hx

/-- A metric-jet relation in independent symmetric output coordinates. The
dimension hypothesis has the exact threshold used in the manuscript. -/
theorem exists_metricJet_relation_of_dimension (n N s : ℕ)
    (hN : (n + 1).choose 2 = N + 1) (hs : n * N < s + 1) :
    ∃ P : MvPolynomial (MetricVariable n s) ℝ,
      P ≠ 0 ∧ MvPolynomial.aeval (metricJetFamily (n := n) N s) P = 0 := by
  apply exists_polynomial_relation
  rw [card_metricVariable, hN]
  simp only [JetVariable, Fintype.card_prod, Fintype.card_fin, card_jetIndex]
  simpa only [Nat.add_assoc] using (metric_dimension_gap_iff n N s).2 hs

/-- At some finite order there is a nonzero universal metric relation for maps
to the maximal target N = n(n+1)/2 - 1. This proves relation existence only;
least-order and highest-order derivative properties are separate tasks. -/
theorem exists_metricJet_relation (n : ℕ) (hn : 2 ≤ n) :
    let N := n * (n + 1) / 2 - 1
    ∃ s : ℕ, ∃ P : MvPolynomial (MetricVariable n s) ℝ,
      P ≠ 0 ∧ MvPolynomial.aeval (metricJetFamily (n := n) N s) P = 0 := by
  let N := n * (n + 1) / 2 - 1
  have hc : (n + 1).choose 2 = n * (n + 1) / 2 := by
    simp [Nat.choose_two_right, Nat.mul_comm]
  have hp : 0 < (n + 1).choose 2 := Nat.choose_pos (by omega)
  have hN : (n + 1).choose 2 = N + 1 := by dsimp [N]; omega
  exact ⟨n * N, exists_metricJet_relation_of_dimension n N (n * N) hN
    (Nat.lt_succ_self _)⟩

end GenericRigidity.Jets
