module

public import GenericRigidity.Exceptional.AlgebraicChartDimension
public import GenericRigidity.Exceptional.HighestOrderBlock
public import GenericRigidity.Exceptional.RawCriticalDimension
public import Mathlib.LinearAlgebra.Matrix.Adjugate

/-! Polynomial coordinates on a fixed invertible highest-column minor chart. -/

@[expose] public section

namespace GenericRigidity.Exceptional

open MvPolynomial Set GenericRigidity.Jets
open scoped BigOperators Matrix

local notation "Coord" => fun n q s => Fin q × JetIndex n s
local notation "Poly" => fun k => Polynomial (MvPolynomial (Fin k) ℝ)

variable {n q s k : ℕ} {J : Type*}

/-- Delete the high unknowns, keeping the distinguished scalar as the polynomial
variable and all free coordinates as multivariate coefficients. -/
noncomputable def eliminationCoordinate (e : J ≃ Fin k ⊕ Option (Fin n)) (w : J) : Poly k :=
  match e w with
  | .inl i => Polynomial.C (X i)
  | .inr none => Polynomial.X
  | .inr (some _) => 0

noncomputable def eliminationSpecialize (e : J ≃ Fin k ⊕ Option (Fin n)) :
    MvPolynomial J ℝ →+* Poly k :=
  eval₂Hom (Polynomial.C.comp C) (eliminationCoordinate e)

noncomputable def eliminationEval (e : J ≃ Fin k ⊕ Option (Fin n)) (z : J → ℝ) :
    Poly k →+* ℝ :=
  Polynomial.eval₂RingHom (eval fun j => z (e.symm (.inl j))) (z (e.symm (.inr none)))

theorem eliminationEval_eq_chartPolynomialValue (e : J ≃ Fin k ⊕ Option (Fin n))
    (z : J → ℝ) (P : Poly k) :
    eliminationEval e z P = chartPolynomialValue (fun i => z (e.symm (.inl i)))
      (z (e.symm (.inr none))) P := by
  rfl

/-- On polynomials omitting the high coordinates, specialization loses no values. -/
theorem eliminationEval_specialize (e : J ≃ Fin k ⊕ Option (Fin n)) (z : J → ℝ)
    (P : MvPolynomial J ℝ) (hvars : ∀ j, e.symm (.inr (some j)) ∉ P.vars) :
    eliminationEval e z (eliminationSpecialize e P) = eval z P := by
  change ((eliminationEval e z).comp (eliminationSpecialize e)) P = _
  apply hom_congr_vars _ _ rfl
  · ext r
    simp [eliminationSpecialize, eliminationEval]
  · intro w hw _
    obtain ⟨l, rfl⟩ := e.symm.surjective w
    cases l with
    | inl j => simp [eliminationEval, eliminationSpecialize, eliminationCoordinate]
    | inr j =>
      cases j with
      | none => simp [eliminationEval, eliminationSpecialize, eliminationCoordinate]
      | some j => exact (hvars j hw).elim

/-- The specialized univariate derivative is the partial in the distinguished scalar.
The identity also holds for polynomials that do use eliminated coordinates. -/
theorem derivative_eliminationSpecialize (e : J ≃ Fin k ⊕ Option (Fin n))
    (P : MvPolynomial J ℝ) :
    (eliminationSpecialize e P).derivative =
      eliminationSpecialize e (pderiv (e.symm (.inr none)) P) := by
  classical
  induction P using MvPolynomial.induction_on with
  | C c => simp [eliminationSpecialize]
  | add P Q hP hQ => simp [hP, hQ]
  | mul_X P w hP =>
    rw [map_mul, Polynomial.derivative_mul, hP, pderiv_mul, map_add, map_mul, map_mul]
    congr 1
    congr 1
    obtain ⟨l, rfl⟩ := e.symm.surjective w
    cases l with
    | inl j => simp [eliminationCoordinate, eliminationSpecialize]
    | inr j => cases j <;> simp [eliminationCoordinate, eliminationSpecialize]

