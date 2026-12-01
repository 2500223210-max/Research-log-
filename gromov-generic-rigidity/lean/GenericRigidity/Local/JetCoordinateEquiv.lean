module

public import GenericRigidity.Jets.Taylor
public import GenericRigidity.Jets.Ordinary

/-! # Reindexing the two finite-jet coordinate representations -/

@[expose] public section

namespace GenericRigidity.LocalRigidity

variable {n q s : ℕ}

/-- The bounded functions and bounded finitely supported functions are the same indices. -/
noncomputable def ordinaryIndexEquiv (n s : ℕ) : Jets.Ordinary.MultiIndex n s ≃ Jets.JetIndex n s where
  toFun α := ⟨Jets.Ordinary.exponent α, by
    simpa [Jets.order, Finsupp.sum_fintype, Jets.Ordinary.exponent] using α.property⟩
  invFun α := ⟨fun i => α.val i, by simpa [Jets.order, Finsupp.sum_fintype] using α.property⟩
  left_inv _ := rfl
  right_inv α := by apply Subtype.ext; ext; rfl

/-- Reindex the scalar derivative coordinates of each target component. -/
noncomputable def ordinaryJetEquiv (n q s : ℕ) :
    Jets.Ordinary.OrdinaryJet n q s ≃L[ℝ] Jets.OrdinaryJet n q s where
  toFun J := fun a α => J a ((ordinaryIndexEquiv n s).symm α)
  invFun J := fun a α => J a (ordinaryIndexEquiv n s α)
  left_inv J := by funext a α; simp
  right_inv J := by funext a α; simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  continuous_toFun := continuous_pi fun a => continuous_pi fun α =>
    (continuous_apply ((ordinaryIndexEquiv n s).symm α)).comp (continuous_apply a)
  continuous_invFun := continuous_pi fun a => continuous_pi fun α =>
    (continuous_apply (ordinaryIndexEquiv n s α)).comp (continuous_apply a)

@[simp] theorem ordinaryJetEquiv_apply_index (J : Jets.Ordinary.OrdinaryJet n q s)
    (a : Fin q) (α : Jets.Ordinary.MultiIndex n s) :
    ordinaryJetEquiv n q s J a (ordinaryIndexEquiv n s α) = J a α := by
  change J a ((ordinaryIndexEquiv n s).symm (ordinaryIndexEquiv n s α)) = _
  rw [Equiv.symm_apply_apply]

@[simp] theorem multiFactorial_ordinaryIndexEquiv (α : Jets.Ordinary.MultiIndex n s) :
    Jets.multiFactorial (ordinaryIndexEquiv n s α).val = Jets.Ordinary.multiFactorial α := rfl

/-- The factorial-normalized Taylor polynomials are identical under reindexing. -/
theorem taylorPolynomial_ordinaryJetEquiv (J : Jets.Ordinary.OrdinaryJet n q s) (a : Fin q) :
    Jets.taylorPolynomial (ordinaryJetEquiv n q s J) a = Jets.Ordinary.taylorPolynomial J a := by
  unfold Jets.taylorPolynomial Jets.Ordinary.taylorPolynomial
  symm
  apply Fintype.sum_equiv (ordinaryIndexEquiv n s)
  intro α
  rw [ordinaryJetEquiv_apply_index, multiFactorial_ordinaryIndexEquiv]
  rfl

/-- The primary extraction API recovers the reindexed jet from the alternative polynomial. -/
theorem jetAt_ordinaryTaylorPolynomial (J : Jets.Ordinary.OrdinaryJet n q s) :
    Jets.jetAt s (fun x a => MvPolynomial.eval x (Jets.Ordinary.taylorPolynomial J a)) 0 =
      ordinaryJetEquiv n q s J := by
  simpa only [taylorPolynomial_ordinaryJetEquiv] using
    Jets.jetAt_taylorPolynomial (ordinaryJetEquiv n q s J)

end GenericRigidity.LocalRigidity
