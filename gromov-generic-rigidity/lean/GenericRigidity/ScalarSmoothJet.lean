module

public import GenericRigidity.Jets.Prolongation
public import GenericRigidity.GraphConstraints

/-! Finite polynomial representatives of smooth scalar jets on the graph chart. -/
@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open MvPolynomial Filter Set
open scoped ContDiff Topology

variable {n : ℕ}

theorem eval_shift_at (x y : Fin n → ℝ) (P : MvPolynomial (Fin n) ℝ) :
    eval y (shift x P) = eval (y + x) P := by
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq => simp [hp, hq]
  | mul_X P i hp => simp [hp]

theorem exists_polynomial_matchThrough_on {f : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hf : ContDiffOn ℝ ∞ f U) (d : ℕ) :
    ∃ P : MvPolynomial (Fin n) ℝ, P.totalDegree ≤ d ∧
      MatchThrough d f (fun z => eval z P) x x := by
  obtain ⟨g, hg, he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hf
  let G (z : Fin n → ℝ) (_ : Fin 1) := g z
  have hs : ContDiff ℝ ∞ G := contDiff_pi.mpr fun _ => hg
  let P := taylorPolynomial (jetAt d G x) 0
  refine ⟨shift (-x) P, (totalDegree_shift_le _ _).trans (totalDegree_taylorPolynomial _ _), ?_⟩
  have hm : MatchThrough d g (fun z => eval z P) x 0 := matchThrough_taylorPolynomial hs x 0
  intro l hl
  rw [← (coordinatePartials_eventuallyEq he l).eq_of_nhds, hm l hl,
    coordinatePartials_eq_eval_derivativeWord, coordinatePartials_eq_eval_derivativeWord]
  simp only [derivativeWord_shift, eval_shift_at, add_neg_cancel]

end GenericRigidity.Jets

namespace GenericRigidity.ScalarModel

open GenericRigidity.Jets MvPolynomial Filter Set
open scoped ContDiff Topology

variable {k n : ℕ}

/-- Graph polynomial evaluation after naming the coordinate directions by an equivalence. -/
def chartEval (e : Var k ≃ Fin n) (P : Poly k) (z : Fin n → ℝ) := eval (z ∘ e) P

theorem chartEval_eq (e : Var k ≃ Fin n) (P : Poly k) :
    chartEval e P = fun z => eval z (rename e P) := by
  funext z
  exact (eval_rename e z P).symm

theorem coordDeriv_chartEval (e : Var k ≃ Fin n) (P : Poly k) (i : Var k) :
    coordDeriv (e i) (chartEval e P) = chartEval e (pderiv i P) := by
  rw [chartEval_eq, chartEval_eq]
  funext z
  rw [coordDeriv, fderiv_eval_single, pderiv_rename e.injective]

theorem chartWord_eval (e : Var k ≃ Fin n) (P : Poly k) (l : List (Var k)) (x : Fin n → ℝ) :
    coordinatePartials (chartEval e P) (l.map e) x = eval (x ∘ e) (derivativeWord P l) := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih =>
    change coordinatePartials (coordDeriv (e i) (chartEval e P)) (l.map e) x = _
    rw [coordDeriv_chartEval]
    exact ih _

theorem exists_chartPolynomial_matchThrough_on (e : Var k ≃ Fin n) {f : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hf : ContDiffOn ℝ ∞ f U) (d : ℕ) :
    ∃ P : Poly k, P.totalDegree ≤ d ∧ MatchThrough d f (chartEval e P) x x := by
  obtain ⟨P,hP,hm⟩ := exists_polynomial_matchThrough_on hU hx hf d
  refine ⟨rename e.symm P, (totalDegree_rename_le _ _).trans hP, ?_⟩
  simpa only [chartEval_eq, rename_rename, Equiv.self_comp_symm, rename_id, AlgHom.id_apply] using hm

/-- The two types of actual chart equations on a smooth scalar unknown. -/
def smoothHessian (e : Var k ≃ Fin n) (f : (Fin n → ℝ) → ℝ)
    (i j : Var k) : (Fin n → ℝ) → ℝ := coordDeriv (e i) (coordDeriv (e j) f)

def smoothOperator (e : Var k ≃ Fin n) (f : (Fin n → ℝ) → ℝ) (z : Fin n → ℝ) : ℝ :=
  Graph.weighted (z ∘ e) (fun i j => smoothHessian e f i j z)

theorem smoothHessian_chartEval (e : Var k ≃ Fin n) (P : Poly k) (i j : Var k) :
    smoothHessian e (chartEval e P) i j = chartEval e (pderiv i (pderiv j P)) := by
  simp only [smoothHessian, coordDeriv_chartEval]

