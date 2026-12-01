module

public import Mathlib.LinearAlgebra.Dimension.RankNullity
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.ToLin

/-! Elimination of the pivot rows of the first-and-second derivative system. -/

@[expose] public section

namespace GenericRigidity.Local

section

variable {K V P R S : Type*} [Field K]
  [AddCommGroup V] [Module K V]
  [AddCommGroup P] [Module K P]
  [AddCommGroup R] [Module K R]
  [AddCommGroup S] [Module K S]

/-- The remaining rows after solving for the coefficients with an invertible pivot block. -/
def eliminatedRows (J : V →ₗ[K] P × R) (pivot : V ≃ₗ[K] P) :
    (P × R) →ₗ[K] R :=
  LinearMap.snd K P R -
    ((LinearMap.snd K P R).comp J).comp (pivot.symm.toLinearMap.comp (LinearMap.fst K P R))

@[simp] theorem eliminatedRows_apply (J : V →ₗ[K] P × R) (pivot : V ≃ₗ[K] P)
    (u : P × R) :
    eliminatedRows J pivot u = u.2 - (J (pivot.symm u.1)).2 := rfl

@[simp] theorem eliminatedRows_inr (J : V →ₗ[K] P × R) (pivot : V ≃ₗ[K] P)
    (r : R) : eliminatedRows J pivot (0, r) = r := by
  simp

/-- The eliminated rows vanish exactly when the original column is a linear
combination of the columns of the derivative matrix. -/
theorem eliminatedRows_eq_zero_iff (J : V →ₗ[K] P × R) (pivot : V ≃ₗ[K] P)
    (hpivot : ∀ v, pivot v = (J v).1) (u : P × R) :
    eliminatedRows J pivot u = 0 ↔ u ∈ LinearMap.range J := by
  constructor
  · intro h
    refine ⟨pivot.symm u.1, Prod.ext ?_ ?_⟩
    · rw [← hpivot, LinearEquiv.apply_symm_apply]
    · exact (sub_eq_zero.mp h).symm
  · rintro ⟨v, rfl⟩
    rw [eliminatedRows_apply, ← hpivot, LinearEquiv.symm_apply_apply, sub_self]

theorem ker_eliminatedRows (J : V →ₗ[K] P × R) (pivot : V ≃ₗ[K] P)
    (hpivot : ∀ v, pivot v = (J v).1) :
    (eliminatedRows J pivot).ker = LinearMap.range J := by
  ext u
  exact eliminatedRows_eq_zero_iff J pivot hpivot u

