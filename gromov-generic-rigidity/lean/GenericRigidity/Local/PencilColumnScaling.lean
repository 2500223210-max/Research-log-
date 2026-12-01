module

public import GenericRigidity.Jets.MetricSymbolNonvanishing
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! # Scaling the normal columns and vanishing under a common symbol -/

@[expose] public section
noncomputable section
namespace GenericRigidity.Local.PencilColumns

open Matrix MvPolynomial Set
open scoped Matrix

/-- Multiplying just the first block of columns by d scales the determinant by d to
the number of those columns. The remaining columns may be arbitrary. -/
theorem det_scale_left_block {R α β : Type*} [CommRing R] [Fintype α] [Fintype β]
    [DecidableEq α] [DecidableEq β] (d : R) (A : Matrix (α ⊕ β) (α ⊕ β) R) :
    (Matrix.of (fun i j => Sum.elim (fun _ : α => d) (fun _ : β => 1) j * A i j)).det =
      d ^ Fintype.card α * A.det := by
  rw [Matrix.det_mul_row, Fintype.prod_sum_type]
  simp

/-- If a nonzero linear functional vanishes on all columns then the determinant is zero. -/
theorem det_eq_zero_of_common_annihilator {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℝ) (T : (ι → ℝ) →ₗ[ℝ] ℝ) (hT : T ≠ 0)
    (hc : ∀ j, T (A.col j) = 0) : A.det = 0 := by
  by_contra hd
  have hsurj := Matrix.mulVec_surjective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det A).mpr (isUnit_iff_ne_zero.mpr hd))
  have hker : LinearMap.range A.mulVecLin ≤ LinearMap.ker T := by
    rw [Matrix.range_mulVecLin, Submodule.span_le]
    rintro _ ⟨j, rfl⟩
    exact hc j
  apply hT
  apply LinearMap.ext
  intro v
  exact hker (hsurj v)

/-- The scalar principal symbol is linear in the tested symmetric form. -/
def metricSymbolFunctional {n K : ℕ} (P : MvPolynomial (Jets.MetricVariable n K) ℝ)
    (m : Jets.MetricVariable n K → ℝ) (ξ : Fin n → ℝ) : (Sym2 (Fin n) → ℝ) →ₗ[ℝ] ℝ where
  toFun b := Jets.metricPrincipalSymbol P m ξ b
  map_add' b c := by
    unfold Jets.metricPrincipalSymbol
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro v _
    by_cases h : Jets.order v.2.val = K <;> simp [h, mul_add]
  map_smul' t b := by
    unfold Jets.metricPrincipalSymbol
    simp only [RingHom.id_apply, smul_eq_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro v _
    by_cases h : Jets.order v.2.val = K
    · simp [h]; ring
    · simp [h]

/-- A polynomial matrix with symmetric-form columns has identically zero determinant if
the actual metric symbol annihilates each column at every covector and a single order-K
partial survives. The matrix may drop rank on arbitrary subsets of the covector space. -/
theorem det_eq_zero_of_metricPrincipalSymbol {n K : ℕ} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (e : ι ≃ Sym2 (Fin n)) (A : Matrix ι ι (MvPolynomial (Fin n) ℝ))
    (P : MvPolynomial (Jets.MetricVariable n K) ℝ) (m : Jets.MetricVariable n K → ℝ)
    (v : Jets.MetricVariable n K) (hv : Jets.order v.2.val = K) (hn : eval m (pderiv v P) ≠ 0)
    (hc : ∀ (ξ : Fin n → ℝ) (j : ι), Jets.metricPrincipalSymbol P m ξ
      (fun b => eval ξ (A (e.symm b) j)) = 0) : A.det = 0 := by
  classical
  let B : Sym2 (Fin n) → ℝ := Pi.single v.1 (1 : ℝ)
  let V := {ξ | Jets.metricPrincipalSymbol P m ξ B ≠ 0}
  have hd : Dense V := (Jets.SymbolNonvanishing.open_dense_metricPrincipalSymbol_ne_zero P m _ _ hv hn).2
  have he : EqOn (fun ξ => eval ξ A.det) (fun _ => 0) V := by
    intro ξ hξ
    let C := LinearEquiv.piCongrLeft' ℝ (fun _ : ι => ℝ) e
    let T := (metricSymbolFunctional P m ξ).comp C.toLinearMap
    have hT : T ≠ 0 := by
      intro hz
      apply hξ
      have h := LinearMap.congr_fun hz (C.symm B)
      change Jets.metricPrincipalSymbol P m ξ (C (C.symm B)) = 0 at h
      simpa only [C.apply_symm_apply] using h
    change eval ξ A.det = 0
    rw [RingHom.map_det]
    exact det_eq_zero_of_common_annihilator _ T hT (hc ξ)
  apply MvPolynomial.funext
  intro ξ
  simpa using he.closure A.det.continuous_eval continuous_const (hd ξ)

end GenericRigidity.Local.PencilColumns