/-- Coefficient matrix of the actual total derivatives in the selected high unknowns. -/
noncomputable def eliminationMatrix (e : Coord n q (s + 1) ≃ Fin k ⊕ Option (Fin n))
    (R : MvPolynomial (Coord n q s) ℝ) : Matrix (Fin n) (Fin n) (Poly k) :=
  fun i j => ∑ w, if e (nextJetVariable i w) = .inr (some j) then
    eliminationSpecialize e (rename liftJetVariable (pderiv w R)) else 0

/-- The constant term in the high unknowns in each prolonged equation. -/
noncomputable def eliminationConstant (e : Coord n q (s + 1) ≃ Fin k ⊕ Option (Fin n))
    (R : MvPolynomial (Coord n q s) ℝ) (i : Fin n) : Poly k :=
  eliminationSpecialize e (totalDerivative i R)

/-- Each coordinate is its specialization plus the one indicated high coordinate
when applicable. -/
theorem eliminationCoordinate_decomposition (e : J ≃ Fin k ⊕ Option (Fin n))
    (z : J → ℝ) (w : J) :
    z w = eliminationEval e z (eliminationCoordinate e w) +
      ∑ j : Fin n, if e w = .inr (some j) then z (e.symm (.inr (some j))) else 0 := by
  classical
  obtain ⟨l, rfl⟩ := e.symm.surjective w
  cases l with
  | inl j => simp [eliminationEval, eliminationCoordinate]
  | inr j => cases j <;> simp [eliminationEval, eliminationCoordinate]

