module

public import GenericRigidity.Local.ResidualRankChart
public import GenericRigidity.Local.PolynomialResidualAnnihilation
public import GenericRigidity.Jets.ChartMetricEvaluation
public import GenericRigidity.Jets.LocalMetric

/-! Evaluation of a polynomial cleared residual on smooth derivative rows. -/

@[expose] public section

open MvPolynomial Filter
open scoped ContDiff Topology
open GenericRigidity.Jets GenericRigidity.Jets.ChartBridge

namespace GenericRigidity.Local

variable {n q q' d e : ℕ} {r : Type*} [Fintype r] [DecidableEq r]

private abbrev ResidualVariable (q : ℕ) (r : Type*) :=
  ((Fin q ⊕ r) × Fin q) ⊕ (Fin q ⊕ r)

/-- Scalar polynomial expression for one row of the determinant-cleared residual. -/
private noncomputable def residualExpression (i : r) :
    MvPolynomial (ResidualVariable q r) ℝ :=
  (eliminatedRowsNumerator
    (fun a j => X (.inl (.inl a, j)))
    (fun a j => X (.inl (.inr a, j)))).mulVec (X ∘ Sum.inr) i

private theorem aeval_residualExpression {K : Type*} [CommRing K] [Algebra ℝ K]
    (v : (Fin q ⊕ r) → Fin q → K) (u : Fin q ⊕ r → K) (i : r) :
    aeval (Sum.elim (Function.uncurry v) u) (residualExpression (q := q) i) =
      (eliminatedRowsNumerator
        (fun a j => v (.inl a) j) (fun a j => v (.inr a) j)).mulVec u i := by
  unfold residualExpression
  let Φ : MvPolynomial (ResidualVariable q r) ℝ →ₐ[ℝ] K :=
    aeval (Sum.elim (Function.uncurry v) u)
  let A : Matrix (Fin q) (Fin q) (MvPolynomial (ResidualVariable q r) ℝ) :=
    fun a j => X (.inl (.inl a, j))
  let B : Matrix r (Fin q) (MvPolynomial (ResidualVariable q r) ℝ) :=
    fun a j => X (.inl (.inr a, j))
  let w : Fin q ⊕ r → MvPolynomial (ResidualVariable q r) ℝ := X ∘ Sum.inr
  have h := Φ.toRingHom.map_mulVec (eliminatedRowsNumerator A B) w i
  have hm := map_eliminatedRowsNumerator Φ.toRingHom A B
  have h' := h.trans (congrArg
    (fun M : Matrix r (Fin q ⊕ r) K => M.mulVec (Φ.toRingHom ∘ w) i) hm)
  have hA : A.map Φ.toRingHom = fun a j => v (.inl a) j := by
    apply Matrix.ext
    intro a j
    rw [Matrix.map_apply]
    change Φ (X (.inl (.inl a, j))) = _
    simp [Φ, Function.uncurry]
  have hB : B.map Φ.toRingHom = fun a j => v (.inr a) j := by
    apply Matrix.ext
    intro a j
    rw [Matrix.map_apply]
    change Φ (X (.inl (.inr a, j))) = _
    simp [Φ, Function.uncurry]
  have hV : Φ.toRingHom ∘ w = u := by
    funext j
    change Φ (X (.inr j)) = u j
    simp [Φ]
  rw [hA, hB, hV] at h'
  exact h'

private theorem eliminatedRowsNumerator_kills_columnCombo
    {K : Type*} [CommRing K] (v : (Fin q ⊕ r) → Fin q → K)
    (u : Fin q ⊕ r → K) (w : Fin q → K)
    (h : ∀ j, u j = ∑ a, v j a * w a) :
    (eliminatedRowsNumerator
      (fun a j => v (.inl a) j) (fun a j => v (.inr a) j)).mulVec u = 0 := by
  let A : Matrix (Fin q) (Fin q) K := fun a j => v (.inl a) j
  let B : Matrix r (Fin q) K := fun a j => v (.inr a) j
  change (eliminatedRowsNumerator A B).mulVec u = 0
  rw [eliminatedRowsNumerator_mulVec]
  have hA : (fun j => u (.inl j)) = A.mulVec w := funext fun j => h (.inl j)
  have hB : (fun j => u (.inr j)) = B.mulVec w := funext fun j => h (.inr j)
  rw [hA, hB, Matrix.mulVec_mulVec, Matrix.mul_assoc, Matrix.adjugate_mul,
    Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mulVec, sub_self]

