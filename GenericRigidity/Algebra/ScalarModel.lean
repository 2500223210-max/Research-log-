module

public import GenericRigidity.ScalarWeights
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Basic.Real.Basic
public import Mathlib.RingTheory.MvPolynomial.Basic

/-! The scalar graph operator in the ordinary polynomial variables, using
ordered distinct pairs for its symmetric mixed derivatives. -/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.ScalarModel

open MvPolynomial
open scoped BigOperators

variable {k : ℕ}

abbrev Var (k : ℕ) := Fin k ⊕ Bool
abbrev Poly (k : ℕ) := MvPolynomial (Var k) ℝ
abbrev Exp (k : ℕ) := Var k →₀ ℕ

def x (i : Fin k) : Var k := .inl i
def A : Var k := .inr false
def B : Var k := .inr true

def degreeX (m : Exp k) : ℕ := ∑ i : Fin k, m (x i)
def squarefree (m : Exp k) : Prop := ∀ v, m v ≤ 1

def weight (m : Exp k) : ℤ :=
  let d : ℤ := degreeX m
  d * (d - 1) - (m A : ℤ) * d + (m A : ℤ) * (m B : ℤ)

/-- The exponent patterns of the constant and the components of the graph,
when restricted to squarefree exponents. -/
def graphIndex (m : Exp k) : Prop :=
  (m A = 0 ∧ (degreeX m = 0 ∨ degreeX m = 1)) ∨
  (m A = 1 ∧ m B = 0 ∧ (degreeX m = 0 ∨ degreeX m = 2)) ∨
  (m A = 1 ∧ m B = 1 ∧ degreeX m = 1)

theorem weight_eq_zero_iff (m : Exp k) (h : squarefree m) :
    weight m = 0 ↔ graphIndex m := by
  have ha := h A
  have hb := h B
  rcases (show m A = 0 ∨ m A = 1 by omega) with ha | ha
  · simp [weight, graphIndex, ha]
    omega
  rcases (show m B = 0 ∨ m B = 1 by omega) with hb | hb
  · simp [weight, graphIndex, ha, hb, GenericRigidity.weight_one_zero]
    omega
  · simp [weight, graphIndex, ha, hb, GenericRigidity.weight_one_one]

/-- The mixed derivative multiplied by its two coordinates. -/
def mixed (i j : Var k) (p : Poly k) : Poly k :=
  X i * X j * pderiv i (pderiv j p)

/-- Each unordered horizontal pair occurs twice, once in each order. -/
def L (p : Poly k) : Poly k :=
  (∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, mixed (x i) (x j) p) -
    (∑ i : Fin k, mixed A (x i) p) + mixed A B p

private theorem mixed_comm (i j : Var k) (p : Poly k) :
    mixed i j p = mixed j i p := by
  rw [mixed, mixed, pderiv_comm, mul_comm (X i) (X j)]

