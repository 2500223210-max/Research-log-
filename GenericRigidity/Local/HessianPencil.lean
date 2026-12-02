module

public import GenericRigidity.Local.HessianSymbol
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank

public section

open scoped BigOperators Matrix
open MvPolynomial

namespace GenericRigidity

variable {K σ : Type*} {m : ℕ}

section Ring

variable [CommRing K]

/-- The square matrix whose rows are the pencil vectors followed by the candidate. -/
def hessianPencilMatrix {R : Type*}
    (A : Fin m → Fin (m + 1) → R) (b : Fin (m + 1) → R) :
    Matrix (Fin (m + 1)) (Fin (m + 1)) R :=
  Matrix.of (Fin.snoc A b)

private theorem hessianPencilMatrix_update {R : Type*} [Zero R]
    (A : Fin m → Fin (m + 1) → R) (b : Fin (m + 1) → R) :
    hessianPencilMatrix A b = (hessianPencilMatrix A 0).updateRow (Fin.last m) b := by
  ext i j
  refine Fin.lastCases ?_ (fun k => ?_) i
  · simp [hessianPencilMatrix, Matrix.updateRow_apply]
  · simp [hessianPencilMatrix, Matrix.updateRow_apply, Fin.castSucc_ne_last]

/-- Append the candidate form to the first (m) spanning forms and take the
determinant, with polynomial entries in the covector variables. The matrix is
written with the forms as rows. -/
noncomputable def hessianPencilDeterminant
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) :
    (Fin (m + 1) → K) →ₗ[K] MvPolynomial σ K where
  toFun b := (hessianPencilMatrix A (fun i => C (b i))).det
  map_add' b c := by
    rw [hessianPencilMatrix_update A (fun i => C ((b + c) i)),
      hessianPencilMatrix_update A (fun i => C (b i)),
      hessianPencilMatrix_update A (fun i => C (c i))]
    have hrow : (fun i => C (σ := σ) ((b + c) i)) = (fun i => C (b i)) + (fun i => C (c i)) := by
      ext i
      simp
    rw [hrow, Matrix.det_updateRow_add]
  map_smul' c b := by
    rw [hessianPencilMatrix_update A (fun i => C ((c • b) i)),
      hessianPencilMatrix_update A (fun i => C (b i))]
    have hrow : (fun i => C (σ := σ) ((c • b) i)) = C (σ := σ) c • (fun i => C (σ := σ) (b i)) := by
      ext i
      simp [smul_eq_mul]
    rw [hrow, Matrix.det_updateRow_smul]
    simp [smul_eq_C_mul]

/-- Evaluation of the formal determinant is the determinant of the evaluated
spanning vectors followed by the candidate vector. -/
theorem eval_hessianPencilDeterminant (A : Fin m → Fin (m + 1) → MvPolynomial σ K)
    (b : Fin (m + 1) → K) (x : σ → K) :
    eval x (hessianPencilDeterminant A b) =
      (hessianPencilMatrix (fun i j => eval x (A i j)) b).det := by
  change eval x (hessianPencilMatrix A (fun i => C (b i))).det = _
  rw [RingHom.map_det]
  congr 1
  ext i j
  refine Fin.lastCases ?_ (fun k => ?_) i
  · simp [hessianPencilMatrix]
  · simp [hessianPencilMatrix]

/-- Coefficient specialization commutes with forming the pencil determinant. -/
theorem map_hessianPencilDeterminant {S : Type*} [CommRing S] (φ : K →+* S)
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) (b : Fin (m + 1) → K) :
    MvPolynomial.map φ (hessianPencilDeterminant A b) =
      hessianPencilDeterminant (fun i j => MvPolynomial.map φ (A i j)) (fun j => φ (b j)) := by
  change MvPolynomial.map φ (hessianPencilMatrix A (fun i => C (b i))).det =
    (hessianPencilMatrix (fun i j => MvPolynomial.map φ (A i j)) (fun j => C (φ (b j)))).det
  rw [RingHom.map_det]
  congr 1
  ext i j
  refine Fin.lastCases ?_ (fun k => ?_) i
  · simp [hessianPencilMatrix]
  · simp [hessianPencilMatrix]
