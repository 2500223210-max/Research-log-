module

public import GenericRigidity.Local.ProlongedModelRows
public import GenericRigidity.Local.ScalarModelRank

/-! The scalar graph equations are polynomial combinations of the derivative rows. -/

@[expose] public section

open MvPolynomial GenericRigidity.Jets GenericRigidity.ScalarModel
open Sum (inl inr)

namespace GenericRigidity.Local

variable {k q d : ℕ} {r : Type*} [Fintype r] [DecidableEq r]

/-- The coefficient row supported in one derivative column. -/
def rowPick {τ R : Type*} [DecidableEq τ] [Zero R] (i : τ) (a : R) : τ → R :=
  fun j => if j = i then a else 0

private theorem rowPick_dotProduct {τ σ : Type*} [Fintype τ] [DecidableEq τ]
    (i : τ) (a : MvPolynomial σ ℝ) (v : τ → MvPolynomial σ ℝ) :
    rowPick i a ⬝ᵥ v = a * v i := by
  simp [rowPick, dotProduct, ite_mul]

/-- The diagonal and weighted graph rows, in coordinates centered for the Taylor jet. -/
noncomputable def scalarModelRowMatrix
    (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ) (pick : Var k → Var k → Fin q ⊕ r) :
    Matrix (Var k ⊕ Unit) (Fin q ⊕ r) (MvPolynomial (Fin (k + 2)) ℝ) :=
  let Y (i : Var k) : MvPolynomial (Fin (k + 2)) ℝ := X (e.symm i) + C (x i)
  fun i => match i with
  | inl i => rowPick (pick i i) 1
  | inr _ =>
    (∑ a : Fin k, ∑ b ∈ Finset.univ.erase a,
      rowPick (pick (inl a) (inl b)) (Y (inl a) * Y (inl b))) -
    (∑ a : Fin k, rowPick (pick (inr false) (inl a)) (Y (inr false) * Y (inl a))) +
    rowPick (pick (inr false) (inr true)) (Y (inr false) * Y (inr true))

/-- Relabel the coordinate variables and move from the Taylor center to the original graph variables. -/
noncomputable def uncenterModelPolynomial (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ) :
    MvPolynomial (Fin (k + 2)) ℝ →ₐ[ℝ] Poly k :=
  (shift (-x)).comp (rename e)

private theorem uncenterModelPolynomial_coord
    (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ) (i : Var k) :
    uncenterModelPolynomial e x (X (e.symm i) + C (x i)) = X i := by
  have hC : C ((-x) i) + C (x i) = (0 : Poly k) := by
    rw [← map_add]
    simp
  simp only [uncenterModelPolynomial, AlgHom.comp_apply, map_add, rename_X, rename_C,
    Equiv.apply_symm_apply, shift_X, shift_C, add_assoc, hC, add_zero]

private theorem uncenterModelPolynomial_pderiv
    (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ) (i : Var k)
    (P : MvPolynomial (Fin (k + 2)) ℝ) :
    uncenterModelPolynomial e x (pderiv (e.symm i) P) =
      pderiv i (uncenterModelPolynomial e x P) := by
  have he := pderiv_rename_of_equiv e (e.symm i) P
  rw [Equiv.apply_symm_apply] at he
  simp only [uncenterModelPolynomial, AlgHom.comp_apply, pderiv_shift, he]

private theorem scalarModelRowMatrix_apply
    (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ) (pick : Var k → Var k → Fin q ⊕ r)
    (rows : Fin q ⊕ r → List (Fin (k + 2)))
    (hpick : ∀ i j, rows (pick i j) = [e.symm j, e.symm i])
    (P : MvPolynomial (Fin (k + 2)) ℝ) (i : Var k ⊕ Unit) :
    uncenterModelPolynomial e x
      ((scalarModelRowMatrix e x pick).mulVec (fun j => formalPartials P (rows j)) i) =
      match i with
      | inl i => pderiv i (pderiv i (uncenterModelPolynomial e x P))
      | inr _ => operator (uncenterModelPolynomial e x P) := by
  have hcoord (i : Var k) :
      uncenterModelPolynomial e x (X (e.symm i)) + uncenterModelPolynomial e x (C (x i)) =
        X i := by
    rw [← map_add, uncenterModelPolynomial_coord]
  cases i with
  | inl i =>
    change uncenterModelPolynomial e x
      (rowPick (pick i i) 1 ⬝ᵥ (fun j => formalPartials P (rows j))) = _
    simp only [rowPick_dotProduct, one_mul, hpick, formalPartials, uncenterModelPolynomial_pderiv]
  | inr i =>
    simp only [Matrix.mulVec, scalarModelRowMatrix, add_dotProduct, sub_dotProduct, sum_dotProduct,
      rowPick_dotProduct, map_add, map_sub, map_sum, map_mul, hpick, formalPartials,
      hcoord, uncenterModelPolynomial_pderiv, operator]
    apply congrArg₂ (· + ·)
    · apply congrArg₂ (· - ·)
      · apply Finset.sum_congr rfl
        intro a _
        apply Finset.sum_congr rfl
        intro b hb
        rw [euler_euler_of_ne (Sum.inl_injective.ne (Finset.ne_of_mem_erase hb))]
      · apply Finset.sum_congr rfl
        intro a _
        rw [euler_euler_of_ne (by simp : (inl a : Var k) ≠ inr false)]
    · rw [euler_euler_of_ne (by simp : (inr true : Var k) ≠ inr false)]

