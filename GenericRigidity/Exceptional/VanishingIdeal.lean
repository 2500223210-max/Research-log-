module

public import Mathlib.RingTheory.Nullstellensatz
public import Mathlib.RingTheory.AlgebraicIndependent.Basic
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.Ideal
public import Mathlib.Topology.Algebra.MvPolynomial
public import Mathlib.Topology.Algebra.Ring.Real

/-! Algebraic equations of the closure of a real polynomial stratum. -/

@[expose] public section

namespace GenericRigidity.Exceptional

open MvPolynomial

variable {σ : Type*}

/-- Common real zeros of an ideal form a closed subset for the product topology. -/
theorem isClosed_real_zeroLocus (I : Ideal (MvPolynomial σ ℝ)) :
    IsClosed (zeroLocus ℝ I) := by
  have h : zeroLocus ℝ I = ⋂ p : I, {x | eval x p.val = 0} := by
    ext x
    simp only [mem_zeroLocus_iff, Set.mem_iInter, Set.mem_setOf_eq,
      aeval_eq_eval, Subtype.forall]
  rw [h]
  exact isClosed_iInter fun p => isClosed_eq p.val.continuous_eval continuous_const

/-- Every polynomial vanishing on a set also vanishes on its topological closure. -/
theorem closure_subset_zeroLocus_vanishingIdeal (S : Set (σ → ℝ)) :
    closure S ⊆ zeroLocus ℝ (vanishingIdeal ℝ S) :=
  closure_minimal (zeroLocus_vanishingIdeal_le S) (isClosed_real_zeroLocus _)

theorem vanishingIdeal_closure (S : Set (σ → ℝ)) :
    vanishingIdeal ℝ (closure S) = vanishingIdeal ℝ S :=
  le_antisymm (vanishingIdeal_anti_mono subset_closure)
    (le_zeroLocus_iff_le_vanishingIdeal.mp (closure_subset_zeroLocus_vanishingIdeal S))

/-- Real points define a radical vanishing ideal. -/
theorem real_vanishingIdeal_isRadical (S : Set (σ → ℝ)) :
    (vanishingIdeal ℝ S).IsRadical := by
  intro P hP
  obtain ⟨n, hn⟩ := Ideal.mem_radical_iff.mp hP
  rw [mem_vanishingIdeal_iff] at hn ⊢
  intro x hx
  have hz := hn x hx
  rw [map_pow] at hz
  exact eq_zero_of_pow_eq_zero hz

/-- A multiplier nonzero at every point of a set can be cancelled in its
vanishing ideal, with any power of the multiplier. -/
theorem pow_mul_mem_vanishingIdeal_iff {S : Set (σ → ℝ)} {M P : MvPolynomial σ ℝ}
    (hM : ∀ x ∈ S, eval x M ≠ 0) (n : ℕ) :
    M ^ n * P ∈ vanishingIdeal ℝ S ↔ P ∈ vanishingIdeal ℝ S := by
  simp only [mem_vanishingIdeal_iff, map_mul, map_pow, aeval_eq_eval]
  exact ⟨fun h x hx => (mul_eq_zero.mp (h x hx)).resolve_left (pow_ne_zero n (hM x hx)),
    fun h x hx => mul_eq_zero.mpr (Or.inr (h x hx))⟩

/-- Extend an ideal to the localization away from `M` and contract it back
to the original polynomial ring. -/
noncomputable def awaySaturation (I : Ideal (MvPolynomial σ ℝ))
    (M : MvPolynomial σ ℝ) : Ideal (MvPolynomial σ ℝ) :=
  Ideal.comap (algebraMap _ (Localization.Away M)) (I.map (algebraMap _ (Localization.Away M)))

theorem mem_awaySaturation_iff {I : Ideal (MvPolynomial σ ℝ)} {M P : MvPolynomial σ ℝ} :
    P ∈ awaySaturation I M ↔ ∃ e : ℕ, M ^ e * P ∈ I := by
  rw [awaySaturation, Ideal.mem_comap,
    IsLocalization.algebraMap_mem_map_algebraMap_iff (Submonoid.powers M)]
  constructor
  · rintro ⟨m, ⟨e, rfl⟩, hm⟩
    exact ⟨e, hm⟩
  · rintro ⟨e, he⟩
    exact ⟨M ^ e, ⟨e, rfl⟩, he⟩