private theorem contDiff_eval_family {σ : Type*} (P : MvPolynomial σ ℝ)
    {f : σ → (Fin n → ℝ) → ℝ} (hf : ∀ i, ContDiff ℝ ∞ (f i)) :
    ContDiff ℝ ∞ (fun x => eval (fun i => f i x) P) := by
  induction P using MvPolynomial.induction_on with
  | C a => simpa using (contDiff_const (c := a) : ContDiff ℝ ∞ (fun _ : Fin n → ℝ => a))
  | add P Q hp hq => simpa only [map_add] using hp.add hq
  | mul_X P i hp => simpa only [map_mul, eval_X] using hp.mul (hf i)

private theorem coordinatePartials_eval_congr_through {σ : Type*} (P : MvPolynomial σ ℝ)
    {f g : σ → (Fin n → ℝ) → ℝ} (hf : ∀ i, ContDiff ℝ ∞ (f i))
    (hg : ∀ i, ContDiff ℝ ∞ (g i))
    (l : List (Fin n)) (x : Fin n → ℝ)
    (h : ∀ i m, m.length ≤ l.length → coordinatePartials (f i) m x = coordinatePartials (g i) m x) :
    coordinatePartials (fun y => eval (fun i => f i y) P) l x =
      coordinatePartials (fun y => eval (fun i => g i y) P) l x := by
  induction P using MvPolynomial.induction_on generalizing l with
  | C a => simp only [eval_C]
  | add P Q hP hQ =>
    simp only [map_add]
    have he₁ := congrFun (coordinatePartials_add (contDiff_eval_family P hf)
      (contDiff_eval_family Q hf) l) x
    have he₂ := congrFun (coordinatePartials_add (contDiff_eval_family P hg)
      (contDiff_eval_family Q hg) l) x
    exact he₁.trans ((congrArg₂ (· + ·) (hP l h) (hQ l h)).trans he₂.symm)
  | mul_X P a hP =>
    simp only [map_mul, eval_X]
    apply coordinatePartials_mul_congr x l
      (contDiff_eval_family P hf) (contDiff_eval_family P hg) (hf a) (hg a)
    · intro m hm
      exact hP m (fun i j hj => h i j (hj.trans hm))
    · exact h a

private theorem coordinatePartials_append
    (f : (Fin n → ℝ) → ℝ) (l m : List (Fin n)) :
    coordinatePartials f (l ++ m) = coordinatePartials (coordinatePartials f l) m := by
  induction l generalizing f with
  | nil => rfl
  | cons i l ih => exact ih _

private theorem coordinatePartials_eval_formalPartials (P : MvPolynomial (Fin n) ℝ)
    (l : List (Fin n)) :
    coordinatePartials (fun x => eval x P) l = fun x => eval x (formalPartials P l) := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih =>
    simpa only [coordinatePartials, fderiv_eval_single, formalPartials] using ih (pderiv i P)

private theorem partials_match_scalarTaylor_at_zero
    {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiff ℝ ∞ f)
    (a : Fin q) (l : List (Fin n)) (hl : l.length ≤ d) :
    coordinatePartials (fun y => f y a) l 0 =
      coordinatePartials (fun y => eval y (taylorPolynomial (jetAt d f 0) a)) l 0 := by
  let α : JetIndex n d := ⟨(l : Multiset (Fin n)).toFinsupp,
    ((Multiset.toFinsupp_sum_eq _).trans (Multiset.coe_card l)).trans_le hl⟩
  exact (jetAt_eq_coordinatePartials hf 0 a l α.property).symm.trans
    (coordinatePartials_taylorPolynomial_at_zero _ _ _ α.property).symm

