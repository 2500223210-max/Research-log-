module

public import GenericRigidity.Exceptional.PolynomialSymbol
public import Mathlib.LinearAlgebra.Dimension.Constructions

/-! # The scalar equation and its total derivatives have joint rank n+1

The selected order-(t+1) variations do not change the first scalar equation. On that
block the total derivatives realize the homogeneous contraction. One lower-order variation
with nonzero scalar derivative therefore suffices for the augmented differential.
-/

public section

namespace GenericRigidity.Exceptional

open MvPolynomial

variable {ι K J : Type*} [Field K] [Fintype ι] [AddCommGroup J] [Module K J]

/-- Match the prescribed scalar variation first, then correct all total derivatives without
changing the scalar variation. The lower-order direction may change the total derivatives. -/
theorem augmentedSymbol_surjective {A : MvPolynomial ι K} {t : ℕ}
    (hA : A ≠ 0) (ht : ∀ β ∈ A.support, β.degree = t)
    (r : J →ₗ[K] K) (D : J →ₗ[K] (ι → K))
    (I : ({γ : ι →₀ ℕ // γ.degree = t + 1} → K) →ₗ[K] J)
    (w : J) (hw : r w ≠ 0) (hr : r.comp I = 0)
    (hD : D.comp I = orderSymbolContraction A (t + 1)) :
    Function.Surjective (r.prod D) := by
  rintro ⟨c, y⟩
  let u := (c / r w) • w
  have hu : r u = c := by simp [u, hw]
  obtain ⟨v, hv⟩ := orderSymbolContraction_surjective hA ht (y - D u)
  have hzero : r (I v) = 0 := LinearMap.congr_fun hr v
  have hcorrect : D (I v) = y - D u := (LinearMap.congr_fun hD v).trans hv
  refine ⟨u + I v, Prod.ext ?_ ?_⟩
  · change r (u + I v) = c
    simp [hu, hzero]
  · change D (u + I v) = y
    rw [map_add, hcorrect, add_sub_cancel]

/-- The common nonzero partial derivative proves both nonvanishing hypotheses: it is
the scalar row evaluated on the distinguished lower-order variation and a coefficient of A. -/
theorem augmentedSymbol_surjective_of_coeff {A : MvPolynomial ι K} {t : ℕ}
    (ht : ∀ β ∈ A.support, β.degree = t) (r : J →ₗ[K] K) (D : J →ₗ[K] (ι → K))
    (I : ({γ : ι →₀ ℕ // γ.degree = t + 1} → K) →ₗ[K] J)
    (w : J) (β : ι →₀ ℕ) (hw : r w = A.coeff β) (hβ : A.coeff β ≠ 0)
    (hr : r.comp I = 0) (hD : D.comp I = orderSymbolContraction A (t + 1)) :
    Function.Surjective (r.prod D) := by
  have hA : A ≠ 0 := by
    intro h
    simp [h] at hβ
  exact augmentedSymbol_surjective hA ht r D I w (hw ▸ hβ) hr hD

/-- Exact rank of the augmented differential; J need not be finite-dimensional. -/
theorem finrank_range_augmentedSymbol {A : MvPolynomial ι K} {t : ℕ}
    (hA : A ≠ 0) (ht : ∀ β ∈ A.support, β.degree = t)
    (r : J →ₗ[K] K) (D : J →ₗ[K] (ι → K))
    (I : ({γ : ι →₀ ℕ // γ.degree = t + 1} → K) →ₗ[K] J)
    (w : J) (hw : r w ≠ 0) (hr : r.comp I = 0)
    (hD : D.comp I = orderSymbolContraction A (t + 1)) :
    Module.finrank K (LinearMap.range (r.prod D)) = Fintype.card ι + 1 := by
  rw [LinearMap.range_eq_top.mpr (augmentedSymbol_surjective hA ht r D I w hw hr hD),
    finrank_top, Module.finrank_prod, Module.finrank_self, Module.finrank_fintype_fun_eq_card,
    Nat.add_comm]

/-- Codimension of the joint kernel as a vector subspace, before any
regular-level-set or semialgebraic-closure argument. -/
theorem finrank_quotKer_augmentedSymbol {A : MvPolynomial ι K} {t : ℕ}
    (hA : A ≠ 0) (ht : ∀ β ∈ A.support, β.degree = t)
    (r : J →ₗ[K] K) (D : J →ₗ[K] (ι → K))
    (I : ({γ : ι →₀ ℕ // γ.degree = t + 1} → K) →ₗ[K] J)
    (w : J) (hw : r w ≠ 0) (hr : r.comp I = 0)
    (hD : D.comp I = orderSymbolContraction A (t + 1)) :
    Module.finrank K (J ⧸ LinearMap.ker (r.prod D)) = Fintype.card ι + 1 :=
  (r.prod D).quotKerEquivRange.finrank_eq.trans (finrank_range_augmentedSymbol hA ht r D I w hw hr hD)

/-- Finite coefficient presentation of the highest-order symbol at the chosen jet. -/
noncomputable def symbolOfCoefficients (S : Finset (ι →₀ ℕ)) (a : (ι →₀ ℕ) → K) :
    MvPolynomial ι K := ∑ β ∈ S, monomial β (a β)

omit [Fintype ι] in
theorem coeff_symbolOfCoefficients (S : Finset (ι →₀ ℕ)) (a : (ι →₀ ℕ) → K)
    (β : ι →₀ ℕ) [DecidableEq ι] :
    (symbolOfCoefficients S a).coeff β = if β ∈ S then a β else 0 := by
  classical
  simp [symbolOfCoefficients]

/-- The concrete finite-sum formula can be used without proving a polynomial
identity for the highest block of D. The values a β may come from evaluated jet
partials and may vanish for any β other than the distinguished index. -/
theorem augmentedSymbol_surjective_of_coefficient_table [DecidableEq ι]
    (S : Finset (ι →₀ ℕ)) (a : (ι →₀ ℕ) → K) {t : ℕ}
    (ht : ∀ β ∈ S, β.degree = t) (r : J →ₗ[K] K) (D : J →ₗ[K] (ι → K))
    (I : ({γ : ι →₀ ℕ // γ.degree = t + 1} → K) →ₗ[K] J)
    (w : J) (β₀ : ι →₀ ℕ) (hmem : β₀ ∈ S) (hw : r w = a β₀) (hβ : a β₀ ≠ 0)
    (hr : ∀ v, r (I v) = 0)
    (hD : ∀ v i, D (I v) i = ∑ β ∈ S, a β *
      (if h : (β + Finsupp.single i 1).degree = t + 1
        then v ⟨β + Finsupp.single i 1, h⟩ else 0)) :
    Function.Surjective (r.prod D) := by
  classical
  let A := symbolOfCoefficients S a
  have hsub : A.support ⊆ S := by
    intro β hβ'
    by_contra hn
    exact (MvPolynomial.mem_support_iff.mp hβ') (by simp [A, coeff_symbolOfCoefficients, hn])
  have hcoeff (β) (h : β ∈ S) : A.coeff β = a β := by simp [A, coeff_symbolOfCoefficients, h]
  apply augmentedSymbol_surjective_of_coeff (A := A) (fun β h => ht β (hsub h))
    r D I w β₀ (hw.trans (hcoeff β₀ hmem).symm) (hcoeff β₀ hmem ▸ hβ)
  · ext v
    exact hr v
  · ext v i
    rw [LinearMap.comp_apply, hD]
    rw [orderSymbolContraction_apply]
    symm
    calc
      _ = ∑ β ∈ S, A.coeff β * (if h : (β + Finsupp.single i 1).degree = t + 1
          then v ⟨β + Finsupp.single i 1, h⟩ else 0) := by
        apply Finset.sum_subset hsub
        intro β _ hnot
        simp [MvPolynomial.notMem_support_iff.mp hnot]
      _ = _ := Finset.sum_congr rfl fun β h => by rw [hcoeff β h]

end GenericRigidity.Exceptional