end Ring

section Field

variable [Field K]

/-- The appended determinant is nonzero exactly when the pencil vectors are
independent and the candidate lies outside their span. -/
theorem hessianPencilMatrix_det_ne_zero_iff
    (A : Fin m → Fin (m + 1) → K) (b : Fin (m + 1) → K) :
    (hessianPencilMatrix A b).det ≠ 0 ↔
      LinearIndependent K A ∧ b ∉ Submodule.span K (Set.range A) := by
  rw [← isUnit_iff_ne_zero, ← Matrix.isUnit_iff_isUnit_det,
    ← Matrix.linearIndependent_row_iff_isUnit]
  exact linearIndependent_finSnoc

/-- A nonzero witness determinant certifies independence of the spanning forms
on its basic-open set. There the determinant of any appended vector vanishes
exactly when that vector belongs to their span. -/
theorem hessianPencil_specialize
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) (b b₀ : Fin (m + 1) → K)
    (x : σ → K) (hx : eval x (hessianPencilDeterminant A b₀) ≠ 0) :
    LinearIndependent K (fun i j => eval x (A i j)) ∧
      (eval x (hessianPencilDeterminant A b) = 0 ↔
        b ∈ Submodule.span K (Set.range fun i j => eval x (A i j))) := by
  rw [eval_hessianPencilDeterminant, hessianPencilMatrix_det_ne_zero_iff] at hx
  refine ⟨hx.1, ?_⟩
  rw [eval_hessianPencilDeterminant]
  have hne := (hessianPencilMatrix_det_ne_zero_iff (fun i j => eval x (A i j)) b).trans
    (and_iff_right hx.1)
  simpa only [ne_eq, not_not] using not_congr hne

/-- The formal coefficient condition is equivalent to membership in the
specialized spans throughout any further nonempty principal open chart. -/
theorem hessianPencil_common_span_iff [Infinite K]
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) (b b₀ : Fin (m + 1) → K)
    (h₀ : hessianPencilDeterminant A b₀ ≠ 0) {P : MvPolynomial σ K} (hP : P ≠ 0) :
    hessianPencilDeterminant A b = 0 ↔
      ∀ x : σ → K, eval x P ≠ 0 → eval x (hessianPencilDeterminant A b₀) ≠ 0 →
        b ∈ Submodule.span K (Set.range fun i j => eval x (A i j)) := by
  constructor
  · intro h x _ hx
    exact (hessianPencil_specialize A b b₀ x hx).2.mp (by simp [h])
  · intro h
    apply eq_zero_of_eval_eq_zero_on_basicOpen (mul_ne_zero hP h₀)
    intro x hx
    rw [map_mul, mul_ne_zero_iff] at hx
    exact (hessianPencil_specialize A b b₀ x hx.2).2.mpr (h x hx.1 hx.2)

end Field

section Ring

variable [CommRing K]

/-- The finite set of exponents that can occur in the determinant of a candidate.
It is the union of the supports of the determinants on the coordinate basis. -/
noncomputable def hessianPencilExponents
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) : Finset (σ →₀ ℕ) := by
  classical
  exact Finset.univ.biUnion fun j => (hessianPencilDeterminant A (Pi.single j 1)).support

/-- A finite matrix for the determinant coefficient map. Each row is indexed
by a possible monomial and each column by a coordinate of the candidate. -/
noncomputable def hessianPencilCoefficientMatrix
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) :
    Matrix (hessianPencilExponents A) (Fin (m + 1)) K :=
  fun α j => (hessianPencilDeterminant A (Pi.single j 1)).coeff α.1

private theorem hessianPencil_coeff_formula
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) (b : Fin (m + 1) → K) (α : σ →₀ ℕ) :
    (hessianPencilDeterminant A b).coeff α =
      ∑ j, (hessianPencilDeterminant A (Pi.single j 1)).coeff α * b j := by
  have hb : (∑ j, b j • (Pi.single j (1 : K) : Fin (m + 1) → K)) = b := by
    funext i
    simp [Finset.sum_apply, Pi.single_apply, mul_ite]
  calc
    _ = (hessianPencilDeterminant A (∑ j, b j • (Pi.single j (1 : K) : Fin (m + 1) → K))).coeff α := by rw [hb]
    _ = _ := by
      simp only [map_sum, map_smul]
      refine (MvPolynomial.coeff_sum Finset.univ (fun j : Fin (m + 1) =>
        b j • hessianPencilDeterminant A (Pi.single j 1)) α).trans ?_
      exact Finset.sum_congr rfl fun j _ =>
        (MvPolynomial.coeff_smul α (b j) _).trans (mul_comm _ _)

