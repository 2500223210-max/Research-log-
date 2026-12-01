module

public import GenericRigidity.Jets.Basic
public import Mathlib.Data.Finsupp.Weight
public import Mathlib.Data.Sym.Sym2
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! The selected-row chart for first and second derivatives. -/

@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open Matrix GenericRigidity.Jets

variable {ρ κ : Type*} [Fintype κ] [DecidableEq κ]

def selectedCoeffs (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ) : κ → ℝ :=
  (J.submatrix I id)⁻¹ *ᵥ (v ∘ I)

def rowResidual (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ) :
    {r : ρ // r ∉ Set.range I} → ℝ := fun r => v r - (J *ᵥ selectedCoeffs J I v) r

theorem selectedCoeffs_mulVec (J : Matrix ρ κ ℝ) (I : κ ↪ ρ)
    (h : (J.submatrix I id).det ≠ 0) (a : κ → ℝ) :
    selectedCoeffs J I (J *ᵥ a) = a := by
  change (J.submatrix I id)⁻¹ *ᵥ ((J.submatrix I id) *ᵥ a) = a
  rw [mulVec_mulVec, nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr h), one_mulVec]

theorem selectedRows_fit (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ)
    (h : (J.submatrix I id).det ≠ 0) :
    (J *ᵥ selectedCoeffs J I v) ∘ I = v ∘ I := by
  change (J.submatrix I id) *ᵥ (J.submatrix I id)⁻¹ *ᵥ (v ∘ I) = _
  rw [mulVec_mulVec, mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h), one_mulVec]

theorem rowResidual_eq_zero_iff (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ)
    (h : (J.submatrix I id).det ≠ 0) :
    rowResidual J I v = 0 ↔ v ∈ Set.range J.mulVec := by
  constructor
  · intro hr
    refine ⟨selectedCoeffs J I v, funext fun r => ?_⟩
    by_cases hI : r ∈ Set.range I
    · obtain ⟨a, rfl⟩ := hI
      exact congrFun (selectedRows_fit J I v h) a
    · exact (sub_eq_zero.mp (congrFun hr ⟨r,hI⟩)).symm
  · rintro ⟨a,rfl⟩
    funext r
    simp [rowResidual, selectedCoeffs_mulVec J I h]

theorem rowResidual_eq_zero_iff_existsUnique (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ)
    (h : (J.submatrix I id).det ≠ 0) :
    rowResidual J I v = 0 ↔ ∃! a : κ → ℝ, J *ᵥ a = v := by
  rw [rowResidual_eq_zero_iff J I v h]
  constructor
  · rintro ⟨a, rfl⟩
    refine ⟨a, rfl, ?_⟩
    intro b hb
    simpa only [selectedCoeffs_mulVec J I h] using congrArg (selectedCoeffs J I) hb
  · rintro ⟨a, ha, _⟩
    exact ⟨a, ha⟩

/-- Clearing the selected determinant recovers Cramer's polynomial numerators. -/
theorem det_smul_selectedCoeffs (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ)
    (h : (J.submatrix I id).det ≠ 0) :
    (J.submatrix I id).det • selectedCoeffs J I v = Matrix.cramer (J.submatrix I id) (v ∘ I) :=
  Matrix.det_smul_inv_mulVec_eq_cramer _ _ (isUnit_iff_ne_zero.mpr h)

/-- For fixed map data and a row selector, elimination is linear in the scalar
derivative column. There is no invertibility requirement for linearity. -/
def rowResidualLin (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) :
    (ρ → ℝ) →ₗ[ℝ] ({r : ρ // r ∉ Set.range I} → ℝ) where
  toFun := rowResidual J I
  map_add' a b := by
    funext r
    have hcomp : (a+b) ∘ I = a ∘ I + b ∘ I := rfl
    simp only [rowResidual, selectedCoeffs, hcomp, Matrix.mulVec_add, Pi.add_apply]
    exact add_sub_add_comm _ _ _ _
  map_smul' a b := by
    funext r
    have hcomp : (a • b) ∘ I = a • (b ∘ I) := rfl
    simp only [rowResidual, selectedCoeffs, hcomp, Matrix.mulVec_smul, Pi.smul_apply,
      RingHom.id_apply, smul_eq_mul, mul_sub]

theorem ker_rowResidualLin (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (h : (J.submatrix I id).det ≠ 0) :
    LinearMap.ker (rowResidualLin J I) = LinearMap.range J.mulVecLin := by
  ext v
  exact rowResidual_eq_zero_iff J I v h

/-- The n first derivatives and the unordered second derivatives, with diagonal included. -/
abbrev DerivativeRow (n : ℕ) := Fin n ⊕ Sym2 (Fin n)

def rowExponent {n : ℕ} : DerivativeRow n → MultiIndex n
  | .inl i => Finsupp.single i 1
  | .inr p => Sym2.lift ⟨fun i j => Finsupp.single i 1 + Finsupp.single j 1,
      fun _ _ => add_comm _ _⟩ p

theorem order_rowExponent_le_two {n : ℕ} (r : DerivativeRow n) : order (rowExponent r) ≤ 2 := by
  change Finsupp.degree (rowExponent r) ≤ 2
  cases r with
  | inl i => simp [rowExponent, Finsupp.degree_single]
  | inr p =>
    induction p using Sym2.inductionOn with
    | _ i j => simp [rowExponent, Finsupp.degree_single]

def rowIndex {n s : ℕ} (hs : 2 ≤ s) (r : DerivativeRow n) : JetIndex n s :=
  ⟨rowExponent r, (order_rowExponent_le_two r).trans hs⟩

def derivativeMatrix {n q s : ℕ} (hs : 2 ≤ s) (F : OrdinaryJet n q s) :
    Matrix (DerivativeRow n) (Fin q) ℝ := fun r a => F a (rowIndex hs r)

def derivativeColumn {n s : ℕ} (hs : 2 ≤ s) (u : JetIndex n s → ℝ) : DerivativeRow n → ℝ :=
  fun r => u (rowIndex hs r)

def eliminatedJet {n q s : ℕ} (hs : 2 ≤ s) (I : Fin q ↪ DerivativeRow n)
    (F : OrdinaryJet n q s) (u : JetIndex n s → ℝ) :=
  rowResidual (derivativeMatrix hs F) I (derivativeColumn hs u)

theorem eliminatedJet_eq_zero_iff {n q s : ℕ} (hs : 2 ≤ s) (I : Fin q ↪ DerivativeRow n)
    (F : OrdinaryJet n q s) (u : JetIndex n s → ℝ) (hI : ((derivativeMatrix hs F).submatrix I id).det ≠ 0) :
    eliminatedJet hs I F u = 0 ↔ ∃! a : Fin q → ℝ, (derivativeMatrix hs F) *ᵥ a = derivativeColumn hs u :=
  rowResidual_eq_zero_iff_existsUnique _ _ _ hI

end GenericRigidity.Local