/-- Literal unordered-pair formula in the manuscript. -/
theorem L_eq_unordered (p : Poly k) :
    L p = 2 * (∑ i : Fin k, ∑ j ∈ Finset.univ.filter (i < ·), mixed (x i) (x j) p) -
      (∑ i : Fin k, mixed A (x i) p) + mixed A B p := by
  classical
  let U (i j : Fin k) := if i < j then mixed (x i) (x j) p else 0
  have he (i j : Fin k) : (if j ≠ i then mixed (x i) (x j) p else 0) = U i j + U j i := by
    rcases lt_trichotomy i j with hij | hij | hji
    · simp [U, hij, hij.ne', hij.not_gt]
    · subst j
      simp [U]
    · simp [U, hji, hji.ne, hji.not_gt, mixed_comm (x i) (x j)]
  have hs (i : Fin k) : (∑ j ∈ Finset.univ.erase i, mixed (x i) (x j) p) =
      (∑ j, U i j) + ∑ j, U j i := by
    rw [← Finset.filter_ne', Finset.sum_filter, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun j _ => he i j)
  have hu (i : Fin k) : (∑ j ∈ Finset.univ.filter (i < ·), mixed (x i) (x j) p) = ∑ j, U i j := by
    rw [Finset.sum_filter]
  simp only [L, hs, hu, Finset.sum_add_distrib, two_mul]
  rw [Finset.sum_comm (f := fun i j => U j i)]

private theorem coeff_euler (p : Poly k) (m : Exp k) (i : Var k) :
    (X i * pderiv i p).coeff m = (m i : ℝ) * p.coeff m := by
  classical
  induction p using MvPolynomial.induction_on' with
  | add p q hp hq => simp [mul_add, hp, hq]
  | monomial n r =>
    rw [X_mul_pderiv_monomial, coeff_smul]
    by_cases hn : n = m
    · subst n
      simp [nsmul_eq_mul]
    · simp [hn]

theorem coeff_mixed (p : Poly k) (m : Exp k) {i j : Var k} (hij : i ≠ j) :
    (mixed i j p).coeff m = (m i : ℝ) * (m j : ℝ) * p.coeff m := by
  have he : mixed i j p = X i * pderiv i (X j * pderiv j p) := by
    simp [mixed, pderiv_X_of_ne hij.symm, mul_assoc]
  rw [he, coeff_euler, coeff_euler, mul_assoc]

private theorem horizontal_sum (m : Exp k) (h : squarefree m) :
    (∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, (m (x i) : ℝ) * (m (x j) : ℝ)) =
      (degreeX m : ℝ) * ((degreeX m : ℝ) - 1) := by
  have hd : (degreeX m : ℝ) = ∑ i : Fin k, (m (x i) : ℝ) := by simp [degreeX]
  calc
    _ = ∑ i : Fin k, (m (x i) : ℝ) * ((degreeX m : ℝ) - 1) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [← Finset.mul_sum]
      have hs := Finset.sum_erase_add (s := Finset.univ)
        (fun j : Fin k => (m (x j) : ℝ)) (Finset.mem_univ i)
      rw [← hd] at hs
      have hi := h (x i)
      rcases (show m (x i) = 0 ∨ m (x i) = 1 by omega) with hi | hi
      · simp [hi]
      · simp only [hi, Nat.cast_one, one_mul] at hs ⊢
        exact eq_sub_of_add_eq hs
    _ = _ := by rw [← Finset.sum_mul, ← hd]

theorem coeff_L (p : Poly k) (m : Exp k) (h : squarefree m) :
    (L p).coeff m = (weight m : ℝ) * p.coeff m := by
  classical
  have hpair (i : Fin k) :
      (∑ j ∈ Finset.univ.erase i, (mixed (x i) (x j) p).coeff m) =
      (∑ j ∈ Finset.univ.erase i, (m (x i) : ℝ) * (m (x j) : ℝ)) * p.coeff m := by
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j hj
    exact coeff_mixed _ _ (fun he => (Finset.ne_of_mem_erase hj) (Sum.inl.inj he).symm)
  have hA (i : Fin k) : (mixed A (x i) p).coeff m =
      (m A : ℝ) * (m (x i) : ℝ) * p.coeff m := coeff_mixed _ _ (by simp [A, x])
  have hAB : (mixed A B p).coeff m = (m A : ℝ) * (m B : ℝ) * p.coeff m :=
    coeff_mixed _ _ (by simp [A, B])
  simp only [L, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, coeff_sub, coeff_sum, hpair, hA, hAB]
  rw [← Finset.sum_mul, horizontal_sum m h, ← Finset.sum_mul, ← Finset.mul_sum]
  simp [weight, degreeX]
  ring

/-- A mixed Euler derivative never introduces a new exponent. -/
private theorem coeff_L_vanish (p : Poly k) (m : Exp k) (h : p.coeff m = 0) :
    (L p).coeff m = 0 := by
  classical
  have hz {i j : Var k} (hij : i ≠ j) : (mixed i j p).coeff m = 0 := by
    simp [coeff_mixed _ _ hij, h]
  have hp (i : Fin k) : (∑ j ∈ Finset.univ.erase i, (mixed (x i) (x j) p).coeff m) = 0 := by
    apply Finset.sum_eq_zero
    intro j hj
    exact hz (fun he => (Finset.ne_of_mem_erase hj) (Sum.inl.inj he).symm)
  have hA (i : Fin k) : (mixed A (x i) p).coeff m = 0 := hz (by simp [A, x])
  simp only [L, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, coeff_sub, coeff_sum, hp, hA, hz (show (A : Var k) ≠ B by simp [A, B]), Finset.sum_const_zero, sub_zero, add_zero]

theorem L_monomial (m : Exp k) (r : ℝ) (h : squarefree m) :
    L (MvPolynomial.monomial m r) = MvPolynomial.monomial m ((weight m : ℝ) * r) := by
  classical
  ext s
  by_cases hs : m = s
  · subst s
    simp [coeff_L _ _ h]
  · rw [coeff_L_vanish _ _ (by simp [hs])]
    simp [hs]

theorem kernel_iff (p : Poly k) (h : ∀ m ∈ p.support, squarefree m) :
    L p = 0 ↔ ∀ m ∈ p.support, graphIndex m := by
  classical
  constructor
  · intro hp m hm
    apply (weight_eq_zero_iff m (h m hm)).mp
    have hw := coeff_L p m (h m hm)
    simp only [hp, AddMonoidAlgebra.coeff_zero] at hw
    exact_mod_cast (mul_eq_zero.mp hw.symm).resolve_right (mem_support_iff.mp hm)
  · intro hk
    ext m
    by_cases hm : m ∈ p.support
    · simp [coeff_L _ _ (h m hm), (weight_eq_zero_iff m (h m hm)).mpr (hk m hm)]
    · simp [coeff_L_vanish _ _ (notMem_support_iff.mp hm)]

/-- The diagonal differential equations are equivalent to multiaffinity. -/
theorem diagonal_iff (p : Poly k) :
    (∀ v, pderiv v (pderiv v p) = 0) ↔ ∀ m ∈ p.support, squarefree m := by
  classical
  have test (v : Var k) (s : Exp k) :
      (pderiv v (pderiv v p)).coeff s = 0 ↔
        p.coeff (s + Finsupp.single v 1 + Finsupp.single v 1) = 0 := by
    simp only [coeff_pderiv, Finsupp.add_apply, Finsupp.single_eq_same, Nat.cast_add,
      Nat.cast_one, mul_eq_zero]
    have h₁ : (s v : ℝ) + 1 ≠ 0 := by positivity
    have h₂ : (s v : ℝ) + 1 + 1 ≠ 0 := by positivity
    tauto
  constructor
  · intro hp m hm v
    by_contra! hv
    let s : Exp k := m - Finsupp.single v 2
    have hs : s + Finsupp.single v 1 + Finsupp.single v 1 = m := by
      ext u
      by_cases hu : u = v
      · subst u
        simp [s, Finsupp.tsub_apply, Finsupp.add_apply]
        omega
      · simp [s, Finsupp.tsub_apply, Finsupp.add_apply, Finsupp.single_eq_of_ne hu]
    have hz := (test v s).mp (by simp [hp v])
    exact (mem_support_iff.mp hm) (hs ▸ hz)
  · intro hm v
    ext s
    suffices h : p.coeff (s + Finsupp.single v 1 + Finsupp.single v 1) = 0 by
      simpa using (test v s).mpr h
    by_contra hn
    have hv := hm _ (mem_support_iff.mpr hn) v
    simp [Finsupp.add_apply] at hv

/-- Complete support description of the polynomial solutions of both graph equations. -/
theorem graph_system_iff (p : Poly k) :
    ((∀ v, pderiv v (pderiv v p) = 0) ∧ L p = 0) ↔
      ∀ m ∈ p.support, squarefree m ∧ graphIndex m := by
  rw [diagonal_iff]
  constructor
  · rintro ⟨hs, hL⟩ m hm
    exact ⟨hs m hm, (kernel_iff p hs).mp hL m hm⟩
  · intro h
    have hs m hm := (h m hm).1
    exact ⟨hs, (kernel_iff p hs).mpr fun m hm => (h m hm).2⟩

def graphExponents : Set (Exp k) := {m | squarefree m ∧ graphIndex m}

/-- Real polynomial solutions, with the canonical monomial basis. -/
def solutionSpace (k : ℕ) : Submodule ℝ (Poly k) :=
  restrictSupport ℝ graphExponents

theorem mem_solutionSpace (p : Poly k) :
    p ∈ solutionSpace k ↔ (∀ v, pderiv v (pderiv v p) = 0) ∧ L p = 0 := by
  exact (graph_system_iff p).symm

theorem solutionSpace_eq_span (k : ℕ) :
    solutionSpace k = Submodule.span ℝ
      ((fun m => MvPolynomial.monomial m (1 : ℝ)) '' graphExponents) :=
  restrictSupport_eq_span _ _

instance finiteGraphExponents (k : ℕ) : Finite (graphExponents (k := k)) := by
  apply Finite.of_injective (fun m : graphExponents (k := k) => m.val.support)
  intro m n h
  change m.val.support = n.val.support at h
  apply Subtype.ext
  ext v
  have hm := m.property.1 v
  have hn := n.property.1 v
  have he : m.val v ≠ 0 ↔ n.val v ≠ 0 := by
    simpa only [← Finsupp.mem_support_iff] using
      (show v ∈ m.val.support ↔ v ∈ n.val.support by rw [h])
  omega

instance finiteSolutionSpace (k : ℕ) : Module.Finite ℝ (solutionSpace k) :=
  Module.Finite.of_basis (basisRestrictSupport ℝ graphExponents)

end GenericRigidity.Algebra.ScalarModel
