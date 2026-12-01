module

public import GenericRigidity.Assembly.EuclideanCriterion
public import GenericRigidity.Jets.NormalHessianPolynomial
public import GenericRigidity.Gluing.Frames
public import GenericRigidity.TargetReduction
public import Mathlib.Analysis.Calculus.MeanValue

/-! # Local metric rigidity in equal source and target dimensions -/

@[expose] public noncomputable section
namespace GenericRigidity.LocalRigidity
open Filter Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]

/-- At an immersive point in equal dimensions, matching pullback metrics
give one ambient Euclidean motion on a neighborhood of that point. -/
theorem exists_motion_germ_of_square_immersion
    (hdim : Module.finrank ℝ E = Module.finrank ℝ F) {U : Set E} (hU : IsOpen U)
    {f g : E → F} (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hm : ∀ a b, EqOn (coordinateGram g a b) (coordinateGram f a b) U)
    {x : E} (hx : x ∈ U) (hinj : Function.Injective (fderiv ℝ f x)) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  let : CompleteSpace E := FiniteDimensional.completeSpace ℝ E
  let : CompleteSpace F := FiniteDimensional.completeSpace ℝ F
  let D := fderiv ℝ f
  let T := fderiv ℝ g
  let A (y : E) := Gluing.frameMap (D y) (T y)
  have hD : ContDiffOn ℝ 1 D U := hf.fderiv_of_isOpen hU (by simp)
  have hT : ContDiffOn ℝ 1 T U := hg.fderiv_of_isOpen hU (by simp)
  have hsur : Function.Surjective (D x) :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mp hinj
  have hinv : (D x).IsInvertible :=
    ⟨ContinuousLinearEquiv.ofBijective (D x) (LinearMap.ker_eq_bot.mpr hinj)
      (LinearMap.range_eq_top.mpr hsur), rfl⟩
  have hnear : ∀ᶠ y in 𝓝 x, y ∈ U ∧ (D y).IsInvertible :=
    Filter.Eventually.and (p := fun y => y ∈ U) (hU.mem_nhds hx) ((hD.contDiffAt (hU.mem_nhds hx)).continuousAt.tendsto.eventually
      hinv.eventually_nhds)
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hnear
  let B := Metric.ball x r
  have hB : IsOpen B := Metric.isOpen_ball
  have hxB : x ∈ B := Metric.mem_ball_self hr
  have hBU : B ⊆ U := fun y hy => (hball hy).1
  have hi (y) (hy : y ∈ B) : (D y).IsInvertible := (hball hy).2
  have hsD (y) (hy : y ∈ B) : Function.Surjective (D y) := by
    obtain ⟨e, he⟩ := hi y hy
    exact he ▸ e.surjective
  have hfirst (y) (hy : y ∈ B) : (A y).comp (D y) = T y := Gluing.frameMap_comp (hi y hy) _
  have hm1 (y) (hy : y ∈ B) (v : E) : A y (D y v) = T y v :=
    DFunLike.congr_fun (hfirst y hy) v
  have hinner (y) (hy : y ∈ B) (u w : F) : inner ℝ (A y u) (A y w) = inner ℝ u w := by
    obtain ⟨a,rfl⟩ := hsD y hy u
    obtain ⟨b,rfl⟩ := hsD y hy w
    rw [hm1 y hy, hm1 y hy]
    exact hm a b (hBU hy)
  let Q (y) (hy : y ∈ B) := ((A y).toLinearMap.isometryOfInner (hinner y hy)).toLinearIsometryEquiv rfl
  have hsecond (y) (hy : y ∈ B) (a b : E) : fderiv ℝ T y a b = A y (fderiv ℝ D y a b) := by
    apply ext_inner_right ℝ
    intro w
    obtain ⟨u,rfl⟩ := (Q y hy).surjective w
    obtain ⟨c,rfl⟩ := hsD y hy u
    change inner ℝ _ (A y (D y c)) = inner ℝ (A y _) (A y (D y c))
    rw [hinner y hy, hm1 y hy]
    exact inner_second_first_eq_of_metric_eqOn hU (hg.of_le (by simp)) (hf.of_le (by simp)) hm
      (hBU hy) a b c
  have hA (y) (hy : y ∈ B) : DifferentiableAt ℝ A y :=
    (Gluing.contDiffAt_frameMap (hD.contDiffAt (hU.mem_nhds (hBU hy)))
      (hT.contDiffAt (hU.mem_nhds (hBU hy))) (hi y hy)).differentiableAt (by decide)
  have hzero (y) (hy : y ∈ B) : fderiv ℝ A y = 0 := by
    have heq : (fun z => (A z).comp (D z)) =ᶠ[𝓝 y] T :=
      Filter.Eventually.mono (p := fun z => z ∈ B) (hB.mem_nhds hy) fun z hz => hfirst z hz
    have he := heq.fderiv_eq (𝕜 := ℝ)
    rw [fderiv_clm_comp (hA y hy)
      ((hD.contDiffAt (hU.mem_nhds (hBU hy))).differentiableAt (by decide))] at he
    ext a u
    obtain ⟨b,rfl⟩ := hsD y hy u
    have hh := DFunLike.congr_fun (DFunLike.congr_fun he a) b
    change A y (fderiv ℝ D y a b) + fderiv ℝ A y a (D y b) = fderiv ℝ T y a b at hh
    rw [hsecond y hy] at hh
    exact add_left_cancel (hh.trans (add_zero _).symm)
  have hconn : IsPreconnected B := (convex_ball x r).isPreconnected
  obtain ⟨C, hC⟩ := hB.exists_is_const_of_fderiv_eq_zero hconn
    (fun y hy => (hA y hy).differentiableWithinAt) hzero
  have hdf := (hf.mono hBU).differentiableOn (by simp)
  obtain ⟨b, hb⟩ := hB.exists_eq_add_of_fderiv_eq hconn ((hg.mono hBU).differentiableOn (by simp))
    (C.differentiable.comp_differentiableOn hdf) (fun y hy => by
      rw [C.fderiv_comp_left (hdf.differentiableAt (hB.mem_nhds hy)), ← hC y hy]
      exact (hfirst y hy).symm)
  refine ⟨Q x hxB, b, ?_⟩
  filter_upwards [hB.mem_nhds hxB] with y hy
  change g y = A x (f y) + b
  rw [hC x hxB]
  exact hb hy

