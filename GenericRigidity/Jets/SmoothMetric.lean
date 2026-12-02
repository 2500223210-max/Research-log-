module

public import GenericRigidity.Jets.SmoothJet

/-! Equality of finite smooth jets under differentiation, multiplication and summation. -/
@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open scoped ContDiff
open MvPolynomial

variable {n : ℕ}

/-- Equality of all ordered derivatives through a finite order, allowing distinct centers. -/
def MatchThrough (d : ℕ) (f g : (Fin n → ℝ) → ℝ) (x y : Fin n → ℝ) : Prop :=
  ∀ l : List (Fin n), l.length ≤ d → coordinatePartials f l x = coordinatePartials g l y

namespace MatchThrough

variable {d : ℕ} {f g u v : (Fin n → ℝ) → ℝ} {x y : Fin n → ℝ}

theorem mono (h : MatchThrough (d+1) f g x y) : MatchThrough d f g x y :=
  fun l hl => h l (hl.trans (Nat.le_succ d))

theorem deriv (h : MatchThrough (d+1) f g x y) (i : Fin n) :
    MatchThrough d (coordDeriv i f) (coordDeriv i g) x y :=
  fun l hl => h (i :: l) (Nat.succ_le_succ hl)

private theorem partials_add (hf : ContDiff ℝ ∞ f) (hu : ContDiff ℝ ∞ u) (l : List (Fin n)) :
    coordinatePartials (fun z => f z + u z) l =
      fun z => coordinatePartials f l z + coordinatePartials u l z := by
  induction l generalizing f u with
  | nil => rfl
  | cons i l ih =>
    have he : coordDeriv i (fun z => f z + u z) = fun z => coordDeriv i f z + coordDeriv i u z := by
      funext z
      simp only [coordDeriv, fderiv_fun_add (hf.differentiable (by simp) z)
        (hu.differentiable (by simp) z), add_apply]
    change coordinatePartials (coordDeriv i _) l = _
    rw [he]
    exact ih (contDiff_coordDeriv hf i) (contDiff_coordDeriv hu i)

theorem add (h : MatchThrough d f g x y) (k : MatchThrough d u v x y)
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hu : ContDiff ℝ ∞ u) (hv : ContDiff ℝ ∞ v) :
    MatchThrough d (fun z => f z + u z) (fun z => g z + v z) x y := by
  intro l hl
  simp only [partials_add hf hu, partials_add hg hv, h l hl, k l hl]

private theorem deriv_mul (hf : ContDiff ℝ ∞ f) (hu : ContDiff ℝ ∞ u) (i : Fin n) :
    coordDeriv i (fun z => f z * u z) =
      fun z => f z * coordDeriv i u z + u z * coordDeriv i f z := by
  funext z
  simp [coordDeriv, fderiv_fun_mul (hf.differentiable (by simp) z)
    (hu.differentiable (by simp) z)]

theorem mul (h : MatchThrough d f g x y) (k : MatchThrough d u v x y)
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hu : ContDiff ℝ ∞ u) (hv : ContDiff ℝ ∞ v) :
    MatchThrough d (fun z => f z * u z) (fun z => g z * v z) x y := by
  induction d generalizing f g u v with
  | zero =>
    intro l hl
    obtain rfl : l = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hl)
    exact congrArg₂ (· * ·) (h [] le_rfl) (k [] le_rfl)
  | succ d ih =>
    intro l hl
    cases l with
    | nil => exact congrArg₂ (· * ·) (h [] (Nat.zero_le _)) (k [] (Nat.zero_le _))
    | cons i l =>
      change coordinatePartials (coordDeriv i _) l x = coordinatePartials (coordDeriv i _) l y
      rw [deriv_mul hf hu, deriv_mul hg hv]
      have hu' := contDiff_coordDeriv hu i
      have hv' := contDiff_coordDeriv hv i
      have hf' := contDiff_coordDeriv hf i
      have hg' := contDiff_coordDeriv hg i
      exact ((ih h.mono (k.deriv i) hf hg hu' hv').add (ih k.mono (h.deriv i) hu hv hf' hg')
        (hf.mul hu') (hg.mul hv') (hu.mul hf') (hv.mul hg')) l (Nat.le_of_succ_le_succ hl)

