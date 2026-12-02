module

public import GenericRigidity.Local.EliminatedRows
public import GenericRigidity.Jets.Taylor
public import Mathlib.Algebra.MvPolynomial.PDeriv

/-! Polynomial prolongation of the determinant-cleared derivative residual. -/

@[expose] public section

open MvPolynomial GenericRigidity.Jets

namespace GenericRigidity.Local

variable {n q d e : ℕ} {r : Type*} [Fintype r] [DecidableEq r]

/-- Apply formal partial derivatives in the indicated order. -/
noncomputable def formalPartials {K : Type*} [CommSemiring K]
    (p : MvPolynomial (Fin n) K) : List (Fin n) → MvPolynomial (Fin n) K
  | [] => p
  | i :: l => formalPartials (pderiv i p) l

theorem map_formalPartials {K K' : Type*} [CommSemiring K] [CommSemiring K']
    (φ : K →+* K') (P : MvPolynomial (Fin n) K) (l : List (Fin n)) :
    map φ (formalPartials P l) = formalPartials (map φ P) l := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih => simp only [formalPartials, pderiv_map, ih]

private noncomputable def formalPartialsLinear {K : Type*} [CommSemiring K] :
    List (Fin n) → MvPolynomial (Fin n) K →ₗ[K] MvPolynomial (Fin n) K
  | [] => LinearMap.id
  | i :: l => (formalPartialsLinear l).comp (pderiv i).toLinearMap

private theorem formalPartialsLinear_apply {K : Type*} [CommSemiring K]
    (P : MvPolynomial (Fin n) K) (l : List (Fin n)) :
    formalPartialsLinear l P = formalPartials P l := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih => exact ih (pderiv i P)

/-- The pivot and complementary rows are indexed by lists of derivative directions. -/
noncomputable def polynomialResidual {K : Type*} [CommRing K]
    (rows : Fin q ⊕ r → List (Fin n))
    (F : Fin q → MvPolynomial (Fin n) K) (U : MvPolynomial (Fin n) K) :
    r → MvPolynomial (Fin n) K :=
  (eliminatedRowsNumerator
    (fun i j => formalPartials (F j) (rows (.inl i)))
    (fun i j => formalPartials (F j) (rows (.inr i)))).mulVec
      (fun i => formalPartials U (rows i))

theorem map_polynomialResidual {K K' : Type*} [CommRing K] [CommRing K']
    (φ : K →+* K') (rows : Fin q ⊕ r → List (Fin n))
    (F : Fin q → MvPolynomial (Fin n) K) (U : MvPolynomial (Fin n) K) (i : r) :
    map φ (polynomialResidual rows F U i) =
      polynomialResidual rows (fun j => map φ (F j)) (map φ U) i := by
  unfold polynomialResidual
  let A : Matrix (Fin q) (Fin q) (MvPolynomial (Fin n) K) :=
    fun i j => formalPartials (F j) (rows (.inl i))
  let B : Matrix r (Fin q) (MvPolynomial (Fin n) K) :=
    fun i j => formalPartials (F j) (rows (.inr i))
  let v : Fin q ⊕ r → MvPolynomial (Fin n) K := fun j => formalPartials U (rows j)
  let ψ : MvPolynomial (Fin n) K →+* MvPolynomial (Fin n) K' := MvPolynomial.map φ
  have h := ψ.map_mulVec (eliminatedRowsNumerator A B) v i
  have hmap := map_eliminatedRowsNumerator ψ A B
  have h' := h.trans (congrArg
    (fun M : Matrix r (Fin q ⊕ r) (MvPolynomial (Fin n) K') => M.mulVec (ψ ∘ v) i) hmap)
  have hA : A.map ψ = fun i j => formalPartials (map φ (F j)) (rows (.inl i)) := by
    apply Matrix.ext
    intro i j
    rw [Matrix.map_apply]
    exact map_formalPartials φ (F j) (rows (.inl i))
  have hB : B.map ψ = fun i j => formalPartials (map φ (F j)) (rows (.inr i)) := by
    apply Matrix.ext
    intro i j
    rw [Matrix.map_apply]
    exact map_formalPartials φ (F j) (rows (.inr i))
  have hv : ψ ∘ v = fun j => formalPartials (map φ U) (rows j) :=
    funext fun j => map_formalPartials φ U (rows j)
  rw [hA, hB, hv] at h'
  exact h'

private noncomputable def polynomialResidualLinear {K : Type*} [CommRing K]
    (rows : Fin q ⊕ r → List (Fin n)) (F : Fin q → MvPolynomial (Fin n) K) :
    MvPolynomial (Fin n) K →ₗ[K] (r → MvPolynomial (Fin n) K) :=
  let B := eliminatedRowsNumerator
    (fun i j => formalPartials (F j) (rows (.inl i)))
    (fun i j => formalPartials (F j) (rows (.inr i)))
  ((B.mulVecLin).restrictScalars K).comp (LinearMap.pi fun i => formalPartialsLinear (rows i))

private theorem polynomialResidualLinear_apply {K : Type*} [CommRing K]
    (rows : Fin q ⊕ r → List (Fin n)) (F : Fin q → MvPolynomial (Fin n) K)
    (U : MvPolynomial (Fin n) K) :
    polynomialResidualLinear rows F U = polynomialResidual rows F U := by
  simp only [polynomialResidualLinear, polynomialResidual, LinearMap.comp_apply,
    LinearMap.restrictScalars_apply, Matrix.coe_mulVecLin]
  congr 1
  funext j
  exact formalPartialsLinear_apply U (rows j)

/-- A Taylor polynomial whose coefficients are variables in the ordinary map jet. -/
noncomputable def universalTaylor (n q d : ℕ) (a : Fin q) :
    MvPolynomial (Fin n) (MvPolynomial (Fin q × JetIndex n d) ℝ) :=
  ∑ β : JetIndex n d, monomial β.val
    (MvPolynomial.C ((multiFactorial β.val : ℝ)⁻¹) * X (a, β))

theorem map_universalTaylor (u : OrdinaryJet n q d) (a : Fin q) :
    map (MvPolynomial.eval (Function.uncurry u)) (universalTaylor n q d a) =
      taylorPolynomial u a := by
  unfold universalTaylor taylorPolynomial
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro β _
  simp [map_monomial, div_eq_mul_inv, mul_comm]

/-- Matrix entries of the prolonged residual, with formal coefficients in the jet of `f`. -/
noncomputable def residualMatrixFromPolynomials {K : Type*} [CommRing K]
    (rows : Fin q ⊕ r → List (Fin n))
    (F : Fin q → MvPolynomial (Fin n) K) (scale : JetIndex n d → K) :
    Matrix (r × JetIndex n e) (JetIndex n d) K :=
  fun i β =>
    constantCoeff (formalPartials
      (polynomialResidual rows F (monomial β.val (scale β)) i.1)
      i.2.val.toMultiset.toList)

theorem map_residualMatrixFromPolynomials {K K' : Type*} [CommRing K] [CommRing K']
    (φ : K →+* K') (rows : Fin q ⊕ r → List (Fin n))
    (F : Fin q → MvPolynomial (Fin n) K) (scale : JetIndex n d → K) :
    (residualMatrixFromPolynomials (e := e) rows F scale).map φ =
      residualMatrixFromPolynomials rows (fun j => map φ (F j)) (fun β => φ (scale β)) := by
  ext i β
  simp only [Matrix.map_apply, residualMatrixFromPolynomials, ← constantCoeff_map,
    map_formalPartials, map_polynomialResidual, map_monomial]

/-- A polynomial matrix in the ordinary map jet for the cleared prolonged residual. -/
noncomputable def prolongedResidualPolynomialMatrix
    (rows : Fin q ⊕ r → List (Fin n)) :
    Matrix (r × JetIndex n e) (JetIndex n d) (MvPolynomial (Fin q × JetIndex n d) ℝ) :=
  residualMatrixFromPolynomials rows (universalTaylor n q d)
    (fun β => MvPolynomial.C ((multiFactorial β.val : ℝ)⁻¹))

theorem eval_prolongedResidualPolynomialMatrix (rows : Fin q ⊕ r → List (Fin n))
    (u : OrdinaryJet n q d) :
    (prolongedResidualPolynomialMatrix (e := e) rows).map
      (MvPolynomial.eval (Function.uncurry u)) =
      residualMatrixFromPolynomials rows (taylorPolynomial u)
        (fun β => (multiFactorial β.val : ℝ)⁻¹) := by
  rw [prolongedResidualPolynomialMatrix, map_residualMatrixFromPolynomials]
  have hF : (fun j => map (MvPolynomial.eval (Function.uncurry u))
      (universalTaylor n q d j)) = taylorPolynomial u :=
    funext (map_universalTaylor u)
  apply congrArg₂ (fun F scale => residualMatrixFromPolynomials (e := e) rows F scale) hF
  funext β
  exact eval_C _

/-- The scalar Taylor representative, in ordinary (rather than divided) jet coordinates. -/
noncomputable def scalarJetTaylor (u : JetIndex n d → ℝ) : MvPolynomial (Fin n) ℝ :=
  ∑ β : JetIndex n d, u β • monomial β.val ((multiFactorial β.val : ℝ)⁻¹)

/-- The prolonged matrix acts by first taking the cleared residual of the Taylor
representative and then extracting the indicated formal derivative at its center. -/
theorem residualMatrixFromPolynomials_mulVec_taylor
    (rows : Fin q ⊕ r → List (Fin n)) (F : Fin q → MvPolynomial (Fin n) ℝ)
    (u : JetIndex n d → ℝ) (i : r × JetIndex n e) :
    (residualMatrixFromPolynomials rows F (fun β => (multiFactorial β.val : ℝ)⁻¹)).mulVec u i =
      constantCoeff (formalPartials (polynomialResidual rows F (scalarJetTaylor u) i.1)
        i.2.val.toMultiset.toList) := by
  let D : MvPolynomial (Fin n) ℝ →ₗ[ℝ] ℝ :=
    (MvPolynomial.aeval (R := ℝ) (0 : Fin n → ℝ)).toLinearMap.comp
      ((formalPartialsLinear i.2.val.toMultiset.toList).comp
      ((LinearMap.proj i.1).comp (polynomialResidualLinear rows F)))
  have hD (U : MvPolynomial (Fin n) ℝ) :
      D U = constantCoeff (formalPartials (polynomialResidual rows F U i.1)
        i.2.val.toMultiset.toList) := by
    change (MvPolynomial.aeval (R := ℝ) (0 : Fin n → ℝ)) (formalPartialsLinear i.2.val.toMultiset.toList
      (polynomialResidualLinear rows F U i.1)) = _
    rw [formalPartialsLinear_apply, polynomialResidualLinear_apply]
    simp [aeval_zero]
  rw [← hD, scalarJetTaylor, map_sum]
  simp only [Matrix.mulVec, dotProduct, residualMatrixFromPolynomials]
  apply Finset.sum_congr rfl
  intro β _
  rw [map_smul, hD, smul_eq_mul, mul_comm]

end GenericRigidity.Local
