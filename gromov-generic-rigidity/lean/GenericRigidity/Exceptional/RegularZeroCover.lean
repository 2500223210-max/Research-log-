module

public import GenericRigidity.Exceptional.PolynomialDescent
public import Mathlib.Basic.Real.Basic

/-! A finite cover of a polynomial zero set by regular pieces of its iterated partials. -/

public section

namespace GenericRigidity.Exceptional.RegularZeroCover

open MvPolynomial

variable {σ : Type*}
local notation "A" => MvPolynomial σ ℝ

/-- Successive actual coordinate partials give a cover with at most totalDegree many pieces. -/
theorem exists_regular_zero_cover (P : A) (hP : P ≠ 0) :
    ∃ m ≤ P.totalDegree, ∃ (R : ℕ → A) (i : Fin m → σ), R 0 = P ∧
      (∃ a : ℝ, a ≠ 0 ∧ R m = C a) ∧
      (∀ j : Fin m, i j ∈ (R j).vars ∧ R (j.val+1) = pderiv (i j) (R j)) ∧
      {x : σ → ℝ | eval x P = 0} ⊆
        ⋃ j : Fin m, {x | eval x (R j) = 0 ∧ eval x (pderiv (i j) (R j)) ≠ 0} := by
  classical
  obtain ⟨m,hm,R,hstart,⟨a,ha,hend⟩,hstep⟩ :=
    exists_polynomial_descent (fun _ : σ => ()) (fun _ => 0) P hP
  let i (j : Fin m) := (hstep j j.isLt).choose
  have hi (j : Fin m) := (hstep j j.isLt).choose_spec
  refine ⟨m,hm,R,i,hstart,⟨a,ha,hend⟩,fun j => ⟨(hi j).1,(hi j).2.2.1⟩,?_⟩
  intro x hx
  have hterminal : eval x (R m) ≠ 0 := by simpa [hend] using ha
  have h : ∃ t : ℕ, eval x (R t) ≠ 0 := ⟨m,hterminal⟩
  have hnonzero := Nat.find_spec h
  have hle := Nat.find_min' h hterminal
  cases he : Nat.find h with
  | zero =>
    rw [he,hstart] at hnonzero
    exact (hnonzero hx).elim
  | succ t =>
    let j : Fin m := ⟨t,by omega⟩
    apply Set.mem_iUnion.mpr
    refine ⟨j,?_,?_⟩
    · exact not_not.mp (Nat.find_min h (show t < Nat.find h by omega))
    · rw [← (hi j).2.2.1]
      simpa only [he] using hnonzero

theorem zeroSet_eq_empty_of_isEmpty [IsEmpty σ] (P : A) (hP : P ≠ 0) :
    {x : σ → ℝ | eval x P = 0} = ∅ := by
  obtain ⟨m,_,R,i,_,_,_,hcover⟩ := exists_regular_zero_cover P hP
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨j,_⟩ := Set.mem_iUnion.mp (hcover hx)
  exact isEmptyElim (i j)

end GenericRigidity.Exceptional.RegularZeroCover
