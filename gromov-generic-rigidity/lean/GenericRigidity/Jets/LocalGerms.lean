module

public import GenericRigidity.Algebra.SmoothResidual
public import GenericRigidity.Jets.Ordinary.SmoothMetric
public import GenericRigidity.Reuse

/-! Locality of ordinary coordinate jets, graph residuals, and the smooth metric
polynomial. A chart representative can have arbitrary values outside the chart. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open Set Filter
open GenericRigidity.Algebra
open scoped Topology ContDiff BigOperators

variable {n q s k : ℕ} {c : Fin n → ℝ} {f g : (Fin n → ℝ) → ℝ}

/-- Differentiating along the actual coordinate line preserves equality of germs,
even for functions which need not be differentiable. -/
theorem coordinatePartial_congr_germ (i : Fin n) (h : f =ᶠ[𝓝 c] g) :
    coordinatePartial i f =ᶠ[𝓝 c] coordinatePartial i g := by
  filter_upwards [h.eventuallyEq_nhds] with y hy
  have ht : Tendsto (Function.update y i) (𝓝 (y i)) (𝓝 y) := by
    simpa using (hasDerivAt_update y i (y i)).continuousAt.tendsto
  exact (hy.comp_tendsto ht).deriv_eq

theorem partialWord_congr_germ (w : List (Fin n)) (h : f =ᶠ[𝓝 c] g) :
    partialWord w f =ᶠ[𝓝 c] partialWord w g := by
  induction w generalizing f g with
  | nil => exact h
  | cons i w ih => exact ih (coordinatePartial_congr_germ i h)

theorem smoothJetAt_congr_germ {f g : (Fin n → ℝ) → Fin q → ℝ}
    (h : f =ᶠ[𝓝 c] g) : smoothJetAt s f c = smoothJetAt s g c := by
  funext a α
  exact (partialWord_congr_germ (directions α) (h.mono fun y hy => congrFun hy a)).self_of_nhds

theorem graphScalarJet_congr_germ {c : GraphDomain k} {u v : GraphDomain k → ℝ}
    (h : u =ᶠ[𝓝 c] v) : graphScalarJet s c u = graphScalarJet s c v := by
  funext _ α
  exact (partialWord_congr_germ (directions α) h).self_of_nhds

/-- A real finite-dimensional coordinate function smooth on a neighborhood has
a globally smooth representative of its germ. The multiplier equals one near c
and vanishes outside a closed ball contained in the smooth patch. -/
theorem exists_global_smooth_of_contDiffOn {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Set E} {c : E} {f : E → F}
    (hU : IsOpen U) (hc : c ∈ U) (hf : ContDiffOn ℝ ∞ f U) :
    ∃ g : E → F, ContDiff ℝ ∞ g ∧ g =ᶠ[𝓝 c] f := by
  obtain ⟨r, hr, hball⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (hU.mem_nhds hc)
  have hinside : ({c} : Set E) ⊆ interior (Metric.closedBall c r) :=
    Set.singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr (Metric.closedBall_mem_nhds c hr))
  obtain ⟨b, hb, hone, hoff, _⟩ := GenericRigidity.exists_smooth_cutoff isClosed_singleton hinside
  refine ⟨fun x => b x • f x, contDiff_iff_contDiffAt.mpr ?_, ?_⟩
  · intro x
    by_cases hx : x ∈ Metric.closedBall c r
    · exact hb.contDiffAt.smul ((hf x (hball hx)).contDiffAt (hU.mem_nhds (hball hx)))
    · have hz : (fun y => b y • f y) =ᶠ[𝓝 x] (fun _ => (0 : F)) := by
        filter_upwards [Metric.isClosed_closedBall.isOpen_compl.mem_nhds hx] with y hy
        simp [hoff y hy]
      exact contDiffAt_const.congr_of_eventuallyEq hz
  · rw [nhdsSet_singleton] at hone
    filter_upwards [hone] with x hx
    simp [hx]

theorem smoothGraphL_congr_germ {c : GraphDomain k} {u v : GraphDomain k → ℝ}
    (h : u =ᶠ[𝓝 c] v) : smoothGraphL k u =ᶠ[𝓝 c] smoothGraphL k v := by
  have hd (i j : ScalarModel.Var k) : graphPartial i (graphPartial j u) =ᶠ[𝓝 c]
      graphPartial i (graphPartial j v) :=
    coordinatePartial_congr_germ _ (coordinatePartial_congr_germ _ h)
  have hall : ∀ᶠ y in 𝓝 c, ∀ i j : ScalarModel.Var k,
      graphPartial i (graphPartial j u) y = graphPartial i (graphPartial j v) y :=
    Filter.eventually_all.mpr fun i => Filter.eventually_all.mpr fun j => hd i j
  filter_upwards [hall] with y hy
  simp only [smoothGraphL, Pi.add_apply, Pi.sub_apply, Finset.sum_apply,
    smoothGraphMixed, Pi.mul_apply, hy]

