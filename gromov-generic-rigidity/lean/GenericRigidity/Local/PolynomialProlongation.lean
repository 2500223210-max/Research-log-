module

public import GenericRigidity.Local.RowElimination
public import GenericRigidity.Jets.Ordinary

/-! # The polynomial matrix of the prolonged cleared residual

Taylor coefficients are spatial polynomials over a ring of jet-parameter polynomials. Each
scalar input column is one factorial-normalized monomial. Taking an ordinary derivative of
the numerator residual extracts its spatial coefficient times the multi-index factorial.
-/

@[expose] public section

namespace GenericRigidity.LocalRigidity

open MvPolynomial Matrix GenericRigidity.Jets.Ordinary

variable {d q s : ℕ} {t : Type*} [Fintype t] [DecidableEq t]

/-- A derivative row is one first partial or one specified second partial. -/
abbrev DerivativeRow (d : ℕ) := Fin d ⊕ (Fin d × Fin d)

/-- Differentiate a spatial polynomial once or twice according to a derivative row. -/
noncomputable def applyDerivativeRow {R : Type*} [CommSemiring R] (r : DerivativeRow d)
    (p : MvPolynomial (Fin d) R) : MvPolynomial (Fin d) R :=
  r.elim (fun i ↦ pderiv i p) (fun ij ↦ pderiv ij.2 (pderiv ij.1 p))

private theorem map_applyDerivativeRow {R S : Type*} [CommSemiring R] [CommSemiring S]
    (φ : R →+* S) (r : DerivativeRow d) (p : MvPolynomial (Fin d) R) :
    MvPolynomial.map φ (applyDerivativeRow r p) =
      applyDerivativeRow r (MvPolynomial.map φ p) := by
  cases r <;> simp [applyDerivativeRow, pderiv_map]

/-- The scalar Taylor monomial for an ordinary derivative coordinate. -/
noncomputable def scalarTaylorBasis (R : Type*) [CommSemiring R] [Algebra ℝ R]
    {D : ℕ} (α : MultiIndex d D) : MvPolynomial (Fin d) R :=
  monomial (exponent α) (algebraMap ℝ R (multiFactorial α : ℝ)⁻¹)

/-- The coordinate variables for a target jet through order D. -/
abbrev JetParameter (d q D : ℕ) := Fin q × MultiIndex d D

/-- Universal centered Taylor polynomial of one component through order D. -/
noncomputable def universalTaylor (D : ℕ) (a : Fin q) :
    MvPolynomial (Fin d) (MvPolynomial (JetParameter d q D) ℝ) :=
  ∑ α : MultiIndex d D, C (X (a, α)) * scalarTaylorBasis _ α

private theorem specialize_scalarTaylorBasis {D : ℕ} (x : JetParameter d q D → ℝ)
    (α : MultiIndex d D) :
    MvPolynomial.map (eval x) (scalarTaylorBasis (MvPolynomial (JetParameter d q D) ℝ) α) =
      scalarTaylorBasis ℝ α := by
  simp [scalarTaylorBasis, MvPolynomial.algebraMap_eq, Algebra.algebraMap_self]

/-- Specializing the target parameters recovers the ordinary factorial-normalized Taylor polynomial. -/
theorem specialize_universalTaylor {D : ℕ} (x : JetParameter d q D → ℝ) (a : Fin q) :
    MvPolynomial.map (eval x) (universalTaylor D a) =
      taylorPolynomial (fun b α ↦ x (b, α)) a := by
  classical
  simp [universalTaylor, map_sum, scalarTaylorBasis,
    taylorPolynomial, C_mul_monomial, div_eq_mul_inv, MvPolynomial.algebraMap_eq]

/-- Assemble the actual first and second derivatives of a tuple of spatial polynomials. -/
noncomputable def spatialRows {R ι : Type*} [CommSemiring R] (rows : ι → DerivativeRow d)
    (f : Fin q → MvPolynomial (Fin d) R) : Matrix ι (Fin q) (MvPolynomial (Fin d) R) :=
  Matrix.of fun i a ↦ applyDerivativeRow (rows i) (f a)

/-- A determinant-cleared residual with polynomial-in-space coefficients, formed from a tuple
of component Taylor polynomials. -/
noncomputable def spatialResidual {R : Type*} [CommRing R] (rows : Fin q ⊕ t → DerivativeRow d)
    (f : Fin q → MvPolynomial (Fin d) R) : Matrix t (Fin q ⊕ t) (MvPolynomial (Fin d) R) :=
  rowResidualNumerator (spatialRows (rows ∘ Sum.inl) f) (spatialRows (rows ∘ Sum.inr) f)