private theorem uncenterModelPolynomial_injective
    (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ) :
    Function.Injective (uncenterModelPolynomial e x) := by
  intro P Q h
  have h' := congrArg (fun R => shift x R) h
  have hs (R : Poly k) : shift x (shift (-x) R) = R := by
    simpa only [neg_neg] using shift_neg_shift (-x) R
  apply (renameEquiv ℝ e).injective
  simpa only [uncenterModelPolynomial, AlgHom.comp_apply, hs, renameEquiv_apply] using h'

/-- The model nullity bound follows from the scalar model equations of the graph
columns and a nonzero pivot determinant at the model center. -/
theorem prolongedResidual_model_nullity_le
    (e : Fin (k + 2) ≃ Var k) (x : Var k → ℝ)
    (rows : Fin q ⊕ r → List (Fin (k + 2)))
    (pick : Var k → Var k → Fin q ⊕ r)
    (hpick : ∀ i j, rows (pick i j) = [e.symm j, e.symm i])
    (F : OrdinaryJet (k + 2) q (k + 4))
    (hF : ∀ a, uncenterModelPolynomial e x (taylorPolynomial F a) ∈ graphSpace k)
    (hdet : eval 0 (modelPivotRows rows F).det ≠ 0) :
    Module.finrank ℝ (prolongedResidualAt (e := k + 2) rows F).ker ≤ (k + 2) * (k + 3) / 2 := by
  let D := scalarModelRowMatrix e x pick
  let D₀ := D.submatrix id inl
  let D₁ := D.submatrix id inr
  have hsplit : joinColumnBlocks D₀ D₁ = D := by
    ext i j
    cases j <;> rfl
  have hD : D₀ * modelPivotRows rows F + D₁ * modelComplementaryRows rows F = 0 := by
    apply Matrix.ext
    intro i a
    have hz : D.mulVec (fun j => formalPartials (taylorPolynomial F a) (rows j)) i = 0 := by
      apply uncenterModelPolynomial_injective e x
      rw [map_zero, scalarModelRowMatrix_apply e x pick rows hpick]
      have he := (scalar_equations_iff_mem_graphSpace _).mpr (hF a)
      cases i with
      | inl i => exact he.1 i
      | inr i => exact he.2
    simpa only [D₀, D₁, modelPivotRows, modelComplementaryRows, Matrix.add_apply,
      Matrix.zero_apply, Matrix.mul_apply, Matrix.submatrix_apply, Matrix.mulVec, id_eq,
      dotProduct, Fintype.sum_sum_type] using hz
  apply finrank_modelKernel_le_of_prolonged_equations _ e x
  intro u hu
  have hf (i : Var k ⊕ Unit) := formalVanishingThrough_modelRows_of_prolongedResidualAt_eq_zero
    rows F D₀ D₁ hD hdet u hu i
  constructor
  · intro i
    have hv := ((hsplit ▸ hf (inl i))).shift_neg_rename e x
    change FormalVanishingThrough
      (uncenterModelPolynomial e x (D.mulVec (fun j => formalPartials (scalarJetTaylor u) (rows j)) (inl i)))
      x (k + 2) at hv
    rw [scalarModelRowMatrix_apply e x pick rows hpick] at hv
    simpa only [uncenterModelPolynomial, modelScalarJetTaylor, AlgHom.comp_apply,
      renameEquiv_apply, FormalVanishingThrough, VanishesThrough] using hv
  · have hv := ((hsplit ▸ hf (inr ()))).shift_neg_rename e x
    change FormalVanishingThrough
      (uncenterModelPolynomial e x (D.mulVec (fun j => formalPartials (scalarJetTaylor u) (rows j)) (inr ())))
      x (k + 2) at hv
    rw [scalarModelRowMatrix_apply e x pick rows hpick] at hv
    simpa only [uncenterModelPolynomial, modelScalarJetTaylor, AlgHom.comp_apply,
      renameEquiv_apply, FormalVanishingThrough, VanishesThrough] using hv

end GenericRigidity.Local
