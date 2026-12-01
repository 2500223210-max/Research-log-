module

public import GenericRigidity.Local.SymmetricSymbol
public import GenericRigidity.Jets.LocalSmoothJet
public import GenericRigidity.Jets.MetricZeroOrder

/-! # A genuine polynomial locus for the nonzero common metric symbol

The formal surviving metric partial is a polynomial on ordinary map jets.
On an actual smooth chart it evaluates to the same partial at the true
metric jet, so its nonvanishing supplies a nonzero covector symbol.
-/

@[expose] public noncomputable section

open Set Filter MvPolynomial GenericRigidity.Jets
open scoped ContDiff Topology

namespace GenericRigidity.LocalRigidity

variable {n q K : ℕ}

/-- Equality of Euclidean map germs preserves the actual selected metric jet. -/
theorem euclideanMetricJet_congr_of_eventuallyEq
    {f g : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)}
    {x : EuclideanSpace ℝ (Fin n)} (hfg : f =ᶠ[𝓝 x] g) :
    euclideanMetricJet K f x = euclideanMetricJet K g x := by
  funext z
  have he : coordinateGram f (metricVariableLeft z) (metricVariableRight z) =ᶠ[𝓝 x]
      coordinateGram g (metricVariableLeft z) (metricVariableRight z) := by
    filter_upwards [hfg.fderiv (𝕜 := ℝ)] with y hy
    simp only [coordinateGram, hy]
  exact congrArg (fun T : EuclideanSpace ℝ (Fin n) [×(metricVariableOrder z)]→L[ℝ] ℝ =>
    T (metricVariableDirections z)) ((he.iteratedFDeriv ℝ (metricVariableOrder z)).eq_of_nhds)

/-- Euclidean source and target coordinate changes preserve the corresponding
ordinary coordinate jet whenever the maps agree as germs. -/
theorem euclideanCoordinateJet_eq_of_eventuallyEq (D : ℕ)
    {f g : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)}
    {x : EuclideanSpace ℝ (Fin n)} (hfg : f =ᶠ[𝓝 x] g) :
    jetAt D (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) (euclideanTuple n x) =
      jetAt D (euclideanTuple q ∘ g ∘ (euclideanTuple n).symm) (euclideanTuple n x) := by
  have hc : Tendsto (euclideanTuple n).symm (𝓝 (euclideanTuple n x)) (𝓝 x) := by
    simpa using (euclideanTuple n).symm.continuous.continuousAt.tendsto (x := euclideanTuple n x)
  funext a α
  apply smoothCoordinate_congr (α := α.val)
  filter_upwards [hfg.comp_tendsto hc] with y hy
  exact congrArg (fun v : EuclideanSpace ℝ (Fin q) => euclideanTuple q v a) hy

/-- The universal quadratic metric family computes the actual metric jet on
every open smooth chart, without assuming the map is globally smooth. -/
theorem euclideanMetricJet_eq_eval_metricJetFamily_on
    {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)}
    {U : Set (EuclideanSpace ℝ (Fin n))} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ U) (z : MetricVariable n K) :
    euclideanMetricJet K f x z = eval (Function.uncurry (jetAt (K+1)
      (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) (euclideanTuple n x))) (metricJetFamily q K z) := by
  obtain ⟨g, hg, hfg⟩ := exists_global_smooth_germ_of_contDiffOn hU hf hx
  rw [euclideanMetricJet_congr_of_eventuallyEq hfg,
    euclideanCoordinateJet_eq_of_eventuallyEq (K+1) hfg]
  exact euclideanMetricJet_eq_eval_metricJetFamily hg x z