/-- Evaluated prolonged equations split into the constant part and a square
linear system in the selected high coordinates. All its coefficients are actual
polynomials in the k base coordinates and the distinguished scalar. -/
theorem totalDerivative_elimination_affine {R : MvPolynomial (Coord n q s) ℝ}
    {a : Fin q} {t : ℕ}
    (e : Coord n q (s + 1) ≃ Fin k ⊕ Option (Fin n))
    (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ t)
    (hhigh : ∀ j, (e.symm (.inr (some j))).1 = a ∧ (e.symm (.inr (some j))).2.val.degree = t + 1)
    (z : Coord n q (s + 1) → ℝ) (i : Fin n) :
    eval z (totalDerivative i R) = eliminationEval e z (eliminationConstant e R i) +
      ∑ j, eliminationEval e z (eliminationMatrix e R i j) * z (e.symm (.inr (some j))) := by
  classical
  let P := fun w : Coord n q s => rename liftJetVariable (pderiv w R)
  have hc (w : Coord n q s) : eliminationEval e z (eliminationSpecialize e (P w)) = eval z (P w) :=
    eliminationEval_specialize e z _ fun j => notMem_vars_lift_of_maximal
      (fun v hv => hmax v (vars_pderiv_subset R w hv)) _ (hhigh j).1 (hhigh j).2
  change eval z (∑ w, P w * X (nextJetVariable i w)) = _
  calc
    _ = ∑ w, eval z (P w) *
        (eliminationEval e z (eliminationCoordinate e (nextJetVariable i w)) +
         ∑ j, if e (nextJetVariable i w) = .inr (some j) then z (e.symm (.inr (some j))) else 0) := by
      rw [map_sum]
      apply Finset.sum_congr rfl
      intro w _
      rw [map_mul, eval_X, ← eliminationCoordinate_decomposition]
    _ = (∑ w, eval z (P w) * eliminationEval e z (eliminationCoordinate e (nextJetVariable i w))) +
        ∑ j : Fin n, ∑ w, if e (nextJetVariable i w) = .inr (some j) then
          eval z (P w) * z (e.symm (.inr (some j))) else 0 := by
      simp_rw [mul_add, Finset.mul_sum, mul_ite, mul_zero]
      rw [Finset.sum_add_distrib, Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
    _ = _ := by
      congr 1
      · change _ = eliminationEval e z (eliminationSpecialize e (∑ w, P w * X (nextJetVariable i w)))
        simp only [map_sum, map_mul, hc, show ∀ w, eliminationSpecialize e (X w) = eliminationCoordinate e w
          from fun w => eval₂Hom_X' _ _ _]
      · apply Finset.sum_congr rfl
        intro j _
        rw [eliminationMatrix, map_sum, Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro w _
        split_ifs <;> simp [← hc w, P]

/-- Rational numerator for each high variable, expressed via Cramer's rule in the
polynomial coefficient ring. Its denominator is the same chosen minor determinant. -/
noncomputable def highNumerator (e : Coord n q (s + 1) ≃ Fin k ⊕ Option (Fin n))
    (R : MvPolynomial (Coord n q s) ℝ) (j : Fin n) : Poly k :=
  ((eliminationMatrix e R).updateCol j (fun i => -eliminationConstant e R i)).det

/-- Cramer's numerator identity is polynomial and does not itself need a nonzero
determinant. The patch imposes that condition when it divides by this determinant. -/
theorem highNumerator_identity {R : MvPolynomial (Coord n q s) ℝ}
    {a : Fin q} {t : ℕ} (e : Coord n q (s + 1) ≃ Fin k ⊕ Option (Fin n))
    (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ t)
    (hhigh : ∀ j, (e.symm (.inr (some j))).1 = a ∧ (e.symm (.inr (some j))).2.val.degree = t + 1)
    (z : Coord n q (s + 1) → ℝ) (hz : ∀ i, eval z (totalDerivative i R) = 0) (j : Fin n) :
    z (e.symm (.inr (some j))) * eliminationEval e z (eliminationMatrix e R).det =
      eliminationEval e z (highNumerator e R j) := by
  classical
  let φ := eliminationEval e z
  let A := (eliminationMatrix e R).map φ
  let y := fun l : Fin n => z (e.symm (.inr (some l)))
  let b := fun i => -φ (eliminationConstant e R i)
  have hlin : A *ᵥ y = b := by
    funext i
    have h := totalDerivative_elimination_affine e hmax hhigh z i
    rw [hz i] at h
    exact eq_neg_of_add_eq_zero_right h.symm
  have hdet : A.det • y = A.adjugate *ᵥ b := by
    rw [← hlin, Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec]
  have hj := congrFun hdet j
  rw [← Matrix.cramer_eq_adjugate_mulVec, Matrix.cramer_apply] at hj
  rw [RingHom.map_det, highNumerator, RingHom.map_det]
  change _ = (Matrix.map _ _).det
  rw [Matrix.map_updateCol]
  simpa [A, y, b, φ, mul_comm, Function.comp_def] using hj

/-- Numerical value of a selected column matrix entry, for the minor-cover theorem. -/
theorem eliminationEval_matrix_entry {R : MvPolynomial (Coord n q s) ℝ}
    {a : Fin q} {t : ℕ} (e : Coord n q (s + 1) ≃ Fin k ⊕ Option (Fin n))
    (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ t)
    (hhigh : ∀ j, (e.symm (.inr (some j))).1 = a ∧ (e.symm (.inr (some j))).2.val.degree = t + 1)
    (z : Coord n q (s + 1) → ℝ) (i j : Fin n) :
    eliminationEval e z (eliminationMatrix e R i j) = ∑ w,
      if nextJetVariable i w = e.symm (.inr (some j)) then eval z (rename liftJetVariable (pderiv w R))
      else 0 := by
  classical
  rw [eliminationMatrix, map_sum]
  apply Finset.sum_congr rfl
  intro w _
  by_cases hw : nextJetVariable i w = e.symm (.inr (some j))
  · have he := e.eq_symm_apply.mp hw
    rw [ite_eq_left he, ite_eq_left hw]
    exact eliminationEval_specialize e z _ fun l => notMem_vars_lift_of_maximal
      (fun v hv => hmax v (vars_pderiv_subset R w hv)) _ (hhigh l).1 (hhigh l).2
  · have he := fun h => hw (e.eq_symm_apply.mpr h)
    rw [ite_eq_right he, ite_eq_right hw, map_zero]

/-- The nonzero-minor part of the raw critical fiber for the chosen labels. -/
noncomputable def eliminationPatch (e : Coord n q (s + 1) ≃ Fin k ⊕ Option (Fin n))
    (R : MvPolynomial (Coord n q s) ℝ) (a : Fin q) (α : JetIndex n s) : Set (Coord n q (s + 1) → ℝ) :=
  {z | z ∈ rawCriticalFiber R (pderiv (a, α) R) ∧ eliminationEval e z (eliminationMatrix e R).det ≠ 0}

/-- Actual rational presentation of every ambient coordinate on a critical minor
patch. Its simple-root witness is the same selected partial as in the descent. -/
noncomputable def eliminationRationalChart {R : MvPolynomial (Coord n q s) ℝ}
    {a : Fin q} (α : JetIndex n s) (e : Coord n q (s + 1) ≃ Fin k ⊕ Option (Fin n))
    (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree)
    (hscalar : e (liftJetVariable (a, α)) = .inr none)
    (hhigh : ∀ j, (e.symm (.inr (some j))).1 = a ∧
      (e.symm (.inr (some j))).2.val.degree = α.val.degree + 1) :
    AlgebraicRationalChart k (eliminationPatch e R a α) := by
  classical
  let Q := eliminationSpecialize e (rename liftJetVariable R)
  let N := fun w => match e w with
    | .inr (some j) => highNumerator e R j
    | _ => eliminationCoordinate e w
  let D := fun w => match e w with
    | .inr (some _) => (eliminationMatrix e R).det
    | _ => 1
  have hc (z : Coord n q (s + 1) → ℝ) : eliminationEval e z Q = eval z (rename liftJetVariable R) :=
    eliminationEval_specialize e z _ fun j => notMem_vars_lift_of_maximal hmax _ (hhigh j).1 (hhigh j).2
  have hscalar' : e.symm (.inr none) = liftJetVariable (a, α) := (e.eq_symm_apply.mpr hscalar).symm
  have hinj : Function.Injective (liftJetVariable (n := n) (q := q) (s := s)) := by
    rintro ⟨a', b⟩ ⟨c, d⟩ he
    exact Prod.ext (congrArg (fun k : Coord n q (s + 1) => k.1) he)
      (Subtype.ext (congrArg (fun k : Coord n q (s + 1) => k.2.val) he))
  refine { b := fun z i => z.val (e.symm (.inl i)), u := fun z => z.val (e.symm (.inr none)),
           Q := Q, N := N, D := D, equation := ?_, simple := ?_, denominator := ?_, coordinate := ?_ }
  · intro z
    rw [← eliminationEval_eq_chartPolynomialValue, hc]
    exact z.property.1.1
  · intro z
    rw [← eliminationEval_eq_chartPolynomialValue, show Q = _ from rfl,
      derivative_eliminationSpecialize, hscalar', pderiv_rename hinj]
    rw [eliminationEval_specialize e z.val _ (fun j => notMem_vars_lift_of_maximal
      (fun w hw => hmax w (vars_pderiv_subset R (a, α) hw)) _ (hhigh j).1 (hhigh j).2)]
    exact z.property.1.2.1
  · intro z w
    rw [← eliminationEval_eq_chartPolynomialValue]
    obtain ⟨l, rfl⟩ := e.symm.surjective w
    cases l with
    | inl j => simp [D]
    | inr j => cases j <;> simp [D, z.property.2]
  · intro z w
    simp only [← eliminationEval_eq_chartPolynomialValue]
    obtain ⟨l, rfl⟩ := e.symm.surjective w
    cases l with
    | inl j => simp [N, D, eliminationCoordinate, eliminationEval]
    | inr j =>
      cases j with
      | none => simp [N, D, eliminationCoordinate, eliminationEval]
      | some j =>
        simpa [N, D] using highNumerator_identity e hmax hhigh z.val z.property.1.2.2 j

end GenericRigidity.Exceptional
