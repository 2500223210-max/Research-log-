module

public import GenericRigidity.Jets.SmoothJet
public import GenericRigidity.Jets.Truncation

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial
open scoped ContDiff

variable {n q s t : ℕ}

/-- Formal total derivative on the ordinary finite jet coordinates.
The next jet level supplies precisely the shifted coordinate in the chain rule. -/
noncomputable def totalDerivative (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) :
    MvPolynomial (JetVariable n q (s + 1)) ℝ :=
  ∑ v : JetVariable n q s,
    rename (includeJetVariable (Nat.le_succ s)) (pderiv v P) * X (shiftJetVariable i v)

@[simp] theorem totalDerivative_C (i : Fin n) (a : ℝ) :
    totalDerivative (q := q) (s := s) i (C a) = 0 := by
  simp [totalDerivative]

@[simp] theorem totalDerivative_X (i : Fin n) (v : JetVariable n q s) :
    totalDerivative i (X v) = X (shiftJetVariable i v) := by
  classical
  simp [totalDerivative, pderiv_X, Pi.single_apply]

theorem totalDerivative_add (i : Fin n) (P Q : MvPolynomial (JetVariable n q s) ℝ) :
    totalDerivative i (P + Q) = totalDerivative i P + totalDerivative i Q := by
  simp [totalDerivative, add_mul, Finset.sum_add_distrib]

theorem totalDerivative_mul (i : Fin n) (P Q : MvPolynomial (JetVariable n q s) ℝ) :
    totalDerivative i (P * Q) =
      totalDerivative i P * rename (includeJetVariable (Nat.le_succ s)) Q +
      rename (includeJetVariable (Nat.le_succ s)) P * totalDerivative i Q := by
  simp only [totalDerivative, pderiv_mul, map_add, map_mul, add_mul,
    Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum]
  congr 1 <;> apply Finset.sum_congr rfl <;> intro v _ <;> ring

/-- The numerical chain-rule expression at an arbitrary input jet. -/
theorem eval_totalDerivative (i : Fin n) (P : MvPolynomial (JetVariable n q s) ℝ)
    (u : JetVariable n q (s + 1) → ℝ) :
    eval u (totalDerivative i P) =
      ∑ v : JetVariable n q s,
        eval (u ∘ includeJetVariable (Nat.le_succ s)) (pderiv v P) *
          u (shiftJetVariable i v) := by
  simp [totalDerivative, eval_rename]

section Composition

variable {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E]

omit [Fintype ι] in
/-- A polynomial in a smooth scalar family is smooth. -/
theorem contDiff_eval_family (P : MvPolynomial ι ℝ)
    (f : ι → E → ℝ) (hf : ∀ i, ContDiff ℝ ∞ (f i)) :
    ContDiff ℝ ∞ (fun y => eval (fun i => f i y) P) := by
  induction P using MvPolynomial.induction_on with
  | C a => simpa only [eval_C] using
      (contDiff_const (c := a) : ContDiff ℝ ∞ (fun _ : E => a))
  | add P Q hp hq => simpa only [map_add] using hp.add hq
  | mul_X P i hp => simpa only [map_mul, eval_X] using hp.mul (hf i)

omit [Fintype ι] in
/-- Evaluation of any polynomial in a differentiable family is differentiable. -/
theorem differentiableAt_eval_family (P : MvPolynomial ι ℝ)
    (f : ι → E → ℝ) (x : E) (hf : ∀ i, DifferentiableAt ℝ (f i) x) :
    DifferentiableAt ℝ (fun y => eval (fun i => f i y) P) x := by
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq => simpa only [map_add] using hp.fun_add hq
  | mul_X P i hp => simpa only [map_mul, eval_X] using hp.fun_mul (hf i)

/-- The ordinary multivariate chain rule, stated with the actual Fréchet derivative. -/
theorem fderiv_eval_family (P : MvPolynomial ι ℝ)
    (f : ι → E → ℝ) (x v : E) (hf : ∀ i, DifferentiableAt ℝ (f i) x) :
    fderiv ℝ (fun y => eval (fun i => f i y) P) x v =
      ∑ i : ι, eval (fun j => f j x) (pderiv i P) * fderiv ℝ (f i) x v := by
  classical
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq =>
    simp only [map_add]
    rw [fderiv_fun_add (differentiableAt_eval_family P f x hf)
      (differentiableAt_eval_family Q f x hf)]
    simp only [add_apply, hp, hq, add_mul, Finset.sum_add_distrib]
  | mul_X P j hp =>
    simp only [map_mul, eval_X, pderiv_mul, map_add, pderiv_X]
    rw [fderiv_fun_mul (differentiableAt_eval_family P f x hf) (hf j)]
    simp [hp, Pi.single_apply, mul_add, Finset.sum_add_distrib,
      Finset.mul_sum, mul_comm, mul_left_comm, add_comm]

end Composition

/-- Polynomial functions of the finite jet of a smooth map are smooth functions
of the source point. -/
theorem contDiff_eval_jetAt (P : MvPolynomial (JetVariable n q s) ℝ)
    {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (fun x => eval (Function.uncurry (jetAt s f x)) P) := by
  apply contDiff_eval_family P (fun v x => jetAt s f x v.1 v.2)
  intro v
  exact contDiff_coordinatePartials ((contDiff_pi.mp hf) v.1) _

/-- The formal total derivative is the actual derivative of the evaluated jet
polynomial. The normalization is that of ordinary, rather than divided, derivatives. -/
theorem totalDerivative_eq_fderiv_jetAt (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ)
    {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt (s + 1) f x)) (totalDerivative i P) =
      fderiv ℝ (fun y => eval (Function.uncurry (jetAt s f y)) P) x (Pi.single i 1) := by
  have hd (v : JetVariable n q s) :
      DifferentiableAt ℝ (fun y => jetAt s f y v.1 v.2) x :=
    (contDiff_coordinatePartials ((contDiff_pi.mp hf) v.1) _).differentiable (by simp) x
  have hc := fderiv_eval_family P (fun v y => jetAt s f y v.1 v.2) x (Pi.single i 1) hd
  rw [eval_totalDerivative, jetAt_includeVariable]
  calc
    _ = ∑ v : JetVariable n q s,
        eval (Function.uncurry (jetAt s f x)) (pderiv v P) *
          fderiv ℝ (fun y => jetAt s f y v.1 v.2) x (Pi.single i 1) := by
      apply Finset.sum_congr rfl
      intro v _
      congr 1
      exact (jetAt_coordinate_shift hf x v.1 v.2 i (shiftJetVariable i v).2.property).symm
    _ = _ := by simpa only [Function.uncurry_def] using hc.symm

/-- Nonvanishing of a polynomial in a smooth map jet is an open condition on the source. -/
theorem isOpen_nonzero_eval_jetAt (P : MvPolynomial (JetVariable n q s) ℝ)
    {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiff ℝ ∞ f) :
    IsOpen {x | eval (Function.uncurry (jetAt s f x)) P ≠ 0} :=
  isOpen_ne_fun (contDiff_eval_jetAt P hf).continuous continuous_const

end GenericRigidity.Jets