private theorem aeval_residualExpression_formalPartials
    (rows : (Fin q ⊕ r) → List (Fin n))
    (F : Fin q → MvPolynomial (Fin n) ℝ) (U : MvPolynomial (Fin n) ℝ) (i : r) :
    aeval (Sum.elim
      (Function.uncurry (fun j a => formalPartials (F a) (rows j)))
      (fun j => formalPartials U (rows j))) (residualExpression (q := q) i) =
        polynomialResidual rows F U i :=
  aeval_residualExpression _ _ _

/-- First-and-second matching on a neighborhood forces the prolonged residual of
the matched smooth component to vanish, at a chart point written as the origin. -/
private theorem prolongedResidualAt_eq_zero_of_eventually_matched_zero
    (rows : (Fin q ⊕ r) → List (Fin n)) (hrows : ∀ j, (rows j).length ≤ 2)
    (hdegree : e + 2 ≤ d)
    {f : (Fin n → ℝ) → Fin q → ℝ} {g : (Fin n → ℝ) → Fin q' → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (b : Fin q')
    (h : ∀ᶠ y in 𝓝 (0 : Fin n → ℝ), ∃ c : Fin q → ℝ, ∀ j,
      coordinatePartials (fun z => g z b) (rows j) y =
        ∑ a, c a * coordinatePartials (fun z => f z a) (rows j) y) :
    prolongedResidualAt (e := e) rows (jetAt d f 0) (jetAt d g 0 b) = 0 := by
  let F := taylorPolynomial (jetAt d f 0)
  let G := taylorPolynomial (jetAt d g 0) b
  let A : ResidualVariable q r → (Fin n → ℝ) → ℝ :=
    Sum.elim (fun z => coordinatePartials (fun y => f y z.2) (rows z.1))
      (fun j => coordinatePartials (fun y => g y b) (rows j))
  let B : ResidualVariable q r → (Fin n → ℝ) → ℝ :=
    Sum.elim (fun z => coordinatePartials (fun y => eval y (F z.2)) (rows z.1))
      (fun j => coordinatePartials (fun y => eval y G) (rows j))
  have hAs : ∀ z, ContDiff ℝ ∞ (A z) := by
    intro z
    cases z with
    | inl z => exact contDiff_coordinatePartials ((contDiff_pi.mp hf) z.2) _
    | inr j => exact contDiff_coordinatePartials ((contDiff_pi.mp hg) b) _
  have hBs : ∀ z, ContDiff ℝ ∞ (B z) := by
    intro z
    cases z with
    | inl z => exact contDiff_coordinatePartials (contDiff_eval _) _
    | inr j => exact contDiff_coordinatePartials (contDiff_eval _) _
  have hAB (z : ResidualVariable q r) (l : List (Fin n)) (hl : l.length ≤ e) :
      coordinatePartials (A z) l 0 = coordinatePartials (B z) l 0 := by
    have hlen (j : Fin q ⊕ r) : ((rows j) ++ l).length ≤ d := by
      rw [List.length_append]
      have := hrows j
      omega
    cases z with
    | inl z =>
      exact (congrFun (coordinatePartials_append _ _ _) 0).symm.trans
        ((partials_match_scalarTaylor_at_zero hf z.2 (rows z.1 ++ l) (hlen z.1)).trans
          (congrFun (coordinatePartials_append _ _ _) 0))
    | inr j =>
      exact (congrFun (coordinatePartials_append _ _ _) 0).symm.trans
        ((partials_match_scalarTaylor_at_zero hg b (rows j ++ l) (hlen j)).trans
          (congrFun (coordinatePartials_append _ _ _) 0))
  funext i
  obtain ⟨i, α⟩ := i
  let l := α.val.toMultiset.toList
  have hl : l.length ≤ e := by
    have he : (l : Multiset (Fin n)).toFinsupp = α.val :=
      Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
    have hlen : order (l : Multiset (Fin n)).toFinsupp = l.length :=
      (Multiset.toFinsupp_sum_eq _).trans (Multiset.coe_card l)
    rw [he] at hlen
    exact hlen.symm.le.trans α.property
  have he : (fun y => eval (fun z => A z y) (residualExpression (q := q) i)) =ᶠ[𝓝 0]
      (fun _ => 0) := by
    filter_upwards [h] with y hy
    obtain ⟨c, hc⟩ := hy
    let v (j : Fin q ⊕ r) (a : Fin q) := coordinatePartials (fun z => f z a) (rows j) y
    let u (j : Fin q ⊕ r) := coordinatePartials (fun z => g z b) (rows j) y
    have hA : (fun z => A z y) = Sum.elim (Function.uncurry v) u := by
      funext z
      cases z <;> rfl
    rw [hA]
    have hzero := congrFun (eliminatedRowsNumerator_kills_columnCombo v u c
      (fun j => by simpa [v, u, mul_comm] using hc j)) i
    simpa only [aeval_eq_eval, Pi.zero_apply] using (aeval_residualExpression v u i).trans hzero
  have hc := (coordinatePartials_eventuallyEq he l).eq_of_nhds
  have hB : (fun y => eval (fun z => B z y) (residualExpression (q := q) i)) =
      fun y => eval y (polynomialResidual rows F G i) := by
    funext y
    let D : ResidualVariable q r → MvPolynomial (Fin n) ℝ :=
      Sum.elim (Function.uncurry (fun j a => formalPartials (F a) (rows j)))
        (fun j => formalPartials G (rows j))
    have hD : aeval D (residualExpression (q := q) i) = polynomialResidual rows F G i :=
      aeval_residualExpression_formalPartials rows F G i
    have hA : (fun z => B z y) = fun z => eval y (D z) := by
      funext z
      cases z <;> simp [B, D, Function.uncurry, coordinatePartials_eval_formalPartials]
    rw [hA, ← hD]
    let φ : MvPolynomial (Fin n) ℝ →ₐ[ℝ] ℝ := aeval y
    simpa only [φ, aeval_eq_eval] using
      (MvPolynomial.comp_aeval_apply (f := D) φ (residualExpression (q := q) i)).symm
  have hzero : coordinatePartials (fun y => eval y (polynomialResidual rows F G i)) l 0 = 0 := by
    rw [← hB, ← coordinatePartials_eval_congr_through _ hAs hBs l 0
      (fun z m hm => hAB z m (hm.trans hl)), hc]
    induction l with
    | nil => rfl
    | cons j l ih => simpa [coordinatePartials] using ih
  have heval : eval 0 (formalPartials (polynomialResidual rows F G i) l) = 0 := by
    simpa only [coordinatePartials_eval_formalPartials] using hzero
  simp only [prolongedResidualAt, Matrix.coe_mulVecLin, Pi.zero_apply]
  rw [eval_prolongedResidualPolynomialMatrix, residualMatrixFromPolynomials_mulVec_taylor,
    scalarJetTaylor_component]
  simpa only [eval_zero, l] using heval

