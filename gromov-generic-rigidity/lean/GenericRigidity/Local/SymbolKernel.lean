module

public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.Dual.Lemmas

/-! # The kernel of the common metric symbol on a Hessian pencil -/

public section

open Module LinearMap MvPolynomial

namespace GenericRigidity.LocalRigidity

variable {V W : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
  [AddCommGroup W] [Module ℝ W]

/-- A nonzero scalar symbol annihilating a codimension-one pencil has that pencil
as its kernel. The ambient dimension is the dimension of the space of symmetric forms. -/
theorem pencil_eq_ker_of_symbol (H : Submodule ℝ V) (A : W →ₗ[ℝ] V) (T : V →ₗ[ℝ] ℝ)
    (hT : T ≠ 0) (hd : finrank ℝ (H ⊔ range A : Submodule ℝ V) + 1 = finrank ℝ V)
    (hH : ∀ h ∈ H, T h = 0) (hA : ∀ η, T (A η) = 0) :
    H ⊔ range A = ker T := by
  apply Submodule.eq_of_le_of_finrank_eq
  · refine sup_le hH ?_
    rintro _ ⟨η, rfl⟩
    exact hA η
  · exact Nat.add_right_cancel (hd.trans (Module.Dual.finrank_ker_add_one_of_ne_zero hT).symm)

variable {ι : Type*}

/-- On the common principal open set for the pencil rank and the symbol,
any vector killed by that symbol belongs to every corresponding pencil. -/
theorem mem_pencils_on_principalOpen_of_symbol (H : Submodule ℝ V)
    (A : (ι → ℝ) → W →ₗ[ℝ] V) (T : (ι → ℝ) → V →ₗ[ℝ] ℝ)
    (p q : MvPolynomial ι ℝ)
    (hd : ∀ ξ, eval ξ p ≠ 0 → finrank ℝ (H ⊔ range (A ξ) : Submodule ℝ V) + 1 = finrank ℝ V)
    (hT : ∀ ξ, eval ξ q ≠ 0 → T ξ ≠ 0)
    (hH : ∀ ξ h, h ∈ H → T ξ h = 0) (hA : ∀ ξ η, T ξ (A ξ η) = 0)
    {b : V} (hb : ∀ ξ, T ξ b = 0) :
    ∀ ξ, eval ξ (p * q) ≠ 0 → b ∈ H ⊔ range (A ξ) := by
  intro ξ hξ
  rw [map_mul, mul_ne_zero_iff] at hξ
  rw [pencil_eq_ker_of_symbol H (A ξ) (T ξ) (hT ξ hξ.2) (hd ξ hξ.1) (hH ξ) (hA ξ)]
  exact hb ξ

/-- A polynomial whose coefficients detect the Hessian space may be tested on
the common nonempty principal open set. A pencil member makes the polynomial
vanish at that direction, so annihilation by the common symbol forces membership
in the Hessian space. -/
theorem mem_hessianSpace_of_polynomial_pencil_symbol (H : Submodule ℝ V)
    (A : (ι → ℝ) → W →ₗ[ℝ] V) (T : (ι → ℝ) → V →ₗ[ℝ] ℝ)
    (p q : MvPolynomial ι ℝ) (hp : p ≠ 0) (hq : q ≠ 0)
    (hd : ∀ ξ, eval ξ p ≠ 0 → finrank ℝ (H ⊔ range (A ξ) : Submodule ℝ V) + 1 = finrank ℝ V)
    (hT : ∀ ξ, eval ξ q ≠ 0 → T ξ ≠ 0)
    (hH : ∀ ξ h, h ∈ H → T ξ h = 0) (hA : ∀ ξ η, T ξ (A ξ η) = 0)
    (Δ : V → MvPolynomial ι ℝ) (hΔ : ∀ c, Δ c = 0 → c ∈ H)
    (hvan : ∀ ξ c, c ∈ H ⊔ range (A ξ) → eval ξ (Δ c) = 0)
    {b : V} (hb : ∀ ξ, T ξ b = 0) : b ∈ H := by
  apply hΔ
  let : Infinite ℝ := Infinite.of_injective (Nat.cast : ℕ → ℝ) Nat.cast_injective
  have hmem := mem_pencils_on_principalOpen_of_symbol H A T p q hd hT hH hA hb
  have hprod : (p * q) * Δ b = 0 := by
    apply MvPolynomial.funext
    intro ξ
    rw [map_mul, map_zero]
    by_cases hξ : eval ξ (p * q) = 0
    · rw [hξ, zero_mul]
    · rw [hvan ξ b (hmem ξ hξ), mul_zero]
  exact (mul_eq_zero.mp hprod).resolve_left (mul_ne_zero hp hq)

end GenericRigidity.LocalRigidity