/-- The actual map-jet polynomial obtained from a chosen formal metric partial. -/
def metricSymbolCondition (q : ℕ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (v : MetricVariable n K) : MvPolynomial (JetVariable n q (K+1)) ℝ :=
  aeval (metricJetFamily q K) (pderiv v P)

/-- Evaluating the map-jet condition equals the chosen derivative of the
relation at the genuine induced metric jet. -/
theorem eval_metricSymbolCondition_on (P : MvPolynomial (MetricVariable n K) ℝ)
    (v : MetricVariable n K)
    {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)}
    {U : Set (EuclideanSpace ℝ (Fin n))} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ U) :
    eval (Function.uncurry (jetAt (K+1) (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm)
      (euclideanTuple n x))) (metricSymbolCondition q P v) =
        eval (euclideanMetricJet K f x) (pderiv v P) := by
  let A := Function.uncurry (jetAt (K+1) (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm)
    (euclideanTuple n x))
  have hm : euclideanMetricJet K f x = fun z =>
      (aeval A : MvPolynomial (JetVariable n q (K+1)) ℝ →ₐ[ℝ] ℝ) (metricJetFamily q K z) :=
    funext (euclideanMetricJet_eq_eval_metricJetFamily_on hU hf hx)
  rw [hm]
  change aeval A (aeval (metricJetFamily q K) (pderiv v P)) = _
  rw [comp_aeval_apply]
  rfl

/-- Nonvanishing of the actual map-jet polynomial produces a principal
covector open set on which the common metric symbol is a nonzero functional. -/
theorem exists_nonzero_symbol_on_metricSymbolCondition
    (P : MvPolynomial (MetricVariable n K) ℝ) (v : MetricVariable n K)
    (hv : order v.2.val = K)
    {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)}
    {U : Set (EuclideanSpace ℝ (Fin n))} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ U)
    (hne : eval (Function.uncurry (jetAt (K+1) (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm)
      (euclideanTuple n x))) (metricSymbolCondition q P v) ≠ 0) :
    ∃ Q : MvPolynomial (Fin n) ℝ, Q ≠ 0 ∧ ∀ ξ, eval ξ Q ≠ 0 →
      symmetricMetricSymbol P (euclideanMetricJet K f x) ξ ≠ 0 := by
  rw [eval_metricSymbolCondition_on P v hU hf hx] at hne
  exact exists_nonzero_principalOpen_symmetricMetricSymbol P _ v.1 v.2 hv hne

/-- In every maximal target dimension there is an actual nonzero ordinary
map-jet polynomial with the stated common-symbol meaning on every smooth chart. -/
theorem exists_positive_metric_relation_with_symbol_locus (n : ℕ) (hn : 2 ≤ n) :
    let N := n * (n+1) / 2 - 1
    ∃ K, 0 < K ∧ ∃ (P : MvPolynomial (MetricVariable n K) ℝ) (v : MetricVariable n K),
      order v.2.val = K ∧ P ≠ 0 ∧ aeval (metricJetFamily N K) P = 0 ∧
      metricSymbolCondition N P v ≠ 0 ∧
      ∀ (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N))
        (U : Set (EuclideanSpace ℝ (Fin n))), IsOpen U → ContDiffOn ℝ ∞ f U →
        ∀ x ∈ U, eval (Function.uncurry (jetAt (K+1)
          (euclideanTuple N ∘ f ∘ (euclideanTuple n).symm) (euclideanTuple n x)))
          (metricSymbolCondition N P v) ≠ 0 →
          ∃ Q : MvPolynomial (Fin n) ℝ, Q ≠ 0 ∧ ∀ ξ, eval ξ Q ≠ 0 →
            symmetricMetricSymbol P (euclideanMetricJet K f x) ξ ≠ 0 := by
  obtain ⟨K, hK, _, P, v, hv, hP, hrel, hsurvive⟩ :=
    exists_positive_least_metricRelation_top_partial n hn
  refine ⟨K, hK, P, v, hv, hP, hrel, hsurvive, ?_⟩
  intro f U hU hf x hx hne
  exact exists_nonzero_symbol_on_metricSymbolCondition P v hv hU hf hx hne

end GenericRigidity.LocalRigidity