/-- First-and-second matching on a neighborhood makes the prolonged residual
annihilate the ordinary jet of the matched smooth component. -/
theorem prolongedResidualAt_eq_zero_of_eventually_matched
    (rows : (Fin q ⊕ r) → List (Fin n)) (hrows : ∀ j, (rows j).length ≤ 2)
    (hdegree : e + 2 ≤ d)
    {f : (Fin n → ℝ) → Fin q → ℝ} {g : (Fin n → ℝ) → Fin q' → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (b : Fin q') (x : Fin n → ℝ)
    (h : ∀ᶠ y in 𝓝 x, ∃ c : Fin q → ℝ, ∀ j,
      coordinatePartials (fun z => g z b) (rows j) y =
        ∑ a, c a * coordinatePartials (fun z => f z a) (rows j) y) :
    prolongedResidualAt (e := e) rows (jetAt d f x) (jetAt d g x b) = 0 := by
  let f₀ := fun y => f (y + x)
  let g₀ := fun y => g (y + x)
  have hf₀ : ContDiff ℝ ∞ f₀ := hf.comp (contDiff_id.add contDiff_const)
  have hg₀ : ContDiff ℝ ∞ g₀ := hg.comp (contDiff_id.add contDiff_const)
  have hT : Tendsto (fun y : Fin n → ℝ => y + x) (𝓝 0) (𝓝 x) := by
    have hcont : Continuous (fun y : Fin n → ℝ => y + x) := continuous_id.add continuous_const
    simpa using (hcont.continuousAt (x := (0 : Fin n → ℝ))).tendsto
  have h₀ : ∀ᶠ y in 𝓝 (0 : Fin n → ℝ), ∃ c : Fin q → ℝ, ∀ j,
      coordinatePartials (fun z => g₀ z b) (rows j) y =
        ∑ a, c a * coordinatePartials (fun z => f₀ z a) (rows j) y := by
    filter_upwards [hT.eventually h] with y hy
    obtain ⟨c, hc⟩ := hy
    refine ⟨c, fun j => ?_⟩
    simpa only [f₀, g₀, coordinatePartials_translate ((contDiff_pi.mp hf) _),
      coordinatePartials_translate ((contDiff_pi.mp hg) _)] using hc j
  have hjet {m : ℕ} {u : (Fin n → ℝ) → Fin m → ℝ} (hu : ContDiff ℝ ∞ u) :
      jetAt d (fun y => u (y + x)) 0 = jetAt d u x := by
    funext a α
    unfold jetAt
    rw [coordinatePartials_translate ((contDiff_pi.mp hu) a)]
    simp
  have hz := prolongedResidualAt_eq_zero_of_eventually_matched_zero rows hrows hdegree hf₀ hg₀ b h₀
  change prolongedResidualAt rows (jetAt d (fun y => f (y + x)) 0)
    (jetAt d (fun y => g (y + x)) 0 b) = 0 at hz
  rwa [hjet hf, hjet hg] at hz

