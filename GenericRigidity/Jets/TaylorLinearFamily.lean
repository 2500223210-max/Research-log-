module

public import GenericRigidity.Jets.Taylor
public import Mathlib.Tactic.Ring

public section

namespace GenericRigidity.Jets

open MvPolynomial

private theorem eval_taylor_sum {n q s : ℕ} (u : OrdinaryJet n q s)
    (x : Fin n → ℝ) (a : Fin q) :
    eval x (taylorPolynomial u a) = ∑ α : JetIndex n s,
      (u a α / (multiFactorial α.val : ℝ)) * α.val.prod (fun i e => x i ^ e) := by
  classical
  simp only [taylorPolynomial, map_sum, eval_monomial]

/-- Evaluation of the normalized Taylor polynomial is linear in the
coefficient parameters. -/
@[expose] noncomputable def taylorEvaluationLinear (n q s : ℕ) :
    OrdinaryJet n q s →ₗ[ℝ] ((Fin n → ℝ) → Fin q → ℝ) where
  toFun u x a := eval x (taylorPolynomial u a)
  map_add' u v := by
    funext x a
    simp only [Pi.add_apply, eval_taylor_sum, add_div, add_mul, Finset.sum_add_distrib]
  map_smul' c u := by
    funext x a
    simp only [RingHom.id_apply, Pi.smul_apply, smul_eq_mul, eval_taylor_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro α _
    ring

theorem taylorEvaluationLinear_apply {n q s : ℕ} (u : OrdinaryJet n q s)
    (x : Fin n → ℝ) (a : Fin q) :
    taylorEvaluationLinear n q s u x a = eval x (taylorPolynomial u a) := rfl

end GenericRigidity.Jets
