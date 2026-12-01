module

public import GenericRigidity.Jets.SmoothMetric
public import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! Smooth coordinate computations on a chart domain via smooth germ extensions. -/
@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open scoped ContDiff Topology Manifold
open Filter Set

variable {n : ℕ}

/-- A smooth function on an open coordinate domain has a globally smooth representative
of its germ at each point of the domain. -/
theorem exists_contDiff_eventuallyEq_of_contDiffOn
    {f : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)} {x : Fin n → ℝ}
    (hU : IsOpen U) (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U) :
    ∃ g, ContDiff ℝ ∞ g ∧ g =ᶠ[𝓝 x] f := by
  obtain ⟨c, hzero, hone, _⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed
    (𝓘(ℝ, Fin n → ℝ)) (n := ⊤) hU.isClosed_compl (isClosed_singleton (x := x))
    (by simpa using hx)
  have hc : ContDiff ℝ ∞ c := contMDiff_iff_contDiff.mp c.contMDiff
  refine ⟨fun z => c z * f z, contDiff_iff_contDiffAt.mpr ?_, ?_⟩
  · intro z
    by_cases hz : z ∈ U
    · exact hc.contDiffAt.mul ((hf z hz).contDiffAt (hU.mem_nhds hz))
    · apply (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
      filter_upwards [hzero.filter_mono (nhds_le_nhdsSet hz)] with y hy
      simp [hy]
  · rw [nhdsSet_singleton] at hone
    filter_upwards [hone] with y hy
    simp [hy]

theorem coordinatePartials_eventuallyEq {f g : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (l : List (Fin n)) :
    coordinatePartials f l =ᶠ[𝓝 x] coordinatePartials g l := by
  induction l generalizing f g with
  | nil => exact h
  | cons i l ih =>
    exact ih ((h.fderiv (𝕜 := ℝ)).mono fun y hy => congrArg (fun L : (Fin n → ℝ) →L[ℝ] ℝ => L (Pi.single i 1)) hy)

theorem smoothCoordinate_congr {f g : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (α : MultiIndex n) : smoothCoordinate f x α = smoothCoordinate g x α :=
  (coordinatePartials_eventuallyEq h α.toMultiset.toList).eq_of_nhds

theorem smoothCoordinate_smoothMetric_on {q s : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (i j : Fin n) (α : JetIndex n s) :
    smoothCoordinate (smoothMetric F i j) x α.val = metricJet (jetAt (s+1) F x) i j α := by
  choose g hg he using fun a : Fin q => exists_contDiff_eventuallyEq_of_contDiffOn hU hx
    ((contDiffOn_pi.mp hF) a)
  let G (z : Fin n → ℝ) (a : Fin q) := g a z
  have hG : ContDiff ℝ ∞ G := contDiff_pi.mpr hg
  have hd (k : Fin n) (a : Fin q) :
      coordDeriv k (fun z => G z a) =ᶠ[𝓝 x] coordDeriv k (fun z => F z a) :=
    ((he a).fderiv (𝕜 := ℝ)).mono fun _ hh =>
      congrArg (fun L : (Fin n → ℝ) →L[ℝ] ℝ => L (Pi.single k 1)) hh
  have hm : smoothMetric G i j =ᶠ[𝓝 x] smoothMetric F i j := by
    filter_upwards [eventually_all.mpr (hd i), eventually_all.mpr (hd j)] with z hi hj
    unfold smoothMetric
    exact Finset.sum_congr rfl fun a _ => congrArg₂ (· * ·) (hi a) (hj a)
  have hjet : jetAt (s+1) G x = jetAt (s+1) F x := by
    funext a β
    exact smoothCoordinate_congr (he a) β.val
  rw [← smoothCoordinate_congr hm, ← hjet, smoothCoordinate_smoothMetric hG]

end GenericRigidity.Jets
