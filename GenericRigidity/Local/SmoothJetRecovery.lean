module

public import GenericRigidity.Jets.LocalMetric
public import GenericRigidity.Local.JetMotion
public import GenericRigidity.Local.MetricJetSymbol

/-! Interpret ordinary recovery of first and second derivatives on smooth coordinate charts. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets GenericRigidity.Jets.ChartBridge Filter
open scoped ContDiff Topology

noncomputable section

variable {n q K : ℕ}

/-- The first entry of an actual smooth jet is the ordinary coordinate partial. -/
theorem firstEntry_jetAt_of_contDiffOn
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U) (a : Fin q) (i : Fin n) :
    firstEntry (jetAt (K+1) f x) a i = coordinatePartials (fun y => f y a) [i] x := by
  obtain ⟨F, hF, he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx
  have hα : (([i] : List (Fin n)) : Multiset (Fin n)).toFinsupp = Finsupp.single i 1 := by
    change ({i} : Multiset (Fin n)).toFinsupp = _
    exact Multiset.toFinsupp_singleton i
  have ho : order (([i] : List (Fin n)) : Multiset (Fin n)).toFinsupp ≤ K+1 := by
    rw [hα]
    change Finsupp.degree (Finsupp.single i 1) ≤ K+1
    rw [Finsupp.degree_single]
    omega
  have hj : firstEntry (jetAt (K+1) F x) a i =
      coordinatePartials (fun y => F y a) [i] x := by
    simpa only [firstEntry, hα] using jetAt_eq_coordinatePartials hF x a [i] ho
  rw [← jetAt_eventuallyEq he, hj]
  exact (coordinatePartials_eventuallyEq (he.mono fun y hh => congrFun hh a) [i]).eq_of_nhds

/-- The second entry of an actual smooth jet is the iterated ordinary partial. -/
theorem secondEntry_jetAt_of_contDiffOn
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U) (hK : 1 ≤ K)
    (a : Fin q) (i j : Fin n) :
    secondEntry (jetAt (K+1) f x) hK a i j = coordinatePartials (fun y => f y a) [i,j] x := by
  obtain ⟨F, hF, he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx
  have hα : (([i,j] : List (Fin n)) : Multiset (Fin n)).toFinsupp =
      Finsupp.single i 1 + Finsupp.single j 1 := by
    change (i ::ₘ j ::ₘ (0 : Multiset (Fin n))).toFinsupp = _
    rw [← Multiset.singleton_add, map_add, Multiset.toFinsupp_singleton,
      ← Multiset.singleton_add, add_zero, Multiset.toFinsupp_singleton]
  have ho : order (([i,j] : List (Fin n)) : Multiset (Fin n)).toFinsupp ≤ K+1 := by
    rw [hα]
    change Finsupp.degree (Finsupp.single i 1 + Finsupp.single j 1) ≤ K+1
    rw [map_add, Finsupp.degree_single, Finsupp.degree_single]
    omega
  have hj : secondEntry (jetAt (K+1) F x) hK a i j =
      coordinatePartials (fun y => F y a) [i,j] x := by
    simpa only [secondEntry, hα] using jetAt_eq_coordinatePartials hF x a [i,j] ho
  rw [← jetAt_eventuallyEq he, hj]
  exact (coordinatePartials_eventuallyEq (he.mono fun y hh => congrFun hh a) [i,j]).eq_of_nhds

/-- Smooth maps with equal metric coefficients on a chart give compatible
ordinary metric jets at every point of that chart. -/
theorem metricJetEntries_jetAt_eq_of_metric_eq
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {f g : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hm : ∀ y ∈ U, ∀ i j, ChartBridge.inducedMetricCoeff g i j y = ChartBridge.inducedMetricCoeff f i j y)
    {x : Fin n → ℝ} (hx : x ∈ U) :
    metricJetEntries (jetAt (K+1) g x) = metricJetEntries (jetAt (K+1) f x) := by
  funext z
  change MvPolynomial.eval (Function.uncurry (jetAt (K+1) g x)) (metricJetFamily q K z) =
    MvPolynomial.eval (Function.uncurry (jetAt (K+1) f x)) (metricJetFamily q K z)
  rw [← inducedMetricJet_eq_eval_metricJetFamily_of_contDiffOn hU hg hx,
    ← inducedMetricJet_eq_eval_metricJetFamily_of_contDiffOn hU hf hx]
  obtain ⟨p, α⟩ := z
  refine Sym2.inductionOn p (fun i j => ?_)
  have he : ChartBridge.inducedMetricCoeff g i j =ᶠ[𝓝 x] ChartBridge.inducedMetricCoeff f i j := by
    filter_upwards [hU.mem_nhds hx] with y hy
    exact hm y hy i j
  exact (coordinatePartials_eventuallyEq he α.val.toMultiset.toList).eq_of_nhds

end
end GenericRigidity.Local.MetricSymbol