/-- The finite coefficient matrix imposes all the formal coefficient equations. -/
theorem hessianPencilCoefficientMatrix_mulVec_eq_zero_iff
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) (b : Fin (m + 1) → K) :
    hessianPencilCoefficientMatrix A *ᵥ b = 0 ↔ hessianPencilDeterminant A b = 0 := by
  classical
  have hcoeff (α : hessianPencilExponents A) :
      (hessianPencilCoefficientMatrix A *ᵥ b) α =
        (hessianPencilDeterminant A b).coeff α.1 :=
    (hessianPencil_coeff_formula A b α.1).symm
  constructor
  · intro h
    ext α
    have hzero : (0 : MvPolynomial σ K).coeff α = 0 := by simp
    rw [hzero]
    by_cases hα : α ∈ hessianPencilExponents A
    · rw [← hcoeff ⟨α, hα⟩, h, Pi.zero_apply]
    · rw [hessianPencil_coeff_formula]
      apply Finset.sum_eq_zero
      intro j _
      have hj : α ∉ (hessianPencilDeterminant A (Pi.single j 1)).support := by
        intro hj
        exact hα (Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ j, hj⟩)
      rw [MvPolynomial.notMem_support_iff.mp hj, zero_mul]
  · intro h
    funext α
    simp [hcoeff, h]

end Ring

variable [Field K]

/-- The finite coefficient matrix tests common membership on a principal open chart. -/
theorem hessianPencilCoefficientMatrix_common_span_iff [Infinite K]
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) (b b₀ : Fin (m + 1) → K)
    (h₀ : hessianPencilDeterminant A b₀ ≠ 0) {P : MvPolynomial σ K} (hP : P ≠ 0) :
    hessianPencilCoefficientMatrix A *ᵥ b = 0 ↔
      ∀ x : σ → K, eval x P ≠ 0 → eval x (hessianPencilDeterminant A b₀) ≠ 0 →
        b ∈ Submodule.span K (Set.range fun i j => eval x (A i j)) :=
  (hessianPencilCoefficientMatrix_mulVec_eq_zero_iff A b).trans
    (hessianPencil_common_span_iff A b b₀ h₀ hP)


/-- Once the coefficient map retains the model rank, the common pencil
intersection is the prescribed subspace. The rank bound is the condition
certified by a surviving coefficient minor. -/
theorem hessianPencil_common_span_eq_of_rank [Infinite K]
    (A : Fin m → Fin (m + 1) → MvPolynomial σ K) (b b₀ : Fin (m + 1) → K)
    (H : Submodule K (Fin (m + 1) → K)) (r : ℕ)
    (hH : ∀ a ∈ H, hessianPencilDeterminant A a = 0)
    (hcodim : Module.finrank K H + r = m + 1)
    (hrank : r ≤ Module.finrank K (hessianPencilCoefficientMatrix A).mulVecLin.range)
    (h₀ : hessianPencilDeterminant A b₀ ≠ 0) {P : MvPolynomial σ K} (hP : P ≠ 0) :
    (∀ x : σ → K, eval x P ≠ 0 → eval x (hessianPencilDeterminant A b₀) ≠ 0 →
        b ∈ Submodule.span K (Set.range fun i j => eval x (A i j))) ↔ b ∈ H := by
  let C := (hessianPencilCoefficientMatrix A).mulVecLin
  have hle : H ≤ C.ker := by
    intro a ha
    apply LinearMap.mem_ker.mpr
    exact (hessianPencilCoefficientMatrix_mulVec_eq_zero_iff A a).mpr (hH a ha)
  have hdim := C.finrank_range_add_finrank_ker
  rw [Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hdim
  have hEq : H = C.ker :=
    Submodule.eq_of_le_of_finrank_le hle (by change r ≤ Module.finrank K C.range at hrank; omega)
  rw [hEq, LinearMap.mem_ker]
  exact (hessianPencilCoefficientMatrix_common_span_iff A b b₀ h₀ hP).symm


variable {τ : Type*}

/-- Evaluate the polynomial parameters while retaining the covector variables. -/
@[expose] noncomputable def hessianPencilAt (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K))
    (y : τ → K) : Fin m → Fin (m + 1) → MvPolynomial σ K :=
  fun i j => MvPolynomial.map (eval y) (A i j)

