module

public import GenericRigidity.Exceptional.HighestOrderBlock
public import GenericRigidity.Exceptional.PolynomialBadSet
public import GenericRigidity.Exceptional.RegularFiberDimension

/-! Hausdorff dimension of the raw critical sets before taking their fiber closures. -/

@[expose] public section

open Set MeasureTheory Module MvPolynomial
open scoped ContDiff ENNReal

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

variable {n q s : ℕ}

local notation "V" => fun n q s => Fin q × JetIndex n s

/-- The locally closed set of regular critical jets inside the paper's closure. -/
noncomputable def rawCriticalFiber (R S : MvPolynomial (V n q s) ℝ) :
    Set (V n q (s + 1) → ℝ) :=
  {z | eval z (rename liftJetVariable R) = 0 ∧ eval z (rename liftJetVariable S) ≠ 0 ∧
    ∀ i, eval z (totalDerivative i R) = 0}

theorem closure_rawCriticalFiber (R S : MvPolynomial (V n q s) ℝ) :
    closure (rawCriticalFiber R S) = criticalBadFiber R S := rfl

/-- The raw set has the expected Hausdorff-dimension bound. This estimate applies
where the chosen partial is nonzero, before taking any closure. -/
theorem dimH_rawCriticalFiber_pderiv_le {R : MvPolynomial (V n q s) ℝ} {a : Fin q}
    (α : JetIndex n s) (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree) :
    dimH (rawCriticalFiber R (pderiv (a, α) R)) ≤
      (q * (n + (s + 1)).choose n - (n + 1) : ℕ) := by
  have h := dimH_regular_level_le (f := prolongedEquation R)
    (S := rawCriticalFiber R (pderiv (a, α) R)) (b := 0)
    (fun z hz => Prod.ext hz.1 (funext (fun i => hz.2.2 i)))
    (fun _ _ => (contDiff_prolongedEquation R).contDiffAt.of_le (by simp))
    (fun z hz => fderiv_prolongedEquation_surjective α hmax z hz.2.1)
  simpa only [Module.finrank_fintype_fun_eq_card, Fintype.card_prod, Fintype.card_fin,
    card_jetIndex, Module.finrank_prod, Module.finrank_self, Nat.add_comm 1 n] using h

/-- Every nonterminal step produced by PolynomialDescent satisfies the raw-set bound. -/
theorem dimH_rawCriticalFiber_of_descent_step {R S : MvPolynomial (V n q s) ℝ}
    (hstep : ∃ i ∈ R.vars, (∀ w ∈ R.vars, w.1 = i.1 → order w.2.val ≤ order i.2.val) ∧
      S = pderiv i R ∧ S ≠ 0 ∧ S.totalDegree < R.totalDegree) :
    dimH (rawCriticalFiber R S) ≤ (q * (n + (s + 1)).choose n - (n + 1) : ℕ) := by
  obtain ⟨⟨a, α⟩, _, hmax, rfl, _, _⟩ := hstep
  exact dimH_rawCriticalFiber_pderiv_le α hmax

end GenericRigidity.Exceptional
