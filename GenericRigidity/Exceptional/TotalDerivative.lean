module

public import GenericRigidity.Jets.Taylor
public import Mathlib.Analysis.Calculus.FDeriv.Symmetric
public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Data.Finsupp.Weight
public import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-! # Total derivatives of polynomials in ordinary jet coordinates -/

@[expose] public section

open MvPolynomial Set Filter
open scoped ContDiff BigOperators Topology

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

variable {n q s : ℕ}

private noncomputable def directionalPartial (i : Fin n) (f : (Fin n → ℝ) → ℝ) : (Fin n → ℝ) → ℝ :=
  fun x => fderiv ℝ f x (Pi.single i 1)

private theorem contDiff_partial {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f) (i : Fin n) :
    ContDiff ℝ ∞ (directionalPartial i f) :=
  (hf.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

private theorem partial_comm {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f) (i j : Fin n) :
    directionalPartial i (directionalPartial j f) = directionalPartial j (directionalPartial i f) := by
  funext x
  have hd := (hf.fderiv_right (m := ∞) (by simp)).differentiable (by simp) x
  have h (a : Fin n) : fderiv ℝ (directionalPartial a f) x =
      (fderiv ℝ (fderiv ℝ f) x).flip (Pi.single a 1) := by
    unfold directionalPartial
    rw [fderiv_clm_apply hd (differentiableAt_const (Pi.single a 1))]
    simp
  change fderiv ℝ (directionalPartial j f) x _ = fderiv ℝ (directionalPartial i f) x _
  rw [h, h]
  exact hf.contDiffAt.isSymmSndFDerivAt (by simp) _ _

/-- Reordering ordinary partial derivatives of a smooth scalar function does not
change the result, including away from the polynomial realizations of jets. -/
theorem coordinatePartials_eq_of_perm {l k : List (Fin n)} (hp : l.Perm k)
    {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f) :
    coordinatePartials f l = coordinatePartials f k := by
  induction hp generalizing f with
  | nil => rfl
  | cons i _ ih => exact ih (contDiff_partial hf i)
  | swap i j l =>
    change coordinatePartials (directionalPartial i (directionalPartial j f)) l =
      coordinatePartials (directionalPartial j (directionalPartial i f)) l
    rw [partial_comm hf]
  | trans _ _ ih₁ ih₂ => exact (ih₁ hf).trans (ih₂ hf)

private theorem partial_coordinatePartials (f : (Fin n → ℝ) → ℝ) (l : List (Fin n)) (i : Fin n) :
    directionalPartial i (coordinatePartials f l) = coordinatePartials f (l ++ [i]) := by
  induction l generalizing f with
  | nil => rfl
  | cons j l ih => exact ih (directionalPartial j f)

/-- Ordinary coordinate derivatives of a smooth function remain smooth. -/
theorem contDiff_coordinatePartials {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (l : List (Fin n)) : ContDiff ℝ ∞ (coordinatePartials f l) := by
  induction l generalizing f with
  | nil => exact hf
  | cons i l ih => exact ih (contDiff_partial hf i)

/-- Lift an ordinary jet variable to the next jet order. -/
def liftJetVariable (z : Fin q × JetIndex n s) : Fin q × JetIndex n (s + 1) :=
  ⟨z.1, z.2.val, Nat.le_succ_of_le z.2.property⟩

/-- Variable corresponding to one additional ordinary differentiation. -/
noncomputable def nextJetVariable (i : Fin n) (z : Fin q × JetIndex n s) : Fin q × JetIndex n (s + 1) :=
  ⟨z.1, z.2.val + Finsupp.single i 1, by
    change (z.2.val + Finsupp.single i 1).degree ≤ s + 1
    simp only [map_add, Finsupp.degree_single]
    exact Nat.add_le_add_right z.2.property 1⟩

/-- The formal total derivative uses raw derivative coordinates with no factorial weight. -/
noncomputable def totalDerivative (i : Fin n) (R : MvPolynomial (Fin q × JetIndex n s) ℝ) :
    MvPolynomial (Fin q × JetIndex n (s + 1)) ℝ :=
  ∑ z, rename liftJetVariable (pderiv z R) * X (nextJetVariable i z)

/-- Genuine derivative of a raw jet coordinate, with the canonical list ordering
from the frozen jet API. -/
theorem fderiv_jetAt_single {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiff ℝ ∞ f)
    (x : Fin n → ℝ) (z : Fin q × JetIndex n s) (i : Fin n) :
    fderiv ℝ (fun y => jetAt s f y z.1 z.2) x (Pi.single i 1) =
      Function.uncurry (jetAt (s + 1) f x) (nextJetVariable i z) := by
  let α := z.2.val
  let l := α.toMultiset.toList
  let k := (α + Finsupp.single i 1).toMultiset.toList
  have hp : (l ++ [i]).Perm k := by
    apply Multiset.coe_eq_coe.mp
    simp [l, k, Finsupp.toMultiset_add, ← Multiset.coe_add]
  let g := fun y => f y z.1
  have hg : ContDiff ℝ ∞ g := (contDiff_apply ℝ (fun _ : Fin q => ℝ) z.1).comp hf
  change directionalPartial i (coordinatePartials g l) x = coordinatePartials g k x
  rw [partial_coordinatePartials, coordinatePartials_eq_of_perm hp hg]

/-- Evaluation along any family of smooth scalar coordinates is smooth. -/
theorem contDiff_eval_coordinates {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {u : E → ι → ℝ} (hu : ∀ z, ContDiff ℝ ∞ (fun x => u x z)) (R : MvPolynomial ι ℝ) :
    ContDiff ℝ ∞ (fun x => eval (u x) R) := by
  induction R using MvPolynomial.induction_on with
  | C a => simpa using (contDiff_const (c := a) : ContDiff ℝ ∞ (fun _ : E => a))
  | add P Q hp hq => simpa using hp.add hq
  | mul_X P j hp => simpa using hp.mul (hu j)

/-- Polynomial chain rule for a finite tuple of scalar coordinates, with the
evaluated formal first derivatives as its coefficients. -/
theorem fderiv_eval_coordinates {E ι : Type*} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E]
    {u : E → ι → ℝ} (hu : ∀ z, ContDiff ℝ ∞ (fun x => u x z)) (R : MvPolynomial ι ℝ) (x v : E) :
    fderiv ℝ (fun y => eval (u y) R) x v =
      ∑ z, eval (u x) (pderiv z R) * fderiv ℝ (fun y => u y z) x v := by
  classical
  induction R using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq =>
    simp only [map_add]
    rw [fderiv_fun_add ((contDiff_eval_coordinates hu P).differentiable (by simp) x)
      ((contDiff_eval_coordinates hu Q).differentiable (by simp) x)]
    simp [hp, hq, add_mul, Finset.sum_add_distrib]
  | mul_X P j hp =>
    simp only [map_mul, eval_X, pderiv_mul, map_add]
    rw [fderiv_fun_mul ((contDiff_eval_coordinates hu P).differentiable (by simp) x)
      ((hu j).differentiable (by simp) x)]
    simp only [add_apply, smul_apply, smul_eq_mul, hp,
      add_mul, Finset.sum_add_distrib]
    have h1 : (∑ z, eval (u x) (pderiv z P) * u x j * fderiv ℝ (fun y => u y z) x v) =
        u x j * ∑ z, eval (u x) (pderiv z P) * fderiv ℝ (fun y => u y z) x v := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro z _
      ring
    have h2 : (∑ z, eval (u x) P * eval (u x) (pderiv z (X j)) *
        fderiv ℝ (fun y => u y z) x v) = eval (u x) P * fderiv ℝ (fun y => u y j) x v := by
      rw [Finset.sum_eq_single j]
      · simp
      · intro z _ hz
        simp [pderiv_X_of_ne (Ne.symm hz)]
      · simp
    rw [h1, h2]
    ring

/-- The Fréchet derivative of polynomial evaluation on a finite coordinate space,
applied to an arbitrary variation, is the formal Jacobian contraction. -/
theorem fderiv_eval_apply {ι : Type*} [Fintype ι] (R : MvPolynomial ι ℝ) (x v : ι → ℝ) :
    fderiv ℝ (fun y => eval y R) x v = ∑ z, eval x (pderiv z R) * v z := by
  simpa only [(hasFDerivAt_apply _ _ (𝕜 := ℝ)).fderiv, ContinuousLinearMap.proj_apply] using
    fderiv_eval_coordinates (u := fun y : ι → ℝ => y) (contDiff_apply ℝ (fun _ : ι => ℝ)) R x v

/-- A total derivative evaluated on the next ordinary jet is the actual directional
derivative of the polynomial evaluated on the lower-order jet. -/
theorem fderiv_eval_jetAt_single {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiff ℝ ∞ f)
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (x : Fin n → ℝ) (i : Fin n) :
    fderiv ℝ (fun y => eval (Function.uncurry (jetAt s f y)) R) x (Pi.single i 1) =
      eval (Function.uncurry (jetAt (s + 1) f x)) (totalDerivative i R) := by
  have hu (z : Fin q × JetIndex n s) : ContDiff ℝ ∞ (fun y => jetAt s f y z.1 z.2) :=
    contDiff_coordinatePartials ((contDiff_apply ℝ (fun _ : Fin q => ℝ) z.1).comp hf) _
  rw [fderiv_eval_coordinates (u := fun y => Function.uncurry (jetAt s f y)) hu]
  simp only [totalDerivative, map_sum, map_mul, eval_X, eval_rename]
  apply Finset.sum_congr rfl
  intro z _
  exact congrArg (eval (Function.uncurry (jetAt s f x)) (pderiv z R) * ·) (fderiv_jetAt_single hf x z i)

/-- Any smooth map on an open finite-dimensional chart has, at each point, a
global smooth representative of its germ. -/
theorem exists_contDiff_of_contDiffOn_open {E F : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {U : Set E} (hU : IsOpen U) {f : E → F} (hf : ContDiffOn ℝ ∞ f U) {x : E} (hx : x ∈ U) :
    ∃ g : E → F, ContDiff ℝ ∞ g ∧ f =ᶠ[𝓝 x] g := by
  obtain ⟨b, hbU, _, hb, _, hbx⟩ := exists_contDiff_tsupport_subset (n := ⊤) (hU.mem_nhds hx)
  let g := fun y => Real.smoothTransition (2 * b y) • f y
  have hc : ContDiff ℝ ∞ (fun y => Real.smoothTransition (2 * b y)) :=
    Real.smoothTransition.contDiff.comp (contDiff_const.mul hb)
  refine ⟨g, contDiff_iff_contDiffAt.mpr (fun y => ?_), ?_⟩
  · by_cases hy : y ∈ tsupport b
    · exact hc.contDiffAt.smul ((hf y (hbU hy)).contDiffAt (hU.mem_nhds (hbU hy)))
    · apply (contDiffAt_const (c := (0 : F))).congr_of_eventuallyEq
      filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hy] with z hz
      simp [g, show b z = 0 from hz]
  · have hy : ∀ᶠ y in 𝓝 x, (1/2 : ℝ) < b y :=
      hb.continuous.continuousAt.eventually (lt_mem_nhds (by rw [hbx]; norm_num))
    filter_upwards [hy] with y hy
    simp [g, Real.smoothTransition.one_of_one_le (show 1 ≤ 2 * b y by linarith)]

/-- Repeated ordinary derivatives depend only on the germ of the map. -/
theorem coordinatePartials_eventuallyEq {f g : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (l : List (Fin n)) :
    coordinatePartials f l =ᶠ[𝓝 x] coordinatePartials g l := by
  induction l generalizing f g with
  | nil => exact h
  | cons i l ih =>
    apply ih
    filter_upwards [h.fderiv (𝕜 := ℝ)] with y hy
    exact DFunLike.congr_fun hy (Pi.single i 1)

/-- The ordinary jet section depends only on the germ, as a germ of jet sections. -/
theorem jetAt_eventuallyEq {f g : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (s : ℕ) : jetAt s f =ᶠ[𝓝 x] jetAt s g := by
  have hc (z : Fin q × JetIndex n s) : ∀ᶠ y in 𝓝 x, jetAt s f y z.1 z.2 = jetAt s g y z.1 z.2 :=
    coordinatePartials_eventuallyEq (h.mono fun y hy => congrFun hy z.1) _
  filter_upwards [eventually_all.mpr hc] with y hy
  exact funext fun a => funext fun α => hy (a, α)

/-- The actual jet section of a smooth chart map is smooth on the chart domain. -/
theorem contDiffOn_jetAt {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (s : ℕ) : ContDiffOn ℝ ∞ (jetAt s f) U := by
  intro x hx
  obtain ⟨g, hg, heq⟩ := exists_contDiff_of_contDiffOn_open hU hf hx
  have hgjet : ContDiff ℝ ∞ (jetAt s g) := contDiff_pi.mpr fun a => contDiff_pi.mpr fun α =>
    contDiff_coordinatePartials ((contDiff_apply ℝ (fun _ : Fin q => ℝ) a).comp hg) _
  exact (hgjet.contDiffAt.congr_of_eventuallyEq (jetAt_eventuallyEq heq s)).contDiffWithinAt

/-- Polynomial evaluation of a holonomic jet is smooth on an open chart. -/
theorem contDiffOn_eval_jetAt {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (R : MvPolynomial (Fin q × JetIndex n s) ℝ) :
    ContDiffOn ℝ ∞ (fun y => eval (Function.uncurry (jetAt s f y)) R) U := by
  have hj := contDiffOn_jetAt hU hf s
  have hcoords : ContDiffOn ℝ ∞ (fun y => Function.uncurry (jetAt s f y)) U :=
    contDiffOn_pi.mpr fun z => contDiffOn_pi.mp (contDiffOn_pi.mp hj z.1) z.2
  exact (contDiff_eval_coordinates (u := id) (contDiff_apply ℝ _) R).comp_contDiffOn hcoords

/-- Open-chart version: only smoothness on the chart's open target is required. -/
theorem fderiv_eval_jetAt_single_on {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) {x : Fin n → ℝ} (hx : x ∈ U) (i : Fin n) :
    fderiv ℝ (fun y => eval (Function.uncurry (jetAt s f y)) R) x (Pi.single i 1) =
      eval (Function.uncurry (jetAt (s + 1) f x)) (totalDerivative i R) := by
  obtain ⟨g, hg, heq⟩ := exists_contDiff_of_contDiffOn_open hU hf hx
  have hl : (fun y => eval (Function.uncurry (jetAt s f y)) R) =ᶠ[𝓝 x]
      (fun y => eval (Function.uncurry (jetAt s g y)) R) :=
    (jetAt_eventuallyEq heq s).mono fun _ hy => congrArg (fun J => eval (Function.uncurry J) R) hy
  rw [hl.fderiv_eq, (jetAt_eventuallyEq heq (s+1)).eq_of_nhds]
  exact fderiv_eval_jetAt_single hg R x i

end GenericRigidity.Exceptional