/-- The vanishing ideal of a set is saturated away from every polynomial
nonzero on that set. -/
theorem awaySaturation_vanishingIdeal {S : Set (σ → ℝ)} {M : MvPolynomial σ ℝ}
    (hM : ∀ x ∈ S, eval x M ≠ 0) :
    awaySaturation (vanishingIdeal ℝ S) M = vanishingIdeal ℝ S := by
  ext P
  simp only [mem_awaySaturation_iff, pow_mul_mem_vanishingIdeal_iff hM]
  exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨0, h⟩⟩

/-- Removing the points where `M` vanishes lets the stratum satisfy
every saturated equation of the original zero locus. -/
theorem awaySaturation_le_vanishingIdeal_nonvanishing_stratum
    (I : Ideal (MvPolynomial σ ℝ)) (M : MvPolynomial σ ℝ) :
    awaySaturation I M ≤ vanishingIdeal ℝ (zeroLocus ℝ I ∩ {x | eval x M ≠ 0}) := by
  intro P hP
  obtain ⟨n, hn⟩ := mem_awaySaturation_iff.mp hP
  apply (pow_mul_mem_vanishingIdeal_iff
    (S := zeroLocus ℝ I ∩ {x | eval x M ≠ 0}) (M := M) (fun _ hx => hx.2) n).mp
  exact (vanishingIdeal_anti_mono Set.inter_subset_left) (le_vanishingIdeal_zeroLocus I hn)

/-- The topological closure of the nonvanishing stratum satisfies the
radical of the saturated ideal of its defining equations. -/
theorem closure_nonvanishing_stratum_subset_zeroLocus
    (I : Ideal (MvPolynomial σ ℝ)) (M : MvPolynomial σ ℝ) :
    closure (zeroLocus ℝ I ∩ {x | eval x M ≠ 0}) ⊆
      zeroLocus ℝ (awaySaturation I M).radical := by
  refine (closure_subset_zeroLocus_vanishingIdeal _).trans (zeroLocus_anti_mono ?_)
  exact (Ideal.radical_mono (awaySaturation_le_vanishingIdeal_nonvanishing_stratum I M)).trans
    (real_vanishingIdeal_isRadical _)

/-- The coordinate ring of the saturated equations embeds in the quotient
by the original equations on the localization chart. -/
theorem exists_injective_saturatedChart_hom
    (I : Ideal (MvPolynomial σ ℝ)) (M : MvPolynomial σ ℝ) :
    ∃ f : (MvPolynomial σ ℝ ⧸ awaySaturation I M) →ₐ[ℝ]
        (Localization.Away M ⧸ I.map (algebraMap _ (Localization.Away M))),
      Function.Injective f := by
  let R := MvPolynomial σ ℝ
  let A := Localization.Away M
  let J := I.map (algebraMap R A)
  let g : R →ₐ[ℝ] (A ⧸ J) :=
    (Ideal.Quotient.mkₐ ℝ J).comp (IsScalarTower.toAlgHom ℝ R A)
  have hker : awaySaturation I M = RingHom.ker g := by
    ext P
    change algebraMap R A P ∈ J ↔ Ideal.Quotient.mk J (algebraMap R A P) = 0
    exact Ideal.Quotient.eq_zero_iff_mem.symm
  rw [hker]
  exact ⟨Ideal.kerLiftAlg g, Ideal.kerLiftAlg_injective g⟩


/-- The transcendence degree of the closure's real coordinate ring is
bounded by that of the localized chart ring. -/
theorem trdeg_closure_nonvanishing_stratum_le
    (I : Ideal (MvPolynomial σ ℝ)) (M : MvPolynomial σ ℝ) :
    Algebra.trdeg ℝ (MvPolynomial σ ℝ ⧸
        vanishingIdeal ℝ (closure (zeroLocus ℝ I ∩ {x | eval x M ≠ 0}))) ≤
      Algebra.trdeg ℝ (Localization.Away M ⧸ I.map (algebraMap _ (Localization.Away M))) := by
  rw [vanishingIdeal_closure]
  let h := awaySaturation_le_vanishingIdeal_nonvanishing_stratum I M
  obtain ⟨f, hf⟩ := exists_injective_saturatedChart_hom I M
  exact (trdeg_le_of_surjective (Ideal.Quotient.factorₐ ℝ h)
    (Ideal.Quotient.factor_surjective h)).trans (trdeg_le_of_injective f hf)


end GenericRigidity.Exceptional

