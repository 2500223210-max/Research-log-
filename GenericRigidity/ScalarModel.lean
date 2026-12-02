module

public import GenericRigidity.ScalarWeights
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.NormNum
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.LinearAlgebra.Dimension.StrongRankCondition

@[expose] public section

noncomputable section
namespace GenericRigidity.ScalarModel

open MvPolynomial AddMonoidAlgebra
open scoped BigOperators

abbrev Var (k : ℕ) := Fin k ⊕ Bool
abbrev Poly (k : ℕ) := MvPolynomial (Var k) ℝ
abbrev Exp (k : ℕ) := Var k →₀ ℕ
variable {k : ℕ}

def euler (i : Var k) (p : Poly k) : Poly k := X i * pderiv i p

theorem euler_euler_of_ne {i j : Var k} (h : j ≠ i) (p : Poly k) :
    euler i (euler j p) = X i * X j * pderiv i (pderiv j p) := by
  simp [euler, pderiv_X_of_ne h, mul_assoc]

/-- Each unordered ordinary pair occurs twice. The remaining pairs have weights -1 and 1. -/
def operator (p : Poly k) : Poly k :=
  (∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, euler (.inl i) (euler (.inl j) p)) -
  (∑ i : Fin k, euler (.inr false) (euler (.inl i) p)) +
  euler (.inr false) (euler (.inr true) p)

def ordinaryDegree (m : Exp k) : ℕ := ∑ i : Fin k, m (.inl i)
def Squarefree (m : Exp k) : Prop := ∀ i, m i ≤ 1
def Multiaffine (p : Poly k) : Prop := ∀ m, p.coeff m ≠ 0 → Squarefree m

/-- The allowed ordinary degrees encode the seven graph-monomial families. -/
def GraphMode (m : Exp k) : Prop :=
  (m (.inr false) = 0 ∧ (ordinaryDegree m = 0 ∨ ordinaryDegree m = 1)) ∨
  (m (.inr false) = 1 ∧ m (.inr true) = 0 ∧
    (ordinaryDegree m = 0 ∨ ordinaryDegree m = 2)) ∨
  (m (.inr false) = 1 ∧ m (.inr true) = 1 ∧ ordinaryDegree m = 1)

def weight (m : Exp k) : ℤ :=
  let d : ℤ := ordinaryDegree m
  let a : ℤ := m (.inr false)
  let b : ℤ := m (.inr true)
  d * (d - 1) - a * d + a * b

theorem coeff_euler (i : Var k) (p : Poly k) (m : Exp k) :
    (euler i p).coeff m = (m i : ℝ) * p.coeff m := by
  classical
  induction p using MvPolynomial.induction_on' with
  | add p q hp hq => simpa [euler, mul_add, coeff_add] using congrArg₂ (· + ·) hp hq
  | monomial n r =>
    rw [euler, X_mul_pderiv_monomial, MvPolynomial.coeff_smul, nsmul_eq_mul, coeff_monomial]
    split <;> simp_all

private theorem coeff_operator_raw (p : Poly k) (m : Exp k) :
    (operator p).coeff m =
      ((∑ i : Fin k, (m (.inl i) : ℝ) * ((ordinaryDegree m : ℝ) - m (.inl i))) -
        (m (.inr false) : ℝ) * ordinaryDegree m + m (.inr false) * (m (.inr true) : ℝ)) *
        p.coeff m := by
  classical
  simp only [operator, coeff_add, coeff_sub, Finsupp.add_apply, Finsupp.sub_apply,
    MvPolynomial.coeff_sum, coeff_euler, ← mul_assoc, ← Finset.sum_mul, ← Finset.mul_sum]
  simp only [Finset.sum_erase_eq_sub (Finset.mem_univ _), ordinaryDegree, Nat.cast_sum]
  ring

