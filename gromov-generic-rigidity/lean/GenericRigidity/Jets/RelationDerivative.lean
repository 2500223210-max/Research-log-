module

public import GenericRigidity.Jets.PolynomialRelation
public import Mathlib.Algebra.MvPolynomial.PDeriv

public section

namespace GenericRigidity.Jets

open MvPolynomial

/-- Each surviving monomial of a partial derivative comes from a monomial
of one higher total degree. -/
theorem totalDegree_pderiv_lt {ι : Type} (P : MvPolynomial ι ℝ) (i : ι)
    (hP : 0 < P.totalDegree) : (pderiv i P).totalDegree < P.totalDegree := by
  classical
  rw [totalDegree, Finset.sup_lt_iff hP]
  intro m hm
  have hcoef := mem_support_iff.mp hm
  rw [coeff_pderiv] at hcoef
  have hmem : m + Finsupp.single i 1 ∈ P.support :=
    mem_support_iff.mpr (left_ne_zero_of_mul hcoef)
  have hdeg := le_totalDegree hmem
  change Finsupp.degree (m + Finsupp.single i 1) ≤ P.totalDegree at hdeg
  rw [map_add, Finsupp.degree_single] at hdeg
  exact hdeg

/-- A real polynomial killed by every coordinate derivative is constant. -/
theorem eq_C_of_pderiv_eq_zero {ι : Type} (P : MvPolynomial ι ℝ)
    (h : ∀ i, pderiv i P = 0) : P = C (P.coeff 0) := by
  classical
  ext m
  by_cases hm : m = 0
  · simp [hm]
  rw [coeff_C]
  simp only [Ne.symm hm, ↓reduceIte]
  obtain ⟨i, hi⟩ := Finsupp.support_nonempty_iff.mpr hm
  have hle : Finsupp.single i 1 ≤ m := by
    intro k
    by_cases hk : k = i
    · subst k
      simpa using Nat.one_le_iff_ne_zero.mpr (Finsupp.mem_support_iff.mp hi)
    · simp [Finsupp.single_eq_of_ne hk]
  have hh := congrArg (fun Q : MvPolynomial ι ℝ => Q.coeff (m - Finsupp.single i 1)) (h i)
  simp only [coeff_pderiv, tsub_add_cancel_of_le hle] at hh
  exact (mul_eq_zero.mp hh).resolve_right (by positivity)

/-- A nontrivial kernel of polynomial substitution contains a relation with
a partial derivative surviving substitution. The minimizing degree counts all variables. -/
theorem exists_relation_pderiv_ne_zero {ι κ : Type} (f : ι → MvPolynomial κ ℝ)
    (h : ∃ P : MvPolynomial ι ℝ, P ≠ 0 ∧ aeval f P = 0) :
    ∃ (P : MvPolynomial ι ℝ) (i : ι),
      P ≠ 0 ∧ aeval f P = 0 ∧ aeval f (pderiv i P) ≠ 0 := by
  classical
  let rel (d : ℕ) := ∃ P : MvPolynomial ι ℝ, P.totalDegree = d ∧ P ≠ 0 ∧ aeval f P = 0
  have hex : ∃ d, rel d := by
    obtain ⟨P, hP, he⟩ := h
    exact ⟨_, P, rfl, hP, he⟩
  obtain ⟨P, hd, hP, he⟩ := Nat.find_spec hex
  have hnc : P ≠ C (P.coeff 0) := by
    intro hc
    rw [hc, aeval_C] at he
    have hz : P.coeff 0 = 0 := C_injective (R := ℝ) (σ := κ) (by simpa only [MvPolynomial.algebraMap_eq, map_zero] using he)
    exact hP (by rw [hc, hz, map_zero])
  have hpos : 0 < P.totalDegree :=
    Nat.pos_of_ne_zero (fun hzero => hnc (totalDegree_eq_zero_iff_eq_C.mp hzero))
  obtain ⟨i, hi⟩ : ∃ i, pderiv i P ≠ 0 := by
    by_contra! hall
    exact hnc (eq_C_of_pderiv_eq_zero P hall)
  refine ⟨P, i, hP, he, ?_⟩
  intro hi₀
  have hmin := Nat.find_min' hex (show rel (pderiv i P).totalDegree from ⟨_, rfl, hi, hi₀⟩)
  exact (Nat.not_le_of_gt (totalDegree_pderiv_lt P i hpos)) (hd ▸ hmin)

end GenericRigidity.Jets
