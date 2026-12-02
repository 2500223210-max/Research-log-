module

public import GenericRigidity.Jets.RelationDerivative
public import Mathlib.Data.Finset.Max

public section

namespace GenericRigidity.Jets

open MvPolynomial

/-- A nonconstant polynomial has a surviving partial derivative whose assigned
order is maximal. The variable type need not be finite. -/
theorem exists_maximal_pderiv {ι : Type} (level : ι → ℕ)
    (P : MvPolynomial ι ℝ) (hP : P ≠ C (P.coeff 0)) :
    ∃ i, pderiv i P ≠ 0 ∧
      ∀ j, pderiv j P ≠ 0 → level j ≤ level i := by
  classical
  obtain ⟨i, hi⟩ : ∃ i, pderiv i P ≠ 0 := by
    by_contra! h
    exact hP (eq_C_of_pderiv_eq_zero P h)
  let s := P.vars.filter fun j => pderiv j P ≠ 0
  have mem_s {j : ι} (hj : pderiv j P ≠ 0) : j ∈ s := by
    apply Finset.mem_filter.mpr
    refine ⟨?_, hj⟩
    by_contra hv
    exact hj (pderiv_eq_zero_of_notMem_vars hv)
  obtain ⟨j, hj, hmax⟩ := Finset.exists_max_image s level ⟨i, mem_s hi⟩
  exact ⟨j, (Finset.mem_filter.mp hj).2, fun k hk => hmax k (mem_s hk)⟩

/-- Repeated nonzero partial derivatives, each chosen in a highest assigned
order, reach a nonzero constant after at most the initial total degree steps.
This is the algebraic descent used to construct the critical-zero chain. -/
theorem exists_polynomial_descent {ι : Type} (level : ι → ℕ)
    (P : MvPolynomial ι ℝ) (hP : P ≠ 0) :
    ∃ (m : ℕ) (R : ℕ → MvPolynomial ι ℝ) (c : ℝ),
      m ≤ P.totalDegree ∧ R 0 = P ∧ c ≠ 0 ∧ R m = C c ∧
      ∀ j < m, ∃ i,
        R (j + 1) = pderiv i (R j) ∧ pderiv i (R j) ≠ 0 ∧
        ∀ k, pderiv k (R j) ≠ 0 → level k ≤ level i := by
  classical
  induction hd : P.totalDegree using Nat.strong_induction_on generalizing P with
  | ind d ih =>
    by_cases hc : P = C (P.coeff 0)
    · refine ⟨0, fun _ => P, P.coeff 0, Nat.zero_le _, rfl, ?_, hc, ?_⟩
      · intro hz
        exact hP (by rw [hc, hz, map_zero])
      · intro j hj
        omega
    · obtain ⟨i, hi, hmax⟩ := exists_maximal_pderiv level P hc
      have hpos : 0 < P.totalDegree :=
        Nat.pos_of_ne_zero (fun hz => hc (totalDegree_eq_zero_iff_eq_C.mp hz))
      have hlt := totalDegree_pderiv_lt P i hpos
      obtain ⟨m, R, c, hm, hstart, hcn, hend, hstep⟩ :=
        ih (pderiv i P).totalDegree (by omega) (pderiv i P) hi rfl
      let S : ℕ → MvPolynomial ι ℝ := fun
        | 0 => P
        | j + 1 => R j
      refine ⟨m + 1, S, c, by omega, rfl, hcn, hend, ?_⟩
      intro j hj
      cases j with
      | zero => exact ⟨i, hstart, hi, hmax⟩
      | succ j => exact hstep j (by omega)

end GenericRigidity.Jets
