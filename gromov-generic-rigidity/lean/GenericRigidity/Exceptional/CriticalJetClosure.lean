module

public import GenericRigidity.Exceptional.ClosedPolynomialCover
public import GenericRigidity.Exceptional.PolynomialBadSet
public import GenericRigidity.Exceptional.PrimeTrdeg
public import GenericRigidity.Exceptional.LocalizedJetCoordinates
public import GenericRigidity.Exceptional.CriticalJetAffine
public import Mathlib.RingTheory.Localization.Ideal
public import Mathlib.RingTheory.Localization.Submodule

@[expose] public section

namespace GenericRigidity.Exceptional

open MvPolynomial Set Jets

variable {n q s : ℕ}

/-- Polynomial equations cutting out the zero value and all vanishing total
derivatives used in the critical fiber. -/
noncomputable def criticalJetIdeal (R : MvPolynomial (Fin q × JetIndex n s) ℝ) :
    Ideal (MvPolynomial (Fin q × JetIndex n (s + 1)) ℝ) :=
  Ideal.span (insert (rename liftJetVariable R) (range (fun i => totalDerivative i R)))

theorem criticalBadFiber_eq_closure_zeroLocus
    (R S : MvPolynomial (Fin q × JetIndex n s) ℝ) :
    criticalBadFiber R S =
      closure (zeroLocus ℝ (criticalJetIdeal R) ∩
        {u | eval u (rename liftJetVariable S) ≠ 0}) := by
  unfold criticalBadFiber
  congr 1
  ext u
  change (_ ∧ _ ∧ _) ↔ u ∈ zeroLocus ℝ (criticalJetIdeal R) ∧ _
  rw [mem_zeroLocus_iff]
  constructor
  · rintro ⟨hR, hS, hD⟩
    refine ⟨?_, hS⟩
    have hk : criticalJetIdeal R ≤ RingHom.ker (eval u) := by
      apply Ideal.span_le.mpr
      rintro _ (rfl | ⟨i, rfl⟩)
      · exact RingHom.mem_ker.mpr hR
      · exact RingHom.mem_ker.mpr (hD i)
    exact fun P hP => RingHom.mem_ker.mp (hk hP)
  · rintro ⟨hz, hS⟩
    refine ⟨hz _ (Ideal.subset_span (mem_insert _ _)), hS, fun i => hz _ ?_⟩
    exact Ideal.subset_span (mem_insert_of_mem _ ⟨i, rfl⟩)

/-- Passing from domain quotients of a localized critical chart to the
closed real critical fiber retains the same differentiable dimension bound. -/
theorem exists_countable_cover_criticalBadFiber_of_localized_prime_bounds
    (R S : MvPolynomial (Fin q × JetIndex n s) ℝ) (d : ℕ)
    (hbound :
      let M := rename liftJetVariable S
      let A := Localization.Away M ⧸ (criticalJetIdeal R).map (algebraMap _ (Localization.Away M))
      ∀ P : Ideal A, P.IsPrime → Algebra.trdeg ℝ (A ⧸ P) ≤ (d : Cardinal)) :
    Nonempty (CountableDifferentiableCover.{0,0} ((Fin q × JetIndex n (s + 1)) → ℝ) d
      (criticalBadFiber R S)) := by
  rw [criticalBadFiber_eq_closure_zeroLocus]
  apply exists_countable_differentiable_cover_closure_nonvanishing_stratum
  apply trdeg_le_of_minimalPrimes_quotients
  intro P hP
  exact hbound P hP.1.1

private theorem card_le_sub_succ_of_lt_sub {t : Cardinal} {D k : ℕ}
    (h : t < ((D - k : ℕ) : Cardinal)) :
    t ≤ ((D - (k + 1) : ℕ) : Cardinal) := by
  have hfin : t < Cardinal.aleph0 := h.trans Cardinal.natCast_lt_aleph0
  have hcast : (t.toNat : Cardinal) = t := Cardinal.cast_toNat_of_lt_aleph0 hfin
  rw [← hcast] at h
  have hnat : t.toNat < D - k := by exact_mod_cast h
  rw [← hcast]
  exact_mod_cast (show t.toNat ≤ D - (k + 1) by omega)

set_option maxHeartbeats 1000000 in
/-- The closed exceptional fiber attached to a highest-order derivative
step has codimension at least the source dimension plus one. -/
theorem exists_countable_cover_criticalBadFiber_pderiv
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (z₀ : Fin q × JetIndex n s)
    (hz₀ : z₀ ∈ R.vars)
    (hmax : ∀ z ∈ R.vars, z.1 = z₀.1 → order z.2.val ≤ order z₀.2.val) :
    Nonempty (CountableDifferentiableCover.{0,0}
      ((Fin q × JetIndex n (s + 1)) → ℝ)
      (Fintype.card (Fin q × JetIndex n (s + 1)) - (n + 1))
      (criticalBadFiber R (pderiv z₀ R))) := by
  classical
  let V := Fin q × JetIndex n (s + 1)
  let M : MvPolynomial V ℝ := rename liftJetVariable (pderiv z₀ R)
  let L := Localization.Away M
  let I : Ideal L := (criticalJetIdeal R).map (algebraMap (MvPolynomial V ℝ) L)
  let A := L ⧸ I
  apply exists_countable_cover_criticalBadFiber_of_localized_prime_bounds
  change ∀ P : Ideal A, P.IsPrime → Algebra.trdeg ℝ (A ⧸ P) ≤
    ((Fintype.card V - (n + 1) : ℕ) : Cardinal)
  intro P hP
  letI : P.IsPrime := hP
  obtain ⟨u, v, hgen, hvan, hv⟩ := exists_localizedQuotient_coordinates M (criticalJetIdeal R) P
  have hR : aeval u (rename liftJetVariable R) = 0 :=
    hvan _ (Ideal.subset_span (mem_insert _ _))
  have hD (i : Fin n) : aeval u (totalDerivative i R) = 0 :=
    hvan _ (Ideal.subset_span (mem_insert_of_mem _ ⟨i, rfl⟩))
  exact card_le_sub_succ_of_lt_sub
    (criticalChart_trdeg_lt_card (A := A ⧸ P) R z₀ hz₀ hmax u v hgen hR hD hv)

end GenericRigidity.Exceptional