/-- The universal finite coefficient matrix can use the same rows at every
parameter point, including rows whose coefficients specialize to zero. -/
noncomputable def hessianPencilCoefficientMatrixAt
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K)) (y : τ → K) :
    Matrix (hessianPencilExponents A) (Fin (m + 1)) K :=
  (hessianPencilCoefficientMatrix A).map (eval y)

private theorem coeff_hessianPencilDeterminant_at
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K)) (y : τ → K)
    (b : Fin (m + 1) → K) (α : σ →₀ ℕ) :
    (hessianPencilDeterminant (hessianPencilAt A y) b).coeff α =
      ∑ j, eval y ((hessianPencilDeterminant A (Pi.single j 1)).coeff α) * b j := by
  let bC : Fin (m + 1) → MvPolynomial τ K := fun j => C (b j)
  have hmap := map_hessianPencilDeterminant (eval y) A bC
  have hC : (fun j => eval y (bC j)) = b := by funext j; simp [bC]
  rw [hC] at hmap
  change MvPolynomial.map (eval y) (hessianPencilDeterminant A bC) =
    hessianPencilDeterminant (hessianPencilAt A y) b at hmap
  rw [← hmap, coeff_map]
  simpa only [map_sum, map_mul, bC, eval_C] using
    congrArg (eval y) (hessianPencil_coeff_formula A bC α)

/-- The evaluated universal coefficient matrix has precisely the formal
determinant kernel of the specialized family. -/
theorem hessianPencilCoefficientMatrixAt_mulVec_eq_zero_iff
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K)) (y : τ → K)
    (b : Fin (m + 1) → K) :
    hessianPencilCoefficientMatrixAt A y *ᵥ b = 0 ↔
      hessianPencilDeterminant (hessianPencilAt A y) b = 0 := by
  classical
  have hcoeff (α : hessianPencilExponents A) :
      (hessianPencilCoefficientMatrixAt A y *ᵥ b) α =
        (hessianPencilDeterminant (hessianPencilAt A y) b).coeff α.1 :=
    (coeff_hessianPencilDeterminant_at A y b α.1).symm
  constructor
  · intro h
    ext α
    have hzero : (0 : MvPolynomial σ K).coeff α = 0 := by simp
    rw [hzero]
    by_cases hα : α ∈ hessianPencilExponents A
    · rw [← hcoeff ⟨α, hα⟩, h, Pi.zero_apply]
    · rw [coeff_hessianPencilDeterminant_at]
      apply Finset.sum_eq_zero
      intro j _
      have hj : α ∉ (hessianPencilDeterminant A (Pi.single j 1)).support := by
        intro hj
        exact hα (Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ j, hj⟩)
      rw [MvPolynomial.notMem_support_iff.mp hj, map_zero, zero_mul]
  · intro h
    funext α
    simp [hcoeff, h]

/-- The chosen coefficient minor is a polynomial in the parameters. -/
noncomputable def hessianPencilCoefficientMinor
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K)) {r : ℕ}
    (rows : Fin r → hessianPencilExponents A) (cols : Fin r → Fin (m + 1)) :
    MvPolynomial τ K :=
  ((hessianPencilCoefficientMatrix A).submatrix rows cols).det