theorem smoothOperator_chartEval (e : Var k ≃ Fin n) (P : Poly k) :
    smoothOperator e (chartEval e P) = chartEval e (operator P) := by
  funext z
  simp only [smoothOperator, smoothHessian_chartEval, chartEval, Graph.eval_operator]
  rfl

/-- Bundle smoothness of two functions with finite-order agreement during polynomial operations. -/
private structure SmoothMatch (d : ℕ) (x : Fin n → ℝ) (f g : (Fin n → ℝ) → ℝ) : Prop where
  left : ContDiff ℝ ∞ f
  right : ContDiff ℝ ∞ g
  eq : MatchThrough d f g x x

namespace SmoothMatch

variable {d : ℕ} {x : Fin n → ℝ} {f g u v : (Fin n → ℝ) → ℝ}

private theorem same (h : ContDiff ℝ ∞ f) : SmoothMatch d x f f := ⟨h, h, fun _ _ => rfl⟩

private theorem add (a : SmoothMatch d x f g) (b : SmoothMatch d x u v) :
    SmoothMatch d x (fun z => f z + u z) (fun z => g z + v z) :=
  ⟨a.left.add b.left, a.right.add b.right, a.eq.add b.eq a.left a.right b.left b.right⟩

private theorem mul (a : SmoothMatch d x f g) (b : SmoothMatch d x u v) :
    SmoothMatch d x (fun z => f z * u z) (fun z => g z * v z) :=
  ⟨a.left.mul b.left, a.right.mul b.right, a.eq.mul b.eq a.left a.right b.left b.right⟩

private theorem sub (a : SmoothMatch d x f g) (b : SmoothMatch d x u v) :
    SmoothMatch d x (fun z => f z - u z) (fun z => g z - v z) := by
  have hc : SmoothMatch d x (fun _ => (-1 : ℝ)) (fun _ => (-1 : ℝ)) := same contDiff_const
  simpa only [neg_one_mul, sub_eq_add_neg] using a.add (hc.mul b)

private theorem sum {ι : Type*} (t : Finset ι) {F G : ι → (Fin n → ℝ) → ℝ}
    (a : ∀ i, SmoothMatch d x (F i) (G i)) :
    SmoothMatch d x (fun z => ∑ i ∈ t, F i z) (fun z => ∑ i ∈ t, G i z) :=
  ⟨ContDiff.sum fun i _ => (a i).left, ContDiff.sum fun i _ => (a i).right,
    MatchThrough.sum t (fun i => (a i).eq) (fun i => (a i).left) (fun i => (a i).right)⟩

private theorem deriv (a : SmoothMatch (d+1) x f g) (i : Fin n) :
    SmoothMatch d x (coordDeriv i f) (coordDeriv i g) :=
  ⟨contDiff_coordDeriv a.left i, contDiff_coordDeriv a.right i, a.eq.deriv i⟩

end SmoothMatch

theorem matchThrough_smoothOperator (e : Var k ≃ Fin n) {x : Fin n → ℝ} {d : ℕ}
    {f g : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hm : MatchThrough (d+2) f g x x) :
    MatchThrough d (smoothOperator e f) (smoothOperator e g) x x := by
  have m : SmoothMatch (d+2) x f g := ⟨hf, hg, hm⟩
  have c (i : Var k) : SmoothMatch d x (fun z => z (e i)) (fun z => z (e i)) :=
    SmoothMatch.same (contDiff_apply ℝ (fun _ : Fin n => ℝ) (e i))
  have term (i j : Var k) :=
    ((c i).mul (c j)).mul ((m.deriv (e j)).deriv (e i))
  exact (((SmoothMatch.sum Finset.univ (fun i : Fin k =>
    SmoothMatch.sum (Finset.univ.erase i) (fun j : Fin k => term (.inl i) (.inl j)))).sub
    (SmoothMatch.sum Finset.univ (fun i : Fin k => term (.inr false) (.inl i)))).add
    (term (.inr false) (.inr true))).eq

private theorem operator_eventuallyEq (e : Var k ≃ Fin n) {f g : (Fin n → ℝ) → ℝ}
    {x : Fin n → ℝ} (he : f =ᶠ[𝓝 x] g) :
    smoothOperator e f =ᶠ[𝓝 x] smoothOperator e g := by
  have hh (i j : Var k) : smoothHessian e f i j =ᶠ[𝓝 x] smoothHessian e g i j :=
    coordinatePartials_eventuallyEq he [e j, e i]
  filter_upwards [eventually_all.mpr (fun i => eventually_all.mpr (hh i))] with z hz
  exact congrArg (Graph.weighted (z ∘ e)) (funext fun i => funext fun j => hz i j)

