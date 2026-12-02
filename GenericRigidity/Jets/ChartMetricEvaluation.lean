module

public import GenericRigidity.Jets.Metric
public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-! Smooth coordinate derivatives of a Euclidean pullback metric agree with the
ordinary metric jet polynomials. -/

@[expose] public section

namespace GenericRigidity.Jets.ChartBridge

open GenericRigidity.Jets
open scoped ContDiff

variable {n q s : ℕ}

noncomputable section

/-- Differentiate a scalar function in the direction of the indicated coordinate unit vector. -/
def coordinatePartial (i : Fin n) (f : (Fin n → ℝ) → ℝ) : (Fin n → ℝ) → ℝ :=
  fun x => fderiv ℝ f x (Pi.single i 1)

private theorem contDiff_coordinatePartial {f : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (i : Fin n) : ContDiff ℝ ∞ (coordinatePartial i f) :=
  (hf.fderiv_right (by simp)).clm_apply contDiff_const

private theorem coordinatePartial_comm {f : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (i j : Fin n) :
    coordinatePartial i (coordinatePartial j f) = coordinatePartial j (coordinatePartial i f) := by
  funext x
  have h := hf.contDiffAt.isSymmSndFDerivAt (x := x) (by simp <;> exact WithTop.coe_le_coe.mpr le_top)
  have hd : ContDiff ℝ ∞ (fderiv ℝ f) := hf.fderiv_right (by simp)
  have hj : HasFDerivAt (coordinatePartial j f)
      ((ContinuousLinearMap.apply ℝ ℝ (Pi.single j 1)).comp (fderiv ℝ (fderiv ℝ f) x)) x := by
    exact (ContinuousLinearMap.apply ℝ ℝ (Pi.single j 1)).hasFDerivAt.comp x
      ((hd.differentiable (by simp) x).hasFDerivAt)
  have hi : HasFDerivAt (coordinatePartial i f)
      ((ContinuousLinearMap.apply ℝ ℝ (Pi.single i 1)).comp (fderiv ℝ (fderiv ℝ f) x)) x := by
    exact (ContinuousLinearMap.apply ℝ ℝ (Pi.single i 1)).hasFDerivAt.comp x
      ((hd.differentiable (by simp) x).hasFDerivAt)
  change fderiv ℝ (coordinatePartial j f) x (Pi.single i 1) =
    fderiv ℝ (coordinatePartial i f) x (Pi.single j 1)
  rw [hj.fderiv, hi.fderiv]
  exact h.eq _ _

/-- Smooth coordinate partial derivatives depend only on the multiset of directions. -/
theorem coordinatePartials_perm {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    {l m : List (Fin n)} (h : l.Perm m) : coordinatePartials f l = coordinatePartials f m := by
  induction h generalizing f with
  | nil => rfl
  | cons i _ ih =>
      exact ih (contDiff_coordinatePartial hf i)
  | swap i j l =>
      change coordinatePartials (coordinatePartial i (coordinatePartial j f)) l = _
      rw [coordinatePartial_comm hf i j]
      rfl
  | trans _ _ h₁ h₂ =>
      exact (h₁ hf).trans (h₂ hf)


private theorem coordinatePartial_add {f g : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (i : Fin n) :
    coordinatePartial i (f + g) = coordinatePartial i f + coordinatePartial i g := by
  funext x
  change fderiv ℝ (fun y => f y + g y) x (Pi.single i 1) =
    coordinatePartial i f x + coordinatePartial i g x
  rw [fderiv_fun_add (hf.differentiable (by simp) x) (hg.differentiable (by simp) x)]
  rfl

private theorem coordinatePartial_mul {f g : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (i : Fin n) :
    coordinatePartial i (f * g) = coordinatePartial i f * g + f * coordinatePartial i g := by
  funext x
  change fderiv ℝ (fun y => f y * g y) x (Pi.single i 1) =
    coordinatePartial i f x * g x + f x * coordinatePartial i g x
  rw [fderiv_fun_mul (hf.differentiable (by simp) x) (hg.differentiable (by simp) x)]
  simp [coordinatePartial, mul_comm, add_comm]

/-- Repeated coordinate differentiation of smooth functions is additive. -/
theorem coordinatePartials_add {f g : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (l : List (Fin n)) :
    coordinatePartials (f + g) l = coordinatePartials f l + coordinatePartials g l := by
  induction l generalizing f g with
  | nil => rfl
  | cons i l ih =>
      change coordinatePartials (coordinatePartial i (f + g)) l =
        coordinatePartials (coordinatePartial i f) l + coordinatePartials (coordinatePartial i g) l
      rw [coordinatePartial_add hf hg i]
      exact ih (contDiff_coordinatePartial hf i) (contDiff_coordinatePartial hg i)

private theorem contDiff_finsetSum {ι : Type*} (S : Finset ι)
    (f : ι → (Fin n → ℝ) → ℝ) (hf : ∀ a, ContDiff ℝ ∞ (f a)) :
    ContDiff ℝ ∞ (∑ a ∈ S, f a) := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa only [Finset.sum_empty, Pi.zero_def] using (contDiff_const (c := (0 : ℝ)) :
      ContDiff ℝ ∞ (fun _ : Fin n → ℝ => (0 : ℝ)))
  | insert a S ha ih => simpa only [Finset.sum_insert ha, Pi.add_def] using (hf a).add ih

private theorem coordinatePartials_finsetSum {ι : Type*} (S : Finset ι)
    (f : ι → (Fin n → ℝ) → ℝ) (hf : ∀ a, ContDiff ℝ ∞ (f a))
    (l : List (Fin n)) :
    coordinatePartials (∑ a ∈ S, f a) l = ∑ a ∈ S, coordinatePartials (f a) l := by
  classical
  induction S using Finset.induction_on with
  | empty =>
      simp only [Finset.sum_empty]
      induction l with
      | nil => rfl
      | cons i l ih => simpa [coordinatePartials, Pi.zero_def] using ih
  | insert a S ha ih =>
      simp only [Finset.sum_insert ha]
      rw [coordinatePartials_add (hf a) (contDiff_finsetSum S f hf), ih]

/-- Products have the same derivative along a list whenever their factors have matching
ordinary derivatives through that order. -/
theorem coordinatePartials_mul_congr (x : Fin n → ℝ) (l : List (Fin n))
    {f f' g g' : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (hf' : ContDiff ℝ ∞ f')
    (hg : ContDiff ℝ ∞ g) (hg' : ContDiff ℝ ∞ g')
    (ef : ∀ m : List (Fin n), m.length ≤ l.length →
      coordinatePartials f m x = coordinatePartials f' m x)
    (eg : ∀ m : List (Fin n), m.length ≤ l.length →
      coordinatePartials g m x = coordinatePartials g' m x) :
    coordinatePartials (f * g) l x = coordinatePartials (f' * g') l x := by
  induction l generalizing f f' g g' with
  | nil => exact congrArg₂ (· * ·) (ef [] (by simp)) (eg [] (by simp))
  | cons i l ih =>
      change coordinatePartials (coordinatePartial i (f * g)) l x =
        coordinatePartials (coordinatePartial i (f' * g')) l x
      rw [coordinatePartial_mul hf hg, coordinatePartial_mul hf' hg',
        coordinatePartials_add (f := coordinatePartial i f * g) (g := f * coordinatePartial i g)
          ((contDiff_coordinatePartial hf i).mul hg)
          (hf.mul (contDiff_coordinatePartial hg i)),
        coordinatePartials_add (f := coordinatePartial i f' * g') (g := f' * coordinatePartial i g')
          ((contDiff_coordinatePartial hf' i).mul hg')
          (hf'.mul (contDiff_coordinatePartial hg' i))]
      exact congrArg₂ (· + ·)
        (ih (contDiff_coordinatePartial hf i) (contDiff_coordinatePartial hf' i) hg hg'
          (fun m hm => ef (i :: m) (by simpa using hm))
          (fun m hm => eg m (hm.trans (Nat.le_succ _))))
        (ih hf hf' (contDiff_coordinatePartial hg i) (contDiff_coordinatePartial hg' i)
          (fun m hm => ef m (hm.trans (Nat.le_succ _)))
          (fun m hm => eg (i :: m) (by simpa using hm)))

private theorem coordinatePartial_translate {f : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (a : Fin n → ℝ) (i : Fin n) :
    coordinatePartial i (fun x => f (x + a)) = fun x => coordinatePartial i f (x + a) := by
  funext x
  have h : HasFDerivAt (fun y : Fin n → ℝ => y + a) (ContinuousLinearMap.id ℝ _) x :=
    (hasFDerivAt_id x).add_const a
  change fderiv ℝ (fun y => f (y + a)) x (Pi.single i 1) =
    fderiv ℝ f (x + a) (Pi.single i 1)
  exact congrArg (fun d : (Fin n → ℝ) →L[ℝ] ℝ => d (Pi.single i 1))
    (((hf.differentiable (by simp) (x + a)).hasFDerivAt.comp x h).fderiv.trans
      (ContinuousLinearMap.comp_id _))

/-- Translating the source commutes with repeated coordinate differentiation. -/
theorem coordinatePartials_translate {f : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (a : Fin n → ℝ) (l : List (Fin n)) :
    coordinatePartials (fun x => f (x + a)) l = fun x => coordinatePartials f l (x + a) := by
  induction l generalizing f with
  | nil => rfl
  | cons i l ih =>
      change coordinatePartials (coordinatePartial i (fun x => f (x + a))) l = _
      rw [coordinatePartial_translate hf, ih (contDiff_coordinatePartial hf i)]
      rfl

/-- Euclidean metric coefficient induced by the first derivatives of the map. -/
def inducedMetricCoeff (f : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) : (Fin n → ℝ) → ℝ :=
  ∑ a : Fin q, coordinatePartial i (fun y => f y a) *
    coordinatePartial j (fun y => f y a)

theorem coordinatePartials_inducedMetric_polynomial_at_zero
    (u : OrdinaryJet n q (s + 1)) (i j : Fin n) (α : JetIndex n s) :
    coordinatePartials (inducedMetricCoeff (fun x a => MvPolynomial.eval x (taylorPolynomial u a))
      i j) α.val.toMultiset.toList 0 = metricJet u i j α := by
  have h : inducedMetricCoeff (fun x a => MvPolynomial.eval x (taylorPolynomial u a)) i j =
      fun x => MvPolynomial.eval x (polynomialMetric (taylorPolynomial u) i j) := by
    funext x
    simp [inducedMetricCoeff, Finset.sum_apply, coordinatePartial, fderiv_eval_single, polynomialMetric]
  simp only [h, coordinatePartials_eval, partials_at_zero, metricJet_taylorPolynomial]
  congr 1
  exact Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)

private theorem order_list (l : List (Fin n)) :
    order (l : Multiset (Fin n)).toFinsupp = l.length := by
  exact (Multiset.toFinsupp_sum_eq (l : Multiset (Fin n))).trans (Multiset.coe_card l)

/-- A smooth Euclidean pullback metric has the jet given by the ordinary
multi-index Leibniz polynomials. -/
theorem coordinatePartials_inducedMetric_eq_metricJet {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ) (i j : Fin n) (α : JetIndex n s) :
    coordinatePartials (inducedMetricCoeff f i j) α.val.toMultiset.toList x =
      metricJet (jetAt (s + 1) f x) i j α := by
  let g := fun y => f (y + x)
  let u := jetAt (s + 1) f x
  let p := fun y a => MvPolynomial.eval y (taylorPolynomial u a)
  have hfa (a : Fin q) : ContDiff ℝ ∞ (fun y => f y a) :=
    (contDiff_pi.mp hf) a
  have hga (a : Fin q) : ContDiff ℝ ∞ (fun y => g y a) :=
    (hfa a).comp (contDiff_id.add contDiff_const)
  have hpa (a : Fin q) : ContDiff ℝ ∞ (fun y => p y a) :=
    contDiff_eval _
  have hm : inducedMetricCoeff g i j = fun y => inducedMetricCoeff f i j (y + x) := by
    funext y
    simp only [inducedMetricCoeff, Finset.sum_apply, Pi.mul_apply, g,
      coordinatePartial_translate (hfa _)]
  have hmetric : ContDiff ℝ ∞ (inducedMetricCoeff f i j) := by
    change ContDiff ℝ ∞ (∑ a : Fin q, coordinatePartial i (fun y => f y a) *
      coordinatePartial j (fun y => f y a))
    exact contDiff_finsetSum _ _ fun a => (contDiff_coordinatePartial (hfa a) i).mul
      (contDiff_coordinatePartial (hfa a) j)
  let l := α.val.toMultiset.toList
  have hl : (l : Multiset (Fin n)).toFinsupp = α.val :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  have hls : l.length ≤ s := by
    rw [← order_list l, hl]
    exact α.property
  have hjet (a : Fin q) (m : List (Fin n)) (hm : m.length ≤ s + 1) :
      coordinatePartials (fun y => g y a) m 0 =
        coordinatePartials (fun y => p y a) m 0 := by
    have horder : order (m : Multiset (Fin n)).toFinsupp ≤ s + 1 := (order_list m).trans_le hm
    rw [show (fun y => g y a) = fun y => f (y + x) a from rfl,
      coordinatePartials_translate (hfa a)]
    simp only [zero_add]
    change _ = coordinatePartials (fun y => MvPolynomial.eval y (taylorPolynomial u a)) m 0
    rw [coordinatePartials_taylorPolynomial_at_zero u a m horder]
    apply congrFun (coordinatePartials_perm (hfa a) _) x
    exact Multiset.coe_eq_coe.mp (by simp only [Multiset.coe_toList, Multiset.toFinsupp_toMultiset])
  calc
    _ = coordinatePartials (inducedMetricCoeff g i j) l 0 := by
      simp only [hm, coordinatePartials_translate hmetric, zero_add, l]
    _ = coordinatePartials (inducedMetricCoeff p i j) l 0 := by
      let G := fun a : Fin q => coordinatePartial i (fun y => g y a) *
        coordinatePartial j (fun y => g y a)
      let P := fun a : Fin q => coordinatePartial i (fun y => p y a) *
        coordinatePartial j (fun y => p y a)
      have hG (a : Fin q) : ContDiff ℝ ∞ (G a) :=
        (contDiff_coordinatePartial (hga a) i).mul (contDiff_coordinatePartial (hga a) j)
      have hP (a : Fin q) : ContDiff ℝ ∞ (P a) :=
        (contDiff_coordinatePartial (hpa a) i).mul (contDiff_coordinatePartial (hpa a) j)
      change coordinatePartials (∑ a, G a) l 0 = coordinatePartials (∑ a, P a) l 0
      rw [coordinatePartials_finsetSum Finset.univ G hG l,
        coordinatePartials_finsetSum Finset.univ P hP l, Finset.sum_apply, Finset.sum_apply]
      apply Finset.sum_congr rfl
      intro a _
      apply coordinatePartials_mul_congr _ _
        (contDiff_coordinatePartial (hga a) i) (contDiff_coordinatePartial (hpa a) i)
        (contDiff_coordinatePartial (hga a) j) (contDiff_coordinatePartial (hpa a) j)
      · intro m hm
        exact hjet a (i :: m) (Nat.succ_le_succ (hm.trans hls))
      · intro m hm
        exact hjet a (j :: m) (Nat.succ_le_succ (hm.trans hls))
    _ = _ := coordinatePartials_inducedMetric_polynomial_at_zero u i j α

/-- The ordinary derivatives of the induced metric, indexed by unordered pairs
of coordinate directions. -/
def inducedMetricJet (s : ℕ) (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    MetricVariable n s → ℝ :=
  fun z => Sym2.lift ⟨fun i j => coordinatePartials (inducedMetricCoeff f i j)
    z.2.val.toMultiset.toList x, fun i j => by
      have h : inducedMetricCoeff f i j = inducedMetricCoeff f j i := by
        funext y
        simp only [inducedMetricCoeff, mul_comm]
      exact congrArg (fun g => coordinatePartials g z.2.val.toMultiset.toList x) h⟩ z.1

theorem inducedMetricJet_eq_eval_metricJetFamily {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ) (z : MetricVariable n s) :
    inducedMetricJet s f x z =
      MvPolynomial.eval (Function.uncurry (jetAt (s + 1) f x)) (metricJetFamily q s z) := by
  obtain ⟨p, α⟩ := z
  induction p using Sym2.inductionOn with
  | _ i j =>
    rw [metricJetFamily_mk, eval_metricJetPoly]
    exact coordinatePartials_inducedMetric_eq_metricJet hf x i j α

/-- A polynomial identity of formal metric jets holds for the actual pullback
metric of every smooth map. -/
theorem eval_inducedMetricJet_of_relation {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ) (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : MvPolynomial.aeval (metricJetFamily q s) P = 0) :
    MvPolynomial.eval (inducedMetricJet s f x) P = 0 := by
  let u := Function.uncurry (jetAt (s + 1) f x)
  have h := congrArg (MvPolynomial.aeval u) hP
  rw [MvPolynomial.comp_aeval_apply, map_zero] at h
  rw [show inducedMetricJet s f x = fun z => MvPolynomial.eval u (metricJetFamily q s z)
    from funext (inducedMetricJet_eq_eval_metricJetFamily hf x)]
  simpa only [MvPolynomial.aeval_eq_eval] using h

/-- Smooth coordinate jets are additive. -/
theorem jetAt_add (s : ℕ) {f g : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (x : Fin n → ℝ) :
    jetAt s (f + g) x = jetAt s f x + jetAt s g x := by
  funext a α
  simpa only [jetAt, Pi.add_apply, Pi.add_def] using
    congrFun (coordinatePartials_add (f := fun y => f y a) (g := fun y => g y a)
      ((contDiff_pi.mp hf) a) ((contDiff_pi.mp hg) a) α.val.toMultiset.toList) x

end
end GenericRigidity.Jets.ChartBridge


















