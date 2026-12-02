module

public import GenericRigidity.Exceptional.AlgebraicCoverInduction
public import GenericRigidity.Exceptional.PrimeTriangularCover
public import GenericRigidity.Exceptional.VanishingIdeal

public section

namespace GenericRigidity.Exceptional

open MvPolynomial Set

variable {σ : Type} [Fintype σ]

/-- A real algebraic set has a countable differentiable parametrization of
dimension at most the transcendence degree bound of its coordinate ring. -/
theorem exists_countable_differentiable_cover_zeroLocus
    (I : Ideal (MvPolynomial σ ℝ)) (d : ℕ)
    (h : Algebra.trdeg ℝ (MvPolynomial σ ℝ ⧸ I) ≤ (d : Cardinal)) :
    Nonempty (CountableDifferentiableCover.{0,0} (σ → ℝ) d (zeroLocus ℝ I)) := by
  apply exists_countable_differentiable_cover_zeroLocus_of_prime_steps I d
  intro J hIJ hprime
  letI : J.IsPrime := hprime
  apply exists_primePolynomial_openPiece_cover J
  exact (trdeg_le_of_surjective (Ideal.Quotient.factorₐ ℝ hIJ)
    (Ideal.Quotient.factor_surjective hIJ)).trans h

/-- Taking Euclidean closure of the nonvanishing stratum preserves the
dimension bound furnished by its localized polynomial equations. -/
theorem exists_countable_differentiable_cover_closure_nonvanishing_stratum
    (I : Ideal (MvPolynomial σ ℝ)) (M : MvPolynomial σ ℝ) (d : ℕ)
    (h : Algebra.trdeg ℝ (Localization.Away M ⧸
      I.map (algebraMap _ (Localization.Away M))) ≤ (d : Cardinal)) :
    Nonempty (CountableDifferentiableCover.{0,0} (σ → ℝ) d
      (closure (zeroLocus ℝ I ∩ {x | eval x M ≠ 0}))) := by
  let S := closure (zeroLocus ℝ I ∩ {x | eval x M ≠ 0})
  have hS : Algebra.trdeg ℝ (MvPolynomial σ ℝ ⧸ vanishingIdeal ℝ S) ≤ (d : Cardinal) :=
    (trdeg_closure_nonvanishing_stratum_le I M).trans h
  obtain ⟨c⟩ := exists_countable_differentiable_cover_zeroLocus (vanishingIdeal ℝ S) d hS
  exact ⟨c.restrict (subset_closure.trans (closure_subset_zeroLocus_vanishingIdeal S))⟩

end GenericRigidity.Exceptional