end MatchThrough

theorem matchThrough_taylorPolynomial {q s : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) (x : Fin n → ℝ) (a : Fin q) :
    MatchThrough s (fun z => F z a) (fun z => eval z (taylorPolynomial (jetAt s F x) a)) x 0 := by
  intro l hl
  have hb : order (l : Multiset (Fin n)).toFinsupp ≤ s := by
    change ((l : Multiset (Fin n)).toFinsupp.sum fun _ => id) ≤ s
    simpa using hl
  exact (coordinatePartials_eq_jetAt hF a l x hb).trans
    (coordinatePartials_taylorPolynomial_at_zero _ _ _ hb).symm

namespace MatchThrough

theorem sum {κ : Type*} {d : ℕ} (t : Finset κ) {F G : κ → (Fin n → ℝ) → ℝ}
    {x y : Fin n → ℝ} (h : ∀ a, MatchThrough d (F a) (G a) x y)
    (hF : ∀ a, ContDiff ℝ ∞ (F a)) (hG : ∀ a, ContDiff ℝ ∞ (G a)) :
    MatchThrough d (fun z => ∑ a ∈ t, F a z) (fun z => ∑ a ∈ t, G a z) x y := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    intro l hl
    clear hl
    induction l with
    | nil => rfl
    | cons i l ih => simpa [coordinatePartials, fderiv_const] using ih
  | insert a t ha ih =>
    simp only [Finset.sum_insert ha]
    exact (h a).add ih (hF a) (hG a) (ContDiff.sum fun i _ => hF i)
      (ContDiff.sum fun i _ => hG i)

end MatchThrough

/-- A Euclidean pullback metric coefficient in ordinary coordinates. -/
def smoothMetric {q : ℕ} (F : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) (z : Fin n → ℝ) : ℝ :=
  ∑ a, coordDeriv i (fun y => F y a) z * coordDeriv j (fun y => F y a) z

theorem matchThrough_smoothMetric {q s : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) (x : Fin n → ℝ) (i j : Fin n) :
    MatchThrough s (smoothMetric F i j)
      (fun z => eval z (polynomialMetric (taylorPolynomial (jetAt (s+1) F x)) i j)) x 0 := by
  let P := taylorPolynomial (jetAt (s+1) F x)
  have hm (a : Fin q) := matchThrough_taylorPolynomial (s := s+1) hF x a
  have hder (a : Fin q) (b : Fin n) :
      MatchThrough s (coordDeriv b (fun z => F z a)) (fun z => eval z (pderiv b (P a))) x 0 := by
    have he : coordDeriv b (fun z => eval z (P a)) = fun z => eval z (pderiv b (P a)) :=
      funext fun z => fderiv_eval_single (P a) z b
    rw [← he]
    exact (hm a).deriv b
  have hh (a : Fin q) := (hder a i).mul (hder a j)
    (contDiff_coordDeriv ((contDiff_pi.mp hF) a) i) (contDiff_eval _)
    (contDiff_coordDeriv ((contDiff_pi.mp hF) a) j) (contDiff_eval _)
  change MatchThrough s (fun z => ∑ a, coordDeriv i (fun w => F w a) z * coordDeriv j (fun w => F w a) z)
    (fun z => eval z (polynomialMetric P i j)) x 0
  simpa only [polynomialMetric, map_sum, map_mul] using
    (MatchThrough.sum Finset.univ hh
      (fun a => (contDiff_coordDeriv ((contDiff_pi.mp hF) a) i).mul
        (contDiff_coordDeriv ((contDiff_pi.mp hF) a) j))
      (fun a => (contDiff_eval _).mul (contDiff_eval _)))

