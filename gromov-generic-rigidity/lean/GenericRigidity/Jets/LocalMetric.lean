module

public import GenericRigidity.Jets.ChartMetricEvaluation
public import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
public import Mathlib.Analysis.InnerProductSpace.EuclideanDist

/-! The metric jet comparison on open coordinate domains. -/

@[expose] public section

namespace GenericRigidity.Jets.ChartBridge

open GenericRigidity.Jets
open scoped ContDiff Topology
open Filter Function Set

variable {n q s : ℕ}

noncomputable section

/-- Repeated coordinate differentiation is local. -/
theorem coordinatePartials_eventuallyEq {f g : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (l : List (Fin n)) :
    coordinatePartials f l =ᶠ[𝓝 x] coordinatePartials g l := by
  induction l generalizing f g with
  | nil => exact h
  | cons i l ih =>
    exact ih ((h.fderiv (𝕜 := ℝ)).mono fun y hy =>
      congrArg (fun d : (Fin n → ℝ) →L[ℝ] ℝ => d (Pi.single i 1)) hy)

/-- Functions agreeing on a neighborhood have the same ordinary jet at its center. -/
theorem jetAt_eventuallyEq {f g : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) : jetAt s f x = jetAt s g x := by
  funext a α
  exact (coordinatePartials_eventuallyEq (h.mono fun y hy => congrFun hy a)
    α.val.toMultiset.toList).eq_of_nhds

private theorem inducedMetricCoeff_eventuallyEq {f g : (Fin n → ℝ) → Fin q → ℝ}
    {x : Fin n → ℝ} (h : f =ᶠ[𝓝 x] g) (i j : Fin n) :
    inducedMetricCoeff f i j =ᶠ[𝓝 x] inducedMetricCoeff g i j := by
  have hp (k : Fin n) (a : Fin q) :
      coordinatePartial k (fun y => f y a) =ᶠ[𝓝 x]
        coordinatePartial k (fun y => g y a) :=
    coordinatePartials_eventuallyEq (h.mono fun y hy => congrFun hy a) [k]
  have he := Filter.eventually_all.mpr (fun a : Fin q => (hp i a).and (hp j a))
  filter_upwards [he] with y hy
  simp only [inducedMetricCoeff, Finset.sum_apply, Pi.mul_apply]
  exact Finset.sum_congr rfl fun a _ => congrArg₂ (· * ·) (hy a).1 (hy a).2

/-- The ordinary jet of the induced metric is determined by the map germ. -/
theorem inducedMetricJet_eventuallyEq {f g : (Fin n → ℝ) → Fin q → ℝ}
    {x : Fin n → ℝ} (h : f =ᶠ[𝓝 x] g) : inducedMetricJet s f x = inducedMetricJet s g x := by
  funext z
  obtain ⟨p, α⟩ := z
  induction p using Sym2.inductionOn with
  | _ i j =>
    exact (coordinatePartials_eventuallyEq (inducedMetricCoeff_eventuallyEq h i j)
      α.val.toMultiset.toList).eq_of_nhds

/-- Extend the germ of a map smooth on an open coordinate domain to a globally smooth
map by multiplying with a cutoff supported in the domain. -/
theorem exists_contDiff_eventuallyEq_of_contDiffOn
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {f : (Fin n → ℝ) → F} (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U) :
    ∃ g : (Fin n → ℝ) → F, ContDiff ℝ ∞ g ∧ g =ᶠ[𝓝 x] f := by
  obtain ⟨d, hd, hsub⟩ := Euclidean.nhds_basis_closedBall.mem_iff.1 (hU.mem_nhds hx)
  let b : ContDiffBump (toEuclidean x) :=
    ⟨d / 2, d, half_pos hd, half_lt_self hd⟩
  let φ : (Fin n → ℝ) → ℝ := fun y => b (toEuclidean y)
  have hφ : ContDiff ℝ ∞ φ := b.contDiff.comp (ContinuousLinearEquiv.contDiff _)
  have hsupp : tsupport φ ⊆ U := by
    apply Subset.trans _ hsub
    apply Euclidean.isClosed_closedBall.closure_subset_iff.mpr
    intro y hy
    have hy' : toEuclidean y ∈ Function.support b := hy
    rw [b.support_eq] at hy'
    exact Euclidean.ball_subset_closedBall hy'
  refine ⟨fun y => φ y • f y, contDiff_iff_contDiffAt.mpr ?_, ?_⟩
  · intro y
    by_cases hy : y ∈ U
    · exact hφ.contDiffAt.smul ((hf y hy).contDiffAt (hU.mem_nhds hy))
    · have hmem : (tsupport φ)ᶜ ∈ 𝓝 y :=
        (isClosed_tsupport φ).isOpen_compl.mem_nhds fun h => hy (hsupp h)
      have hzero : (fun z => φ z • f z) =ᶠ[𝓝 y] (fun _ => (0 : F)) := by
        filter_upwards [hmem] with z hz
        have hz' : φ z = 0 := by
          by_contra h
          exact hz (subset_tsupport φ h)
        rw [hz', zero_smul]
      exact contDiffAt_const.congr_of_eventuallyEq hzero
  · have he : (fun y => toEuclidean y) ⁻¹' Metric.ball (toEuclidean x) b.rIn ∈ 𝓝 x :=
      (toEuclidean.continuous.continuousAt.preimage_mem_nhds
        (Metric.ball_mem_nhds _ b.rIn_pos))
    filter_upwards [he] with y hy
    have hb : φ y = 1 := b.one_of_mem_closedBall (Metric.ball_subset_closedBall hy)
    rw [hb, one_smul]

/-- Local smooth maps induce the same metric jets as the coordinate polynomials. -/
theorem inducedMetricJet_eq_eval_metricJetFamily_of_contDiffOn
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U) (z : MetricVariable n s) :
    inducedMetricJet s f x z =
      MvPolynomial.eval (Function.uncurry (jetAt (s + 1) f x)) (metricJetFamily q s z) := by
  obtain ⟨g, hg, hgf⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx
  rw [← inducedMetricJet_eventuallyEq (s := s) hgf,
    ← jetAt_eventuallyEq (s := s + 1) hgf]
  exact inducedMetricJet_eq_eval_metricJetFamily hg x z

/-- A formal metric-jet relation holds throughout an open smooth coordinate domain. -/
theorem eval_inducedMetricJet_of_relation_of_contDiffOn
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U)
    (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : MvPolynomial.aeval (metricJetFamily q s) P = 0) :
    MvPolynomial.eval (inducedMetricJet s f x) P = 0 := by
  obtain ⟨g, hg, hgf⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx
  rw [← inducedMetricJet_eventuallyEq (s := s) hgf]
  exact eval_inducedMetricJet_of_relation hg x P hP

