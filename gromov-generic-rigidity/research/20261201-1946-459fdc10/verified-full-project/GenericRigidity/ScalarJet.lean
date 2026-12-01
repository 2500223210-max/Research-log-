module
public import GenericRigidity.Jets.PolynomialDetermination
public import GenericRigidity.ScalarModel
public import Mathlib.Data.Finsupp.Weight

@[expose] public section
noncomputable section
namespace GenericRigidity.ScalarModel
open MvPolynomial
variable {k : ℕ}

private theorem pderiv_totalDegree_le {σ : Type*} (P : MvPolynomial σ ℝ) (i : σ)
    (d : ℕ) (h : P.totalDegree ≤ d + 1) : (pderiv i P).totalDegree ≤ d := by
  classical
  apply Finset.sup_le
  intro m hm
  have hc := MvPolynomial.mem_support_iff.mp hm
  rw [coeff_pderiv] at hc
  have hn := left_ne_zero_of_mul hc
  have hb := (le_totalDegree (MvPolynomial.mem_support_iff.mpr hn)).trans h
  change (m + Finsupp.single i 1).degree ≤ d + 1 at hb
  change m.degree ≤ d
  simpa [Finsupp.degree_single] using hb

theorem totalDegree_pure_second_le (P : Poly k) (i : Var k) (d : ℕ)
    (h : P.totalDegree ≤ d + 2) : (pderiv i (pderiv i P)).totalDegree ≤ d :=
  pderiv_totalDegree_le _ _ _ (pderiv_totalDegree_le _ _ _ h)

theorem totalDegree_multiaffine_le (P : Poly k) (h : Multiaffine P) :
    P.totalDegree ≤ k + 2 := by
  apply Finset.sup_le
  intro m hm
  have hs := h m (MvPolynomial.mem_support_iff.mp hm)
  change m.degree ≤ _
  rw [Finsupp.degree_eq_sum]
  calc ∑ i, m i ≤ ∑ _i : Var k, 1 := Finset.sum_le_sum fun i _ => hs i
       _ = k + 2 := by simp [Var]

theorem totalDegree_operator_le (P : Poly k) : (operator P).totalDegree ≤ P.totalDegree := by
  classical
  apply Finset.sup_le
  intro m hm
  apply le_totalDegree
  contrapose hm
  rw [MvPolynomial.notMem_support_iff] at hm ⊢
  simp [operator, coeff_euler, hm]

/-- Vanishing at one center of all formal coordinate derivatives through order d. -/
def VanishesThrough (p : Poly k) (x : Var k → ℝ) (d : ℕ) : Prop :=
  ∀ l : List (Var k), l.length ≤ d → eval x (Jets.derivativeWord p l) = 0

private theorem vanishesThrough_zero (x : Var k → ℝ) (d : ℕ) :
    VanishesThrough (0 : Poly k) x d := by
  intro l _
  simp

/-- On a degree-D Taylor representative (D=k+4), the prolonged graph equations cut out
exactly the constant and the graph coordinates, at any center. -/
theorem prolonged_scalar_equations_iff (U : Poly k) (x : Var k → ℝ)
    (hU : U.totalDegree ≤ k + 4) :
    ((∀ i, VanishesThrough (pderiv i (pderiv i U)) x (k + 2)) ∧
      VanishesThrough (operator U) x (k + 2)) ↔ U ∈ graphSpace k := by
  rw [← scalar_equations_iff_mem_graphSpace]
  constructor
  · rintro ⟨hd, hL⟩
    have h₂ (i : Var k) : pderiv i (pderiv i U) = 0 :=
      Jets.polynomial_eq_zero_of_derivativeWord _ x (k + 2)
        (totalDegree_pure_second_le U i (k + 2) hU) (hd i)
    have ha := (pure_second_eq_zero_iff U).mp h₂
    have hdeg := (totalDegree_operator_le U).trans (totalDegree_multiaffine_le U ha)
    exact ⟨h₂, Jets.polynomial_eq_zero_of_derivativeWord _ x (k + 2) hdeg hL⟩
  · rintro ⟨hd, hL⟩
    constructor
    · intro i
      rw [hd i]
      exact vanishesThrough_zero x _
    · rw [hL]
      exact vanishesThrough_zero x _

/-- The entire set of degree-D representatives satisfying the prolonged equations,
as a subset of the polynomial ring. Thus the existing dimension theorem applies. -/
theorem prolonged_scalar_solution_set (k : ℕ) (x : Var k → ℝ) :
    {U : Poly k | U.totalDegree ≤ k + 4 ∧
      (∀ i, VanishesThrough (pderiv i (pderiv i U)) x (k + 2)) ∧
      VanishesThrough (operator U) x (k + 2)} = (graphSpace k : Set (Poly k)) := by
  ext U
  constructor
  · rintro ⟨hdeg, h⟩
    exact (prolonged_scalar_equations_iff U x hdeg).mp h
  · intro h
    have h₂ := ((scalar_equations_iff_mem_graphSpace U).mpr h).1
    have hsmall := totalDegree_multiaffine_le U ((pure_second_eq_zero_iff U).mp h₂)
    have hdeg : U.totalDegree ≤ k + 4 := by omega
    exact ⟨hdeg, (prolonged_scalar_equations_iff U x hdeg).mpr h⟩

end GenericRigidity.ScalarModel
