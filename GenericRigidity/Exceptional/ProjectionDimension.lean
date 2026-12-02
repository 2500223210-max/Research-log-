module
public import GenericRigidity.Exceptional.VanishingIdeal
public import GenericRigidity.Jets.OrderZero

public section

namespace GenericRigidity.Exceptional

open MvPolynomial

/-- If a coordinate projection of a real set has a nonempty open piece, then
its projected coordinate functions are algebraically independent. -/
theorem algebraicIndependent_coordinate_quotient_of_open_projection
    {σ ι : Type} [Fintype ι] (S : Set (σ → ℝ)) (π : ι → σ)
    {U : Set (ι → ℝ)} (ho : IsOpen U) (hne : U.Nonempty)
    (hU : U ⊆ (fun x => x ∘ π) '' S) :
    AlgebraicIndependent ℝ
      (fun i : ι => Ideal.Quotient.mk (vanishingIdeal ℝ S) (X (π i))) := by
  rw [algebraicIndependent_iff]
  intro P hP
  have hcomp : aeval (fun i : ι =>
      Ideal.Quotient.mk (vanishingIdeal ℝ S) (X (π i))) =
      (Ideal.Quotient.mkₐ ℝ (vanishingIdeal ℝ S)).comp (rename π) := by
    apply MvPolynomial.algHom_ext
    intro i
    simp
  rw [hcomp] at hP
  have hmem : rename π P ∈ vanishingIdeal ℝ S := Ideal.Quotient.eq_zero_iff_mem.mp hP
  apply GenericRigidity.Jets.eq_zero_of_eval_on_open P ho hne
  intro x hx
  obtain ⟨y, hy, rfl⟩ := hU hx
  rw [← eval_rename]
  exact (mem_vanishingIdeal_iff.mp hmem) y hy

/-- The number of coordinates in an open projection is bounded by the
transcendence degree of the real coordinate ring. -/
theorem card_le_trdeg_of_open_projection {σ ι : Type} [Fintype ι]
    (S : Set (σ → ℝ)) (π : ι → σ) {U : Set (ι → ℝ)}
    (ho : IsOpen U) (hne : U.Nonempty) (hU : U ⊆ (fun x => x ∘ π) '' S) :
    (Fintype.card ι : Cardinal) ≤ Algebra.trdeg ℝ (MvPolynomial σ ℝ ⧸ vanishingIdeal ℝ S) := by
  simpa using
    (algebraicIndependent_coordinate_quotient_of_open_projection S π ho hne hU).cardinalMk_le_trdeg

end GenericRigidity.Exceptional

