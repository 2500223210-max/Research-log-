module

public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Data.Finsupp.Weight

/-! Finite descent of the exceptional polynomial by maximal-order jet variables. -/

public section

namespace GenericRigidity.Exceptional

open MvPolynomial

variable {V T K : Type*} [Field K] [CharZero K]

/-- In characteristic zero every variable that occurs has nonzero partial derivative. -/
theorem pderiv_ne_zero_of_mem_vars {P : MvPolynomial V K} {i : V} (hi : i ∈ P.vars) :
    pderiv i P ≠ 0 := by
  classical
  obtain ⟨d, hd, hi'⟩ := (mem_vars_iff_mem_support i).mp hi
  let b := d - Finsupp.single i 1
  have hshift : b + Finsupp.single i 1 = d :=
    Finsupp.sub_add_single_one_cancel (Finsupp.mem_support_iff.mp hi')
  have hcoeff : (pderiv i P).coeff b ≠ 0 := by
    rw [coeff_pderiv, hshift]
    apply mul_ne_zero (mem_support_iff.mp hd)
    exact_mod_cast Nat.succ_ne_zero (b i)
  intro h
  exact hcoeff (by simp [h])

omit [CharZero K] in
/-- A nonzero partial derivative has strictly smaller total degree. -/
theorem totalDegree_pderiv_lt {P : MvPolynomial V K} {i : V} (h : pderiv i P ≠ 0) :
    (pderiv i P).totalDegree < P.totalDegree := by
  have hdeg (d : V →₀ ℕ) (hd : d ∈ (pderiv i P).support) : d.degree < P.totalDegree := by
    have hz := mem_support_iff.mp hd
    rw [coeff_pderiv] at hz
    have hle := le_totalDegree (mem_support_iff.mpr (left_ne_zero_of_mul hz))
    change (d + Finsupp.single i 1).degree ≤ P.totalDegree at hle
    simpa [map_add] using hle
  obtain ⟨d, hd⟩ := support_nonempty.mpr h
  exact (Finset.sup_lt_iff (Nat.zero_lt_of_lt (hdeg d hd))).mpr hdeg

/-- Choose a highest-order occurring variable in the component of any prescribed
occurring variable. Variables of other components may have larger order. -/
theorem exists_maximal_pderiv (component : V → T) (order : V → ℕ)
    {P : MvPolynomial V K} {v : V} (hv : v ∈ P.vars) :
    ∃ i ∈ P.vars, component i = component v ∧
      (∀ w ∈ P.vars, component w = component i → order w ≤ order i) ∧
      pderiv i P ≠ 0 ∧ (pderiv i P).totalDegree < P.totalDegree := by
  classical
  let S := P.vars.filter (fun w => component w = component v)
  have hS : S.Nonempty := ⟨v, Finset.mem_filter.mpr ⟨hv, rfl⟩⟩
  obtain ⟨i, hi, hmax⟩ := S.exists_max_image order hS
  obtain ⟨hi', hcomp⟩ := Finset.mem_filter.mp hi
  have hp := pderiv_ne_zero_of_mem_vars hi'
  exact ⟨i, hi', hcomp, fun w hw he => hmax w (Finset.mem_filter.mpr ⟨hw, he.trans hcomp⟩),
    hp, totalDegree_pderiv_lt hp⟩

/-- A finite chain of nonzero partial derivatives from a nonzero polynomial to a
nonzero constant. Its length is at most the original total degree. -/
theorem exists_polynomial_descent (component : V → T) (order : V → ℕ)
    (P : MvPolynomial V K) (hP : P ≠ 0) :
    ∃ m ≤ P.totalDegree, ∃ r : ℕ → MvPolynomial V K, r 0 = P ∧
      (∃ a : K, a ≠ 0 ∧ r m = C a) ∧
      ∀ j < m, ∃ i ∈ (r j).vars,
        (∀ w ∈ (r j).vars, component w = component i → order w ≤ order i) ∧
        r (j + 1) = pderiv i (r j) ∧ r (j + 1) ≠ 0 ∧
        (r (j + 1)).totalDegree < (r j).totalDegree := by
  classical
  by_cases hv : P.vars = ∅
  · have he := vars_eq_empty_iff_eq_C.mp hv
    have hc : P.coeff 0 ≠ 0 := by
      intro hz
      exact hP (he.trans (by simp [hz]))
    exact ⟨0, Nat.zero_le _, fun _ => P, rfl, ⟨_, hc, he⟩, by simp⟩
  · obtain ⟨v, hv'⟩ := Finset.nonempty_iff_ne_empty.mpr hv
    obtain ⟨i, hi, _, hmax, hn, hd⟩ := exists_maximal_pderiv component order hv'
    obtain ⟨m, hm, s, hs, hend, hstep⟩ := exists_polynomial_descent component order _ hn
    refine ⟨m + 1, Nat.succ_le_of_lt (hm.trans_lt hd), fun j => Nat.casesOn j P s,
      rfl, hend, ?_⟩
    intro j hj
    cases j with
    | zero =>
      refine ⟨i, hi, hmax, hs, ?_, ?_⟩
      · change s 0 ≠ 0
        rwa [hs]
      · change (s 0).totalDegree < P.totalDegree
        rwa [hs]
    | succ j => exact hstep j (Nat.lt_of_succ_lt_succ hj)
termination_by P.totalDegree

end GenericRigidity.Exceptional