/-- A second row system that vanishes on the original columns is obtained by multiplying
the eliminated rows by its restriction to the complementary columns. -/
theorem eq_comp_eliminatedRows (J : V →ₗ[K] P × R) (pivot : V ≃ₗ[K] P)
    (hpivot : ∀ v, pivot v = (J v).1)
    (B : (P × R) →ₗ[K] S) (hBJ : B.comp J = 0) :
    B = (B.comp (LinearMap.inr K P R)).comp (eliminatedRows J pivot) := by
  apply LinearMap.ext
  intro u
  have hsolve : (J (pivot.symm u.1)).1 = u.1 := by
    rw [← hpivot, LinearEquiv.apply_symm_apply]
  have he : u = J (pivot.symm u.1) + (0, eliminatedRows J pivot u) := by
    apply Prod.ext
    · simp [hsolve]
    · change u.2 = (J (pivot.symm u.1)).2 + (u.2 - (J (pivot.symm u.1)).2)
      rw [add_comm, sub_add_cancel]
  have hBJ' (v : V) : B (J v) = 0 := DFunLike.congr_fun hBJ v
  change B u = B (0, eliminatedRows J pivot u)
  conv_lhs => rw [he, map_add, hBJ', zero_add]

/-- If the second system is surjective and has the same kernel, its restriction
to the complementary columns is the required invertible row transformation. -/
noncomputable def eliminatedRowsChangeOfBasis
    (J : V →ₗ[K] P × R) (pivot : V ≃ₗ[K] P)
    (hpivot : ∀ v, pivot v = (J v).1)
    (B : (P × R) →ₗ[K] S) (hker : B.ker = LinearMap.range J)
    (hsurj : Function.Surjective B) : R ≃ₗ[K] S :=
  LinearEquiv.ofBijective (B.comp (LinearMap.inr K P R)) ⟨by
    apply (LinearMap.ker_eq_bot).mp
    apply bot_unique
    intro r hr
    change B (0, r) = 0 at hr
    have hu : ((0, r) : P × R) ∈ LinearMap.range J := by
      rw [← hker]
      exact hr
    obtain ⟨v, hv⟩ := hu
    have hv0 : pivot v = 0 := by
      rw [hpivot]
      exact congrArg Prod.fst hv
    have hv' : v = 0 := pivot.injective (by simpa using hv0)
    change r = 0
    simpa [hv'] using (congrArg Prod.snd hv).symm, by
      intro w
      obtain ⟨u, hu⟩ := hsurj w
      refine ⟨eliminatedRows J pivot u, ?_⟩
      have hBJ : B.comp J = 0 := by
        ext v
        change B (J v) = 0
        have hm : J v ∈ B.ker := by rw [hker]; exact ⟨v, rfl⟩
        exact hm
      exact (DFunLike.congr_fun (eq_comp_eliminatedRows J pivot hpivot B hBJ) u).symm.trans hu⟩

theorem eq_eliminatedRowsChangeOfBasis_comp
    (J : V →ₗ[K] P × R) (pivot : V ≃ₗ[K] P)
    (hpivot : ∀ v, pivot v = (J v).1)
    (B : (P × R) →ₗ[K] S) (hker : B.ker = LinearMap.range J)
    (hsurj : Function.Surjective B) :
    B = (eliminatedRowsChangeOfBasis J pivot hpivot B hker hsurj).toLinearMap.comp
      (eliminatedRows J pivot) := by
  apply eq_comp_eliminatedRows J pivot hpivot B
  ext v
  change B (J v) = 0
  have hm : J v ∈ B.ker := by rw [hker]; exact ⟨v, rfl⟩
  exact hm

end

section Matrix

variable {K p r : Type*} [CommRing K] [Fintype p] [DecidableEq p] [DecidableEq r]

/-- Matrix of the eliminated system in the ordering consisting of the pivot rows
followed by the complementary rows. -/
noncomputable def eliminatedRowsMatrix (A : Matrix p p K) (B : Matrix r p K) :
    Matrix r (p ⊕ r) K :=
  fun i j => Sum.elim (fun a => - (B * A⁻¹) i a)
    (fun a => if i = a then 1 else 0) j

/-- Polynomial numerator of the eliminated matrix, with pivot determinant denominator. -/
noncomputable def eliminatedRowsNumerator (A : Matrix p p K) (B : Matrix r p K) :
    Matrix r (p ⊕ r) K :=
  fun i j => Sum.elim (fun a => - (B * A.adjugate) i a)
    (fun a => if i = a then A.det else 0) j

theorem eliminatedRowsMatrix_mulVec [Fintype r]
    (A : Matrix p p K) (B : Matrix r p K) (u : p ⊕ r → K) :
    (eliminatedRowsMatrix A B).mulVec u =
      (fun i => u (.inr i)) - B.mulVec ((A⁻¹).mulVec fun i => u (.inl i)) := by
  rw [Matrix.mulVec_mulVec]
  funext i
  simp [eliminatedRowsMatrix, Matrix.mulVec, dotProduct, Fintype.sum_sum_type,
    ← Finset.sum_neg_distrib, sub_eq_add_neg, add_comm]

theorem eliminatedRowsNumerator_eq_smul
    (A : Matrix p p K) (B : Matrix r p K) (hA : IsUnit A.det) :
    eliminatedRowsNumerator A B = A.det • eliminatedRowsMatrix A B := by
  have hAdj : A.adjugate = A.det • A⁻¹ := by
    rw [Matrix.inv_def, smul_smul, Ring.mul_inverse_cancel _ hA, one_smul]
  ext i j
  cases j with
  | inl j =>
    change - (B * A.adjugate) i j = A.det * (- (B * A⁻¹) i j)
    rw [hAdj, Matrix.mul_smul, Matrix.smul_apply, smul_eq_mul, mul_neg]
  | inr j =>
    change (if i = j then A.det else 0) = A.det * (if i = j then 1 else 0)
    by_cases hij : i = j <;> simp [hij]

/-- Taking the polynomial numerator commutes with evaluating the coefficients. -/
theorem map_eliminatedRowsNumerator {K' : Type*} [CommRing K'] (φ : K →+* K')
    (A : Matrix p p K) (B : Matrix r p K) :
    (eliminatedRowsNumerator A B).map φ =
      eliminatedRowsNumerator (A.map φ) (B.map φ) := by
  ext i j
  cases j with
  | inl j =>
    change φ (- (B * A.adjugate) i j) = - (B.map φ * (A.map φ).adjugate) i j
    rw [map_neg]
    congr 1
    change (B * A.adjugate).map φ i j = _
    have hAdj : A.adjugate.map φ = (A.map φ).adjugate := φ.map_adjugate A
    rw [Matrix.map_mul, hAdj]
  | inr j =>
    change φ (if i = j then A.det else 0) = (if i = j then (A.map φ).det else 0)
    by_cases hij : i = j
    · have hmap : φ.mapMatrix A = A.map φ := by
        ext a b
        simp only [RingHom.mapMatrix_apply, Matrix.map_apply]
      rw [if_pos hij, if_pos hij, φ.map_det, hmap]
    · simp [hij]

end Matrix

end GenericRigidity.Local
