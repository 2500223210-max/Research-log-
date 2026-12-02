module

public import GenericRigidity.Local.MetricJetSymbol
public import Mathlib.LinearAlgebra.Matrix.Adjugate

/-! Rational correction of scalar first derivatives using a pivot minor. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets
open scoped Matrix

noncomputable section

variable {n q K : ℕ}

/-- The derivative matrix for the selected `n` ambient components. -/
def firstPivotMatrix (u : OrdinaryJet n q (K+1)) (pivot : Fin n → Fin q) :
    Matrix (Fin n) (Fin n) ℝ :=
  fun i j => firstEntry u (pivot j) i

/-- Include the coefficient vector for pivot components into all ambient components. -/
def includePivot (pivot : Fin n → Fin q) (x : Fin n → ℝ) : Fin q → ℝ :=
  fun a => ∑ j, if pivot j = a then x j else 0

theorem tangentCovectorOfJet_includePivot (u : OrdinaryJet n q (K+1))
    (pivot : Fin n → Fin q) (x : Fin n → ℝ) :
    tangentCovectorOfJet u (includePivot pivot x) = firstPivotMatrix u pivot *ᵥ x := by
  classical
  funext i
  simp only [tangentCovectorOfJet, includePivot, Finset.sum_mul, Matrix.mulVec,
    dotProduct, firstPivotMatrix]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  simp [ite_mul, mul_comm]

/-- The adjugate formula before division by the pivot determinant. -/
def pivotCorrectionNumerator (u : OrdinaryJet n q (K+1))
    (pivot : Fin n → Fin q) (v : Fin n → ℝ) : Fin q → ℝ :=
  includePivot pivot ((firstPivotMatrix u pivot).adjugate *ᵥ v)

theorem tangentCovectorOfJet_pivotCorrectionNumerator (u : OrdinaryJet n q (K+1))
    (pivot : Fin n → Fin q) (v : Fin n → ℝ) :
    tangentCovectorOfJet u (pivotCorrectionNumerator u pivot v) =
      (firstPivotMatrix u pivot).det • v := by
  rw [pivotCorrectionNumerator, tangentCovectorOfJet_includePivot, Matrix.mulVec_mulVec,
    Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec]

/-- The corrected ambient coefficient is supported on the pivot components. -/
def pivotCorrection (u : OrdinaryJet n q (K+1)) (pivot : Fin n → Fin q)
    (v : Fin n → ℝ) : Fin q → ℝ :=
  ((firstPivotMatrix u pivot).det)⁻¹ • pivotCorrectionNumerator u pivot v

theorem pivotCorrection_support (u : OrdinaryJet n q (K+1)) (pivot : Fin n → Fin q)
    (v : Fin n → ℝ) (a : Fin q) (ha : a ∉ Set.range pivot) :
    pivotCorrection u pivot v a = 0 := by
  have hn (j : Fin n) : pivot j ≠ a := fun h => ha ⟨j, h⟩
  simp [pivotCorrection, pivotCorrectionNumerator, includePivot, hn]

theorem tangentCovectorOfJet_pivotCorrection (u : OrdinaryJet n q (K+1))
    (pivot : Fin n → Fin q) (h : (firstPivotMatrix u pivot).det ≠ 0) (v : Fin n → ℝ) :
    tangentCovectorOfJet u (pivotCorrection u pivot v) = v := by
  funext i
  calc
    _ = ((firstPivotMatrix u pivot).det)⁻¹ *
        tangentCovectorOfJet u (pivotCorrectionNumerator u pivot v) i := by
      simp only [tangentCovectorOfJet, pivotCorrection, Pi.smul_apply, smul_eq_mul,
        Finset.mul_sum, mul_assoc]
    _ = _ := by
      rw [tangentCovectorOfJet_pivotCorrectionNumerator]
      simp only [Pi.smul_apply, smul_eq_mul, ← mul_assoc, inv_mul_cancel₀ h, one_mul]

theorem tangentCovectorOfJet_surjective_of_pivot (u : OrdinaryJet n q (K+1))
    (pivot : Fin n → Fin q) (h : (firstPivotMatrix u pivot).det ≠ 0) :
    Function.Surjective (tangentCovectorOfJet u) :=
  fun v => ⟨pivotCorrection u pivot v, tangentCovectorOfJet_pivotCorrection u pivot h v⟩

/-- Corrected Hessian coordinates with the common pivot denominator cleared. -/
def pivotHessianNumerator (u v : OrdinaryJet n q (K+1)) (hK : 1 ≤ K)
    (pivot : Fin n → Fin q) (b : Fin q) : SymmetricEntries n :=
  Sym2.lift ⟨fun i j => (firstPivotMatrix u pivot).det * secondEntry v hK b i j -
    ∑ a, pivotCorrectionNumerator u pivot (fun k => firstEntry v b k) a *
      secondEntry u hK a i j,
    fun i j => by dsimp only; simp only [secondEntry_symm _ _ _ j i]⟩

theorem pivotHessianNumerator_eq_det_smul (u v : OrdinaryJet n q (K+1)) (hK : 1 ≤ K)
    (pivot : Fin n → Fin q) (h : (firstPivotMatrix u pivot).det ≠ 0) (b : Fin q) :
    pivotHessianNumerator u v hK pivot b = (firstPivotMatrix u pivot).det •
      hessianEntriesOfJet u v hK b (pivotCorrection u pivot (fun i => firstEntry v b i)) := by
  funext p
  refine Sym2.inductionOn p (fun i j => ?_)
  simp only [pivotHessianNumerator, Sym2.lift_mk, hessianEntriesOfJet, Pi.smul_apply, smul_eq_mul,
    mul_sub, Finset.mul_sum, pivotCorrection]
  congr 1
  apply Finset.sum_congr rfl
  intro a _
  rw [← mul_assoc, ← mul_assoc, mul_inv_cancel₀ h, one_mul]

/-- At a graph with identity linear coordinates the correction leaves the
ordinary second derivatives of every component unchanged. -/
theorem pivotHessianNumerator_eq_of_identity_pivot (u v : OrdinaryJet n q (K+1))
    (hK : 1 ≤ K) (pivot : Fin n → Fin q) (b : Fin q)
    (hM : firstPivotMatrix u pivot = 1)
    (hflat : ∀ k i j, secondEntry u hK (pivot k) i j = 0) :
    pivotHessianNumerator u v hK pivot b = hessianEntriesOfJet u v hK b 0 := by
  funext p
  refine Sym2.inductionOn p (fun i j => ?_)
  simp only [pivotHessianNumerator, hessianEntriesOfJet, Sym2.lift_mk,
    hM, Matrix.det_one, one_mul, Pi.zero_apply, zero_mul, Finset.sum_const_zero, sub_zero]
  suffices h :
      ∑ a, pivotCorrectionNumerator u pivot (fun k => firstEntry v b k) a *
        secondEntry u hK a i j = 0 by rw [h, sub_zero]
  apply Finset.sum_eq_zero
  intro a _
  by_cases ha : a ∈ Set.range pivot
  · obtain ⟨k, rfl⟩ := ha
    rw [hflat k i j, mul_zero]
  · have hn (k : Fin n) : pivot k ≠ a := fun h => ha ⟨k, h⟩
    simp [pivotCorrectionNumerator, includePivot, hn]

end
end GenericRigidity.Local.MetricSymbol
