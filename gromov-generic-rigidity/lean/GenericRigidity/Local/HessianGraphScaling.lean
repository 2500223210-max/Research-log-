module

public import GenericRigidity.Local.HessianGraphPolynomial
public import Mathlib.Tactic.Ring

/-! Transport the model Hessian equations from the all-ones point to every point
with nonzero coordinates. -/

@[expose] public section

open MvPolynomial
open Sum (inl inr)

namespace GenericRigidity

variable {ι K : Type*} [Field K]

/-- Diagonal change of variables `X_i ↦ x_i X_i`. -/
noncomputable def scalePolynomialVariables (x : ι → K) :
    MvPolynomial ι K →+* MvPolynomial ι K :=
  eval₂Hom C (fun i => C (x i) * X i)

@[simp] theorem scalePolynomialVariables_C (x : ι → K) (c : K) :
    scalePolynomialVariables x (C c) = C c := by
  simp [scalePolynomialVariables]

@[simp] theorem scalePolynomialVariables_X (x : ι → K) (i : ι) :
    scalePolynomialVariables x (X i) = C (x i) * X i := by
  simp [scalePolynomialVariables]

theorem eval_one_scalePolynomialVariables (x : ι → K) (P : MvPolynomial ι K) :
    eval (fun _ => 1) (scalePolynomialVariables x P) = eval x P := by
  induction P using MvPolynomial.induction_on with
  | C c => simp
  | add P Q hp hq => simp [hp, hq]
  | mul_X P i hp => simp [hp]

/-- The polynomial chain rule for diagonal change of variables. -/
theorem pderiv_scalePolynomialVariables [DecidableEq ι]
    (x : ι → K) (P : MvPolynomial ι K) (i : ι) :
    pderiv i (scalePolynomialVariables x P) =
      C (x i) * scalePolynomialVariables x (pderiv i P) := by
  induction P using MvPolynomial.induction_on with
  | C c => simp
  | add P Q hp hq => simp [hp, hq, mul_add]
  | mul_X P j hp =>
    by_cases h : i = j
    · subst j
      simp [hp]
      ring
    · simp [hp, pderiv_X_of_ne (Ne.symm h)]
      ring

/-- Hessian entries at an arbitrary evaluation point. -/
noncomputable def polynomialHessianAt (x : ι → K) (P : MvPolynomial ι K) (i j : ι) : K :=
  eval x (pderiv i (pderiv j P))

theorem polynomialHessian_scale [DecidableEq ι] (x : ι → K)
    (P : MvPolynomial ι K) (i j : ι) :
    polynomialHessianAtOne (scalePolynomialVariables x P) i j =
      x i * x j * polynomialHessianAt x P i j := by
  simp only [polynomialHessianAtOne, polynomialHessianAt, pderiv_scalePolynomialVariables,
    pderiv_mul, pderiv_C, zero_mul, zero_add, map_mul, eval_C,
    eval_one_scalePolynomialVariables]
  ring

theorem scale_polynomialGraphCombination {k : ℕ} (x : HessianGraphCoord k → K)
    (p : Fin k → Fin k → K) (q r : Fin k → K) :
    scalePolynomialVariables x (polynomialGraphCombination p q r) =
      polynomialGraphCombination
        (fun a b => (x (inr false) * x (inl a) * x (inl b)) * p a b)
        (fun a => (x (inr true) * x (inl a)) * q a)
        (fun a => (x (inr false) * x (inr true) * x (inl a)) * r a) := by
  unfold polynomialGraphCombination
  simp only [map_add, map_sum]
  apply congrArg₂ (· + ·)
  · apply congrArg₂ (· + ·)
    · apply Finset.sum_congr rfl
      intro a _
      apply Finset.sum_congr rfl
      intro b _
      simp only [smul_eq_C_mul, div_eq_mul_inv, map_mul, scalePolynomialVariables_C,
        scalePolynomialVariables_X]
      ring
    · apply Finset.sum_congr rfl
      intro a _
      simp only [smul_eq_C_mul, map_mul, scalePolynomialVariables_C, scalePolynomialVariables_X]
      ring
  · apply Finset.sum_congr rfl
    intro a _
    simp only [smul_eq_C_mul, map_mul, scalePolynomialVariables_C, scalePolynomialVariables_X]
    ring