/-- Local smoothness suffices, since the prolonged residual depends only on germs. -/
theorem prolongedResidualAt_eq_zero_of_eventually_matchedOn
    (rows : (Fin q ⊕ r) → List (Fin n)) (hrows : ∀ j, (rows j).length ≤ 2)
    (hdegree : e + 2 ≤ d)
    {f : (Fin n → ℝ) → Fin q → ℝ} {g : (Fin n → ℝ) → Fin q' → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) (b : Fin q') {x : Fin n → ℝ}
    (hx : x ∈ U)
    (h : ∀ᶠ y in 𝓝 x, ∃ c : Fin q → ℝ, ∀ j,
      coordinatePartials (fun z => g z b) (rows j) y =
        ∑ a, c a * coordinatePartials (fun z => f z a) (rows j) y) :
    prolongedResidualAt (e := e) rows (jetAt d f x) (jetAt d g x b) = 0 := by
  obtain ⟨f', hf', hff⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx
  obtain ⟨g', hg', hgg⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hg hx
  rw [← jetAt_eventuallyEq hff, ← jetAt_eventuallyEq hgg]
  apply prolongedResidualAt_eq_zero_of_eventually_matched rows hrows hdegree hf' hg' b x
  filter_upwards [h, hff.eventuallyEq_nhds, hgg.eventuallyEq_nhds] with y hy hfy hgy
  obtain ⟨c, hc⟩ := hy
  refine ⟨c, fun j => ?_⟩
  rw [(coordinatePartials_eventuallyEq (hgy.mono fun z hz => congrFun hz b) (rows j)).eq_of_nhds,
    hc j]
  apply Finset.sum_congr rfl
  intro a _
  rw [(coordinatePartials_eventuallyEq (hfy.mono fun z hz => congrFun hz a) (rows j)).eq_of_nhds]

end GenericRigidity.Local
