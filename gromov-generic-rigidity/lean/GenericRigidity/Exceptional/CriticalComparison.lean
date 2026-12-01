module

public import GenericRigidity.Exceptional.PolynomialBadSet
public import GenericRigidity.Jets.PolynomialAvoidance

/-! # Identifying the two closed critical jet fibers -/

@[expose] public section
namespace GenericRigidity.Exceptional
open MvPolynomial Set
open GenericRigidity.Jets

variable {n q s : ℕ}

/-- Packing the component and derivative index gives the ordinary jet fiber
used by polynomial evaluation and preserves its finite product topology. -/
noncomputable def packOrdinaryJet (n q s : ℕ) :
    OrdinaryJet n q s ≃L[ℝ] (JetVariable n q s → ℝ) where
  toFun := Function.uncurry
  invFun := Function.curry
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  continuous_toFun := continuous_pi fun v => (continuous_apply v.2).comp (continuous_apply v.1)
  continuous_invFun := continuous_pi fun a => continuous_pi fun α => continuous_apply (a, α)

/-- Both constructions include the low-order jet layer in the same variables. -/
theorem liftJetVariable_eq_include :
    liftJetVariable (n := n) (q := q) (s := s) = Jets.includeJetVariable (Nat.le_succ s) := rfl

/-- Both constructions differentiate along the same coordinate direction. -/
theorem nextJetVariable_eq_shift (i : Fin n) :
    nextJetVariable (q := q) (s := s) i = Jets.shiftJetVariable i := rfl

/-- Formal total derivatives in the two polynomial descents agree as polynomials. -/
theorem totalDerivative_eq_jets (i : Fin n) (P : MvPolynomial (JetVariable n q s) ℝ) :
    Exceptional.totalDerivative i P = Jets.totalDerivative i P := rfl

/-- Euclidean closure commutes with the identification because the two sets
already use the same ambient ordinary jet coordinate type. -/
theorem criticalBadFiber_eq_closedCriticalJetSet (P Q : MvPolynomial (JetVariable n q s) ℝ) :
    criticalBadFiber P Q = Jets.closedCriticalJetSet P Q := by
  unfold criticalBadFiber Jets.closedCriticalJetSet
  simp only [eval_rename, liftJetVariable_eq_include, totalDerivative_eq_jets]

/-- The finite unions of closed fibers agree along any polynomial chain. -/
theorem critical_union_eq_closedCriticalJetSet_union
    (R : ℕ → MvPolynomial (JetVariable n q s) ℝ) (m : ℕ) :
    (⋃ j : Fin m, criticalBadFiber (R j) (R (j.val + 1))) =
      ⋃ j : Fin m, Jets.closedCriticalJetSet (R j) (R (j.val + 1)) := by
  simp only [criticalBadFiber_eq_closedCriticalJetSet]

end GenericRigidity.Exceptional
