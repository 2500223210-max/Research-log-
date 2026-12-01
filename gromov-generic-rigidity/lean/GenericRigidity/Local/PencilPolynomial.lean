module

public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Data.Sym.Sym2
public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.ToLin

/-! The determinant pencil and its universal coefficient polynomials. -/

@[expose] public section
noncomputable section

namespace GenericRigidity.Local

open MvPolynomial
open scoped Matrix

variable {R S σ ι : Type*} [CommRing R] [CommRing S] [Fintype ι] [DecidableEq ι]

/-- A determinant is linear in the real/formal vector inserted into one column. -/
def detColumnLinear (A : Matrix ι ι (MvPolynomial σ R)) (j : ι) :
    (ι → R) →ₗ[R] MvPolynomial σ R where
  toFun b := (A.updateCol j (fun i => C (b i))).det
  map_add' b c := by
    change (A.updateCol j (fun i => C (b i + c i))).det = _
    simp only [map_add]
    exact Matrix.det_updateCol_add _ _ _ _
  map_smul' r b := by
    change (A.updateCol j (fun i => C (r * b i))).det = r • _
    simp only [map_mul]
    rw [show (fun i => C r * C (b i)) = C r • (fun i => C (b i)) by rfl,
      Matrix.det_updateCol_smul]
    exact (smul_eq_C_mul _ _).symm

theorem detColumnLinear_map (f : R →+* S) (A : Matrix ι ι (MvPolynomial σ R))
    (j : ι) (b : ι → R) :
    map f (detColumnLinear A j b) =
      detColumnLinear (A.map (map f)) j (fun i => f (b i)) := by
  change map f ((A.updateCol j (fun i => C (b i))).det) =
    ((A.map (map f)).updateCol j (fun i => C (f (b i)))).det
  rw [RingHom.map_det]
  congr 1
  ext i k
  by_cases hk : k = j <;> simp [Matrix.map_apply, hk]

/-- The r normal columns, n covector columns, and the final test form. -/
abbrev PencilIndex (r n : ℕ) := Fin r ⊕ (Fin n ⊕ Unit)

def pencilMatrix {r n : ℕ} (B : Fin r → PencilIndex r n → R)
    (L : Fin n → PencilIndex r n → MvPolynomial σ R) :
    Matrix (PencilIndex r n) (PencilIndex r n) (MvPolynomial σ R) :=
  fun i j => j.elim (fun a => C (B a i)) (fun j => j.elim (fun a => L a i) (fun _ => 0))

def pencilLinear {r n : ℕ} (B : Fin r → PencilIndex r n → R)
    (L : Fin n → PencilIndex r n → MvPolynomial σ R) :
    (PencilIndex r n → R) →ₗ[R] MvPolynomial σ R :=
  detColumnLinear (pencilMatrix B L) (.inr (.inr ()))

theorem eval_pencilLinear {r n : ℕ} (B : Fin r → PencilIndex r n → R)
    (L : Fin n → PencilIndex r n → MvPolynomial σ R) (b : PencilIndex r n → R)
    (ξ : σ → R) :
    eval ξ (pencilLinear B L b) =
      Matrix.det (fun i j : PencilIndex r n =>
        j.elim (fun a => B a i) (fun j => j.elim (fun a => eval ξ (L a i)) (fun _ => b i))) := by
  change eval ξ ((pencilMatrix B L).updateCol (.inr (.inr ())) (fun i => C (b i))).det = _
  rw [RingHom.map_det]
  congr 1
  ext i j
  rcases j with a | (a | u) <;> simp [pencilMatrix, Matrix.map_apply]

/-- Every one of the fixed Hessian columns belongs to the polynomial kernel. -/
theorem pencilLinear_basisColumn {r n : ℕ} (B : Fin r → PencilIndex r n → R)
    (L : Fin n → PencilIndex r n → MvPolynomial σ R) (a : Fin r) :
    pencilLinear B L (B a) = 0 := by
  exact Matrix.det_updateCol_eq_zero (M := pencilMatrix B L)
    (i := .inl a) (j := .inr (.inr ())) (by simp)

theorem pencilLinear_map {r n : ℕ} (f : R →+* S) (B : Fin r → PencilIndex r n → R)
    (L : Fin n → PencilIndex r n → MvPolynomial σ R) (b : PencilIndex r n → R) :
    map f (pencilLinear B L b) =
      pencilLinear (fun a i => f (B a i)) (fun a i => map f (L a i)) (fun i => f (b i)) := by
  change map f (detColumnLinear (pencilMatrix B L) (.inr (.inr ())) b) = _
  rw [detColumnLinear_map]
  have hm : (pencilMatrix B L).map (map f) =
      pencilMatrix (fun a i => f (B a i)) (fun a i => map f (L a i)) := by
    ext i j
    rcases j with a | (a | u) <;> simp [pencilMatrix, Matrix.map_apply]
  rw [hm]
  rfl

