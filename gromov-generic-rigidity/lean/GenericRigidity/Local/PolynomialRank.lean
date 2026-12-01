module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Basic.Real.Basic

/-! # Rank transfer for matrices of polynomials

On a principal open set about a model point, the evaluated matrix has at least the model
rank. A known independent family in the kernel therefore spans it on this set if it spans
at the model. This is the rank step used for finite scalar jets.
-/

public section

namespace GenericRigidity.LocalRigidity

open Matrix Submodule Module

variable {σ m n κ : Type*} [Fintype m] [Fintype n]

/-- Evaluate the entries of a matrix of polynomials. -/
@[expose] def evalMatrix (A : Matrix m n (MvPolynomial σ ℝ)) (x : σ → ℝ) : Matrix m n ℝ :=
  A.map (MvPolynomial.eval x)

private theorem exists_independent_subfamily {ι V : Type*} [Fintype ι] [AddCommGroup V]
    [Module ℝ V] (v : ι → V) {r : ℕ} (hr : finrank ℝ (span ℝ (Set.range v)) = r) :
    ∃ a : Fin r ↪ ι, LinearIndependent ℝ (v ∘ a) := by
  classical
  obtain ⟨s, a, ha, hspan, hind⟩ := exists_linearIndependent' ℝ v
  let : Finite s := Finite.of_injective a ha
  let := Fintype.ofFinite s
  have hs : Fintype.card s = r := calc
    Fintype.card s = finrank ℝ (span ℝ (Set.range (v ∘ a))) :=
      (linearIndependent_iff_card_eq_finrank_span.mp hind)
    _ = r := hspan ▸ hr
  let e := (Fintype.equivFinOfCardEq hs).symm
  exact ⟨e.toEmbedding.trans ⟨a, ha⟩, hind.comp e e.injective⟩