end GenericRigidity.LocalRigidity

namespace GenericRigidity
open Set Filter
open scoped Topology ContDiff Manifold

/-- In equal source and target dimensions the Gram determinant supplies
the complete local polynomial criterion. -/
theorem genericMetricRigidity_squareTarget (n : ℕ) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M] :
    GenericMetricRigidity n n M := by
  apply genericMetricRigidity_of_euclidean_local_criterion
    (Jets.NormalPolynomial.gramDeterminantPolynomial n n 2 le_rfl)
    (Jets.NormalPolynomial.gramDeterminantPolynomial_ne_zero le_rfl le_rfl)
  intro U hU f g hf hg hm x hx hgood
  apply LocalRigidity.exists_motion_germ_of_square_immersion _ hU hf hg hm hx
  · exact (Jets.NormalPolynomial.eval_gramDeterminantPolynomial_ne_zero_iff le_rfl hU hx hf).mp hgood
  · exact (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).symm.toLinearEquiv.finrank_eq

/-- Generic metric rigidity holds throughout the target range at or below
the source dimension. This includes every admissible target for n=2. -/
theorem genericMetricRigidity_of_target_le_source {n q : ℕ} (hq : q ≤ n)
    (M : Type*) [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M] :
    GenericMetricRigidity n q M := by
  intro hn hqpos hdim
  have hthree := Nat.mul_le_mul_left n (by omega : 3 ≤ n + 1)
  exact genericMetricRigidity_mono hq (by omega) (genericMetricRigidity_squareTarget n M) hn hqpos hdim

end GenericRigidity
