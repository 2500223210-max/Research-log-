module

public import GenericRigidity.Local.PolynomialProlongation
public import Mathlib.RingTheory.MvPolynomial.Ideal
public import Mathlib.RingTheory.Nilpotent.Basic

/-! # Polynomial changes of scalar equations at finite order

At the center of the displacement coordinates, vanishing through order s means membership
in the (s+1)-st power of the variable ideal. A polynomial nonzero at the center is a unit
in the resulting quotient. This compares the prolonged row systems on the polynomial model.
-/

@[expose] public section

namespace GenericRigidity.LocalRigidity

open Matrix MvPolynomial GenericRigidity.Jets.Ordinary

variable {d s : ℕ} {n t : Type*} [Fintype n] [Fintype t] [DecidableEq n] [DecidableEq t]

/-- The polynomials whose Taylor coefficients through order s all vanish at zero. -/
noncomputable abbrev jetIdeal (d s : ℕ) : Ideal (MvPolynomial (Fin d) ℝ) :=
  idealOfVars (Fin d) ℝ ^ (s+1)

/-- Vanishing of ordinary mixed partials, including the marked value, is exactly zero
in the algebra of truncated Taylor polynomials. -/
theorem partialWord_vanishes_iff_mem_jetIdeal (p : MvPolynomial (Fin d) ℝ) (s : ℕ) :
    (∀ β : MultiIndex d s, partialWord (directions β) (fun x ↦ eval x p) 0 = 0) ↔
      p ∈ jetIdeal d s := by
  have hβ (β : MultiIndex d s) : partialWord (directions β) (fun x ↦ eval x p) 0 = 0 ↔
      p.coeff (exponent β) = 0 := by
    have he : wordExponent (directions β) = exponent β := by ext j; exact count_directions β j
    rw [partialWord_eval_zero, he]
    simp only [count_directions]
    change p.coeff (exponent β) * (multiFactorial β : ℝ) = 0 ↔ _
    simp [multiFactorial_ne_zero]
  simp only [hβ, jetIdeal, mem_pow_idealOfVars_iff']
  constructor
  · intro h m hm
    have hdeg : ∑ i, m i ≤ s := by rw [← Finsupp.degree_eq_sum]; omega
    let β : MultiIndex d s := ⟨fun i ↦ m i, hdeg⟩
    have he : exponent β = m := by ext; rfl
    exact he ▸ h β
  · intro h β
    apply h
    rw [Finsupp.degree_eq_sum]
    exact Nat.lt_succ_of_le β.property

/-- A polynomial nonzero at the center is invertible after any finite truncation. Its
difference from its constant term is nilpotent in the truncated ring. -/
theorem truncatedJetUnit (p : MvPolynomial (Fin d) ℝ) (s : ℕ) (hp : eval 0 p ≠ 0) :
    IsUnit (Ideal.Quotient.mk (jetIdeal d s) p) := by
  let φ := Ideal.Quotient.mk (jetIdeal d s)
  let c : MvPolynomial (Fin d) ℝ := C (constantCoeff p)
  let z := p - c
  have hz : z ∈ idealOfVars (Fin d) ℝ := by
    rw [← pow_one (idealOfVars (Fin d) ℝ), mem_pow_idealOfVars_iff']
    intro e he
    have h₀ := (Finsupp.degree_eq_zero_iff e).mp (Nat.lt_one_iff.mp he)
    subst e
    simp [z, c, constantCoeff_eq]
  have hn : IsNilpotent (φ z) := ⟨s+1, by
    rw [← map_pow]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.pow_mem_pow hz _)⟩
  have hc : IsUnit (φ c) := ((isUnit_iff_ne_zero.mpr (by simpa [eval_zero] using hp)).map
    (C : ℝ →+* MvPolynomial (Fin d) ℝ)).map φ
  have h := hn.isUnit_add_left_of_commute hc (Commute.all _ _)
  simpa [z, map_sub] using h

/-- Clearing the pivot determinant produces a polynomial change of rows. -/
theorem cleared_row_change {S : Type*} [CommRing S]
    (B : Matrix n n S) (A : Matrix t n S) (L : Matrix t n S) (R : Matrix t t S)
    (h : Matrix.fromCols L R * Matrix.fromRows B A = 0) :
    B.det • Matrix.fromCols L R = R * rowResidualNumerator B A := by
  rw [Matrix.fromCols_mul_fromRows] at h
  have hL : B.det • L = -(R * (A * B.adjugate)) := calc
    _ = L * (B.det • (1 : Matrix n n S)) := by rw [Matrix.mul_smul, Matrix.mul_one]
    _ = (L * B) * B.adjugate := by rw [Matrix.mul_assoc, Matrix.mul_adjugate]
    _ = _ := by rw [eq_neg_of_add_eq_zero_left h, Matrix.neg_mul, Matrix.mul_assoc]
  rw [rowResidualNumerator, Matrix.mul_fromCols, Matrix.mul_neg, Matrix.mul_smul, Matrix.mul_one]
  apply Matrix.ext
  intro i j
  cases j with
  | inl a => exact congrFun (congrFun hL i) a
  | inr a => rfl

private theorem quotient_vector_zero_iff {ι : Type*} (s : ℕ) (u : ι → MvPolynomial (Fin d) ℝ) :
    Ideal.Quotient.mk (jetIdeal d s) ∘ u = 0 ↔ ∀ i, u i ∈ jetIdeal d s := by
  constructor
  · intro h i; exact Ideal.Quotient.eq_zero_iff_mem.mp (congrFun h i)
  · intro h; exact _root_.funext fun i ↦ Ideal.Quotient.eq_zero_iff_mem.mpr (h i)

/-- A square row change and a common denominator, invertible at the center, preserve
all scalar Taylor equations through the truncation order. -/
theorem truncated_row_equivalence {k : Type*} [Fintype k] (s : ℕ)
    (D : MvPolynomial (Fin d) ℝ) (R : Matrix t t (MvPolynomial (Fin d) ℝ))
    (T H : Matrix t k (MvPolynomial (Fin d) ℝ)) (y : k → MvPolynomial (Fin d) ℝ)
    (hchange : D • T = R * H) (hD : eval 0 D ≠ 0) (hR : eval 0 R.det ≠ 0) :
    (∀ i, ∀ β : MultiIndex d s,
      partialWord (directions β) (fun x ↦ eval x ((T *ᵥ y) i)) 0 = 0) ↔
      ∀ i, ∀ β : MultiIndex d s,
        partialWord (directions β) (fun x ↦ eval x ((H *ᵥ y) i)) 0 = 0 := by
  simp only [partialWord_vanishes_iff_mem_jetIdeal, ← quotient_vector_zero_iff]
  let φ := Ideal.Quotient.mk (jetIdeal d s)
  have hmul : φ D • (φ ∘ (T *ᵥ y)) = R.map φ *ᵥ (φ ∘ (H *ᵥ y)) := by
    funext i
    calc
      _ = φ (((D • T) *ᵥ y) i) := by simp [Matrix.smul_mulVec, Pi.smul_apply, smul_eq_mul, φ]
      _ = _ := by rw [hchange, ← Matrix.mulVec_mulVec]; exact φ.map_mulVec _ _ _
  have hunit : IsUnit (R.map φ) := (Matrix.isUnit_iff_isUnit_det _).mpr
    ((φ.map_det R) ▸ truncatedJetUnit R.det s hR)
  constructor
  · intro h
    apply Matrix.mulVec_injective_of_isUnit hunit
    rw [← hmul, show φ ∘ (T *ᵥ y) = 0 from h, smul_zero, Matrix.mulVec_zero]
  · intro h
    apply (truncatedJetUnit D s hD).smul_eq_zero.mp
    rw [hmul, show φ ∘ (H *ᵥ y) = 0 from h, Matrix.mulVec_zero]

/-- A model system with independent rows at the center and polynomial annihilation of the
derivative columns has the same prolonged kernel as the cleared pivot residual. -/
theorem truncated_row_equivalence_of_annihilating_columns (s : ℕ)
    (B : Matrix n n (MvPolynomial (Fin d) ℝ)) (A L : Matrix t n (MvPolynomial (Fin d) ℝ))
    (R : Matrix t t (MvPolynomial (Fin d) ℝ)) (y : n ⊕ t → MvPolynomial (Fin d) ℝ)
    (hvan : Matrix.fromCols L R * Matrix.fromRows B A = 0)
    (hB : eval 0 B.det ≠ 0)
    (hind : LinearIndependent ℝ ((Matrix.fromCols L R).map (eval 0)).row) :
    (∀ i, ∀ β : MultiIndex d s, partialWord (directions β)
      (fun x ↦ eval x ((Matrix.fromCols L R *ᵥ y) i)) 0 = 0) ↔
      ∀ i, ∀ β : MultiIndex d s, partialWord (directions β)
        (fun x ↦ eval x ((rowResidualNumerator B A *ᵥ y) i)) 0 = 0 := by
  let φ := eval (0 : Fin d → ℝ)
  have hcols : (Matrix.fromCols L R).map φ = Matrix.fromCols (L.map φ) (R.map φ) := by
    apply Matrix.ext; intro i j; cases j <;> rfl
  have hrows : (Matrix.fromRows B A).map φ = Matrix.fromRows (B.map φ) (A.map φ) := by
    apply Matrix.ext; intro i j; cases i <;> rfl
  have hz := congrArg (fun M : Matrix t n (MvPolynomial (Fin d) ℝ) ↦ M.map φ) hvan
  rw [Matrix.map_mul, hcols, hrows] at hz
  have hz' : Matrix.fromCols (L.map φ) (R.map φ) * Matrix.fromRows (B.map φ) (A.map φ) = 0 := by
    simpa using hz
  have hle := LinearMap.range_le_ker_iff.mpr
    (show (Matrix.fromCols (L.map φ) (R.map φ)).mulVecLin.comp
      (Matrix.fromRows (B.map φ) (A.map φ)).mulVecLin = 0 by
      rw [← Matrix.mulVecLin_mul, hz', Matrix.mulVecLin_zero])
  have hR := (row_equivalence_of_annihilating_columns (B.map φ) (A.map φ) (L.map φ) (R.map φ)
    ((φ.map_det B) ▸ hB) (hcols ▸ hind) hle).1
  apply truncated_row_equivalence s B.det R _ _ y (cleared_row_change B A L R hvan) hB
  exact (φ.map_det R).trans_ne (((Matrix.isUnit_iff_isUnit_det _).mp hR).ne_zero)

/-- At an actual parameter jet, any independent model system annihilating the derivative
columns characterizes the concrete prolonged matrix kernel by its own truncated equations. -/
theorem mem_polynomialProlongation_ker_iff_model_rows {q : ℕ}
    (rows : Fin q ⊕ t → DerivativeRow d) (x : JetParameter d q (s+2) → ℝ)
    (L : Matrix t (Fin q) (MvPolynomial (Fin d) ℝ)) (R : Matrix t t (MvPolynomial (Fin d) ℝ))
    (hx : eval x (pivotJetPolynomial (s+2) rows) ≠ 0)
    (hvan : Matrix.fromCols L R * spatialRows rows (taylorPolynomial (fun a γ ↦ x (a,γ))) = 0)
    (hind : LinearIndependent ℝ ((Matrix.fromCols L R).map (eval 0)).row)
    (u : MultiIndex d (s+2) → ℝ) :
    u ∈ (evalMatrix (polynomialProlongation s rows) x).mulVecLin.ker ↔
      ∀ i, ∀ β : MultiIndex d s, partialWord (directions β) (fun z ↦ eval z
        ((Matrix.fromCols L R *ᵥ fun j ↦
          applyDerivativeRow (rows j) (taylorPolynomial (fun _ : Fin 1 ↦ u) 0)) i)) 0 = 0 := by
  let F := taylorPolynomial (fun a γ ↦ x (a,γ))
  let B := spatialRows (rows ∘ Sum.inl) F
  let A := spatialRows (rows ∘ Sum.inr) F
  let y := fun j ↦ applyDerivativeRow (rows j) (taylorPolynomial (fun _ : Fin 1 ↦ u) 0)
  have hrows : spatialRows rows F = Matrix.fromRows B A := by
    apply Matrix.ext; intro i j; cases i <;> rfl
  have hB : eval 0 B.det ≠ 0 :=
    ((eval (0 : Fin d → ℝ)).map_det B).trans_ne ((eval_pivotJetPolynomial rows x) ▸ hx)
  have hchange := truncated_row_equivalence_of_annihilating_columns s B A L R y
    (hrows ▸ hvan) hB hind
  rw [hchange]
  constructor
  · intro hu i β
    exact (eval_polynomialProlongation_mulVec rows x u i β).symm.trans (congrFun hu (i, β))
  · intro h
    exact _root_.funext fun ⟨i, β⟩ ↦ (eval_polynomialProlongation_mulVec rows x u i β).trans (h i β)

/-- A model nullity upper bound suffices for the generic exact kernel: the explicit
independent affine family already supplies the matching lower bound. -/
theorem exists_prolongation_locus_of_model_nullity {q : ℕ} (rows : Fin q ⊕ t → DerivativeRow d)
    (x₀ : JetParameter d q (s+2) → ℝ) (hp : eval x₀ (pivotJetPolynomial (s+2) rows) ≠ 0)
    (hdim : Module.finrank ℝ (evalMatrix (polynomialProlongation s rows) x₀).mulVecLin.ker ≤ q+1) :
    ∃ P : MvPolynomial (JetParameter d q (s+2)) ℝ, P ≠ 0 ∧ eval x₀ P ≠ 0 ∧
      ∀ x, eval x P ≠ 0 → eval x (pivotJetPolynomial (s+2) rows) ≠ 0 ∧
        (evalMatrix (polynomialProlongation s rows) x).mulVecLin.ker =
          Submodule.span ℝ (Set.range (affineScalarJets x)) := by
  apply exists_polynomialProlongation_kernel_locus rows x₀ hp
  symm
  apply Submodule.eq_of_le_of_finrank_le
  · apply Submodule.span_le.mpr
    rintro _ ⟨a, rfl⟩
    cases a with
    | none => exact one_mem_polynomialProlongation_ker rows x₀
    | some a => exact component_mem_polynomialProlongation_ker rows x₀ a
  · simpa [finrank_span_eq_card (affineScalarJets_independent rows x₀ hp)] using hdim

end GenericRigidity.LocalRigidity
