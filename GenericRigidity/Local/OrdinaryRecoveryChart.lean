module

public import GenericRigidity.Jets.OrderZero
public import GenericRigidity.Local.GraphPencil
public import GenericRigidity.Local.MetricHessianRecovery
public import GenericRigidity.Local.SmoothJetRecovery

/-! A single polynomial chart for ordinary derivative recovery at the maximal target. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets MvPolynomial
open scoped ContDiff

noncomputable section

/-- At the maximal target dimension, a nonzero polynomial condition on the
reference ordinary jet guarantees first and second derivative recovery from
the common finite metric jet. -/
theorem exists_maximalTarget_ordinaryRecoveryChart (n : ℕ) (hn : 2 ≤ n) :
    let q := n * (n+1) / 2 - 1
    ∃ (K : ℕ) (hK : 1 ≤ K) (R : ParameterRing n q K), R ≠ 0 ∧
      ∀ u v : OrdinaryJet n q (K+1), eval (Function.uncurry u) R ≠ 0 →
        metricJetEntries v = metricJetEntries u →
        ∀ b : Fin q, ∃ A : Fin q → ℝ,
          tangentCovectorOfJet u A = (fun i => firstEntry v b i) ∧
            ∀ i j, ∑ a, A a * secondEntry u hK a i j = secondEntry v hK b i j := by
  classical
  dsimp only
  obtain ⟨k, P, z, _, hz, _, hP, hderiv⟩ := exists_maximal_metricJet_highest_relation n hn
  have hK : 1 ≤ k+1 := by omega
  have hchoose : (n+1).choose 2 = n * (n+1) / 2 := by
    rw [Nat.choose_two_right, Nat.add_sub_cancel, Nat.mul_comm]
  have hchart := exists_maximalTarget_pivotPencilChart n (k+1) hn hK
  dsimp only at hchart
  rw [hchoose] at hchart
  obtain ⟨r, rows, columns, pivot, selected, d, R, hR, hchart⟩ := hchart
  let S := aeval (metricJetFamily (n * (n+1) / 2 - 1) (k+1)) (pderiv z P)
  refine ⟨k+1, hK, R * S, mul_ne_zero hR hderiv, ?_⟩
  intro u v hu hm b
  rw [map_mul, mul_ne_zero_iff] at hu
  obtain ⟨hpivot, hd, hrank⟩ := hchart u hu.1
  have hcoeff : eval (metricJetEntries u) (pderiv z P) ≠ 0 := by
    have heq : eval (Function.uncurry u) S = eval (metricJetEntries u) (pderiv z P) := by
      change aeval (Function.uncurry u)
        (aeval (metricJetFamily _ (k+1)) (pderiv z P)) =
          aeval (fun w => aeval (Function.uncurry u) (metricJetFamily _ (k+1) w)) (pderiv z P)
      rw [comp_aeval_apply]
    exact heq ▸ hu.2
  exact exists_first_second_match_of_pivotPencil_rank P hP u v hK b hm pivot hpivot z.1
    (symbolPolynomial_ne_zero_of_pderiv P (metricJetEntries u) z hz hcoeff)
    rows columns selected d hd hrank

/-- The same chart gives pointwise first and second derivative matching for
smooth maps with equal induced metrics on an open coordinate domain. -/
theorem exists_maximalTarget_smoothRecoveryChart (n : ℕ) (hn : 2 ≤ n) :
    let q := n * (n+1) / 2 - 1
    ∃ (K : ℕ) (R : ParameterRing n q K), R ≠ 0 ∧
      ∀ {U : Set (Fin n → ℝ)}, IsOpen U →
        ∀ {f g : (Fin n → ℝ) → Fin q → ℝ}, ContDiffOn ℝ ∞ f U → ContDiffOn ℝ ∞ g U →
        (∀ y ∈ U, ∀ i j,
          ChartBridge.inducedMetricCoeff g i j y = ChartBridge.inducedMetricCoeff f i j y) →
        ∀ x ∈ U, eval (Function.uncurry (jetAt (K+1) f x)) R ≠ 0 →
        ∀ b : Fin q, ∃ A : Fin q → ℝ,
          (∀ i, ∑ a, A a * coordinatePartials (fun y => f y a) [i] x =
            coordinatePartials (fun y => g y b) [i] x) ∧
          ∀ i j, ∑ a, A a * coordinatePartials (fun y => f y a) [i,j] x =
            coordinatePartials (fun y => g y b) [i,j] x := by
  obtain ⟨K, hK, R, hR, hrec⟩ := exists_maximalTarget_ordinaryRecoveryChart n hn
  refine ⟨K, R, hR, ?_⟩
  intro U hU f g hf hg hm x hx hRx b
  have hjet := metricJetEntries_jetAt_eq_of_metric_eq (K := K) hU hf hg hm hx
  obtain ⟨A, ha, hb⟩ := hrec (jetAt (K+1) f x) (jetAt (K+1) g x) hRx hjet b
  refine ⟨A, ?_, ?_⟩
  · intro i
    simpa only [tangentCovectorOfJet, firstEntry_jetAt_of_contDiffOn hU hf hx,
      firstEntry_jetAt_of_contDiffOn hU hg hx] using congrFun ha i
  · intro i j
    simpa only [secondEntry_jetAt_of_contDiffOn hU hf hx hK,
      secondEntry_jetAt_of_contDiffOn hU hg hx hK] using hb i j

end
end GenericRigidity.Local.MetricSymbol
