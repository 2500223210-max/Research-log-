module

public import GenericRigidity.Jets.PrimaryAdapter
public import GenericRigidity.Jets.FiniteDeterminacy
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! A single unshifted polynomial family has invertible parameter jet evaluation
at every marked point. Its inverse uses translation by the opposite displacement. -/

@[expose] public noncomputable section
namespace GenericRigidity.Jets.Ordinary

open MvPolynomial
open scoped ContDiff BigOperators

variable {n q s : ℕ}
local notation "U" => GenericRigidity.Jets.OrdinaryJet n q s
local notation "E" => (Fin n → ℝ)
local notation "T" => GenericRigidity.Jets.taylorPolynomial
local notation "D" => GenericRigidity.Jets.polynomialCoordinate

def parameterPolynomial (u : U) (x : E) : Fin q → ℝ :=
  fun a => eval x (T u a)

theorem contDiff_parameterPolynomial :
    ContDiff ℝ ∞ (fun z : U × E => parameterPolynomial z.1 z.2) := by
  apply contDiff_pi.mpr
  intro a
  simp only [parameterPolynomial, GenericRigidity.Jets.taylorPolynomial, map_sum, eval_monomial]
  apply ContDiff.sum
  intro α _
  unfold Finsupp.prod
  fun_prop

def parameterRecenter (c : E) (u : U) : U :=
  fun a α => D (translatePolynomial c (T u a)) α.val

private theorem taylor_recenter (c : E) (u : U) (a : Fin q) :
    T (parameterRecenter c u) a = translatePolynomial c (T u a) := by
  classical
  let p := translatePolynomial c (T u a)
  have hd : p.totalDegree ≤ s := (totalDegree_translatePolynomial_le _ _).trans
    (GenericRigidity.Jets.totalDegree_taylorPolynomial u a)
  ext m
  by_cases h : GenericRigidity.Jets.order m ≤ s
  · let α : GenericRigidity.Jets.JetIndex n s := ⟨m,h⟩
    change (T (parameterRecenter c u) a).coeff α.val = p.coeff α.val
    rw [GenericRigidity.Jets.coeff_taylorPolynomial]
    change ((GenericRigidity.Jets.multiFactorial m : ℝ) * p.coeff m) / _ = _
    exact mul_div_cancel_left₀ _ (Nat.cast_ne_zero.mpr (GenericRigidity.Jets.multiFactorial_pos m).ne')
  · have hz (P : MvPolynomial (Fin n) ℝ) (hP : P.totalDegree ≤ s) : P.coeff m = 0 := by
      by_contra hn
      exact h ((le_totalDegree (mem_support_iff.mpr hn)).trans hP)
    rw [hz _ (GenericRigidity.Jets.totalDegree_taylorPolynomial _ _), hz _ hd]

theorem parameterRecenter_cancel (c : E) (u : U) : parameterRecenter (-c) (parameterRecenter c u) = u := by
  funext a α
  change D (translatePolynomial (-c) (T (parameterRecenter c u) a)) α.val = _
  rw [taylor_recenter, translatePolynomial_cancel, GenericRigidity.Jets.polynomialCoordinate_taylorPolynomial]

private theorem taylor_add (u v : U) (a : Fin q) : T (u+v) a = T u a + T v a := by
  simp [GenericRigidity.Jets.taylorPolynomial, add_div, Finset.sum_add_distrib]

private theorem taylor_smul (r : ℝ) (u : U) (a : Fin q) : T (r • u) a = r • T u a := by
  simp [GenericRigidity.Jets.taylorPolynomial, Finset.smul_sum, smul_monomial, mul_div_assoc]

/-- Translating the polynomial variables reads its Taylor data at the new center.
Translation by the opposite vector reconstructs the original parameters. -/
def parameterJetEquiv (n q s : ℕ) (c : Fin n → ℝ) :
    GenericRigidity.Jets.OrdinaryJet n q s ≃L[ℝ] GenericRigidity.Jets.OrdinaryJet n q s :=
  LinearEquiv.toContinuousLinearEquiv
    { toFun := parameterRecenter c
      invFun := parameterRecenter (-c)
      left_inv := parameterRecenter_cancel c
      right_inv := by intro u; simpa only [neg_neg] using parameterRecenter_cancel (-c) u
      map_add' := by
        intro u v
        funext a α
        simp [parameterRecenter, taylor_add, GenericRigidity.Jets.polynomialCoordinate, mul_add]
      map_smul' := by
        intro r u
        funext a α
        simp [parameterRecenter, taylor_smul, GenericRigidity.Jets.polynomialCoordinate, mul_left_comm] }

theorem parameterJetEquiv_apply (c : E) (u : U) :
    parameterJetEquiv n q s c u = GenericRigidity.Jets.jetAt s (parameterPolynomial u) c := by
  funext a α
  let w := α.val.toMultiset.toList
  have hw : ((w : Multiset (Fin n))).toFinsupp = α.val :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  change D (translatePolynomial c (T u a)) α.val = coordinatePartials (fun x => eval x (T u a)) w c
  rw [← hw, ← GenericRigidity.Jets.partials_at_zero, ← congrFun (coordinatePartials_eval _ w) 0,
    coordinatePartials_eq_partialWord _ (contDiff_eval _), coordinatePartials_eq_partialWord _ (contDiff_eval _)]
  simp only [eval_translatePolynomial, ← sub_neg_eq_add]
  rw [partialWord_translate _ (fun x => eval x (T u a)) (-c)]
  simp

theorem fderiv_jetAt_parameterPolynomial (c : E) (u : U) :
    fderiv ℝ (fun v : U => GenericRigidity.Jets.jetAt s (parameterPolynomial v) c) u =
      (parameterJetEquiv n q s c).toContinuousLinearMap := by
  simp_rw [← parameterJetEquiv_apply]
  exact (parameterJetEquiv n q s c).toContinuousLinearMap.hasFDerivAt.fderiv

end GenericRigidity.Jets.Ordinary