/-- The polynomial metric-jet formula computes the actual derivative of the
Euclidean pullback metric of every smooth map, at the specified center. -/
theorem coordinatePartials_smoothMetric {q s : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) (x : Fin n → ℝ) (i j : Fin n) (l : List (Fin n))
    (hl : l.length ≤ s) (hb : order (l : Multiset (Fin n)).toFinsupp ≤ s) :
    coordinatePartials (smoothMetric F i j) l x =
      metricJet (jetAt (s+1) F x) i j ⟨(l : Multiset (Fin n)).toFinsupp, hb⟩ := by
  rw [metricJet_taylorPolynomial, (matchThrough_smoothMetric hF x i j) l hl, coordinatePartials_eval]
  exact partials_at_zero _ l

/-- Coordinate indexed directly by a multi-index, including the order-zero value. -/
def smoothCoordinate (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) (α : MultiIndex n) : ℝ :=
  coordinatePartials f α.toMultiset.toList x

theorem smoothCoordinate_smoothMetric {q s : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) (x : Fin n → ℝ) (i j : Fin n) (α : JetIndex n s) :
    smoothCoordinate (smoothMetric F i j) x α.val = metricJet (jetAt (s+1) F x) i j α := by
  have he : (α.val.toMultiset.toList : Multiset (Fin n)).toFinsupp = α.val :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  have hl : α.val.toMultiset.toList.length ≤ s := by
    simpa only [Multiset.length_toList, Finsupp.card_toMultiset, Function.id_def, order] using α.property
  simpa only [smoothCoordinate, he] using
    coordinatePartials_smoothMetric hF x i j α.val.toMultiset.toList hl (he.symm ▸ α.property)

private theorem MatchThrough.smoothCoordinate {f : (Fin n → ℝ) → ℝ}
    {P : MvPolynomial (Fin n) ℝ} {x : Fin n → ℝ} {d : ℕ}
    (h : MatchThrough d f (fun z => eval z P) x 0) (α : MultiIndex n) (ha : order α ≤ d) :
    smoothCoordinate f x α = polynomialCoordinate P α := by
  have hl : α.toMultiset.toList.length ≤ d := by
    simpa only [Multiset.length_toList, Finsupp.card_toMultiset, Function.id_def, order] using ha
  have he : (α.toMultiset.toList : Multiset (Fin n)).toFinsupp = α :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  rw [GenericRigidity.Jets.smoothCoordinate, h _ hl, coordinatePartials_eval]
  simpa only [he] using partials_at_zero P α.toMultiset.toList

/-- The full multiindex product rule for actual smooth scalar functions at any center. -/
theorem smoothCoordinate_mul {f g : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (x : Fin n → ℝ) (α : MultiIndex n) :
    smoothCoordinate (fun z => f z * g z) x α =
      ∑ t ∈ Finset.antidiagonal α, (splitWeight t.1 t.2 : ℝ) *
        (smoothCoordinate f x t.1 * smoothCoordinate g x t.2) := by
  let s := order α
  let F (z : Fin n → ℝ) (_ : Fin 1) := f z
  let G (z : Fin n → ℝ) (_ : Fin 1) := g z
  let P := taylorPolynomial (jetAt s F x) 0
  let Q := taylorPolynomial (jetAt s G x) 0
  have hF : ContDiff ℝ ∞ F := contDiff_pi.mpr fun _ => hf
  have hG : ContDiff ℝ ∞ G := contDiff_pi.mpr fun _ => hg
  have hp : MatchThrough s f (fun z => eval z P) x 0 := matchThrough_taylorPolynomial hF x 0
  have hq : MatchThrough s g (fun z => eval z Q) x 0 := matchThrough_taylorPolynomial hG x 0
  have hpq : MatchThrough s (fun z => f z * g z) (fun z => eval z (P * Q)) x 0 := by
    simpa only [map_mul] using hp.mul hq hf (contDiff_eval _) hg (contDiff_eval _)
  rw [hpq.smoothCoordinate α le_rfl, polynomialCoordinate_mul]
  apply Finset.sum_congr rfl
  intro t ht
  have he := Finset.mem_antidiagonal.mp ht
  have hd : order t.1 + order t.2 = s := by
    change Finsupp.degree t.1 + Finsupp.degree t.2 = Finsupp.degree α
    rw [← map_add, he]
  rw [hp.smoothCoordinate t.1 (by omega), hq.smoothCoordinate t.2 (by omega)]

end GenericRigidity.Jets
