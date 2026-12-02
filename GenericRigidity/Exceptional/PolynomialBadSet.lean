module

public import GenericRigidity.Exceptional.PolynomialDescent
public import GenericRigidity.Exceptional.TotalDerivative
public import GenericRigidity.Exceptional.DenseNonvanishing

/-! # Closed exceptional fibers from an actual polynomial descent

The closure is taken in the finite ordinary jet fiber, not in the source manifold.
The fixed-map density conclusion uses the proved total-derivative identity.
Dimension bounds for the closures and density of avoiding maps are separate results.
-/

@[expose] public section

open Set MvPolynomial
open scoped Manifold ContDiff

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

variable {n q s : ℕ}

/-- The closed critical-zero fiber associated with two successive descent polynomials. -/
noncomputable def criticalBadFiber
    (R S : MvPolynomial (Fin q × JetIndex n s) ℝ) :
    Set ((Fin q × JetIndex n (s + 1)) → ℝ) :=
  closure {z | eval z (rename liftJetVariable R) = 0 ∧
    eval z (rename liftJetVariable S) ≠ 0 ∧ ∀ i, eval z (totalDerivative i R) = 0}

theorem isClosed_criticalBadFiber (R S : MvPolynomial (Fin q × JetIndex n s) ℝ) :
    IsClosed (criticalBadFiber R S) := isClosed_closure

/-- Evaluation after lifting the polynomial to the next order simply forgets the new jet layer. -/
theorem eval_lift_jetAt (R : MvPolynomial (Fin q × JetIndex n s) ℝ)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt (s + 1) f x)) (rename liftJetVariable R) =
      eval (Function.uncurry (jetAt s f x)) R := by
  rw [eval_rename]
  rfl

/-- Avoidance of the actual closed polynomial fibers forces the first polynomial
to be nonzero densely on an open coordinate domain. Only local smoothness is required. -/
theorem subset_closure_nonzero_of_polynomial_avoidance
    {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ℕ)
    {a : ℝ} (ha : a ≠ 0) (hend : r m = C a)
    (havoid : ∀ j < m, ∀ x ∈ U,
      Function.uncurry (jetAt (s + 1) f x) ∉ criticalBadFiber (r j) (r (j + 1))) :
    U ⊆ closure (U ∩ {x | eval (Function.uncurry (jetAt s f x)) (r 0) ≠ 0}) := by
  apply subset_closure_nonzero_of_critical_chain (E := Fin n → ℝ) (m := m)
    (r := fun j x => eval (Function.uncurry (jetAt s f x)) (r j)) hU
  · intro x _
    simpa [hend] using ha
  · intro j hj x hx hz hd
    by_contra hn
    apply havoid j hj x hx
    apply subset_closure
    refine ⟨?_, ?_, ?_⟩
    · simpa only [eval_lift_jetAt] using hz
    · simpa only [eval_lift_jetAt] using hn
    · intro i
      rw [← fderiv_eval_jetAt_single_on hU hf (r j) hx i]
      rw [mfderiv_eq_fderiv] at hd
      have h := congrArg (fun L => L ((NormedSpace.fromTangentSpace (𝕜 := ℝ) x).symm
        (Pi.single i 1))) hd
      apply (NormedSpace.fromTangentSpace (𝕜 := ℝ)
        (eval (Function.uncurry (jetAt s f x)) (r j))).symm.injective
      simpa only [ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_coe,
        ContinuousLinearEquiv.apply_symm_apply, zero_apply, map_zero] using h

/-- Every nonzero ordinary-jet polynomial supplies a finite family of explicitly closed
critical fibers with the density implication. The derivative choices are retained for the
separate highest-order rank calculation. No codimension claim is part of this theorem. -/
theorem exists_polynomial_avoidance_chain
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (hR : R ≠ 0) :
    ∃ m ≤ R.totalDegree, ∃ r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ,
      r 0 = R ∧ (∃ a : ℝ, a ≠ 0 ∧ r m = C a) ∧
      (∀ j < m, ∃ i ∈ (r j).vars,
        (∀ w ∈ (r j).vars, w.1 = i.1 → order w.2.val ≤ order i.2.val) ∧
        r (j + 1) = pderiv i (r j) ∧ r (j + 1) ≠ 0 ∧
        (r (j + 1)).totalDegree < (r j).totalDegree) ∧
      ∀ (f : (Fin n → ℝ) → Fin q → ℝ) (U : Set (Fin n → ℝ)),
        IsOpen U → ContDiffOn ℝ ∞ f U →
        (∀ j < m, ∀ x ∈ U,
          Function.uncurry (jetAt (s + 1) f x) ∉ criticalBadFiber (r j) (r (j + 1))) →
        U ⊆ closure (U ∩ {x | eval (Function.uncurry (jetAt s f x)) R ≠ 0}) := by
  obtain ⟨m, hm, r, hr, hend, hstep⟩ := exists_polynomial_descent
    (fun z : Fin q × JetIndex n s => z.1) (fun z => order z.2.val) R hR
  refine ⟨m, hm, r, hr, hend, hstep, ?_⟩
  intro f U hU hf hav
  obtain ⟨a, ha, hlast⟩ := hend
  simpa only [hr] using subset_closure_nonzero_of_polynomial_avoidance hU hf r m ha hlast hav

end GenericRigidity.Exceptional