/-- The nonzero set of a coefficient minor is a rank chart for the evaluated
coefficient equations. -/
theorem hessianPencilCoefficientMatrixAt_rank_of_eval_minor_ne_zero
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K)) {r : ℕ}
    (rows : Fin r → hessianPencilExponents A) (cols : Fin r → Fin (m + 1)) (y : τ → K)
    (hy : eval y (hessianPencilCoefficientMinor A rows cols) ≠ 0) :
    r ≤ (hessianPencilCoefficientMatrixAt A y).rank := by
  let M := hessianPencilCoefficientMatrixAt A y
  let B := M.submatrix rows cols
  have hdet : B.det ≠ 0 := by
    change eval y ((hessianPencilCoefficientMatrix A).submatrix rows cols).det ≠ 0 at hy
    rw [RingHom.map_det] at hy
    exact hy
  have hunit : IsUnit B := by
    rw [Matrix.isUnit_iff_isUnit_det]
    exact isUnit_iff_ne_zero.mpr hdet
  have hB : Function.Injective B.mulVecLin :=
    Matrix.mulVec_injective_iff_isUnit.mpr hunit
  have hr : B.rank = r := by
    change Module.finrank K B.mulVecLin.range = r
    rw [LinearMap.finrank_range_of_inj hB,
      Module.finrank_fintype_fun_eq_card, Fintype.card_fin]
  have hfinite : M.eRank ≠ ⊤ :=
    ne_top_of_le_ne_top (ENat.card_lt_top_of_finite (α := Fin (m + 1))).ne M.eRank_le_card_width
  have hle := ENat.toNat_le_toNat (M.eRank_submatrix_le rows cols) hfinite
  rw [Matrix.eRank_toNat_eq_rank, Matrix.eRank_toNat_eq_rank] at hle
  exact hr.ge.trans hle


/-- A determinant at a fixed candidate and covector serves as a polynomial
witness that a specialized pencil has independent columns generically. -/
noncomputable def hessianPencilWitness
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K))
    (b₀ : Fin (m + 1) → K) (x₀ : σ → K) : MvPolynomial τ K :=
  eval (fun i => C (x₀ i)) (hessianPencilDeterminant A (fun j => C (b₀ j)))

theorem eval_hessianPencilWitness
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K))
    (b₀ : Fin (m + 1) → K) (x₀ : σ → K) (y : τ → K) :
    eval y (hessianPencilWitness A b₀ x₀) =
      eval x₀ (hessianPencilDeterminant (hessianPencilAt A y) b₀) := by
  unfold hessianPencilWitness
  rw [MvPolynomial.map_eval]
  have hx : (eval y) ∘ (fun i => C (x₀ i)) = x₀ := by funext i; simp
  have hb : (fun j => eval y (C (b₀ j))) = b₀ := by funext j; simp
  have hmap := map_hessianPencilDeterminant (eval y) A (fun j => C (b₀ j))
  rw [hb] at hmap
  rw [hx]
  exact congrArg (eval x₀) hmap