/-- Twice the symmetric product ξ⊙eᵢ, with polynomial covector coordinates. -/
def symmetricPencilColumn {n : ℕ} (i : Fin n) (b : Sym2 (Fin n)) : MvPolynomial (Fin n) R :=
  Sym2.lift ⟨fun j k => (if k = i then X j else 0) + (if j = i then X k else 0),
    fun _ _ => add_comm _ _⟩ b

theorem eval_symmetricPencilColumn {n : ℕ} (ξ : Fin n → R) (i j k : Fin n) :
    eval ξ (symmetricPencilColumn i (Sym2.mk j k)) =
      (if k = i then ξ j else 0) + (if j = i then ξ k else 0) := by
  classical
  by_cases hj : j = i <;> by_cases hk : k = i <;>
    simp [symmetricPencilColumn, hj, hk]

theorem map_symmetricPencilColumn {n : ℕ} (f : R →+* S) (i : Fin n) (b : Sym2 (Fin n)) :
    map f (symmetricPencilColumn i b) = symmetricPencilColumn i b := by
  classical
  induction b using Sym2.inductionOn with
  | _ j k =>
    by_cases hj : j = i <;> by_cases hk : k = i <;>
      simp [symmetricPencilColumn, hj, hk]

/-- The Section 2 determinant, in an explicit basis of independent symmetric entries.
All n middle columns use twice the usual symmetric product; this multiplies the
determinant by 2^n and leaves its coefficient kernel unchanged. -/
def formPencilLinear {r n : ℕ} (e : PencilIndex r n ≃ Sym2 (Fin n))
    (B : Fin r → Sym2 (Fin n) → R) :
    (Sym2 (Fin n) → R) →ₗ[R] MvPolynomial (Fin n) R :=
  (pencilLinear (fun a i => B a (e i)) (fun a i => symmetricPencilColumn a (e i))).comp
    (show (Sym2 (Fin n) → R) →ₗ[R] (PencilIndex r n → R) from
    { toFun := fun b i => b (e i)
      map_add' := fun _ _ => rfl
      map_smul' := by intro a b; rfl })

theorem formPencilLinear_basisColumn {r n : ℕ} (e : PencilIndex r n ≃ Sym2 (Fin n))
    (B : Fin r → Sym2 (Fin n) → R) (a : Fin r) :
    formPencilLinear e B (B a) = 0 :=
  pencilLinear_basisColumn _ _ a

theorem formPencilLinear_map {r n : ℕ} (f : R →+* S)
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → R)
    (b : Sym2 (Fin n) → R) :
    map f (formPencilLinear e B b) =
      formPencilLinear e (fun a i => f (B a i)) (fun i => f (b i)) := by
  change map f (pencilLinear _ _ _) = _
  rw [pencilLinear_map]
  simp only [map_symmetricPencilColumn]
  rfl

/-- Polynomial parameters for each entry of the r selected Hessians. -/
abbrev PencilParameter (r n : ℕ) := Fin r × Sym2 (Fin n)

/-- The ξ coefficient of the determinant on a coordinate basis form, as an actual
polynomial in the Hessian entries. -/
def universalPencilCoefficient {r n : ℕ} (e : PencilIndex r n ≃ Sym2 (Fin n))
    (α : Fin n →₀ ℕ) (j : Sym2 (Fin n)) : MvPolynomial (PencilParameter r n) ℝ :=
  (formPencilLinear e (fun a i => X (a, i)) (Pi.single j 1)).coeff α

theorem eval_universalPencilCoefficient {r n : ℕ} (e : PencilIndex r n ≃ Sym2 (Fin n))
    (B : Fin r → Sym2 (Fin n) → ℝ) (α : Fin n →₀ ℕ) (j : Sym2 (Fin n)) :
    eval (Function.uncurry B) (universalPencilCoefficient e α j) =
      (formPencilLinear e B (Pi.single j 1)).coeff α := by
  classical
  rw [universalPencilCoefficient, ← coeff_map, formPencilLinear_map]
  simp [Pi.single_apply, apply_ite, Function.uncurry_def]
  exact congrArg (fun b : Sym2 (Fin n) → ℝ => (formPencilLinear e B b).coeff α)
    (by funext i; simp [Pi.single_apply])

/-- The finite union of the universal basis-column supports. This is chosen
before specializing any Hessian entries, so the coefficient row set is uniform. -/
def universalPencilSupport {r n : ℕ} (e : PencilIndex r n ≃ Sym2 (Fin n)) :
    Finset (Fin n →₀ ℕ) := by
  classical
  exact Finset.univ.biUnion fun j : Sym2 (Fin n) =>
    (formPencilLinear e (fun a i => (X (a, i) : MvPolynomial (PencilParameter r n) ℝ))
      (Pi.single j 1)).support

abbrev PencilCoefficientIndex {r n : ℕ} (e : PencilIndex r n ≃ Sym2 (Fin n)) :=
  ↥(universalPencilSupport e)

def pencilCoefficientMatrix {r n : ℕ} (e : PencilIndex r n ≃ Sym2 (Fin n)) :
    Matrix (PencilCoefficientIndex e) (Sym2 (Fin n)) (MvPolynomial (PencilParameter r n) ℝ) :=
  fun α j => universalPencilCoefficient e α.val j

theorem universalPencilCoefficient_eq_zero_of_notMem {r n : ℕ}
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (α : Fin n →₀ ℕ)
    (hα : α ∉ universalPencilSupport e) (j : Sym2 (Fin n)) :
    universalPencilCoefficient e α j = 0 := by
  classical
  apply MvPolynomial.notMem_support_iff.mp
  intro h
  apply hα
  exact Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ j, h⟩

/-- The coefficient functional on an arbitrary test form is the finite linear
combination of the universal basis-column coefficient polynomials. -/
theorem coeff_formPencilLinear {r n : ℕ} (e : PencilIndex r n ≃ Sym2 (Fin n))
    (B : Fin r → Sym2 (Fin n) → ℝ) (b : Sym2 (Fin n) → ℝ) (α : Fin n →₀ ℕ) :
    (formPencilLinear e B b).coeff α =
      ∑ j, eval (Function.uncurry B) (universalPencilCoefficient e α j) * b j := by
  classical
  have hb : b = ∑ j, b j • Pi.single j (1 : ℝ) := by
    ext i
    simp [Pi.single_apply]
  calc
    _ = (formPencilLinear e B (∑ j, b j • Pi.single j (1 : ℝ))).coeff α := by rw [← hb]
    _ = ∑ j, b j * (formPencilLinear e B (Pi.single j 1)).coeff α := by
      simp [map_sum]
    _ = _ := by
      apply Finset.sum_congr rfl
      intro j _
      rw [eval_universalPencilCoefficient]
      ring

theorem eval_pencilCoefficientMatrix_mulVec {r n : ℕ}
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ)
    (b : Sym2 (Fin n) → ℝ) (α : PencilCoefficientIndex e) :
    ((pencilCoefficientMatrix e).map (eval (Function.uncurry B)) *ᵥ b) α =
      (formPencilLinear e B b).coeff α.val := by
  rw [coeff_formPencilLinear]
  rfl

