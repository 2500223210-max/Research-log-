module

public import GenericRigidity.Local.SmoothResidual
public import Mathlib.Analysis.Normed.Module.Convex

/-! Local Euclidean motions from first-and-second recovery and a universal residual rank bound. -/

public section

open Filter Set GenericRigidity.Jets GenericRigidity.Jets.ChartBridge
open scoped ContDiff Topology RealInnerProductSpace

namespace GenericRigidity.Local

variable {n q d e : ℕ} {r : Type*} [Fintype r] [DecidableEq r]

/-- On a connected smooth chart, first-and-second matching upgrades to an affine
motion when the prolonged residual has the model nullity bound. -/
theorem exists_euclideanMotion_of_firstSecond_matching
    (rows : Fin q ⊕ r → List (Fin n))
    (hne : ∀ j, rows j ≠ []) (hrows : ∀ j, (rows j).length ≤ 2)
    (hdegree : e + 2 ≤ d) (hd : 3 ≤ d)
    {f g : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) (hc : IsPreconnected U)
    {x₀ : Fin n → ℝ} (hx₀ : x₀ ∈ U)
    (hspan : ∀ x ∈ U, Submodule.span ℝ (Set.range (Sum.elim
      (fun i => vectorCoordinatePartials (euclideanMap f) [i] x)
      (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap f) [p.1, p.2] x))) = ⊤)
    (hrank : ∀ x ∈ U, Module.finrank ℝ
      (prolongedResidualAt (e := e) rows (jetAt d f x)).ker ≤ 1 + q)
    (hmatch : ∀ x ∈ U, ∀ b : Fin q, ∃ c : Fin q → ℝ, ∀ j,
      coordinatePartials (fun z => g z b) (rows j) x =
        ∑ a, c a * coordinatePartials (fun z => f z a) (rows j) x)
    (hmetric : ∀ i j, Set.EqOn (ChartBridge.inducedMetricCoeff f i j)
      (ChartBridge.inducedMetricCoeff g i j) U) :
    ∃ (A : EuclideanSpace ℝ (Fin q) →L[ℝ] EuclideanSpace ℝ (Fin q))
      (b : EuclideanSpace ℝ (Fin q)),
      (∀ u v, ⟪A u, A v⟫ = ⟪u, v⟫) ∧
      Set.EqOn (euclideanMap g) (fun x => A (euclideanMap f x) + b) U := by
  apply exists_euclideanMotion_of_residual_chart hf hg hU hc hx₀ hd hspan
    (fun x => prolongedResidualAt (e := e) rows (jetAt d f x)) ?_ ?_ ?_ hrank hmetric
  · intro x _
    exact prolongedResidualPolynomialMatrix_mulVec_one rows hne (jetAt d f x)
  · intro x _ a
    exact prolongedResidualPolynomialMatrix_mulVec_component rows (jetAt d f x) a
  · intro x hx a
    exact prolongedResidualAt_eq_zero_of_eventually_matched rows hrows hdegree hf hg a x
      (eventually_of_mem (hU.mem_nhds hx) fun y hy => hmatch y hy a)

private theorem vectorCoordinatePartials_eventuallyEq
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f g : (Fin n → ℝ) → F} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (l : List (Fin n)) :
    vectorCoordinatePartials f l =ᶠ[𝓝 x] vectorCoordinatePartials g l := by
  induction l generalizing f g with
  | nil => exact h
  | cons i l ih =>
    apply ih
    filter_upwards [h.eventuallyEq_nhds] with y hy
    rw [hy.fderiv_eq (𝕜 := ℝ)]

