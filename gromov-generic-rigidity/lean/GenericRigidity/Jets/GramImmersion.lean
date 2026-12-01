module

public import GenericRigidity.Jets.NormalPolynomial

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open Matrix MvPolynomial Set
open scoped Matrix ContDiff

variable {n q : ℕ}

theorem gram_det_ne_zero_iff_injective (J : Matrix (Fin q) (Fin n) ℝ) :
    (Jᵀ * J).det ≠ 0 ↔ Function.Injective J.mulVec := by
  calc
    _ ↔ IsUnit (Jᵀ * J) := isUnit_iff_ne_zero.symm.trans (Matrix.isUnit_iff_isUnit_det _).symm
    _ ↔ Function.Injective (Jᵀ * J).mulVec := Matrix.mulVec_injective_iff_isUnit.symm
    _ ↔ LinearMap.ker (Jᵀ * J).mulVecLin = ⊥ := by
      change Function.Injective (Jᵀ * J).mulVecLin ↔ _
      exact LinearMap.ker_eq_bot.symm
    _ ↔ LinearMap.ker J.mulVecLin = ⊥ := by rw [Matrix.ker_mulVecLin_transpose_mul_self]
    _ ↔ _ := LinearMap.ker_eq_bot

theorem eval_normalJetDenominator_ne_zero_iff (Y : OrdinaryJet n q 2) :
    eval (Function.uncurry Y) (normalJetDenominator n q) ≠ 0 ↔ Function.Injective (twoJetJacobian Y).mulVec := by
  rw [eval_normalJetDenominator, gram_det_ne_zero_iff_injective]

theorem eval_normalJetDenominator_jetAt_ne_zero_iff {F : (Fin n → ℝ) → Fin q → ℝ}
    {x : Fin n → ℝ} (hd : DifferentiableAt ℝ F x) :
    eval (Function.uncurry (jetAt 2 F x)) (normalJetDenominator n q) ≠ 0 ↔
      Function.Injective (fderiv ℝ F x) := by
  rw [eval_normalJetDenominator_ne_zero_iff, twoJetJacobian_jetAt]
  have he : coordinateJacobian F x = LinearMap.toMatrix' (fderiv ℝ F x).toLinearMap := by
    ext a i
    simp [coordinateJacobian, coordDeriv, fderiv_apply hd]
  rw [he]
  constructor <;> intro hi a b hab <;> apply hi <;> simpa using hab

theorem eval_normalJetDenominator_jetAt_ne_zero_iff_on {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U) :
    eval (Function.uncurry (jetAt 2 F x)) (normalJetDenominator n q) ≠ 0 ↔
      Function.Injective (fderiv ℝ F x) :=
  eval_normalJetDenominator_jetAt_ne_zero_iff
    (((hF x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp))

theorem twoJetJacobian_surjective : Function.Surjective (twoJetJacobian (n := n) (q := q)) := by
  classical
  intro J
  let E : Fin n → MultiIndex n := fun i => Finsupp.single i 1
  have hE : Function.Injective E := Finsupp.single_left_injective one_ne_zero
  refine ⟨fun a β => Function.extend E (J a) 0 β.val, ?_⟩
  ext a i
  exact hE.extend_apply _ _ i

theorem normalJetDenominator_ne_zero (hq : n ≤ q) : normalJetDenominator n q ≠ 0 := by
  classical
  obtain ⟨r,rfl⟩ := Nat.exists_eq_add_of_le hq
  let J : Matrix (Fin (n+r)) (Fin n) ℝ := fun a i => if a.val = i.val then 1 else 0
  obtain ⟨Y,hY⟩ := twoJetJacobian_surjective (n := n) (q := n+r) J
  have hi : Function.Injective J.mulVec := by
    intro u v huv
    funext i
    have h := congrFun huv (Fin.castAdd r i)
    change (J (Fin.castAdd r i)) ⬝ᵥ u = (J (Fin.castAdd r i)) ⬝ᵥ v at h
    simpa [J, dotProduct, Fin.ext_iff.symm] using h
  have he := (eval_normalJetDenominator_ne_zero_iff Y).mpr (hY.symm ▸ hi)
  intro hz
  exact he (by rw [hz, map_zero])

end GenericRigidity.Jets