/-- The coefficient minor and the witness determinant give one parameter
chart on which the common pencil intersection is the normal Hessian space. -/
theorem hessianPencil_parameter_chart [Infinite K]
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K)) {r : ℕ}
    (rows : Fin r → hessianPencilExponents A) (cols : Fin r → Fin (m + 1))
    (b b₀ : Fin (m + 1) → K) (x₀ : σ → K) (y : τ → K)
    (hy : eval y (hessianPencilCoefficientMinor A rows cols * hessianPencilWitness A b₀ x₀) ≠ 0)
    (H : Submodule K (Fin (m + 1) → K))
    (hH : ∀ a ∈ H, hessianPencilDeterminant (hessianPencilAt A y) a = 0)
    (hcodim : Module.finrank K H + r = m + 1) {P : MvPolynomial σ K} (hP : P ≠ 0) :
    (∀ x : σ → K, eval x P ≠ 0 →
      eval x (hessianPencilDeterminant (hessianPencilAt A y) b₀) ≠ 0 →
        b ∈ Submodule.span K (Set.range (fun i j => eval x (hessianPencilAt A y i j)))) ↔
      b ∈ H := by
  rw [map_mul, mul_ne_zero_iff, eval_hessianPencilWitness] at hy
  have h₀ : hessianPencilDeterminant (hessianPencilAt A y) b₀ ≠ 0 := by
    intro hz
    exact hy.2 (by simp [hz])
  have hrank := hessianPencilCoefficientMatrixAt_rank_of_eval_minor_ne_zero A rows cols y hy.1
  let M := (hessianPencilCoefficientMatrixAt A y).mulVecLin
  have hle : H ≤ M.ker := by
    intro a ha
    exact LinearMap.mem_ker.mpr
      ((hessianPencilCoefficientMatrixAt_mulVec_eq_zero_iff A y a).mpr (hH a ha))
  have hdim := M.finrank_range_add_finrank_ker
  rw [Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hdim
  have hEq : H = M.ker := Submodule.eq_of_le_of_finrank_le hle (by
    change r ≤ Module.finrank K M.range at hrank
    omega)
  rw [← hessianPencil_common_span_iff (hessianPencilAt A y) b b₀ h₀ hP,
    hEq, LinearMap.mem_ker]
  exact (hessianPencilCoefficientMatrixAt_mulVec_eq_zero_iff A y b).symm

/-- A model parameter witnessing the minor and the appended determinant
certifies that their common principal chart is nonempty. -/
theorem hessianPencil_chart_polynomial_ne_zero
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K)) {r : ℕ}
    (rows : Fin r → hessianPencilExponents A) (cols : Fin r → Fin (m + 1))
    (b₀ : Fin (m + 1) → K) (x₀ : σ → K) (y₀ : τ → K)
    (hminor : eval y₀ (hessianPencilCoefficientMinor A rows cols) ≠ 0)
    (hwitness : eval x₀ (hessianPencilDeterminant (hessianPencilAt A y₀) b₀) ≠ 0) :
    hessianPencilCoefficientMinor A rows cols * hessianPencilWitness A b₀ x₀ ≠ 0 := by
  intro hz
  have heval := congrArg (eval y₀) hz
  rw [map_mul, map_zero, eval_hessianPencilWitness] at heval
  exact (mul_ne_zero hminor hwitness) heval


private theorem exists_indexed_independent_spanning_subset {I E : Type*}
    [Finite I] [AddCommGroup E] [Module K E] (v : I → E) {r : ℕ}
    (hr : Module.finrank K (Submodule.span K (Set.range v)) = r) :
    ∃ f : Fin r → I, LinearIndependent K (v ∘ f) := by
  classical
  obtain ⟨s, hs, hspan, hli⟩ := exists_linearIndependent K (Set.range v)
  let : Fintype s := ((Set.finite_range v).subset hs).fintype
  have hsub : Set.range ((↑) : s → E) = s := by
    ext x
    constructor
    · rintro ⟨a, rfl⟩
      exact a.property
    · intro hx
      exact ⟨⟨x, hx⟩, rfl⟩
  have hcard := linearIndependent_iff_card_eq_finrank_span.mp hli
  change Fintype.card s = Module.finrank K (Submodule.span K (Set.range ((↑) : s → E))) at hcard
  rw [hsub, hspan, hr] at hcard
  choose f hf using fun a : s => hs a.property
  let e : Fin r ≃ s := (Fintype.equivFinOfCardEq hcard).symm
  refine ⟨f ∘ e, ?_⟩
  have heq : v ∘ (f ∘ e) = ((↑) : s → E) ∘ e := by
    funext i
    exact hf (e i)
  rw [heq]
  exact hli.comp e e.injective

private theorem exists_submatrix_det_ne_zero_of_rank {I J : Type*}
    [Finite I] [Fintype J] (M : Matrix I J K) {r : ℕ} (hr : M.rank = r) :
    ∃ (rows : Fin r → I) (cols : Fin r → J), (M.submatrix rows cols).det ≠ 0 := by
  obtain ⟨cols, hcols⟩ := exists_indexed_independent_spanning_subset M.col
    (M.rank_eq_finrank_span_cols.symm.trans hr)
  let N := M.submatrix id cols
  have hN : LinearIndependent K N.col := hcols
  have hNr : N.rank = r := by
    rw [N.rank_eq_finrank_span_cols, ← Set.finrank]
    exact (linearIndependent_iff_card_eq_finrank_span.mp hN).symm.trans (Fintype.card_fin r)
  obtain ⟨rows, hrows⟩ := exists_indexed_independent_spanning_subset N.row
    (N.rank_eq_finrank_span_row.symm.trans hNr)
  refine ⟨rows, cols, ?_⟩
  let B := M.submatrix rows cols
  have hB : LinearIndependent K B.row := hrows
  exact isUnit_iff_ne_zero.mp
    ((Matrix.isUnit_iff_isUnit_det B).mp (Matrix.linearIndependent_row_iff_isUnit.mp hB))