/-- At every point with nonzero coordinates, the Hessians of the model vertical
polynomials are exactly the forms solving the diagonal and weighted equations. -/
theorem polynomial_graph_hessian_span_iff_at_nonzero [NeZero (2 : K)] {k : ℕ}
    (x : HessianGraphCoord k → K) (hx : ∀ i, x i ≠ 0)
    (b : HessianGraphCoord k → HessianGraphCoord k → K)
    (hb : ∀ i j, b i j = b j i) :
    (∃ (p : Fin k → Fin k → K) (q r : Fin k → K),
      (∀ i j, p i j = p j i) ∧ (∀ i, p i i = 0) ∧
      polynomialHessianAt x (polynomialGraphCombination p q r) = b) ↔
    (∀ i, b i i = 0) ∧
      weightedHessianEntries hessianGraphWeight (fun i j => x i * x j * b i j) = 0 := by
  let b' := fun i j => x i * x j * b i j
  have hb' (i j : HessianGraphCoord k) : b' i j = b' j i := by
    simp only [b', hb i j, mul_comm (x i)]
  constructor
  · rintro ⟨p, q, r, hp, hdp, he⟩
    have hscaled : polynomialHessianAtOne
        (polynomialGraphCombination
          (fun a b => (x (inr false) * x (inl a) * x (inl b)) * p a b)
          (fun a => (x (inr true) * x (inl a)) * q a)
          (fun a => (x (inr false) * x (inr true) * x (inl a)) * r a)) = b' := by
      rw [← scale_polynomialGraphCombination]
      funext i j
      rw [polynomialHessian_scale, he]
    obtain ⟨hdiag, hweight⟩ := (polynomial_graph_hessian_span_iff b' hb').mp
      ⟨_, _, _, fun i j => by rw [hp i j]; ring, fun i => by simp [hdp i], hscaled⟩
    refine ⟨fun i => ?_, hweight⟩
    exact (mul_eq_zero.mp (hdiag i)).resolve_left (mul_ne_zero (hx i) (hx i))
  · rintro ⟨hd, hw⟩
    obtain ⟨p, q, r, hp, hdp, he⟩ := (polynomial_graph_hessian_span_iff b' hb').mpr
      ⟨fun i => by simp [b', hd i], hw⟩
    let p₀ := fun a b => p a b / (x (inr false) * x (inl a) * x (inl b))
    let q₀ := fun a => q a / (x (inr true) * x (inl a))
    let r₀ := fun a => r a / (x (inr false) * x (inr true) * x (inl a))
    refine ⟨p₀, q₀, r₀, ?_, fun i => by simp [p₀, hdp i], ?_⟩
    · intro i j
      simp only [p₀, hp i j]
      congr 1
      ring
    · have hs : scalePolynomialVariables x (polynomialGraphCombination p₀ q₀ r₀) =
          polynomialGraphCombination p q r := by
        rw [scale_polynomialGraphCombination]
        congr 1
        · funext a b
          simp [p₀, mul_div_cancel₀, hx]
        · funext a
          simp [q₀, mul_div_cancel₀, hx]
        · funext a
          simp [r₀, mul_div_cancel₀, hx]
      funext i j
      have hh := congrFun (congrFun he i) j
      rw [← hs, polynomialHessian_scale] at hh
      exact mul_left_cancel₀ (mul_ne_zero (hx i) (hx j)) hh

/-- The horizontal part of a linear combination of graph coordinates. -/
noncomputable def polynomialGraphHorizontal [Fintype ι] (a : ι → K) : MvPolynomial ι K :=
  ∑ i, C (a i) * X i

private theorem pderiv_polynomialGraphHorizontal [Fintype ι] [DecidableEq ι]
    (a : ι → K) (i : ι) :
    pderiv i (polynomialGraphHorizontal a) = C (a i) := by
  simp only [polynomialGraphHorizontal, map_sum]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [pderiv_X_of_ne hj]
  · simp

/-- Matching the first and second rows of the model graph is equivalent to the
diagonal and weighted Hessian equations, with no restriction on the first rows. -/
theorem polynomial_graph_derivative_span_iff_at_nonzero [NeZero (2 : K)] {k : ℕ}
    (x : HessianGraphCoord k → K) (hx : ∀ i, x i ≠ 0)
    (v : HessianGraphCoord k → K) (b : HessianGraphCoord k → HessianGraphCoord k → K)
    (hb : ∀ i j, b i j = b j i) :
    (∃ (a : HessianGraphCoord k → K) (p : Fin k → Fin k → K) (q r : Fin k → K),
      (∀ i j, p i j = p j i) ∧ (∀ i, p i i = 0) ∧
      (∀ i, eval x (pderiv i (polynomialGraphHorizontal a + polynomialGraphCombination p q r)) =
        v i) ∧
      polynomialHessianAt x (polynomialGraphHorizontal a + polynomialGraphCombination p q r) = b) ↔
    (∀ i, b i i = 0) ∧
      weightedHessianEntries hessianGraphWeight (fun i j => x i * x j * b i j) = 0 := by
  have hessian (a : HessianGraphCoord k → K) (P : MvPolynomial (HessianGraphCoord k) K) :
      polynomialHessianAt x (polynomialGraphHorizontal a + P) = polynomialHessianAt x P := by
    funext i j
    simp [polynomialHessianAt, pderiv_polynomialGraphHorizontal]
  constructor
  · rintro ⟨a, p, q, r, hp, hdp, _, hh⟩
    rw [hessian] at hh
    exact (polynomial_graph_hessian_span_iff_at_nonzero x hx b hb).mp ⟨p, q, r, hp, hdp, hh⟩
  · intro h
    obtain ⟨p, q, r, hp, hdp, hh⟩ :=
      (polynomial_graph_hessian_span_iff_at_nonzero x hx b hb).mpr h
    let a (i : HessianGraphCoord k) :=
      v i - eval x (pderiv i (polynomialGraphCombination p q r))
    refine ⟨a, p, q, r, hp, hdp, ?_, (hessian a _).trans hh⟩
    intro i
    simp [pderiv_polynomialGraphHorizontal, a]

end GenericRigidity
