module

public import GenericRigidity.Exceptional.HighestOrderBlock
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Logic.Embedding.Set

/-! # Nonvanishing column minors and finite elimination-chart covers -/

@[expose] public section

open Set Function Matrix MvPolynomial
open scoped Classical

namespace GenericRigidity.Exceptional

variable {n : ℕ} {H : Type*} [Fintype H]

/-- A surjective rectangular matrix has a nonsingular square column minor. -/
theorem exists_column_minor_of_surjective (A : Matrix (Fin n) H ℝ) (hA : Surjective A.mulVec) :
    ∃ c : Fin n ↪ H, (A.submatrix id c).det ≠ 0 := by
  classical
  have hspan : Submodule.span ℝ (range A.col) = ⊤ := by
    rw [← Matrix.range_mulVecLin, LinearMap.range_eq_top]
    exact hA
  obtain ⟨κ, pick, hpick, hs, hi⟩ := exists_linearIndependent' ℝ A.col
  let b := Module.Basis.mk hi (by rw [hs, hspan])
  let : Fintype κ := FiniteDimensional.fintypeBasisIndex b
  have hc : Fintype.card κ = n := by
    simpa using (Module.finrank_eq_card_basis b).symm
  let e := (Fintype.equivFinOfCardEq hc).symm
  let c := e.toEmbedding.trans (⟨pick, hpick⟩ : κ ↪ H)
  refine ⟨c, isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det _).mp
    (Matrix.linearIndependent_col_iff_isUnit.mp ?_))⟩
  exact hi.comp e e.injective

/-- For any family of matrices, its full-row-rank locus is covered by the finite
collection of nonvanishing column-minor patches. -/
theorem surjective_subset_minor_cover {X : Type*} (A : X → Matrix (Fin n) H ℝ) :
    {x | Surjective (A x).mulVec} ⊆ ⋃ c : Fin n ↪ H, {x | ((A x).submatrix id c).det ≠ 0} := by
  intro x hx
  obtain ⟨c, hc⟩ := exists_column_minor_of_surjective (A x) hx
  exact mem_iUnion.mpr ⟨c, hc⟩

/-- Label the distinguished scalar and pivot columns as prescribed, and enumerate
the remaining coordinates by an exactly sized finite type. -/
theorem exists_equiv_fin_sum_option {J : Type*} [Fintype J] (c : Fin n ↪ J)
    (ell : J) (hell : ell ∉ range c) :
    ∃ e : J ≃ Fin (Fintype.card J - (n+1)) ⊕ Option (Fin n),
      e ell = Sum.inr none ∧ ∀ j, e (c j) = Sum.inr (some j) := by
  classical
  let p := c.optionElim ell hell
  let r := Equiv.ofInjective p p.injective
  let T := range p
  have hc : Fintype.card (↥Tᶜ) = Fintype.card J - (n+1) := by
    rw [Fintype.card_compl_set, ← Fintype.card_congr r]
    simp
  let f := Fintype.equivFinOfCardEq hc
  let g := ((Equiv.sumCongr f.symm r).trans (Equiv.sumComm _ _)).trans (Equiv.Set.sumCompl T)
  refine ⟨g.symm, g.symm_apply_eq.mpr rfl, fun j => g.symm_apply_eq.mpr rfl⟩

open GenericRigidity.Jets

variable {q s : ℕ}
local notation "V" => fun n q s => Fin q × JetIndex n s

