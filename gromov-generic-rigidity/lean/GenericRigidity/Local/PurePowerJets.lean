module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Calculus.FDeriv.Pow

/-! # Jets of a pure power times a smooth coefficient

A centered power kills all spatial derivatives below its degree. At its
degree the directional derivative depends only on the value of the coefficient.
-/

public section

open Filter
open scoped Topology BigOperators

namespace GenericRigidity.LocalRigidity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem iteratedFDeriv_succ_directional {j : ℕ} {f : E → ℝ} {x : E}
    (hf : ContDiffAt ℝ (j + 1 : ℕ) f x) (d : Fin (j + 1) → E) :
    iteratedFDeriv ℝ (j + 1) f x d =
    iteratedFDeriv ℝ j (fun y => fderiv ℝ f y (d (Fin.last j))) x (Fin.init d) := by
  let A := ContinuousLinearMap.apply ℝ ℝ (d (Fin.last j))
  have hD : ContDiffAt ℝ j (fderiv ℝ f) x := hf.fderiv_right (by simp)
  have h := A.iteratedFDeriv_comp_left hD (i := j) le_rfl
  rw [iteratedFDeriv_succ_apply_right]
  exact (congrArg (fun T : E [×j]→L[ℝ] ℝ => T (Fin.init d)) h).symm

/-- In order j≤k the product of a centered k-th power and a C^j function
vanishes below order k and has the factorial-normalized leading term at order k.
Directions may be arbitrary and may repeat. -/
theorem iteratedFDeriv_centered_pow_mul (ξ : E →L[ℝ] ℝ) (x : E) (j k : ℕ)
    (hjk : j ≤ k) {h : E → ℝ} (hh : ContDiffAt ℝ j h x) (d : Fin j → E) :
    iteratedFDeriv ℝ j (fun y => ξ (y - x) ^ k * h y) x d =
      if j = k then (k.factorial : ℝ) * (∏ i, ξ (d i)) * h x else 0 := by
  induction j generalizing k h with
  | zero =>
    cases k <;> simp [iteratedFDeriv_zero_apply]
  | succ j ih =>
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
    have hj : j ≤ k := by omega
    let L (y : E) := ξ (y - x)
    let a := d (Fin.last j)
    let c : ℝ := (k + 1 : ℕ) * ξ a
    let p (y : E) := L y ^ k * h y
    let dh (y : E) := fderiv ℝ h y a
    let q (y : E) := L y ^ (k + 1) * dh y
    have hLit (y : E) : HasFDerivAt L ξ y := by
      simpa only [L, map_sub] using ξ.hasFDerivAt.sub_const (ξ x)
    have hL : ContDiff ℝ (j + 1 : ℕ) L :=
      ξ.contDiff.comp (contDiff_id.sub contDiff_const)
    have hlow : ContDiffAt ℝ j h x := hh.of_le (by exact_mod_cast Nat.le_succ j)
    have hdh : ContDiffAt ℝ j dh x :=
      (hh.fderiv_right (by simp : (j : WithTop ℕ∞) + 1 ≤ (j + 1 : ℕ))).clm_apply contDiffAt_const
    have hp : ContDiffAt ℝ j p x := ((hL.contDiffAt.of_le (by exact_mod_cast Nat.le_succ j)).pow k).mul hlow
    have hq : ContDiffAt ℝ j q x := ((hL.contDiffAt.of_le (by exact_mod_cast Nat.le_succ j)).pow (k + 1)).mul hdh
    have he :
        (fun y => fderiv ℝ (fun z => L z ^ (k + 1) * h z) y a) =ᶠ[𝓝 x] c • p + q := by
      filter_upwards [hh.eventually (by simp)] with y hy
      have hd := (((hLit y).pow (k + 1)).mul (hy.differentiableAt (by simp)).hasFDerivAt).fderiv
      change (fderiv ℝ (fun z => L z ^ (k + 1) * h z) y) a = c * p y + q y
      change fderiv ℝ (fun z => L z ^ (k + 1) * h z) y = _ at hd
      rw [hd]
      simp [c, p, q, dh, nsmul_eq_mul, smul_eq_mul]
      ring
    have hfun : ContDiffAt ℝ (j + 1 : ℕ) (fun y => L y ^ (k + 1) * h y) x :=
      (hL.contDiffAt.pow _).mul hh
    change iteratedFDeriv ℝ (j + 1) (fun y => L y ^ (k + 1) * h y) x d = _
    rw [iteratedFDeriv_succ_directional hfun, (he.iteratedFDeriv ℝ j).eq_of_nhds,
      iteratedFDeriv_add_apply (f := c • p) (g := q) (hp.const_smul c) hq,
      iteratedFDeriv_const_smul_apply hp]
    change c * iteratedFDeriv ℝ j (fun y => ξ (y-x) ^ k * h y) x (Fin.init d) +
      iteratedFDeriv ℝ j (fun y => ξ (y-x) ^ (k+1) * dh y) x (Fin.init d) = _
    rw [ih k hj hlow, ih (k+1) (by omega) hdh]
    simp only [show j ≠ k + 1 by omega, ↓reduceIte, add_zero]
    by_cases hjk' : j = k
    · subst k
      simp only [↓reduceIte, Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, c, a,
        Fin.prod_univ_castSucc (fun i => ξ (d i)), Fin.init]
      ring
    · simp [hjk']

/-- All derivatives of order below the test power vanish at its center. -/
theorem iteratedFDeriv_centered_pow_mul_of_lt (ξ : E →L[ℝ] ℝ) (x : E) {j k : ℕ} (hjk : j < k)
    {h : E → ℝ} (hh : ContDiffAt ℝ j h x) (d : Fin j → E) :
    iteratedFDeriv ℝ j (fun y => ξ (y - x) ^ k * h y) x d = 0 := by
  simpa [hjk.ne] using iteratedFDeriv_centered_pow_mul ξ x j k hjk.le hh d

/-- The highest tested order gives the product of the covector components. -/
theorem iteratedFDeriv_centered_pow_mul_self (ξ : E →L[ℝ] ℝ) (x : E) (k : ℕ)
    {h : E → ℝ} (hh : ContDiffAt ℝ k h x) (d : Fin k → E) :
    iteratedFDeriv ℝ k (fun y => ξ (y - x) ^ k * h y) x d =
      (k.factorial : ℝ) * (∏ i, ξ (d i)) * h x := by
  simpa using iteratedFDeriv_centered_pow_mul ξ x k k le_rfl hh d

end GenericRigidity.LocalRigidity
