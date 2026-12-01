module

public import GenericRigidity.Local.JetElimination
public import GenericRigidity.Jets.Taylor
public import GenericRigidity.Exceptional.Rank
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Data.Sym.Card

/-! # The derivative-matrix factor in the primary finite-jet fiber -/

@[expose] public noncomputable section

namespace GenericRigidity.LocalRigidity

open GenericRigidity.Local Set Matrix
open scoped ContDiff

variable {n q D : ℕ}

private theorem rowExponent_multiset (r : Local.DerivativeRow n) :
    (Local.rowExponent r).toMultiset =
      r.elim (fun i ↦ {i}) Sym2.toMultiset := by
  rcases r with i|p
  · simp [Local.rowExponent, Finsupp.toMultiset_single]
  · induction p using Sym2.inductionOn with
    | _ i j => simp [Local.rowExponent, Sym2.toMultiset, Finsupp.toMultiset_single,
        Finsupp.toMultiset_add, Multiset.singleton_add]
               rfl

/-- The first and unordered second derivative exponents are all distinct, including
pure second derivatives. -/
theorem derivativeRowExponent_injective (n : ℕ) : Function.Injective (Local.rowExponent (n := n)) := by
  intro r u h
  have he := congrArg Finsupp.toMultiset h
  rw [rowExponent_multiset, rowExponent_multiset] at he
  rcases r with i|p <;> rcases u with j|t
  · simpa using he
  · have := congrArg Multiset.card he
    simp [Sym2.card_toMultiset] at this
  · have := congrArg Multiset.card he
    simp [Sym2.card_toMultiset] at this
  · apply congrArg Sum.inr
    apply Sym2.ext
    intro i
    change p.toMultiset = t.toMultiset at he
    simpa only [Sym2.mem_toMultiset] using (he ▸ Iff.rfl : i ∈ p.toMultiset ↔ i ∈ t.toMultiset)

/-- Extraction of first and unordered second entries uses an actual injection into
the chosen primary jet coordinates, for every D≥2. -/
theorem derivativeRowIndex_injective (hD : 2 ≤ D) : Function.Injective (Local.rowIndex (n := n) hD) :=
  fun _ _ he ↦ derivativeRowExponent_injective n (congrArg Subtype.val he)