theorem smoothGraphResidual_congr_germ {c : GraphDomain k} {u v : GraphDomain k → ℝ}
    (h : u =ᶠ[𝓝 c] v) : smoothGraphResidual k c u = smoothGraphResidual k c v := by
  apply Prod.ext
  · funext i α
    exact (partialWord_congr_germ (directions α)
      (coordinatePartial_congr_germ _ (coordinatePartial_congr_germ _ h))).self_of_nhds
  · funext α
    exact (partialWord_congr_germ (directions α) (smoothGraphL_congr_germ h)).self_of_nhds

theorem smoothMetricCoefficient_congr_germ {f g : (Fin n → ℝ) → Fin q → ℝ}
    (h : f =ᶠ[𝓝 c] g) (i j : Fin n) :
    smoothMetricCoefficient f i j =ᶠ[𝓝 c] smoothMetricCoefficient g i j := by
  have hpartial (d : Fin n) (a : Fin q) : coordinatePartial d (fun y => f y a) =ᶠ[𝓝 c]
      coordinatePartial d (fun y => g y a) :=
    coordinatePartial_congr_germ _ (h.mono fun y hy => congrFun hy a)
  have hall (d : Fin n) := Filter.eventually_all.mpr (hpartial d)
  filter_upwards [hall i, hall j] with x hi hj
  simp only [smoothMetricCoefficient, hi, hj]

/-- Local smooth chart version of the finite graph residual theorem. -/
theorem smoothGraphResidual_eq_finiteGraphResidual_on (k : ℕ) {U : Set (GraphDomain k)}
    {c : GraphDomain k} {u : GraphDomain k → ℝ} (hU : IsOpen U) (hc : c ∈ U)
    (hu : ContDiffOn ℝ ∞ u U) :
    smoothGraphResidual k c u = finiteGraphResidual k c (graphScalarJet (k+4) c u) := by
  obtain ⟨v,hv,hvu⟩ := exists_global_smooth_of_contDiffOn hU hc hu
  rw [← smoothGraphResidual_congr_germ hvu, ← graphScalarJet_congr_germ hvu]
  exact smoothGraphResidual_eq_finiteGraphResidual _ _ _ hv

/-- The finite kernel also describes the jets of all functions smooth only on
a specified chart neighborhood whose prolonged graph equations vanish at c. -/
theorem localResidualJets_eq_ker (k : ℕ) {U : Set (GraphDomain k)} {c : GraphDomain k}
    (hU : IsOpen U) (hc : c ∈ U) :
    {J | ∃ u : GraphDomain k → ℝ, ContDiffOn ℝ ∞ u U ∧
      smoothGraphResidual k c u = 0 ∧ graphScalarJet (k+4) c u = J} =
    (LinearMap.ker (finiteGraphResidual k c) : Set (OrdinaryJet (k+2) 1 (k+4))) := by
  ext J
  constructor
  · rintro ⟨u, hu, hz, rfl⟩
    exact (smoothGraphResidual_eq_finiteGraphResidual_on k hU hc hu).symm.trans hz
  · intro hJ
    rw [← smoothResidualJets_eq_ker k c] at hJ
    obtain ⟨u, hu, hz, hj⟩ := hJ
    exact ⟨u, hu.contDiffOn, hz, hj⟩

/-- In an ordinary coordinate chart the finite formal metric jet evaluates to
the mixed derivatives of the genuine Euclidean metric coefficients. -/
theorem formalMetricJet_smoothJetAt_on {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    {c : Fin n → ℝ} (hU : IsOpen U) (hc : c ∈ U) (hf : ContDiffOn ℝ ∞ f U)
    (α : MultiIndex n s) (i j : Fin n) :
    formalMetricJet (smoothJetAt (s+1) f c) i j α =
      partialWord (directions α) (smoothMetricCoefficient f i j) c := by
  obtain ⟨g,hg,hgf⟩ := exists_global_smooth_of_contDiffOn hU hc hf
  rw [← smoothJetAt_congr_germ hgf, formalMetricJet_smoothJetAt hg]
  exact (partialWord_congr_germ _ (smoothMetricCoefficient_congr_germ hgf i j)).self_of_nhds

end GenericRigidity.Jets.Ordinary