/-- A model rank is witnessed by a polynomial square minor, including the empty minor
when the model rank is zero. -/
theorem exists_rank_minor (A : Matrix m n (MvPolynomial σ ℝ)) (x₀ : σ → ℝ)
    {r : ℕ} (hr : (evalMatrix A x₀).rank = r) :
    ∃ i : Fin r ↪ m, ∃ j : Fin r ↪ n, let P := (A.submatrix i j).det
      P ≠ 0 ∧ MvPolynomial.eval x₀ P ≠ 0 ∧
        ∀ x : σ → ℝ, MvPolynomial.eval x P ≠ 0 → r ≤ (evalMatrix A x).rank := by
  classical
  let B := evalMatrix A x₀
  obtain ⟨i, hi⟩ := exists_independent_subfamily B.row (B.rank_eq_finrank_span_row.symm.trans hr)
  let C := B.submatrix i id
  have hi' : LinearIndependent ℝ C.row := hi
  have hc : C.rank = r := by simpa using hi'.rank_matrix
  obtain ⟨j, hj⟩ := exists_independent_subfamily C.col (C.rank_eq_finrank_span_cols.symm.trans hc)
  have hj' : LinearIndependent ℝ (B.submatrix i j).col := hj
  have hdet : (B.submatrix i j).det ≠ 0 :=
    ((Matrix.isUnit_iff_isUnit_det _).mp (Matrix.linearIndependent_col_iff_isUnit.mp hj')).ne_zero
  have heval (x : σ → ℝ) : MvPolynomial.eval x (A.submatrix i j).det =
      ((evalMatrix A x).submatrix i j).det := (MvPolynomial.eval x).map_det_submatrix A i j
  have hmodel := (heval x₀).trans_ne hdet
  refine ⟨i, j, fun h ↦ hmodel (by rw [h, map_zero]), hmodel, ?_⟩
  intro x hx
  rw [heval] at hx
  have h := (Matrix.linearIndependent_rows_of_det_ne_zero hx).rank_matrix
  simpa [h] using (evalMatrix A x).rank_submatrix_le i j

/-- Exactness of an independent kernel family at one model persists on a principal open
subset of the given chart, containing that model. -/
theorem exists_kernel_span_locus [Fintype κ] (A : Matrix m n (MvPolynomial σ ℝ))
    (Q : MvPolynomial σ ℝ) (x₀ : σ → ℝ) (v : (σ → ℝ) → κ → n → ℝ)
    (hQ : MvPolynomial.eval x₀ Q ≠ 0)
    (hind : ∀ x, MvPolynomial.eval x Q ≠ 0 → LinearIndependent ℝ (v x))
    (hmem : ∀ x, MvPolynomial.eval x Q ≠ 0 → ∀ k, v x k ∈ (evalMatrix A x).mulVecLin.ker)
    (hmodel : (evalMatrix A x₀).mulVecLin.ker = span ℝ (Set.range (v x₀))) :
    ∃ P : MvPolynomial σ ℝ, P ≠ 0 ∧ MvPolynomial.eval x₀ P ≠ 0 ∧
      ∀ x, MvPolynomial.eval x P ≠ 0 → MvPolynomial.eval x Q ≠ 0 ∧
        (evalMatrix A x).mulVecLin.ker = span ℝ (Set.range (v x)) := by
  classical
  obtain ⟨i, j, hP, hP₀, hr⟩ := exists_rank_minor A x₀ rfl
  refine ⟨Q * (A.submatrix i j).det, mul_ne_zero (fun h ↦ hQ (by rw [h, map_zero])) hP,
    by simpa using mul_ne_zero hQ hP₀, ?_⟩
  intro x hx
  rw [map_mul, mul_ne_zero_iff] at hx
  refine ⟨hx.1, Eq.symm (Submodule.eq_of_le_of_finrank_le ?_ ?_)⟩
  · exact Submodule.span_le.mpr (Set.range_subset_iff.mpr (hmem x hx.1))
  · have hdim (y : σ → ℝ) : (evalMatrix A y).rank + finrank ℝ (evalMatrix A y).mulVecLin.ker =
        Fintype.card n := (evalMatrix A y).mulVecLin.finrank_range_add_finrank_ker.trans
          (Module.finrank_pi ℝ)
    have hmodelDim := hdim x₀
    rw [hmodel, finrank_span_eq_card (hind x₀ hQ)] at hmodelDim
    rw [finrank_span_eq_card (hind x hx.1)]
    have := hr x hx.2
    have := hdim x
    omega


/-- Combine independent polynomial conditions on the same affine parameter space. Each
factor may have been witnessed at a different point. -/
theorem exists_simultaneous_nonvanishing {ι : Type*} [Fintype ι]
    (p : ι → MvPolynomial σ ℝ) (hp : ∀ i, p i ≠ 0) :
    (∏ i, p i) ≠ 0 ∧ (∃ x : σ → ℝ, ∀ i, MvPolynomial.eval x (p i) ≠ 0) ∧
      ∀ x : σ → ℝ, MvPolynomial.eval x (∏ i, p i) ≠ 0 ↔
        ∀ i, MvPolynomial.eval x (p i) ≠ 0 := by
  classical
  have hprod : (∏ i, p i) ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun i _ ↦ hp i)
  have hiff (x : σ → ℝ) : MvPolynomial.eval x (∏ i, p i) ≠ 0 ↔
      ∀ i, MvPolynomial.eval x (p i) ≠ 0 := by simp [map_prod, Finset.prod_ne_zero_iff]
  refine ⟨hprod, ?_, hiff⟩
  by_contra! h
  apply hprod
  apply MvPolynomial.funext
  intro x
  rw [map_zero]
  by_contra hx
  obtain ⟨i, hi⟩ := h x
  exact ((hiff x).mp hx i) hi

/-- Entrywise evaluation of fractions, with one numerator and denominator for each entry. -/
@[expose] noncomputable def evalFractionMatrix (a d : Matrix m n (MvPolynomial σ ℝ)) (x : σ → ℝ) : Matrix m n ℝ :=
  Matrix.of fun i j ↦ MvPolynomial.eval x (a i j) / MvPolynomial.eval x (d i j)

/-- Put an entrywise rational matrix over one common polynomial denominator. The product
over an empty matrix is one. -/
theorem exists_common_denominator (a d : Matrix m n (MvPolynomial σ ℝ)) :
    ∃ (D : MvPolynomial σ ℝ) (A : Matrix m n (MvPolynomial σ ℝ)), ∀ x : σ → ℝ,
      (MvPolynomial.eval x D ≠ 0 ↔ ∀ i j, MvPolynomial.eval x (d i j) ≠ 0) ∧
      (MvPolynomial.eval x D ≠ 0 →
        evalMatrix A x = MvPolynomial.eval x D • evalFractionMatrix a d x) := by
  classical
  let δ (k : m × n) := d k.1 k.2
  let D := ∏ k, δ k
  let c (k : m × n) := ∏ l ∈ Finset.univ.erase k, δ l
  let A : Matrix m n (MvPolynomial σ ℝ) := Matrix.of fun i j ↦ c (i,j) * a i j
  refine ⟨D, A, fun x ↦ ?_⟩
  have hx : MvPolynomial.eval x D ≠ 0 ↔ ∀ i j, MvPolynomial.eval x (d i j) ≠ 0 := by
    simp [D, δ, map_prod, Finset.prod_ne_zero_iff, Prod.forall]
  refine ⟨hx, fun h ↦ ?_⟩
  ext i j
  have hc : d i j * c (i,j) = D :=
    Finset.mul_prod_erase _ δ (Finset.mem_univ (i,j))
  change MvPolynomial.eval x (c (i,j) * a i j) =
    MvPolynomial.eval x D * (MvPolynomial.eval x (a i j) / MvPolynomial.eval x (d i j))
  rw [← hc, map_mul, map_mul]
  field_simp [hx.mp h i j]

/-- Model exactness for a rational matrix given entrywise by polynomial quotients. The
output locus keeps both the original chart and every denominator nonzero. -/
theorem exists_fraction_kernel_span_locus [Fintype κ] (a d : Matrix m n (MvPolynomial σ ℝ))
    (Q : MvPolynomial σ ℝ) (x₀ : σ → ℝ) (v : (σ → ℝ) → κ → n → ℝ)
    (hQ : MvPolynomial.eval x₀ Q ≠ 0)
    (hd : ∀ i j, MvPolynomial.eval x₀ (d i j) ≠ 0)
    (hind : ∀ x, MvPolynomial.eval x Q ≠ 0 → (∀ i j, MvPolynomial.eval x (d i j) ≠ 0) →
      LinearIndependent ℝ (v x))
    (hmem : ∀ x, MvPolynomial.eval x Q ≠ 0 → (∀ i j, MvPolynomial.eval x (d i j) ≠ 0) →
      ∀ k, v x k ∈ (evalFractionMatrix a d x).mulVecLin.ker)
    (hmodel : (evalFractionMatrix a d x₀).mulVecLin.ker = span ℝ (Set.range (v x₀))) :
    ∃ P : MvPolynomial σ ℝ, P ≠ 0 ∧ MvPolynomial.eval x₀ P ≠ 0 ∧
      ∀ x, MvPolynomial.eval x P ≠ 0 → MvPolynomial.eval x Q ≠ 0 ∧
        (∀ i j, MvPolynomial.eval x (d i j) ≠ 0) ∧
        (evalFractionMatrix a d x).mulVecLin.ker = span ℝ (Set.range (v x)) := by
  classical
  obtain ⟨D, A, hD⟩ := exists_common_denominator a d
  have hker (x) (hx : MvPolynomial.eval x D ≠ 0) :
      (evalMatrix A x).mulVecLin.ker = (evalFractionMatrix a d x).mulVecLin.ker := by
    rw [(hD x).2 hx]
    ext w
    change (MvPolynomial.eval x D • evalFractionMatrix a d x) *ᵥ w = 0 ↔
      evalFractionMatrix a d x *ᵥ w = 0
    simp [Matrix.smul_mulVec, hx]
  have hchart (x : σ → ℝ) : MvPolynomial.eval x (Q * D) ≠ 0 ↔
      MvPolynomial.eval x Q ≠ 0 ∧ MvPolynomial.eval x D ≠ 0 := by
    rw [map_mul, mul_ne_zero_iff]
  have hd₀ := (hD x₀).1.mpr hd
  obtain ⟨P, hP, hP₀, h⟩ := exists_kernel_span_locus A (Q * D) x₀ v
    ((hchart x₀).mpr ⟨hQ, hd₀⟩)
    (fun x hx ↦ hind x ((hchart x).mp hx).1 ((hD x).1.mp ((hchart x).mp hx).2))
    (fun x hx ↦ by
      obtain ⟨hq, hd'⟩ := (hchart x).mp hx
      rw [hker x hd']
      exact hmem x hq ((hD x).1.mp hd'))
    ((hker x₀ hd₀).trans hmodel)
  refine ⟨P, hP, hP₀, fun x hx ↦ ?_⟩
  obtain ⟨hc, he⟩ := h x hx
  obtain ⟨hq, hd'⟩ := (hchart x).mp hc
  exact ⟨hq, (hD x).1.mp hd', (hker x hd').symm.trans he⟩

end GenericRigidity.LocalRigidity