theorem coeff_operator (p : Poly k) (m : Exp k) (h : Squarefree m) :
    (operator p).coeff m = (weight m : ℝ) * p.coeff m := by
  rw [coeff_operator_raw]
  have hs : ∀ i : Fin k, (m (.inl i) : ℝ) * ((ordinaryDegree m : ℝ) - m (.inl i)) =
      m (.inl i) * ((ordinaryDegree m : ℝ) - 1) := by
    intro i
    have hi := h (.inl i)
    rcases (show m (.inl i) = 0 ∨ m (.inl i) = 1 by omega) with he | he <;> simp [he]
  simp only [hs, ← Finset.sum_mul]
  simp only [weight, Int.cast_add, Int.cast_sub, Int.cast_mul,
    Int.cast_natCast, Int.cast_one]
  simp [ordinaryDegree]

/-- The squarefree monomial itself is an eigenvector for the differential operator. -/
theorem operator_monomial (m : Exp k) (h : Squarefree m) (r : ℝ) :
    operator (monomial m r) = monomial m ((weight m : ℝ) * r) := by
  classical
  apply MvPolynomial.ext
  intro t
  by_cases he : m = t
  · subst t
    simp [coeff_operator _ m h, coeff_monomial]
  · simp [coeff_operator_raw, coeff_monomial, he]

theorem weight_eq_zero_iff (m : Exp k) (h : Squarefree m) : weight m = 0 ↔ GraphMode m := by
  have ha := h (.inr false)
  have hb := h (.inr true)
  rcases (show m (.inr false) = 0 ∨ m (.inr false) = 1 by omega) with a | a <;>
    rcases (show m (.inr true) = 0 ∨ m (.inr true) = 1 by omega) with b | b <;>
    simp [weight, GraphMode, a, b, weight_one_zero, weight_one_one] <;> omega

theorem operator_eq_zero_iff (p : Poly k) (hp : Multiaffine p) :
    operator p = 0 ↔ ∀ m, p.coeff m ≠ 0 → GraphMode m := by
  constructor
  · intro hz m hm
    have hc := coeff_operator p m (hp m hm)
    rw [hz, coeff_zero] at hc
    have hw := (mul_eq_zero.mp hc.symm).resolve_right hm
    exact (weight_eq_zero_iff m (hp m hm)).mp (by exact_mod_cast hw)
  · intro h
    apply MvPolynomial.ext
    intro m
    rw [coeff_zero]
    by_cases hm : p.coeff m = 0
    · simp [coeff_operator_raw, hm]
    · rw [coeff_operator p m (hp m hm), (weight_eq_zero_iff m (hp m hm)).mpr (h m hm)]
      simp

/-- With no ordinary variables the constant, A and B survive. The AB mode is excluded. -/
theorem graphMode_zero (m : Exp 0) (h : Squarefree m) :
    GraphMode m ↔ m (.inr false) = 0 ∨ m (.inr true) = 0 := by
  have ha := h (.inr false)
  simp [GraphMode, ordinaryDegree]
  omega

/-- Over the reals, vanishing of all formal pure second derivatives is exactly multiaffinity. -/
theorem pure_second_eq_zero_iff (p : Poly k) :
    (∀ i, pderiv i (pderiv i p) = 0) ↔ Multiaffine p := by
  classical
  have hc (i : Var k) (t : Exp k) :
      (pderiv i (pderiv i p)).coeff t = 0 ↔
        p.coeff (t + Finsupp.single i 2) = 0 := by
    simp only [coeff_pderiv, add_assoc, ← Finsupp.single_add, Finsupp.add_apply,
      Finsupp.single_eq_same]
    have h₁ : (t i : ℝ) + 1 ≠ 0 := by positivity
    have h₂ : (t i : ℝ) + 1 + 1 ≠ 0 := by positivity
    norm_num [mul_eq_zero, h₁, h₂]
  constructor
  · intro hz m hm i
    by_contra! hn
    have hle : Finsupp.single i 2 ≤ m := Finsupp.single_le_iff.mpr (by omega)
    have ht := (hc i (m - Finsupp.single i 2)).mp (by simp [hz i])
    exact hm (by simpa [tsub_add_cancel_of_le hle] using ht)
  · intro h i
    apply MvPolynomial.ext
    intro t
    change (pderiv i (pderiv i p)).coeff t = 0
    apply (hc i t).mpr
    by_contra hn
    have hb := h _ hn i
    simp [Finsupp.add_apply] at hb