/-- The metric jet of a symmetric coordinate coefficient field. -/
def coordinateMetricJet (s : ℕ) (g : Fin n → Fin n → (Fin n → ℝ) → ℝ)
    (hg : ∀ i j, g i j = g j i) (x : Fin n → ℝ) : MetricVariable n s → ℝ :=
  fun z => Sym2.lift
    ⟨fun i j => coordinatePartials (g i j) z.2.val.toMultiset.toList x,
      fun i j => congrArg (fun h => coordinatePartials h z.2.val.toMultiset.toList x) (hg i j)⟩ z.1

/-- A prescribed metric and its isometric realization have the same jet wherever
their coordinate coefficients agree on a neighborhood. -/
theorem coordinateMetricJet_eq_inducedMetricJet_of_eventuallyEq
    {g : Fin n → Fin n → (Fin n → ℝ) → ℝ} (hg : ∀ i j, g i j = g j i)
    {f : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
    (h : ∀ i j, g i j =ᶠ[𝓝 x] inducedMetricCoeff f i j) :
    coordinateMetricJet s g hg x = inducedMetricJet s f x := by
  funext z
  obtain ⟨p, α⟩ := z
  induction p using Sym2.inductionOn with
  | _ i j =>
    exact (coordinatePartials_eventuallyEq (h i j) α.val.toMultiset.toList).eq_of_nhds

/-- Any metric admitting an isometric coordinate realization on an open domain
satisfies each universal polynomial relation of the formal metric jet. -/
theorem eval_coordinateMetricJet_of_isometric_of_contDiffOn
    {g : Fin n → Fin n → (Fin n → ℝ) → ℝ} (hg : ∀ i j, g i j = g j i)
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiffOn ℝ ∞ f U)
    (h : ∀ y ∈ U, ∀ i j, g i j y = inducedMetricCoeff f i j y)
    {x : Fin n → ℝ} (hx : x ∈ U) (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : MvPolynomial.aeval (metricJetFamily q s) P = 0) :
    MvPolynomial.eval (coordinateMetricJet s g hg x) P = 0 := by
  have he (i j : Fin n) : g i j =ᶠ[𝓝 x] inducedMetricCoeff f i j := by
    filter_upwards [hU.mem_nhds hx] with y hy
    exact h y hy i j
  rw [coordinateMetricJet_eq_inducedMetricJet_of_eventuallyEq hg he]
  exact eval_inducedMetricJet_of_relation_of_contDiffOn hU hf hx P hP