omit [Fintype t] in
private theorem map_rowResidualNumerator {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (B : Matrix (Fin q) (Fin q) R) (A : Matrix t (Fin q) R) :
    (rowResidualNumerator B A).map φ = rowResidualNumerator (B.map φ) (A.map φ) := by
  have ha : B.adjugate.map φ = (B.map φ).adjugate := φ.map_adjugate B
  have hm := Matrix.map_mul (f := φ) (L := A) (M := B.adjugate)
  rw [ha] at hm
  ext i j
  cases j with
  | inl k =>
    change φ (-(A * B.adjugate) i k) = -((A.map φ) * (B.map φ).adjugate) i k
    rw [map_neg]
    exact congrArg Neg.neg (congrFun (congrFun hm i) k)
  | inr k =>
    change φ (B.det * (1 : Matrix t t R) i k) = (B.map φ).det * (1 : Matrix t t S) i k
    by_cases h : i = k <;> simp [Matrix.one_apply, h, φ.map_det]

private theorem specialize_spatialRows {D : ℕ} {ι : Type*} (r : ι → DerivativeRow d)
    (x : JetParameter d q D → ℝ) :
    (spatialRows r (universalTaylor D)).map (MvPolynomial.map (eval x)) =
      spatialRows r (taylorPolynomial (fun a α ↦ x (a,α))) :=
  Matrix.ext fun i a ↦ (map_applyDerivativeRow _ (r i) _).trans
    (congrArg _ (specialize_universalTaylor x a))

omit [Fintype t] in
private theorem specialize_spatialResidual {D : ℕ} (rows : Fin q ⊕ t → DerivativeRow d)
    (x : JetParameter d q D → ℝ) :
    (spatialResidual rows (universalTaylor D)).map (MvPolynomial.map (eval x)) =
      spatialResidual rows (taylorPolynomial (fun a α ↦ x (a,α))) := by
  simp only [spatialResidual, map_rowResidualNumerator, specialize_spatialRows]

/-- The scalar derivative matrix has one column for every input jet coordinate. -/
noncomputable def scalarTaylorRows (R : Type*) [CommSemiring R] [Algebra ℝ R]
    {ι : Type*} (rows : ι → DerivativeRow d) (D : ℕ) :
    Matrix ι (MultiIndex d D) (MvPolynomial (Fin d) R) :=
  Matrix.of fun i α ↦ applyDerivativeRow (rows i) (scalarTaylorBasis R α)

/-- Concrete parameter-polynomial matrix: differentiate the determinant-cleared Taylor
residual through order s. Its input scalar jet and target parameters have order s + 2. -/
noncomputable def polynomialProlongation (s : ℕ) (rows : Fin q ⊕ t → DerivativeRow d) :
    Matrix (t × MultiIndex d s) (MultiIndex d (s + 2)) (MvPolynomial (JetParameter d q (s+2)) ℝ) :=
  let H := spatialResidual rows (universalTaylor (s+2))
  let Y := scalarTaylorRows (MvPolynomial (JetParameter d q (s+2)) ℝ) rows (s+2)
  Matrix.of fun i α ↦ ((H * Y) i.1 α).coeff (exponent i.2) * ↑(multiFactorial i.2)

/-- One entry of the evaluated matrix is the factorial-weighted coefficient of the
corresponding scalar basis residual. -/
theorem eval_polynomialProlongation_entry (rows : Fin q ⊕ t → DerivativeRow d)
    (x : JetParameter d q (s+2) → ℝ) (i : t) (β : MultiIndex d s) (α : MultiIndex d (s+2)) :
    eval x (polynomialProlongation s rows (i,β) α) =
      ((spatialResidual rows (taylorPolynomial (fun a γ ↦ x (a,γ))) *
        scalarTaylorRows ℝ rows (s+2)) i α).coeff (exponent β) * (multiFactorial β : ℝ) := by
  let φ := MvPolynomial.map (σ := Fin d) (eval x)
  have hY : (scalarTaylorRows (MvPolynomial (JetParameter d q (s+2)) ℝ) rows (s+2)).map φ =
      scalarTaylorRows ℝ rows (s+2) := by
    exact Matrix.ext fun j a ↦ (map_applyDerivativeRow _ (rows j) _).trans
      (congrArg _ (specialize_scalarTaylorBasis x a))
  have h := Matrix.map_mul (f := φ) (L := spatialResidual rows (universalTaylor (s+2)))
    (M := scalarTaylorRows (MvPolynomial (JetParameter d q (s+2)) ℝ) rows (s+2))
  rw [specialize_spatialResidual rows x, hY] at h
  change eval x (_ * (multiFactorial β : MvPolynomial (JetParameter d q (s+2)) ℝ)) = _
  rw [map_mul, map_natCast]
  congr 1
  rw [← MvPolynomial.coeff_map]
  exact congrArg (fun p : MvPolynomial (Fin d) ℝ ↦ p.coeff (exponent β)) (congrFun (congrFun h i) α)

private theorem applyDerivativeRow_taylor {D : ℕ} (u : MultiIndex d D → ℝ)
    (r : DerivativeRow d) :
    applyDerivativeRow r (taylorPolynomial (fun _ : Fin 1 ↦ u) 0) =
      ∑ α, applyDerivativeRow r (scalarTaylorBasis ℝ α) * C (u α) := by
  have hT : taylorPolynomial (fun _ : Fin 1 ↦ u) 0 =
      ∑ α, C (u α) * scalarTaylorBasis ℝ α := by
    simp [taylorPolynomial, scalarTaylorBasis, C_mul_monomial, div_eq_mul_inv]
  rw [hT]
  cases r <;> simp [applyDerivativeRow, map_sum, mul_comm]

/-- Applying the specialized polynomial matrix to a scalar jet gives the actual ordinary
coordinate derivatives at zero of its determinant-cleared Taylor residual. -/
theorem eval_polynomialProlongation_mulVec (rows : Fin q ⊕ t → DerivativeRow d)
    (x : JetParameter d q (s+2) → ℝ) (u : MultiIndex d (s+2) → ℝ)
    (i : t) (β : MultiIndex d s) :
    (evalMatrix (polynomialProlongation s rows) x *ᵥ u) (i, β) =
      partialWord (directions β) (fun z ↦ eval z
        ((spatialResidual rows (taylorPolynomial (fun a γ ↦ x (a,γ))) *ᵥ
          fun j ↦ applyDerivativeRow (rows j) (taylorPolynomial (fun _ : Fin 1 ↦ u) 0)) i)) 0 := by
  let H := spatialResidual rows (taylorPolynomial (fun a γ ↦ x (a,γ)))
  let Y := scalarTaylorRows ℝ rows (s+2)
  have hy : (fun j ↦ applyDerivativeRow (rows j) (taylorPolynomial (fun _ : Fin 1 ↦ u) 0)) =
      Y *ᵥ (fun α ↦ C (u α)) := funext fun j ↦ applyDerivativeRow_taylor u (rows j)
  have he : wordExponent (directions β) = exponent β := by
    ext j
    exact count_directions β j
  rw [partialWord_eval_zero, he, hy, Matrix.mulVec_mulVec]
  simp only [count_directions]
  change (∑ α, eval x (polynomialProlongation s rows (i, β) α) * u α) =
      ((∑ α, (H * Y) i α * C (u α)).coeff (exponent β)) * (multiFactorial β : ℝ)
  simp only [eval_polynomialProlongation_entry, coeff_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro α _
  rw [mul_comm _ (C (u α)), coeff_C_mul]
  dsimp only [H, Y]
  ring

/-- The cleared residual annihilates its generating derivative columns as a polynomial
identity, including at singular pivots. -/
theorem spatialResidual_mul_spatialRows {R : Type*} [CommRing R]
    (rows : Fin q ⊕ t → DerivativeRow d) (f : Fin q → MvPolynomial (Fin d) R) :
    spatialResidual rows f * spatialRows rows f = 0 := by
  let B := spatialRows (rows ∘ Sum.inl) f
  let A := spatialRows (rows ∘ Sum.inr) f
  have hrows : spatialRows rows f = Matrix.fromRows B A := by
    apply Matrix.ext
    intro i a
    cases i <;> rfl
  rw [hrows]
  change Matrix.fromCols (-(A * B.adjugate)) (B.det • (1 : Matrix t t _)) * Matrix.fromRows B A = _
  rw [Matrix.fromCols_mul_fromRows, Matrix.neg_mul, Matrix.mul_assoc, Matrix.adjugate_mul,
    Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, Matrix.one_mul, neg_add_cancel]

/-- Every target component's scalar jet belongs to the prolonged kernel at every parameter. -/
theorem component_mem_polynomialProlongation_ker (rows : Fin q ⊕ t → DerivativeRow d)
    (x : JetParameter d q (s+2) → ℝ) (a : Fin q) :
    (fun α ↦ x (a, α)) ∈ (evalMatrix (polynomialProlongation s rows) x).mulVecLin.ker := by
  let F := taylorPolynomial (fun a γ ↦ x (a,γ))
  let H := spatialResidual rows F
  have hzero : H *ᵥ (fun j ↦ applyDerivativeRow (rows j) (F a)) = 0 := by
    funext i
    exact congrFun (congrFun (spatialResidual_mul_spatialRows rows F) i) a
  apply _root_.funext
  rintro ⟨i, β⟩
  rw [Matrix.mulVecLin_apply, eval_polynomialProlongation_mulVec]
  change partialWord (directions β) (fun z ↦ eval z
    ((H *ᵥ fun j ↦ applyDerivativeRow (rows j) (F a)) i)) 0 = 0
  rw [hzero]
  change partialWord (directions β) (fun z ↦ eval z (0 : MvPolynomial (Fin d) ℝ)) 0 = 0
  rw [partialWord_eval_zero]
  simp

/-- The marked value coordinate. -/
def valueMultiIndex (d D : ℕ) : MultiIndex d D := ⟨0, by simp⟩

/-- Ordinary jet of the constant one through order D. -/
noncomputable def oneScalarJet (d D : ℕ) : MultiIndex d D → ℝ := by
  classical
  exact Pi.single (valueMultiIndex d D) 1

private theorem taylor_oneScalarJet (d D : ℕ) :
    taylorPolynomial (fun _ : Fin 1 ↦ oneScalarJet d D) 0 = 1 := by
  classical
  unfold taylorPolynomial
  rw [Finset.sum_eq_single (valueMultiIndex d D)]
  · have h : exponent (valueMultiIndex d D) = 0 := by ext i; rfl
    have hc : multiFactorial (valueMultiIndex d D) = 1 := by simp [multiFactorial, valueMultiIndex]
    rw [h, hc]
    simp [oneScalarJet, Pi.single_eq_same]
  · intro k _ hk
    simp [oneScalarJet, Pi.single_eq_of_ne hk]
  · simp

/-- The scalar jet of the constant one belongs to the prolonged kernel at every parameter. -/
theorem one_mem_polynomialProlongation_ker (rows : Fin q ⊕ t → DerivativeRow d)
    (x : JetParameter d q (s+2) → ℝ) :
    oneScalarJet d (s+2) ∈ (evalMatrix (polynomialProlongation s rows) x).mulVecLin.ker := by
  apply _root_.funext
  rintro ⟨i, β⟩
  rw [Matrix.mulVecLin_apply, eval_polynomialProlongation_mulVec, taylor_oneScalarJet]
  have hzero : (fun j ↦ applyDerivativeRow (R := ℝ) (rows j) 1) = 0 := by
    funext j
    cases rows j <;> simp [applyDerivativeRow]
  rw [hzero, Matrix.mulVec_zero]
  change partialWord (directions β) (fun z ↦ eval z (0 : MvPolynomial (Fin d) ℝ)) 0 = 0
  rw [partialWord_eval_zero]
  simp

/-- A generating family with the constant jet first, followed by target-component jets. -/
noncomputable def affineScalarJets {D : ℕ} (x : JetParameter d q D → ℝ) :
    Option (Fin q) → MultiIndex d D → ℝ :=
  fun a ↦ a.elim (oneScalarJet d D) (fun i α ↦ x (i, α))

/-- The determinant of the pivot derivative rows at spatial displacement zero, as an
actual polynomial in the target jet parameters. -/
noncomputable def pivotJetPolynomial (D : ℕ) (rows : Fin q ⊕ t → DerivativeRow d) :
    MvPolynomial (JetParameter d q D) ℝ :=
  constantCoeff (spatialRows (rows ∘ Sum.inl) (universalTaylor D)).det

omit [Fintype t] [DecidableEq t] in
/-- Specializing the pivot chart polynomial gives the determinant of the Taylor derivative
rows at the center of displacement coordinates. -/
theorem eval_pivotJetPolynomial {D : ℕ} (rows : Fin q ⊕ t → DerivativeRow d)
    (x : JetParameter d q D → ℝ) :
    eval x (pivotJetPolynomial D rows) =
      ((spatialRows (rows ∘ Sum.inl) (taylorPolynomial (fun a γ ↦ x (a,γ)))).map (eval 0)).det := by
  let B := spatialRows (rows ∘ Sum.inl) (universalTaylor (q := q) D)
  calc
    eval x (pivotJetPolynomial D rows) = eval (0 : Fin d → ℝ) (MvPolynomial.map (eval x) B.det) := by
      simp [pivotJetPolynomial, B, MvPolynomial.eval_zero, MvPolynomial.constantCoeff_eq, coeff_map]
    _ = eval (0 : Fin d → ℝ) ((B.map (MvPolynomial.map (eval x))).det) :=
      congrArg _ ((MvPolynomial.map (σ := Fin d) (eval x)).map_det B)
    _ = _ := by
      rw [show B.map (MvPolynomial.map (eval x)) = _ from specialize_spatialRows (rows ∘ Sum.inl) x]
      exact (eval (0 : Fin d → ℝ)).map_det _

omit [Fintype t] [DecidableEq t] in
/-- The affine scalar jets are independent wherever the pivot determinant is nonzero. -/
theorem affineScalarJets_independent {D : ℕ} (rows : Fin q ⊕ t → DerivativeRow d)
    (x : JetParameter d q D → ℝ) (hx : eval x (pivotJetPolynomial D rows) ≠ 0) :
    LinearIndependent ℝ (affineScalarJets x) := by
  classical
  let r := rows ∘ Sum.inl
  let F := taylorPolynomial (fun a γ ↦ x (a,γ))
  let B := (spatialRows r F).map (eval 0)
  let T := (scalarTaylorRows ℝ r D).map (eval 0)
  have hT (u : MultiIndex d D → ℝ) (i : Fin q) :
      (T *ᵥ u) i = eval 0 (applyDerivativeRow (r i) (taylorPolynomial (fun _ : Fin 1 ↦ u) 0)) := by
    rw [applyDerivativeRow_taylor]
    simp [T, Matrix.mulVec, dotProduct, scalarTaylorRows]
  have hconst : T.mulVecLin (oneScalarJet d D) = 0 := by
    funext i
    rw [Matrix.mulVecLin_apply, hT, taylor_oneScalarJet]
    cases r i <;> simp [applyDerivativeRow]
  have hcomp (a : Fin q) : T.mulVecLin (fun γ ↦ x (a,γ)) = B.col a :=
    funext fun i ↦ hT _ i
  rw [Fintype.linearIndependent_iff]
  intro c hc
  rw [Fintype.sum_option] at hc
  have hc' := congrArg T.mulVecLin hc
  simp only [map_add, map_sum, map_smul, map_zero] at hc'
  change c none • T.mulVecLin (oneScalarJet d D) +
    ∑ a, c (some a) • T.mulVecLin (fun γ ↦ x (a,γ)) = 0 at hc'
  simp only [hconst, smul_zero, zero_add, hcomp] at hc'
  have hb : B *ᵥ (fun a ↦ c (some a)) = 0 := by
    funext i
    have z := congrFun hc' i
    simpa [Matrix.mulVec, dotProduct, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      mul_comm] using z
  have hu : IsUnit B := (Matrix.isUnit_iff_isUnit_det _).mpr
    (isUnit_iff_ne_zero.mpr ((eval_pivotJetPolynomial rows x) ▸ hx))
  have hz : (fun a ↦ c (some a)) = 0 :=
    Matrix.mulVec_injective_of_isUnit hu (hb.trans (Matrix.mulVec_zero B).symm)
  have hsome (a : Fin q) : c (some a) = 0 := congrFun hz a
  intro a
  cases a with
  | some a => exact hsome a
  | none =>
    simp only [hsome, zero_smul, Finset.sum_const_zero, add_zero] at hc
    have h := congrFun hc (valueMultiIndex d D)
    simpa [affineScalarJets, oneScalarJet] using h

/-- Exactness at a single chart model yields a principal open locus of exactness for the
concrete prolonged cleared scalar matrix and its concrete affine-jet family. -/
theorem exists_polynomialProlongation_kernel_locus (rows : Fin q ⊕ t → DerivativeRow d)
    (x₀ : JetParameter d q (s+2) → ℝ) (hp : eval x₀ (pivotJetPolynomial (s+2) rows) ≠ 0)
    (hmodel : (evalMatrix (polynomialProlongation s rows) x₀).mulVecLin.ker =
      Submodule.span ℝ (Set.range (affineScalarJets x₀))) :
    ∃ P : MvPolynomial (JetParameter d q (s+2)) ℝ, P ≠ 0 ∧ eval x₀ P ≠ 0 ∧
      ∀ x, eval x P ≠ 0 → eval x (pivotJetPolynomial (s+2) rows) ≠ 0 ∧
        (evalMatrix (polynomialProlongation s rows) x).mulVecLin.ker =
          Submodule.span ℝ (Set.range (affineScalarJets x)) := by
  apply exists_kernel_span_locus _ _ _ _ hp (affineScalarJets_independent rows) _ hmodel
  intro x _ a
  cases a with
  | none => exact one_mem_polynomialProlongation_ker rows x
  | some a => exact component_mem_polynomialProlongation_ker rows x a

end GenericRigidity.LocalRigidity