/-- Joint polynomial kernel of all scalar equations on the explicit graph. -/
theorem scalar_equations_iff (p : Poly k) :
    ((∀ i, pderiv i (pderiv i p) = 0) ∧ operator p = 0) ↔
      ∀ m, p.coeff m ≠ 0 → Squarefree m ∧ GraphMode m := by
  rw [pure_second_eq_zero_iff]
  constructor
  · rintro ⟨hm, hz⟩ m h
    exact ⟨hm m h, (operator_eq_zero_iff p hm).mp hz m h⟩
  · intro h
    have hm : Multiaffine p := fun m hne => (h m hne).1
    exact ⟨hm, (operator_eq_zero_iff p hm).mpr fun m hne => (h m hne).2⟩

private def xSupport (m : Exp k) : Finset (Fin k) := Finset.univ.filter (fun i => m (.inl i) ≠ 0)

def expOf (s : Finset (Fin k)) (a b : ℕ) : Exp k :=
  Finsupp.equivFunOnFinite.symm (Sum.elim (fun i => if i ∈ s then 1 else 0)
    (fun v => if v then b else a))

private theorem degree_expOf (s : Finset (Fin k)) (a b : ℕ) :
    ordinaryDegree (expOf s a b) = s.card := by
  simp [ordinaryDegree, expOf]

private theorem support_expOf (s : Finset (Fin k)) (a b : ℕ) :
    xSupport (expOf s a b) = s := by
  ext i
  simp [xSupport, expOf]

private theorem expOf_sq (s : Finset (Fin k)) {a b : ℕ} (ha : a ≤ 1) (hb : b ≤ 1) :
    Squarefree (expOf s a b) := by
  rintro (i | v)
  · simp [expOf]; split <;> decide
  · cases v <;> simpa [expOf]

private theorem expOf_recover (m : Exp k) (h : Squarefree m) :
    expOf (xSupport m) (m (.inr false)) (m (.inr true)) = m := by
  ext v
  cases v with
  | inl i =>
    have hi := h (.inl i)
    simp [expOf, xSupport]
    split <;> omega
  | inr v => cases v <;> simp [expOf]

private theorem support_card (m : Exp k) (h : Squarefree m) :
    (xSupport m).card = ordinaryDegree m := by
  simpa only [expOf_recover m h] using
    (degree_expOf (xSupport m) (m (.inr false)) (m (.inr true))).symm