/-- The coordinates which remain after extracting the whole derivative matrix. -/
abbrev UnusedDerivativeIndex (n D : ℕ) (hD : 2 ≤ D) :=
  {α : Jets.JetIndex n D // α ∉ range (Local.rowIndex (n := n) hD)}

/-- The derivative index embedding and its complement partition the whole scalar jet. -/
def rowIndexPartition (n D : ℕ) (hD : 2 ≤ D) :
    Local.DerivativeRow n ⊕ UnusedDerivativeIndex n D hD ≃ Jets.JetIndex n D := by
  classical
  exact ((Equiv.ofInjective _ (derivativeRowIndex_injective hD)).sumCongr (Equiv.refl _)).trans
    (Equiv.Set.sumCompl _)

theorem rowIndexPartition_inl (hD : 2 ≤ D) (r : Local.DerivativeRow n) :
    rowIndexPartition n D hD (.inl r) = Local.rowIndex hD r := rfl

theorem rowIndexPartition_inr (hD : 2 ≤ D) (i : UnusedDerivativeIndex n D hD) :
    rowIndexPartition n D hD (.inr i) = i.val := rfl

/-- Separate the actual primary derivative matrix from every remaining coordinate.
The matrix carries the finite product norm on its real entries. -/
def derivativeRankFiberEquiv (n q D : ℕ) (hD : 2 ≤ D) :
    Jets.OrdinaryJet n q D ≃L[ℝ] ((Local.DerivativeRow n → Fin q → ℝ) ×
      (UnusedDerivativeIndex n D hD → Fin q → ℝ)) := by
  classical
  let e := rowIndexPartition n D hD
  let A : Jets.OrdinaryJet n q D ≃ₗ[ℝ] ((Local.DerivativeRow n → Fin q → ℝ) ×
      (UnusedDerivativeIndex n D hD → Fin q → ℝ)) :=
    { toFun J := (fun r a ↦ J a (Local.rowIndex hD r), fun i a ↦ J a i.val)
      invFun z := fun a α ↦ Sum.elim (fun r ↦ z.1 r a) (fun i ↦ z.2 i a) (e.symm α)
      left_inv J := by
        funext a α
        obtain ⟨r, rfl⟩ := e.surjective α
        change Sum.elim _ _ (e.symm (e r)) = _
        rw [e.symm_apply_apply]
        cases r <;> rfl
      right_inv z := by
        apply Prod.ext
        · funext r a
          change Sum.elim _ _ (e.symm (Local.rowIndex hD r)) = _
          rw [← rowIndexPartition_inl hD r]
          exact congrArg (Sum.elim _ _) (e.symm_apply_apply (.inl r))
        · funext i a
          change Sum.elim _ _ (e.symm i.val) = _
          rw [← rowIndexPartition_inr hD i]
          exact congrArg (Sum.elim _ _) (e.symm_apply_apply (.inr i))
      map_add' _ _ := rfl
      map_smul' _ _ := rfl }
  exact A.toContinuousLinearEquiv

/-- The first projection is exactly the primary matrix used for elimination. -/
theorem derivativeRankFiberEquiv_fst (hD : 2 ≤ D) (J : Jets.OrdinaryJet n q D) :
    Matrix.of ((derivativeRankFiberEquiv n q D hD J).1) = Local.derivativeMatrix hD J := rfl

/-- Every matrix can occur as the first and second derivative entries of a primary jet. -/
theorem derivativeMatrix_surjective (hD : 2 ≤ D) :
    Function.Surjective (Local.derivativeMatrix (n := n) (q := q) hD) := by
  intro A
  let e := derivativeRankFiberEquiv n q D hD
  refine ⟨e.symm (A,0), ?_⟩
  rw [← derivativeRankFiberEquiv_fst]
  exact congrArg (fun z ↦ Matrix.of z.1) (e.apply_symm_apply (A,0))

/-- In the split fiber, rank deficiency is the deficient-matrix condition times all
unused coordinates, with no equation on those coordinates. -/
theorem rankDeficient_jet_eq_preimage_product (hD : 2 ≤ D) :
    {J : Jets.OrdinaryJet n q D | (Local.derivativeMatrix hD J).rank < q} =
      (derivativeRankFiberEquiv n q D hD) ⁻¹'
        ({A : Local.DerivativeRow n → Fin q → ℝ | (Matrix.of A).rank < q} ×ˢ univ) := by
  ext J
  simp only [mem_ofPred_eq, mem_preimage, mem_prod, mem_univ, and_true, derivativeRankFiberEquiv_fst]


/-- The unused coordinates occupy precisely the complementary finite dimension. -/
theorem card_unusedDerivativeIndex (hD : 2 ≤ D) :
    Fintype.card (UnusedDerivativeIndex n D hD) = (n+D).choose n - (n + (n+1).choose 2) := by
  have h := Fintype.card_congr (rowIndexPartition n D hD)
  simp only [Fintype.card_sum, Fintype.card_fin, Sym2.card, Jets.card_jetIndex] at h
  omega

/-- Every derivative matrix is realized by an actual globally smooth map at zero. -/
theorem exists_smooth_derivativeMatrix (hD : 2 ≤ D) (A : Matrix (Local.DerivativeRow n) (Fin q) ℝ) :
    ∃ f : (Fin n → ℝ) → Fin q → ℝ, ContDiff ℝ ∞ f ∧
      Local.derivativeMatrix hD (Jets.jetAt D f 0) = A := by
  obtain ⟨J, hJ⟩ := derivativeMatrix_surjective hD A
  obtain ⟨f, hf, hj⟩ := Jets.exists_contDiff_jetAt_eq J
  exact ⟨f, hf, hj ▸ hJ⟩

/-- Closedness for the actual primary jet extraction, using the standard deficient
matrix locus. -/
theorem isClosed_rankDeficient_jet (hD : 2 ≤ D) :
    IsClosed {J : Jets.OrdinaryJet n q D | (Local.derivativeMatrix hD J).rank < q} := by
  simpa only [Fintype.card_fin] using
    (GenericRigidity.isClosed_rankDeficient_preimage
      (J := Local.derivativeMatrix (n := n) (q := q) hD)
      (continuous_pi fun r ↦ continuous_pi fun a ↦
        (continuous_apply (Local.rowIndex hD r)).comp (continuous_apply a)))

end GenericRigidity.LocalRigidity
