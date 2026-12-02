module

public import GenericRigidity.ScalarJet
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open MvPolynomial ScalarModel

abbrev Vertical (k : ℕ) := Selection k 2 ⊕ (Fin k ⊕ Fin k)
variable {k : ℕ}

def singletonSelection (i : Fin k) : Selection k 1 := ⟨{i}, by simp⟩

def verticalIndex : Vertical k → GraphIndex k
  | .inl s => .inr (.inl (.inr s))
  | .inr (.inl i) => .inl (.inr (singletonSelection i), true)
  | .inr (.inr i) => .inr (.inr (singletonSelection i))

def verticalPolynomial (v : Vertical k) : Poly k := monomial (graphExponent (verticalIndex v)) 1

def coordinatePolynomial : Var k ⊕ Vertical k → Poly k
  | .inl i => X i
  | .inr v => verticalPolynomial v

def hessian (p : Poly k) (i j : Var k) : ℝ := eval (fun _ => 1) (pderiv i (pderiv j p))

private theorem hessian_monomial_of_ne (m : Exp k) {i j : Var k} (h : i ≠ j) :
    hessian (monomial m 1) i j = (m i : ℝ) * m j := by
  classical
  simp [hessian, pderiv_monomial, eval_monomial, Finsupp.prod, Finsupp.tsub_apply,
    Finsupp.single_eq_of_ne h, mul_comm]

private theorem pair_entry (s t : Selection k 2) (i j : Fin k)
    (hij : i ≠ j) (hs : s.val = {i,j}) :
    hessian (verticalPolynomial (.inl t)) (.inl i) (.inl j) = if t = s then 1 else 0 := by
  have he : (i ∈ t.val ∧ j ∈ t.val) ↔ t = s := by
    constructor
    · rintro ⟨hi, hj⟩
      apply Subtype.ext
      symm
      exact Finset.eq_of_subset_of_card_le (by rw [hs]; exact Finset.insert_subset hi (Finset.singleton_subset_iff.mpr hj)) (by simp [s.property, t.property])
    · rintro rfl
      simp [hs]
  rw [verticalPolynomial, hessian_monomial_of_ne _ (by simpa using hij)]
  simp [verticalIndex, graphExponent, expOf]
  split_ifs <;> simp_all

private theorem pair_entry_other (t : Fin k ⊕ Fin k) (i j : Fin k) (hij : i ≠ j) :
    hessian (verticalPolynomial (.inr t)) (.inl i) (.inl j) = 0 := by
  rw [verticalPolynomial, hessian_monomial_of_ne _ (by simpa using hij)]
  cases t with
  | inl t | inr t =>
    simp [verticalIndex, graphExponent, expOf, singletonSelection]
    grind

private theorem ai_b (i t : Fin k) :
    hessian (verticalPolynomial (.inr (.inl t))) (.inr false) (.inl i) = 0 := by
  rw [verticalPolynomial, hessian_monomial_of_ne _ (by simp)]
  simp [verticalIndex, graphExponent, expOf]

private theorem ai_ab (i t : Fin k) :
    hessian (verticalPolynomial (.inr (.inr t))) (.inr false) (.inl i) = if t = i then 1 else 0 := by
  rw [verticalPolynomial, hessian_monomial_of_ne _ (by simp)]
  simp [verticalIndex, graphExponent, expOf, singletonSelection, eq_comm]

private theorem bi_b (i t : Fin k) :
    hessian (verticalPolynomial (.inr (.inl t))) (.inr true) (.inl i) = if t = i then 1 else 0 := by
  rw [verticalPolynomial, hessian_monomial_of_ne _ (by simp)]
  simp [verticalIndex, graphExponent, expOf, singletonSelection, eq_comm]

theorem verticalHessian_linearIndependent (k : ℕ) :
    LinearIndependent ℝ (fun v : Vertical k => hessian (verticalPolynomial v)) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c hc
  have row (i j : Var k) : ∑ v : Vertical k, c v * hessian (verticalPolynomial v) i j = 0 := by
    simpa [Finset.sum_apply] using congrFun (congrFun hc i) j
  have hp (s : Selection k 2) : c (.inl s) = 0 := by
    obtain ⟨i,j,hij,hs⟩ := Finset.card_eq_two.mp s.property
    have h := row (.inl i) (.inl j)
    simpa [Fintype.sum_sum_type, pair_entry s _ i j hij hs, pair_entry_other _ i j hij] using h
  have hab (i : Fin k) : c (.inr (.inr i)) = 0 := by
    simpa [Fintype.sum_sum_type, hp, ai_b, ai_ab] using row (.inr false) (.inl i)
  have hb (i : Fin k) : c (.inr (.inl i)) = 0 := by
    simpa [Fintype.sum_sum_type, hp, hab, bi_b] using row (.inr true) (.inl i)
  rintro (s | (i | i))
  · exact hp s
  · exact hb i
  · exact hab i


def gradient (p : Poly k) (i : Var k) : ℝ := eval (fun _ => 1) (pderiv i p)

def derivativeColumn (p : Poly k) : (Var k → ℝ) × (Var k → Var k → ℝ) := (gradient p, hessian p)

private theorem hessian_X (i : Var k) : hessian (X i : Poly k) = 0 := by
  classical
  funext j l
  by_cases h : i = l <;> simp [hessian, pderiv_X, h]

private theorem gradient_X (i j : Var k) :
    gradient (X i : Poly k) j = if i = j then 1 else 0 := by
  classical
  by_cases h : i = j <;> simp [gradient, pderiv_X, h]

theorem graphColumns_linearIndependent (k : ℕ) :
    LinearIndependent ℝ (fun v : Var k ⊕ Vertical k => derivativeColumn (coordinatePolynomial v)) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c hc
  have hh : ∑ v : Vertical k, c (.inr v) • hessian (verticalPolynomial v) = 0 := by
    simpa [Fintype.sum_sum_type, derivativeColumn, coordinatePolynomial, hessian_X, Prod.snd_sum]
      using congrArg Prod.snd hc
  have hv := Fintype.linearIndependent_iff.mp (verticalHessian_linearIndependent k) _ hh
  rintro (i | v)
  · have hg := congrFun (congrArg Prod.fst hc) i
    rcases i with i | (_ | _)
    all_goals simpa [Fintype.sum_sum_type, derivativeColumn, coordinatePolynomial, Prod.fst_sum,
      Finset.sum_apply, hv, gradient_X] using hg
  · exact hv v


theorem verticalPolynomial_mem_graphSpace (v : Vertical k) : verticalPolynomial v ∈ graphSpace k := by
  rw [graphSpace_eq_span]
  exact Submodule.subset_span ⟨verticalIndex v, rfl⟩

end GenericRigidity.Graph