abbrev Selection (k d : ℕ) := {s : Finset (Fin k) // s.card = d}

/-- No A: degree 0 or 1, times B optionally. A: degree 0 or 2. AB: degree 1. -/
abbrev GraphIndex (k : ℕ) :=
  ((Selection k 0 ⊕ Selection k 1) × Bool) ⊕ ((Selection k 0 ⊕ Selection k 2) ⊕ Selection k 1)

def graphExponent : GraphIndex k → Exp k
  | .inl (.inl s, b) => expOf s 0 b.toNat
  | .inl (.inr s, b) => expOf s 0 b.toNat
  | .inr (.inl (.inl s)) => expOf s 1 0
  | .inr (.inl (.inr s)) => expOf s 1 0
  | .inr (.inr s) => expOf s 1 1

theorem graphExponent_modes (m : Exp k) :
    m ∈ Set.range graphExponent ↔ Squarefree m ∧ GraphMode m := by
  constructor
  · rintro ⟨i, rfl⟩
    rcases i with ⟨s | s,b⟩ | ((s | s) | s)
    all_goals simp only [graphExponent]
    all_goals refine ⟨expOf_sq _ (by decide) (by first | cases b <;> decide | decide), ?_⟩
    all_goals simp only [GraphMode, degree_expOf, s.property]
    all_goals simp [expOf]
  · rintro ⟨h, modes⟩
    have hrec := expOf_recover m h
    have hc := support_card m h
    rcases modes with ⟨ha, hd | hd⟩ | ⟨ha, hb, hd | hd⟩ | ⟨ha, hb, hd⟩
    · let s : Selection k 0 := ⟨xSupport m, hc.trans hd⟩
      have hb := h (.inr true)
      rcases (show m (.inr true) = 0 ∨ m (.inr true) = 1 by omega) with hb | hb
      · exact ⟨.inl (.inl s, false), by simpa [graphExponent, s, ha, hb] using hrec⟩
      · exact ⟨.inl (.inl s, true), by simpa [graphExponent, s, ha, hb] using hrec⟩
    · let s : Selection k 1 := ⟨xSupport m, hc.trans hd⟩
      have hb := h (.inr true)
      rcases (show m (.inr true) = 0 ∨ m (.inr true) = 1 by omega) with hb | hb
      · exact ⟨.inl (.inr s, false), by simpa [graphExponent, s, ha, hb] using hrec⟩
      · exact ⟨.inl (.inr s, true), by simpa [graphExponent, s, ha, hb] using hrec⟩
    · exact ⟨.inr (.inl (.inl ⟨xSupport m, hc.trans hd⟩)), by simpa [graphExponent, ha, hb] using hrec⟩
    · exact ⟨.inr (.inl (.inr ⟨xSupport m, hc.trans hd⟩)), by simpa [graphExponent, ha, hb] using hrec⟩
    · exact ⟨.inr (.inr ⟨xSupport m, hc.trans hd⟩), by simpa [graphExponent, ha, hb] using hrec⟩

private theorem expOf_inj {s t : Finset (Fin k)} {a b c d : ℕ} :
    expOf s a b = expOf t c d ↔ s = t ∧ a = c ∧ b = d := by
  constructor
  · intro h
    exact ⟨by simpa [support_expOf] using congrArg xSupport h,
      by simpa [expOf] using congrArg (fun (m : Exp k) => m (.inr false)) h,
      by simpa [expOf] using congrArg (fun (m : Exp k) => m (.inr true)) h⟩
  · rintro ⟨rfl, rfl, rfl⟩
    rfl

theorem graphExponent_injective : Function.Injective (graphExponent (k := k)) := by
  intro i j hij
  rcases i with ⟨s | s,b⟩ | ((s | s) | s) <;>
    rcases j with ⟨t | t,c⟩ | ((t | t) | t)
  all_goals simp only [graphExponent, expOf_inj] at hij
  all_goals obtain ⟨he, ha, hb⟩ := hij
  all_goals have hd := congrArg Finset.card he
  all_goals simp only [s.property, t.property] at hd
  all_goals try contradiction
  all_goals have hst := Subtype.ext he
  all_goals first | cases b <;> cases c <;> simp_all | simp_all

def graphSpace (k : ℕ) : Submodule ℝ (Poly k) := restrictSupport ℝ (Set.range graphExponent)

theorem scalar_equations_iff_mem_graphSpace (p : Poly k) :
    ((∀ i, pderiv i (pderiv i p) = 0) ∧ operator p = 0) ↔ p ∈ graphSpace k := by
  rw [scalar_equations_iff, graphSpace, mem_restrictSupport_iff]
  simp only [Set.subset_def, Finset.mem_coe, MvPolynomial.mem_support_iff, graphExponent_modes]

theorem graphSpace_eq_span (k : ℕ) :
    graphSpace k = Submodule.span ℝ (Set.range (fun i : GraphIndex k => monomial (graphExponent i) (1 : ℝ))) := by
  rw [graphSpace, restrictSupport_eq_span, ← Set.range_comp]
  rfl

theorem graphSpace_finrank (k : ℕ) :
    Module.finrank ℝ (graphSpace k) = k.choose 2 + 3 * k + 3 := by
  let e := Equiv.ofInjective (graphExponent (k := k)) graphExponent_injective
  let basis := (basisRestrictSupport ℝ (Set.range (graphExponent (k := k)))).reindex e.symm
  change Module.finrank ℝ (restrictSupport ℝ _) = _
  rw [Module.finrank_eq_card_basis basis]
  simp [GraphIndex, Selection, Fintype.card_finset_len]
  omega


theorem graphSpace_finrank_eq_metric_count (k : ℕ) :
    Module.finrank ℝ (graphSpace k) = (k + 2) * (k + 3) / 2 := by
  rw [graphSpace_finrank]
  have hc : (k + 3).choose 2 = k.choose 2 + 3 * k + 3 := by
    simp [Nat.choose_succ_succ]
    omega
  rw [← hc, Nat.choose_two_right]
  congr 1
  simp [Nat.mul_comm]

end GenericRigidity.ScalarModel