/-- At any parameter point of rank (r), some coefficient minor of size (r)
is nonzero. The universally fixed row set includes every specialized row. -/
theorem exists_hessianPencilCoefficientMinor_of_rank
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K)) (y : τ → K) {r : ℕ}
    (hr : (hessianPencilCoefficientMatrixAt A y).rank = r) :
    ∃ (rows : Fin r → hessianPencilExponents A) (cols : Fin r → Fin (m + 1)),
      eval y (hessianPencilCoefficientMinor A rows cols) ≠ 0 := by
  obtain ⟨rows, cols, hdet⟩ := exists_submatrix_det_ne_zero_of_rank _ hr
  refine ⟨rows, cols, ?_⟩
  change eval y ((hessianPencilCoefficientMatrix A).submatrix rows cols).det ≠ 0
  rw [RingHom.map_det]
  exact hdet


/-- A single model coefficient kernel and one nonzero appended determinant
give a nonempty principal parameter chart with the desired common kernel. -/
theorem hessianPencil_transfer_from_model [Infinite K]
    (A : Fin m → Fin (m + 1) → MvPolynomial σ (MvPolynomial τ K))
    (y₀ : τ → K) (H₀ : Submodule K (Fin (m + 1) → K)) {r : ℕ}
    (hmodel : ∀ a, hessianPencilDeterminant (hessianPencilAt A y₀) a = 0 ↔ a ∈ H₀)
    (hcodim₀ : Module.finrank K H₀ + r = m + 1)
    (b₀ : Fin (m + 1) → K) (x₀ : σ → K)
    (hwitness : eval x₀ (hessianPencilDeterminant (hessianPencilAt A y₀) b₀) ≠ 0) :
    ∃ R : MvPolynomial τ K, eval y₀ R ≠ 0 ∧
      ∀ (y : τ → K), eval y R ≠ 0 →
        ∀ (H : Submodule K (Fin (m + 1) → K)),
          (∀ a ∈ H, hessianPencilDeterminant (hessianPencilAt A y) a = 0) →
          Module.finrank K H + r = m + 1 →
          ∀ (b : Fin (m + 1) → K) (P : MvPolynomial σ K), P ≠ 0 →
            ((∀ x : σ → K, eval x P ≠ 0 →
              eval x (hessianPencilDeterminant (hessianPencilAt A y) b₀) ≠ 0 →
                b ∈ Submodule.span K (Set.range (fun i j => eval x (hessianPencilAt A y i j)))) ↔
              b ∈ H) := by
  let M₀ := (hessianPencilCoefficientMatrixAt A y₀).mulVecLin
  have hker : M₀.ker = H₀ := by
    ext a
    rw [LinearMap.mem_ker]
    exact (hessianPencilCoefficientMatrixAt_mulVec_eq_zero_iff A y₀ a).trans (hmodel a)
  have hdim := M₀.finrank_range_add_finrank_ker
  rw [hker, Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hdim
  have hr : (hessianPencilCoefficientMatrixAt A y₀).rank = r := by
    change Module.finrank K M₀.range = r
    omega
  obtain ⟨rows, cols, hminor⟩ := exists_hessianPencilCoefficientMinor_of_rank A y₀ hr
  refine ⟨hessianPencilCoefficientMinor A rows cols * hessianPencilWitness A b₀ x₀, ?_, ?_⟩
  · rw [map_mul, mul_ne_zero_iff, eval_hessianPencilWitness]
    exact ⟨hminor, hwitness⟩
  · intro y hy H hH hcodim b P hP
    exact hessianPencil_parameter_chart A rows cols b b₀ x₀ y hy H hH hcodim hP

end GenericRigidity