theorem matchThrough_smoothOperator_on (e : Var k ≃ Fin n) {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) {d : ℕ} {f g : (Fin n → ℝ) → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hm : MatchThrough (d+2) f g x x) :
    MatchThrough d (smoothOperator e f) (smoothOperator e g) x x := by
  obtain ⟨F,hF,eF⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hf
  obtain ⟨G,hG,eG⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hg
  have h (l : List (Fin n)) (hl : l.length ≤ d+2) :=
    ((coordinatePartials_eventuallyEq eF l).eq_of_nhds.trans (hm l hl)).trans
      (coordinatePartials_eventuallyEq eG l).eq_of_nhds.symm
  have ho := matchThrough_smoothOperator e hF hG h
  exact fun l hl => ((coordinatePartials_eventuallyEq (operator_eventuallyEq e eF) l).eq_of_nhds.symm.trans
    (ho l hl)).trans (coordinatePartials_eventuallyEq (operator_eventuallyEq e eG) l).eq_of_nhds

private theorem vanishesToOrder_iff_polynomial (e : Var k ≃ Fin n) {P : Poly k} {d : ℕ}
    {f : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ} (hm : MatchThrough d f (chartEval e P) x x) :
    VanishesToOrder d f x ↔ VanishesThrough P (x ∘ e) d := by
  have hs : ContDiff ℝ ∞ (chartEval e P) := by rw [chartEval_eq]; exact contDiff_eval _
  constructor
  · intro h l hl
    let w := l.map e
    let α := (w : Multiset (Fin n)).toFinsupp
    have ho : order α = w.length := by
      change ((w : Multiset (Fin n)).toFinsupp.sum fun _ => id) = _
      simp
    have hc : α.toMultiset.toList.length = w.length := by
      simp [α]
    have hp : w.Perm α.toMultiset.toList := Multiset.coe_eq_coe.mp (by simp [α])
    rw [← chartWord_eval e P l x]
    change coordinatePartials (chartEval e P) w x = _
    rw [coordinatePartials_perm hs hp, ← hm _ (by simpa [hc, w] using hl)]
    exact h α (by simpa [ho, w] using hl)
  · intro h α hα
    let w := α.toMultiset.toList
    have hl : w.length ≤ d := by
      simpa only [w, Multiset.length_toList, Finsupp.card_toMultiset, Function.id_def, order] using hα
    let l := w.map e.symm
    have he : l.map e = w := by simp [l]
    have hh := h l (by simpa [l] using hl)
    rw [← chartWord_eval e P l x, he] at hh
    exact (hm w hl).trans hh

/-- The prolonged scalar system cuts out exactly the graph-polynomial jets for a smooth
unknown on any open coordinate domain, at the chosen center. -/
theorem smooth_prolonged_scalar_equations_iff (e : Var k ≃ Fin n)
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    {f : (Fin n → ℝ) → ℝ} (hf : ContDiffOn ℝ ∞ f U) :
    ((∀ i, VanishesToOrder (k+2) (smoothHessian e f i i) x) ∧
      VanishesToOrder (k+2) (smoothOperator e f) x) ↔
      ∃ P ∈ graphSpace k, MatchThrough (k+4) f (chartEval e P) x x := by
  have transfer (P : Poly k) (hm : MatchThrough (k+4) f (chartEval e P) x x) :
      ((∀ i, VanishesToOrder (k+2) (smoothHessian e f i i) x) ∧
        VanishesToOrder (k+2) (smoothOperator e f) x) ↔
      ((∀ i, VanishesThrough (pderiv i (pderiv i P)) (x ∘ e) (k+2)) ∧
        VanishesThrough (operator P) (x ∘ e) (k+2)) := by
    have hh (i : Var k) : MatchThrough (k+2) (smoothHessian e f i i)
        (chartEval e (pderiv i (pderiv i P))) x x := by
      rw [← smoothHessian_chartEval]
      exact (hm.deriv (e i)).deriv (e i)
    have hs : ContDiff ℝ ∞ (chartEval e P) := by rw [chartEval_eq]; exact contDiff_eval _
    have ho := matchThrough_smoothOperator_on e hU hx hf hs.contDiffOn (d := k+2) hm
    rw [smoothOperator_chartEval] at ho
    exact and_congr (forall_congr' fun i => vanishesToOrder_iff_polynomial e (hh i))
      (vanishesToOrder_iff_polynomial e ho)
  constructor
  · intro h
    obtain ⟨P, hP, hm⟩ := exists_chartPolynomial_matchThrough_on e hU hx hf (k+4)
    exact ⟨P, (prolonged_scalar_equations_iff P (x ∘ e) hP).mp ((transfer P hm).mp h), hm⟩
  · rintro ⟨P, hP, hm⟩
    have hdeg := totalDegree_multiaffine_le P
      ((pure_second_eq_zero_iff P).mp ((scalar_equations_iff_mem_graphSpace P).mpr hP).1)
    exact (transfer P hm).mpr ((prolonged_scalar_equations_iff P (x ∘ e) (by omega)).mpr hP)

end GenericRigidity.ScalarModel