/-- The model-nullity and first-and-second matching hypotheses on an open good
chart yield a local Euclidean motion, assuming smoothness only on that chart. -/
theorem exists_local_euclideanMotion_of_firstSecond_matching
    (rows : Fin q ⊕ r → List (Fin n))
    (hne : ∀ j, rows j ≠ []) (hrows : ∀ j, (rows j).length ≤ 2)
    (hdegree : e + 2 ≤ d) (hd : 3 ≤ d)
    {f g : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    {x₀ : Fin n → ℝ} (hx₀ : x₀ ∈ U)
    (hspan : ∀ x ∈ U, Submodule.span ℝ (Set.range (Sum.elim
      (fun i => vectorCoordinatePartials (euclideanMap f) [i] x)
      (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap f) [p.1, p.2] x))) = ⊤)
    (hrank : ∀ x ∈ U, Module.finrank ℝ
      (prolongedResidualAt (e := e) rows (jetAt d f x)).ker ≤ 1 + q)
    (hmatch : ∀ x ∈ U, ∀ b : Fin q, ∃ c : Fin q → ℝ, ∀ j,
      coordinatePartials (fun z => g z b) (rows j) x =
        ∑ a, c a * coordinatePartials (fun z => f z a) (rows j) x)
    (hmetric : ∀ i j, Set.EqOn (ChartBridge.inducedMetricCoeff f i j)
      (ChartBridge.inducedMetricCoeff g i j) U) :
    ∃ (A : EuclideanSpace ℝ (Fin q) →L[ℝ] EuclideanSpace ℝ (Fin q))
      (b : EuclideanSpace ℝ (Fin q)),
      (∀ u v, ⟪A u, A v⟫ = ⟪u, v⟫) ∧
      (euclideanMap g =ᶠ[𝓝 x₀] fun x => A (euclideanMap f x) + b) := by
  obtain ⟨F, hF, hFf⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx₀
  obtain ⟨G, hG, hGg⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hg hx₀
  have hsmall : {x | x ∈ U ∧ F =ᶠ[𝓝 x] f ∧ G =ᶠ[𝓝 x] g} ∈ 𝓝 x₀ := by
    filter_upwards [hU.mem_nhds hx₀, hFf.eventuallyEq_nhds, hGg.eventuallyEq_nhds]
      with x hx hFx hGx
    exact ⟨hx, hFx, hGx⟩
  obtain ⟨ρ, hρ, hV⟩ := Metric.mem_nhds_iff.mp hsmall
  let V := Metric.ball x₀ ρ
  have hVo : IsOpen V := Metric.isOpen_ball
  have hVc : IsPreconnected V := (convex_ball x₀ ρ).isPreconnected
  have hVx : x₀ ∈ V := Metric.mem_ball_self hρ
  have hspanF (x : Fin n → ℝ) (hx : x ∈ V) :
      Submodule.span ℝ (Set.range (Sum.elim
        (fun i => vectorCoordinatePartials (euclideanMap F) [i] x)
        (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap F) [p.1, p.2] x))) = ⊤ := by
    have hEq : euclideanMap F =ᶠ[𝓝 x] euclideanMap f :=
      (hV hx).2.1.mono fun y hy => congrArg ((euclideanCoordinates q).symm) hy
    have he (l : List (Fin n)) :
        vectorCoordinatePartials (euclideanMap F) l x = vectorCoordinatePartials (euclideanMap f) l x :=
      (vectorCoordinatePartials_eventuallyEq hEq l).eq_of_nhds
    simp only [he]
    exact hspan x (hV hx).1
  have hrankF (x : Fin n → ℝ) (hx : x ∈ V) :
      Module.finrank ℝ (prolongedResidualAt (e := e) rows (jetAt d F x)).ker ≤ 1 + q := by
    rw [jetAt_eventuallyEq (hV hx).2.1]
    exact hrank x (hV hx).1
  have hpart {u v : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
      (huv : u =ᶠ[𝓝 x] v) (l : List (Fin n)) (a : Fin q) :
      coordinatePartials (fun y => u y a) l x = coordinatePartials (fun y => v y a) l x :=
    (coordinatePartials_eventuallyEq (huv.mono fun y hy => congrFun hy a) l).eq_of_nhds
  have hmatchFG (x : Fin n → ℝ) (hx : x ∈ V) (b : Fin q) : ∃ c : Fin q → ℝ, ∀ j,
      coordinatePartials (fun z => G z b) (rows j) x =
        ∑ a, c a * coordinatePartials (fun z => F z a) (rows j) x := by
    obtain ⟨c, hc⟩ := hmatch x (hV hx).1 b
    refine ⟨c, fun j => ?_⟩
    rw [hpart (hV hx).2.2, hc j]
    simp only [hpart (hV hx).2.1]
  have hm {u v : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
      (huv : u =ᶠ[𝓝 x] v) (i j : Fin n) :
      ChartBridge.inducedMetricCoeff u i j x = ChartBridge.inducedMetricCoeff v i j x := by
    unfold ChartBridge.inducedMetricCoeff
    simp only [Finset.sum_apply, Pi.mul_apply]
    apply Finset.sum_congr rfl
    intro a _
    exact congrArg₂ (· * ·) (hpart huv [i] a) (hpart huv [j] a)
  have hmetricFG i j : Set.EqOn (ChartBridge.inducedMetricCoeff F i j)
      (ChartBridge.inducedMetricCoeff G i j) V := by
    intro x hx
    exact (hm (hV hx).2.1 i j).trans ((hmetric i j (hV hx).1).trans (hm (hV hx).2.2 i j).symm)
  obtain ⟨A, b, hA, hb⟩ := exists_euclideanMotion_of_firstSecond_matching rows hne hrows
    hdegree hd hF hG hVo hVc hVx hspanF hrankF hmatchFG hmetricFG
  refine ⟨A, b, hA, ?_⟩
  filter_upwards [hVo.mem_nhds hVx, hFf, hGg] with y hy hFy hGy
  simpa only [euclideanMap, hFy, hGy] using hb hy

end GenericRigidity.Local
