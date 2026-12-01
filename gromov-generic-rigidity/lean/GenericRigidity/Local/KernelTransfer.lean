module

public import GenericRigidity.Local.JetElimination
public import Mathlib.LinearAlgebra.Matrix.Rank

/-! Rank-minor certificates for transferring finite-dimensional scalar kernels. -/

@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open Matrix GenericRigidity.Jets

variable {ρ κ τ : Type*} [Fintype κ] [Fintype τ] [DecidableEq τ]

/-- A single square minor certifies equality with a known subspace of the kernel. -/
theorem ker_eq_of_minor (M : Matrix ρ κ ℝ) (r : τ → ρ) (c : τ → κ)
    (hm : (M.submatrix r c).det ≠ 0) (W : Submodule ℝ (κ → ℝ))
    (hw : W ≤ LinearMap.ker M.mulVecLin)
    (hd : Fintype.card κ ≤ Fintype.card τ + Module.finrank ℝ W) :
    LinearMap.ker M.mulVecLin = W := by
  have hr := M.rank_submatrix_le r c
  rw [Matrix.rank_of_det_ne_zero hm] at hr
  have hz := M.mulVecLin.finrank_range_add_finrank_ker
  change M.rank + Module.finrank ℝ (LinearMap.ker M.mulVecLin) = _ at hz
  rw [Module.finrank_pi] at hz
  exact (Submodule.eq_of_le_of_finrank_le hw (by omega)).symm

theorem ker_eq_span_of_minor {ι : Type*} [Fintype ι] (M : Matrix ρ κ ℝ) (r : τ → ρ)
    (c : τ → κ) (hm : (M.submatrix r c).det ≠ 0) (v : ι → κ → ℝ)
    (hi : LinearIndependent ℝ v) (hv : ∀ j, M *ᵥ v j = 0)
    (hd : Fintype.card κ ≤ Fintype.card τ + Fintype.card ι) :
    LinearMap.ker M.mulVecLin = Submodule.span ℝ (Set.range v) := by
  apply ker_eq_of_minor M r c hm
  · apply Submodule.span_le.mpr
    rintro _ ⟨j,rfl⟩
    exact hv j
  · simpa only [finrank_span_eq_card hi] using hd

/-- The ordinary jet of the constant one among all coordinate lists. -/
def constantOneJet {n s : ℕ} (α : JetIndex n s) : ℝ := if α.val = 0 then 1 else 0

def affineJetFamily {n q s : ℕ} (F : OrdinaryJet n q s) : Option (Fin q) → JetIndex n s → ℝ
  | none => constantOneJet
  | some a => F a

theorem rowExponent_ne_zero {n : ℕ} (r : DerivativeRow n) : rowExponent r ≠ 0 := by
  intro he
  have hd := congrArg Finsupp.degree he
  cases r with
  | inl i => simp [rowExponent, Finsupp.degree_single] at hd
  | inr p =>
    induction p using Sym2.inductionOn with
    | _ i j => simp [rowExponent, Finsupp.degree_single] at hd

/-- The full column rank of the first and second derivative rows proves independence
of the constant jet and all component jets, irrespective of their values. -/
theorem affineJetFamily_linearIndependent {n q s : ℕ} (hs : 2 ≤ s)
    (F : OrdinaryJet n q s) (I : Fin q ↪ DerivativeRow n)
    (hI : ((derivativeMatrix hs F).submatrix I id).det ≠ 0) :
    LinearIndependent ℝ (affineJetFamily F) := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro b hb
  have hv (α : JetIndex n s) : b none * constantOneJet α +
      ∑ a : Fin q, b (some a) * F a α = 0 := by
    simpa [Fintype.sum_option, affineJetFamily, Finset.sum_apply] using congrFun hb α
  have hm : (derivativeMatrix hs F) *ᵥ (fun a => b (some a)) = 0 := by
    ext r
    simpa [Matrix.mulVec, dotProduct, derivativeMatrix, constantOneJet, rowIndex,
      rowExponent_ne_zero, mul_comm] using hv (rowIndex hs r)
  have hb' : (fun a => b (some a)) = 0 := by
    have ht := congrArg (selectedCoeffs (derivativeMatrix hs F) I) hm
    rw [selectedCoeffs_mulVec _ _ hI] at ht
    simpa [selectedCoeffs] using ht
  intro j
  cases j with
  | some a => exact congrFun hb' a
  | none =>
    have hz := hv ⟨0, by simp [order]⟩
    simpa [constantOneJet, fun a => congrFun hb' a] using hz

/-- The concrete candidate kernel of a jet-system matrix equals the span of the
constant and component jets on any chart satisfying the two minor certificates. -/
theorem ker_eq_affineJetSpan_of_minor {n q s : ℕ} (hs : 2 ≤ s)
    (F : OrdinaryJet n q s) (I : Fin q ↪ DerivativeRow n)
    (hI : ((derivativeMatrix hs F).submatrix I id).det ≠ 0)
    (M : Matrix ρ (JetIndex n s) ℝ) (r : τ → ρ) (c : τ → JetIndex n s)
    (hm : (M.submatrix r c).det ≠ 0) (hv : ∀ j, M *ᵥ affineJetFamily F j = 0)
    (hd : (n+s).choose n ≤ Fintype.card τ + (q+1)) :
    LinearMap.ker M.mulVecLin = Submodule.span ℝ (Set.range (affineJetFamily F)) := by
  apply ker_eq_span_of_minor M r c hm _ (affineJetFamily_linearIndependent hs F I hI) hv
  simpa [card_jetIndex, Nat.add_comm] using hd

end GenericRigidity.Local