/-- The high-column matrix on an ordinary next-jet fiber. -/
noncomputable def highestShiftMatrix (R : MvPolynomial (V n q s) ℝ) (a : Fin q)
    (α : JetIndex n s) (z : V n q (s+1) → ℝ) :
    Matrix (Fin n) {h : V n q (s+1) // h.1 = a ∧ h.2.val.degree = α.val.degree + 1} ℝ :=
  fun i h => ∑ w, if nextJetVariable i w = h.val then
    eval z (rename liftJetVariable (pderiv w R)) else 0

/-- At a jet with nonzero chosen partial, the square minor can be selected entirely
among variables of the specified component and of order exactly one higher. -/
theorem exists_highestShiftMinor {R : MvPolynomial (V n q s) ℝ} {a : Fin q}
    (α : JetIndex n s) (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree)
    (z : V n q (s+1) → ℝ) (hn : eval z (rename liftJetVariable (pderiv (a, α) R)) ≠ 0) :
    ∃ c : Fin n ↪ {h : V n q (s+1) // h.1 = a ∧ h.2.val.degree = α.val.degree + 1},
      ((highestShiftMatrix R a α z).submatrix id c).det ≠ 0 := by
  classical
  let t := α.val.degree
  let T := highestExponents n s t
  let A := symbolOfCoefficients T (highestCoefficient R z a)
  have hm : α.val ∈ T := Finset.mem_image.mpr
    ⟨α, Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl⟩, rfl⟩
  have hA : A ≠ 0 := by
    intro hz
    have h := congrArg (fun P : MvPolynomial (Fin n) ℝ => P.coeff α.val) hz
    simp [A, coeff_symbolOfCoefficients, hm, highestCoefficient, α.property, hn] at h
  have hsub : A.support ⊆ T := by
    intro β hb
    by_contra h
    exact (mem_support_iff.mp hb) (by simp [A, coeff_symbolOfCoefficients, h])
  have hdeg : ∀ β ∈ A.support, β.degree = t := by
    intro β hb
    obtain ⟨b, hb', rfl⟩ := Finset.mem_image.mp (hsub hb)
    exact (Finset.mem_filter.mp hb').2
  apply exists_column_minor_of_surjective
  intro y
  obtain ⟨v, hv⟩ := orderSymbolContraction_surjective hA hdeg y
  let v' := highestVariation (n := n) (s := s) a t v
  refine ⟨fun h => v' h.val, ?_⟩
  funext i
  rw [← hv, orderSymbolContraction_apply]
  change (∑ h : {h : V n q (s+1) // h.1 = a ∧ h.2.val.degree = t+1},
    (∑ w : V n q s, if nextJetVariable i w = h.val then
    eval z (rename liftJetVariable (pderiv w R)) else 0) * v' h.val) = _
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  have hinner (w : V n q s) :
      (∑ h : {h : V n q (s+1) // h.1 = a ∧ h.2.val.degree = t+1},
        (if nextJetVariable i w = h.val then eval z (rename liftJetVariable (pderiv w R))
          else 0) * v' h.val) = eval z (rename liftJetVariable (pderiv w R)) *
            v' (nextJetVariable i w) := by
    let b := nextJetVariable i w
    by_cases hb : b.1 = a ∧ b.2.val.degree = t+1
    · let c : {h : V n q (s+1) // h.1 = a ∧ h.2.val.degree = t+1} := ⟨b, hb⟩
      rw [Finset.sum_eq_single c]
      · simp [c, b]
      · intro j _ hj
        have hn' : b ≠ j.val := fun e => hj (Subtype.ext e.symm)
        simp [← show b = nextJetVariable i w from rfl, hn']
      · simp
    · have hz : v' b = 0 := by
        by_cases ha : b.1 = a
        · have hd : b.2.val.degree ≠ t+1 := fun he => hb ⟨ha, he⟩
          simp [v', highestVariation, ha, hd]
        · simp [v', highestVariation, ha]
      change _ = _ * v' b
      rw [hz, mul_zero]
      apply Finset.sum_eq_zero
      intro j _
      have hn' : b ≠ j.val := fun he => hb (he ▸ j.property)
      simp [← show b = nextJetVariable i w from rfl, hn']
  simp_rw [hinner]
  rw [← fderiv_totalDerivative_highestVariation hmax,
    fderiv_totalDerivative_highest_sum hmax]
  symm
  calc
    _ = ∑ β ∈ T, A.coeff β * (if h : (β + Finsupp.single i 1).degree = t+1
          then v ⟨_, h⟩ else 0) := by
      apply Finset.sum_subset hsub
      intro β _ hnot
      simp [notMem_support_iff.mp hnot]
    _ = _ := Finset.sum_congr rfl fun β hb => by rw [show A.coeff β = highestCoefficient R z a β from by simp [A, coeff_symbolOfCoefficients, hb]]

end GenericRigidity.Exceptional