/-- Iterated coordinate partials of a smooth scalar function are smooth. -/
theorem contDiff_coordinatePartials {f : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (l : List (Fin n)) : ContDiff ℝ ∞ (coordinatePartials f l) := by
  induction l generalizing f with
  | nil => exact hf
  | cons i l ih =>
    exact ih ((hf.fderiv_right (by simp)).clm_apply
      (contDiff_const (c := (Pi.single i 1 : Fin n → ℝ))))

/-- The ordinary coordinate jet of a smooth map varies smoothly with the base point. -/
theorem contDiff_jetAt (s : ℕ) {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiff ℝ ∞ f) : ContDiff ℝ ∞ (jetAt s f) := by
  refine contDiff_pi.mpr fun a => contDiff_pi.mpr fun α => ?_
  exact contDiff_coordinatePartials ((contDiff_pi.mp hf) a) α.val.toMultiset.toList

/-- The ordinary jet field of a smooth map on an open coordinate domain is smooth there. -/
theorem contDiffOn_jetAt (s : ℕ) {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiffOn ℝ ∞ f U) :
    ContDiffOn ℝ ∞ (jetAt s f) U := by
  intro x hx
  obtain ⟨g, hg, hgf⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx
  have hjet : jetAt s f =ᶠ[𝓝 x] jetAt s g :=
    hgf.symm.eventuallyEq_nhds.mono fun _ h => jetAt_eventuallyEq h
  exact ((contDiff_jetAt s hg).contDiffAt.congr_of_eventuallyEq hjet).contDiffWithinAt

/-- Additivity of ordinary jets for maps smooth on an open coordinate domain. -/
theorem jetAt_add_of_contDiffOn (s : ℕ) {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {f g : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    {x : Fin n → ℝ} (hx : x ∈ U) :
    jetAt s (f + g) x = jetAt s f x + jetAt s g x := by
  obtain ⟨F, hF, hFf⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx
  obtain ⟨G, hG, hGg⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hg hx
  have hsum : F + G =ᶠ[𝓝 x] f + g := by
    filter_upwards [hFf, hGg] with y hy hz
    simp only [Pi.add_apply, hy, hz]
  rw [← jetAt_eventuallyEq (s := s) hsum, ← jetAt_eventuallyEq (s := s) hFf,
    ← jetAt_eventuallyEq (s := s) hGg]
  exact jetAt_add s hF hG x

end
end GenericRigidity.Jets.ChartBridge







