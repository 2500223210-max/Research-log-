module

public import Mathlib.Topology.Algebra.MvPolynomial
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.RingTheory.Ideal.Maps
public import Mathlib.Algebra.MvPolynomial.NoZeroDivisors

/-! Polynomial consequences of saturation certificates on closures of real loci. -/

@[expose] public noncomputable section

namespace GenericRigidity.Exceptional.SaturationClosure

open MvPolynomial
open scoped BigOperators

variable {σ ι κ : Type*}
local notation "A" => MvPolynomial σ ℝ

/-- Simultaneous polynomial equations on the locus where a specified polynomial is nonzero. -/
def regularZero (F : ι → A) (S : A) : Set (σ → ℝ) :=
  {z | (∀ i, eval z (F i) = 0) ∧ eval z S ≠ 0}

/-- A power of the nonvanishing factor may be cancelled before taking the closure. -/
theorem closure_regularZero_subset_of_mem_span (F : ι → A) (S P : A) (m : ℕ)
    (h : S^m * P ∈ Ideal.span (Set.range F)) :
    closure (regularZero F S) ⊆ {z | eval z P = 0} := by
  apply closure_minimal _ (isClosed_eq (continuous_eval P) continuous_const)
  intro z hz
  have hle : Ideal.span (Set.range F) ≤ RingHom.ker (eval z) := by
    apply Ideal.span_le.mpr
    rintro _ ⟨i,rfl⟩
    exact hz.1 i
  have he := RingHom.mem_ker.mp (hle h)
  rw [map_mul, map_pow] at he
  exact (mul_eq_zero.mp he).resolve_left (pow_ne_zero _ hz.2)

theorem closure_regularZero_subset_of_certificate [Fintype ι] (F : ι → A) (S P : A)
    (m : ℕ) (H : ι → A) (h : S^m * P = ∑ i, H i * F i) :
    closure (regularZero F S) ⊆ {z | eval z P = 0} := by
  apply closure_regularZero_subset_of_mem_span F S P m
  rw [h]
  exact Ideal.sum_mem _ fun i _ => Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨i,rfl⟩)

/-- Multiplication combines finitely many supplied nonzero relations on separate pieces. -/
theorem product_certificate_of_patches [Fintype κ] (T : κ → Set (σ → ℝ)) (P : κ → A)
    (hne : ∀ j, P j ≠ 0) (hvan : ∀ j, T j ⊆ {z | eval z (P j) = 0}) :
    (∏ j, P j) ≠ 0 ∧ closure (⋃ j, T j) ⊆ {z | eval z (∏ j, P j) = 0} := by
  classical
  refine ⟨Finset.prod_ne_zero_iff.mpr (fun j _ => hne j), ?_⟩
  apply closure_minimal _ (isClosed_eq (continuous_eval _) continuous_const)
  intro z hz
  obtain ⟨j,hj⟩ := Set.mem_iUnion.mp hz
  change eval z (∏ j, P j) = 0
  rw [map_prod]
  exact Finset.prod_eq_zero (Finset.mem_univ j) (hvan j hj)

theorem product_certificate_of_saturated_patches [Fintype κ] (F : κ → ι → A)
    (S P : κ → A) (m : κ → ℕ) (hne : ∀ j, P j ≠ 0)
    (hcert : ∀ j, S j ^ m j * P j ∈ Ideal.span (Set.range (F j))) :
    (∏ j, P j) ≠ 0 ∧
      closure (⋃ j, regularZero (F j) (S j)) ⊆ {z | eval z (∏ j, P j) = 0} := by
  apply product_certificate_of_patches _ P hne
  exact fun j => subset_closure.trans (closure_regularZero_subset_of_mem_span _ _ _ _ (hcert j))

end GenericRigidity.Exceptional.SaturationClosure
