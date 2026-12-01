module

public import Mathlib.RingTheory.AlgebraicIndependent.Basic
public import Mathlib.Topology.Algebra.MvPolynomial
public import Mathlib.Topology.Instances.Real.Lemmas

/-! # Real polynomial relations on specializations of a finite-dimensional family -/

@[expose] public noncomputable section
namespace GenericRigidity.Exceptional
open MvPolynomial Set

/-- More elements than the transcendence degree satisfy a nonzero polynomial relation. -/
theorem exists_polynomialRelation_of_trdeg_le {A : Type} [CommRing A] [Algebra ℝ A]
    {t d : ℕ} (hA : Algebra.trdeg ℝ A ≤ d) (ht : d < t) (x : Fin t → A) :
    ∃ p : MvPolynomial (Fin t) ℝ, p ≠ 0 ∧ aeval x p = 0 := by
  by_contra! h
  have hi : AlgebraicIndependent ℝ x :=
    algebraicIndependent_iff.mpr fun p hp => by_contra fun hn => h p hn hp
  have htd : (t : Cardinal.{0}) ≤ d := by simpa using hi.cardinalMk_le_trdeg.trans hA
  exact (Nat.not_le_of_lt ht) (by exact_mod_cast htd)

/-- One relation holds throughout the Euclidean closure of a set of real
specializations, after selecting any family of more than d coordinates. -/
theorem exists_relation_on_closure_of_specializations {A ι : Type} [CommRing A] [Algebra ℝ A]
    {t d : ℕ} (hA : Algebra.trdeg ℝ A ≤ d) (ht : d < t) (a : ι → A)
    {S : Set (ι → ℝ)} (hS : ∀ x ∈ S, ∃ φ : A →ₐ[ℝ] ℝ, ∀ i, φ (a i) = x i)
    (e : Fin t → ι) :
    ∃ p : MvPolynomial (Fin t) ℝ, p ≠ 0 ∧ ∀ x ∈ closure S, eval (x ∘ e) p = 0 := by
  obtain ⟨p, hp, hval⟩ := exists_polynomialRelation_of_trdeg_le hA ht (a ∘ e)
  refine ⟨p, hp, fun x hx => ?_⟩
  have hc : Continuous fun y : ι → ℝ => eval (y ∘ e) p :=
    p.continuous_eval.comp (continuous_pi fun i => continuous_apply (e i))
  apply closure_minimal (t := {y : ι → ℝ | eval (y ∘ e) p = 0}) _ (isClosed_eq hc continuous_const) hx
  intro y hy
  obtain ⟨φ, hφ⟩ := hS y hy
  have h := congrArg φ hval
  change eval (fun i => y (e i)) p = 0
  simpa only [comp_aeval_apply, Function.comp_apply, hφ, aeval_eq_eval, map_zero] using h

end GenericRigidity.Exceptional
