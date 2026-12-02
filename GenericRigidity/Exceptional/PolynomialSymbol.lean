module

public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Data.Finsupp.Weight

/-! Highest-coordinate independence in the exceptional-set construction. -/

public section

namespace GenericRigidity.Exceptional

open MvPolynomial
open scoped BigOperators

variable {ι K : Type*} [Field K] [Fintype ι]

/-- Contraction with the coefficients of the symbol, in ordinary derivative coordinates. -/
noncomputable def symbolContraction (A : MvPolynomial ι K) :
    ((ι →₀ ℕ) → K) →ₗ[K] (ι → K) where
  toFun v i := ∑ β ∈ A.support, A.coeff β * v (β + Finsupp.single i 1)
  map_add' v w := by
    funext i
    simp [mul_add, Finset.sum_add_distrib]
  map_smul' r v := by
    funext i
    simp [Finset.mul_sum, mul_left_comm]

/-- Multiplying a linear form by a fixed nonzero symbol preserves all its coefficients
in the sense that the resulting polynomial determines the linear form uniquely. -/
theorem symbol_mul_linearForm_injective {A : MvPolynomial ι K} (hA : A ≠ 0) :
    Function.Injective (fun c : ι → K => A * ∑ i, c i • X i) := by
  classical
  intro c d h
  have hlin := mul_left_cancel₀ hA h
  funext i
  have hi := congrArg (fun p : MvPolynomial ι K => p.coeff (Finsupp.single i 1)) hlin
  simpa [MvPolynomial.coeff_sum] using hi

/-- A nonzero symbol permits arbitrary simultaneous changes in the total derivatives. -/
theorem symbolContraction_surjective {A : MvPolynomial ι K} (hA : A ≠ 0) :
    Function.Surjective (symbolContraction A) := by
  classical
  let M : MvPolynomial ι K →ₗ[K] MvPolynomial ι K := Algebra.lmul K _ A
  have hM : Function.Injective M := mul_right_injective₀ hA
  obtain ⟨L, hL⟩ := M.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hM)
  intro y
  let l : MvPolynomial ι K →ₗ[K] K :=
    ∑ i, y i • (MvPolynomial.lcoeff K (Finsupp.single i 1))
  let φ := l.comp L
  refine ⟨fun γ => φ (monomial γ 1), ?_⟩
  funext i
  change (∑ β ∈ A.support, A.coeff β * φ (monomial (β + Finsupp.single i 1) 1)) = y i
  have hexpand : A * X i =
      ∑ β ∈ A.support, A.coeff β • monomial (β + Finsupp.single i 1) 1 := by
    calc
      A * X i = (∑ β ∈ A.support, monomial β (A.coeff β)) * X i :=
        congrArg (· * X i) A.as_sum
      _ = _ := by
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro β _
        rw [smul_monomial, smul_eq_mul, mul_one, monomial_add_single, pow_one]
  have hLi : L (A * X i) = X i := LinearMap.congr_fun hL (X i)
  calc
    _ = φ (A * X i) := by rw [hexpand]; simp
    _ = l (X i) := congrArg l hLi
    _ = y i := by simp [l, LinearMap.sum_apply, MvPolynomial.lcoeff]

/-- On a homogeneous support only the order-(t+1) coordinates are needed. -/
theorem exists_order_succ_variation {A : MvPolynomial ι K} (hA : A ≠ 0) {t : ℕ}
    (ht : ∀ β ∈ A.support, β.degree = t) (y : ι → K) :
    ∃ v : (ι →₀ ℕ) → K, (∀ γ, γ.degree ≠ t + 1 → v γ = 0) ∧
      symbolContraction A v = y := by
  classical
  obtain ⟨w, hw⟩ := symbolContraction_surjective hA y
  refine ⟨fun γ => if γ.degree = t + 1 then w γ else 0, ?_, ?_⟩
  · intro γ hγ
    simp [hγ]
  · rw [← hw]
    funext i
    apply Finset.sum_congr rfl
    intro β hβ
    simp [map_add, ht β hβ]

/-- The ordinary symmetric-coordinate contraction with domain indexed by multi-indices
of exactly the specified degree. Coordinates outside the degree block are extended by zero. -/
noncomputable def orderSymbolContraction (A : MvPolynomial ι K) (k : ℕ) :
    ({γ : ι →₀ ℕ // γ.degree = k} → K) →ₗ[K] (ι → K) :=
  (symbolContraction A).comp
    (show ({γ : ι →₀ ℕ // γ.degree = k} → K) →ₗ[K] ((ι →₀ ℕ) → K) from
    { toFun := fun v γ => if h : γ.degree = k then v ⟨γ, h⟩ else 0
      map_add' := by intro v w; funext γ; by_cases h : γ.degree = k <;> simp [h]
      map_smul' := by intro a v; funext γ; by_cases h : γ.degree = k <;> simp [h] })

omit [Fintype ι] in
/-- Coordinate formula for the restricted symbol, available across module boundaries. -/
theorem orderSymbolContraction_apply (A : MvPolynomial ι K) (k : ℕ)
    (v : {γ : ι →₀ ℕ // γ.degree = k} → K) (i : ι) :
    orderSymbolContraction A k v i = ∑ β ∈ A.support, A.coeff β *
      (if h : (β + Finsupp.single i 1).degree = k then v ⟨_, h⟩ else 0) := by
  simp [orderSymbolContraction, symbolContraction]

/-- Surjectivity on the actual degree-(t+1) block. -/
theorem orderSymbolContraction_surjective {A : MvPolynomial ι K} (hA : A ≠ 0) {t : ℕ}
    (ht : ∀ β ∈ A.support, β.degree = t) :
    Function.Surjective (orderSymbolContraction A (t + 1)) := by
  intro y
  obtain ⟨v, hv, hy⟩ := exists_order_succ_variation hA ht y
  refine ⟨fun γ => v γ, ?_⟩
  change symbolContraction A (fun γ => if _ : γ.degree = t + 1 then v γ else 0) = y
  rw [← hy]
  apply congrArg (symbolContraction A)
  funext γ
  by_cases h : γ.degree = t + 1 <;> simp [h, hv]

end GenericRigidity.Exceptional
