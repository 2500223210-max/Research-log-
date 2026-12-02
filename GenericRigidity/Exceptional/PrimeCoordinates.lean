module

public import GenericRigidity.Jets.HighestRelation
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.Nullstellensatz

/-! A maximal independent set of coordinate variables admits simple-root
relations for all remaining coordinates. -/

public section

namespace GenericRigidity.Exceptional

open MvPolynomial
open GenericRigidity.Jets

private theorem exists_maximal_independent_coordinates {σ : Type} [Fintype σ]
    {A : Type*} [CommRing A] [Algebra ℝ A] [Nontrivial A] (x : σ → A) :
    ∃ S : Finset σ, AlgebraicIndependent ℝ (fun i : S => x i.val) ∧
      ∀ j ∉ S, ¬ AlgebraicIndependent ℝ (Option.elim' (x j) (fun i : S => x i.val)) := by
  classical
  let candidates := (Finset.univ : Finset (Finset σ)).filter
    (fun S : Finset σ => AlgebraicIndependent ℝ (fun i : S => x i.val))
  have hempty : (∅ : Finset σ) ∈ candidates := by
    apply Finset.mem_filter.mpr
    exact ⟨Finset.mem_univ _, algebraicIndependent_empty_type⟩
  obtain ⟨S, hS, hmax⟩ := Finset.exists_max_image candidates Finset.card ⟨∅, hempty⟩
  refine ⟨S, (Finset.mem_filter.mp hS).2, ?_⟩
  intro j hj hopt
  let e : (↑(insert j S) : Type) ≃ Option S := Finset.subtypeInsertEquivOption hj
  have he :
      (Option.elim' (x j) (fun i : S => x i.val)) ∘ e =
        (fun i : (↑(insert j S) : Type) => x i.val) := by
    funext i
    obtain ⟨o, rfl⟩ := e.symm.surjective i
    simp only [Function.comp_apply, Equiv.apply_symm_apply]
    cases o <;> rfl
  have hlarge := hopt.comp e e.injective
  rw [he] at hlarge
  have hle := hmax (insert j S) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlarge⟩)
  rw [Finset.card_insert_of_notMem hj] at hle
  omega

private theorem exists_simpleRoot_relation {ι : Type} {A : Type*}
    [CommRing A] [Algebra ℝ A] (x : ι → A) (y : A)
    (hx : AlgebraicIndependent ℝ x)
    (hdep : ¬ AlgebraicIndependent ℝ (Option.elim' y x)) :
    ∃ P : MvPolynomial (Option ι) ℝ, aeval (Option.elim' y x) P = 0 ∧
      aeval (Option.elim' y x) (pderiv none P) ≠ 0 := by
  classical
  let f := Option.elim' y x
  have hex : ∃ P : MvPolynomial (Option ι) ℝ, P ≠ 0 ∧ aeval f P = 0 := by
    rw [algebraicIndependent_iff] at hdep
    push Not at hdep
    obtain ⟨P, hp, hn⟩ := hdep
    exact ⟨P, hn, hp⟩
  have hcover (i : Option ι) (hi : i ∉ ({none} : Finset (Option ι))) :
      i ∈ Set.range some := by
    cases i with
    | none => simp at hi
    | some i => exact ⟨i, rfl⟩
  have hinj : Function.Injective (aeval (R := ℝ) (f ∘ some)) :=
    algebraicIndependent_iff_injective_aeval.mp hx
  obtain ⟨P, i, hi, _, he, hd⟩ := exists_relation_pderiv_ne_zero_in_block
    {none} some (fun _ _ h => Option.some.inj h) hcover f hinj hex
  have hi' : i = none := Finset.mem_singleton.mp hi
  exact ⟨P, he, hi' ▸ hd⟩

/-- For a prime polynomial quotient, choose a maximal independent set of
coordinate variables. Each remaining coordinate satisfies an equation over
those variables whose partial derivative in the remaining coordinate lies
outside the prime. -/
theorem exists_prime_coordinate_simpleRoot_relations {σ : Type} [Fintype σ]
    (I : Ideal (MvPolynomial σ ℝ)) [I.IsPrime] :
    ∃ S : Finset σ,
      AlgebraicIndependent ℝ (fun i : S => Ideal.Quotient.mk I (X i.val)) ∧
      ∀ j ∉ S, ∃ P : MvPolynomial (Option S) ℝ,
        rename (Option.elim' j Subtype.val) P ∈ I ∧
        rename (Option.elim' j Subtype.val) (pderiv none P) ∉ I := by
  classical
  let x (i : σ) := Ideal.Quotient.mk I (X i)
  obtain ⟨S, hS, hmax⟩ := exists_maximal_independent_coordinates x
  refine ⟨S, hS, ?_⟩
  intro j hj
  obtain ⟨P, he, hd⟩ := exists_simpleRoot_relation (fun i : S => x i.val) (x j) hS (hmax j hj)
  let f : Option S → σ := Option.elim' j Subtype.val
  have hcomp : aeval (Option.elim' (x j) (fun i : S => x i.val)) =
      (Ideal.Quotient.mkₐ ℝ I).comp (rename f) := by
    apply MvPolynomial.algHom_ext
    intro i
    cases i <;> simp [x, f]
  rw [hcomp] at he hd
  exact ⟨P, Ideal.Quotient.eq_zero_iff_mem.mp he,
    fun hm => hd (Ideal.Quotient.eq_zero_iff_mem.mpr hm)⟩

/-- On the nonvanishing set of one polynomial outside the prime, all the
dependent coordinate equations simultaneously have simple roots. -/
theorem exists_prime_coordinate_simpleRoot_chart {σ : Type} [Fintype σ]
    (I : Ideal (MvPolynomial σ ℝ)) [I.IsPrime] :
    ∃ (S : Finset σ) (P : {j : σ // j ∉ S} → MvPolynomial (Option S) ℝ)
      (D : MvPolynomial σ ℝ),
      AlgebraicIndependent ℝ (fun i : S => Ideal.Quotient.mk I (X i.val)) ∧ D ∉ I ∧
      ∀ x ∈ zeroLocus ℝ I, eval x D ≠ 0 → ∀ j : {j : σ // j ∉ S},
        eval (Option.elim' (x j.val) (fun i : S => x i.val)) (P j) = 0 ∧
        eval (Option.elim' (x j.val) (fun i : S => x i.val)) (pderiv none (P j)) ≠ 0 := by
  classical
  obtain ⟨S, hS, hrel⟩ := exists_prime_coordinate_simpleRoot_relations I
  let f (j : {j : σ // j ∉ S}) : Option S → σ := Option.elim' j.val Subtype.val
  have hrel' (j : {j : σ // j ∉ S}) : ∃ P : MvPolynomial (Option S) ℝ,
      rename (f j) P ∈ I ∧ rename (f j) (pderiv none P) ∉ I := hrel j.val j.property
  choose P hP using hrel'
  let D : MvPolynomial σ ℝ := ∏ j, rename (f j) (pderiv none (P j))
  refine ⟨S, P, D, hS, ?_, ?_⟩
  · intro hD
    obtain ⟨j, _, hj⟩ := Ideal.IsPrime.prod_mem_iff.mp hD
    exact (hP j).2 hj
  · intro x hx hD j
    have hz : eval x (rename (f j) (P j)) = 0 := hx _ (hP j).1
    have hd : eval x (rename (f j) (pderiv none (P j))) ≠ 0 := by
      change eval x (∏ j, rename (f j) (pderiv none (P j))) ≠ 0 at hD
      rw [map_prod] at hD
      exact Finset.prod_ne_zero_iff.mp hD j (Finset.mem_univ _)
    rw [eval_rename] at hz hd
    have hcomp : x ∘ f j = Option.elim' (x j.val) (fun i : S => x i.val) := by
      funext z
      cases z <;> rfl
    rw [hcomp] at hz hd
    exact ⟨hz, hd⟩


end GenericRigidity.Exceptional

