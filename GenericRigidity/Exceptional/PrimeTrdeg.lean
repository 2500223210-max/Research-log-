module

public import Mathlib.RingTheory.AlgebraicIndependent.Basic
public import Mathlib.RingTheory.Ideal.MinimalPrime.Noetherian
public import Mathlib.RingTheory.Ideal.Quotient.Operations

/-! Transcendence degree of a Noetherian algebra can be bounded by checking
its finitely many minimal-prime quotients. -/

public section

namespace GenericRigidity.Exceptional

open MvPolynomial

/-- A uniform bound on the transcendence degrees of the minimal-prime
quotients bounds the algebra itself. -/
theorem trdeg_le_of_minimalPrimes_quotients {K A : Type*} [Field K] [CommRing A]
    [Algebra K A] [IsNoetherianRing A] {d : Cardinal}
    (h : ∀ I ∈ minimalPrimes A, Algebra.trdeg K (A ⧸ I) ≤ d) :
    Algebra.trdeg K A ≤ d := by
  classical
  rw [Algebra.trdeg]
  refine ciSup_le' fun s => ?_
  by_contra hs
  let x (i : s.val) : A := i.val
  have hx : AlgebraicIndependent K x := s.property
  letI := (minimalPrimes.finite_of_isNoetherianRing A).fintype
  have hrel (I : minimalPrimes A) : ∃ P : MvPolynomial s.val K, P ≠ 0 ∧
      aeval (fun i => Ideal.Quotient.mk I.val (x i)) P = 0 := by
    have hdep : ¬ AlgebraicIndependent K (fun i => Ideal.Quotient.mk I.val (x i)) := by
      intro hi
      exact hs (hi.cardinalMk_le_trdeg.trans (h I.val I.property))
    rw [algebraicIndependent_iff] at hdep
    push Not at hdep
    obtain ⟨P, hp, hn⟩ := hdep
    exact ⟨P, hn, hp⟩
  choose P hP using hrel
  let Q : MvPolynomial s.val K := ∏ i, P i
  have hQ : Q ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ => (hP i).1
  have hrad : aeval x Q ∈ (⊥ : Ideal A).radical := by
    rw [← Ideal.sInf_minimalPrimes]
    apply Ideal.mem_sInf.mpr
    intro I hI
    let i : minimalPrimes A := ⟨I, hI⟩
    have hterm : aeval x (P i) ∈ I := by
      apply Ideal.Quotient.eq_zero_iff_mem.mp
      change (Ideal.Quotient.mkₐ K I) (aeval x (P i)) = 0
      rw [comp_aeval_apply]
      exact (hP i).2
    change aeval x (∏ i, P i) ∈ I
    rw [map_prod]
    exact I.prod_mem (Finset.mem_univ i) hterm
  obtain ⟨n, hn⟩ := Ideal.mem_radical_iff.mp hrad
  have hzero : aeval x (Q ^ n) = 0 := by
    rw [map_pow]
    exact Ideal.mem_bot.mp hn
  exact (pow_ne_zero n hQ) ((algebraicIndependent_iff.mp hx) _ hzero)

/-- On a Noetherian algebra, the transcendence-degree bound is equivalent
to the same bound for every minimal-prime quotient. -/
theorem trdeg_le_iff_minimalPrimes_quotients {K A : Type*} [Field K] [CommRing A]
    [Algebra K A] [IsNoetherianRing A] {d : Cardinal} :
    Algebra.trdeg K A ≤ d ↔ ∀ I ∈ minimalPrimes A, Algebra.trdeg K (A ⧸ I) ≤ d := by
  refine ⟨fun h I _ => ?_, trdeg_le_of_minimalPrimes_quotients⟩
  exact (trdeg_le_of_surjective (Ideal.Quotient.mkₐ K I) Ideal.Quotient.mk_surjective).trans h

end GenericRigidity.Exceptional