/-- The finite coefficient matrix has precisely the determinant-polynomial
kernel; truncating to its uniform support discards no equation. -/
theorem formPencilLinear_eq_zero_iff {r n : ℕ}
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ)
    (b : Sym2 (Fin n) → ℝ) :
    formPencilLinear e B b = 0 ↔
      (pencilCoefficientMatrix e).map (eval (Function.uncurry B)) *ᵥ b = 0 := by
  classical
  constructor
  · intro h
    ext α
    rw [eval_pencilCoefficientMatrix_mulVec, h]
    rfl
  · intro h
    apply MvPolynomial.ext
    intro α
    change (formPencilLinear e B b).coeff α = 0
    by_cases hα : α ∈ universalPencilSupport e
    · exact (eval_pencilCoefficientMatrix_mulVec e B b ⟨α,hα⟩).symm.trans (congrFun h ⟨α,hα⟩)
    · rw [coeff_formPencilLinear]
      apply Finset.sum_eq_zero
      intro j _
      rw [universalPencilCoefficient_eq_zero_of_notMem e α hα j, map_zero, zero_mul]

theorem ker_formPencilLinear {r n : ℕ}
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ) :
    LinearMap.ker (formPencilLinear e B) =
      LinearMap.ker ((pencilCoefficientMatrix e).map (eval (Function.uncurry B))).mulVecLin := by
  ext b
  exact formPencilLinear_eq_zero_iff e B b

theorem span_le_ker_formPencilLinear {r n : ℕ}
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ) :
    Submodule.span ℝ (Set.range B) ≤ LinearMap.ker (formPencilLinear e B) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨a,rfl⟩
  exact formPencilLinear_basisColumn e B a

end GenericRigidity.Local
