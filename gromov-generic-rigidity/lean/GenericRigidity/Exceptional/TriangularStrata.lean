module

public import GenericRigidity.Exceptional.RegularLevel
public import GenericRigidity.Jets.Taylor
public import Mathlib.Analysis.Calculus.FDeriv.Pi
public import Mathlib.Topology.Algebra.Module.FiniteDimension

public section

namespace GenericRigidity.Exceptional

open MvPolynomial Set
open scoped ContDiff

variable {d r : ℕ}

/-- Adjoin the indicated dependent coordinate to the common free coordinates. -/
@[expose] noncomputable def adjoiningCoordinate (i : Fin r) :
    ((Fin d → ℝ) × (Fin r → ℝ)) →L[ℝ] (Fin (d + 1) → ℝ) :=
  ContinuousLinearMap.pi (Fin.cons
    (ContinuousLinearMap.proj i ∘L ContinuousLinearMap.snd ℝ (Fin d → ℝ) (Fin r → ℝ))
    (fun j => ContinuousLinearMap.proj j ∘L
      ContinuousLinearMap.fst ℝ (Fin d → ℝ) (Fin r → ℝ)))

private theorem adjoiningCoordinate_inr (i : Fin r) (w : Fin r → ℝ) :
    adjoiningCoordinate (d := d) i (0, w) =
      w i • (Pi.single 0 1 : Fin (d + 1) → ℝ) := by
  funext l
  refine Fin.cases ?_ (fun j => ?_) l
  · simp [adjoiningCoordinate]
  · simp [adjoiningCoordinate]

/-- Each constraint sees every free coordinate and only its own last
coordinate. This is the form of the algebraic dependencies obtained by
choosing independent coordinates on a component. -/
@[expose] noncomputable def triangularPolynomialMap (P : Fin r → MvPolynomial (Fin (d + 1)) ℝ)
    (z : (Fin d → ℝ) × (Fin r → ℝ)) : Fin r → ℝ :=
  fun i => eval (adjoiningCoordinate i z) (P i)

theorem contDiff_triangularPolynomialMap (P : Fin r → MvPolynomial (Fin (d + 1)) ℝ) :
    ContDiff ℝ ∞ (triangularPolynomialMap P) := by
  apply contDiff_pi.mpr
  intro i
  exact (Jets.contDiff_eval (P i)).comp (adjoiningCoordinate i).contDiff

/-- The partial derivative in the dependent variables is diagonal, and
is invertible exactly under the simple-root condition used for regular
polynomial graphs. -/
theorem triangularPolynomialMap_partial_invertible
    (P : Fin r → MvPolynomial (Fin (d + 1)) ℝ)
    (z : (Fin d → ℝ) × (Fin r → ℝ))
    (h : ∀ i, eval (adjoiningCoordinate i z) (pderiv 0 (P i)) ≠ 0) :
    (fderiv ℝ (triangularPolynomialMap P) z ∘L
      ContinuousLinearMap.inr ℝ (Fin d → ℝ) (Fin r → ℝ)).IsInvertible := by
  let coeff : Fin r → ℝ := fun i => eval (adjoiningCoordinate i z) (pderiv 0 (P i))
  let e : (Fin r → ℝ) ≃ₗ[ℝ] (Fin r → ℝ) :=
    { toFun := fun w i => coeff i * w i
      invFun := fun w i => (coeff i)⁻¹ * w i
      left_inv := fun w => funext fun i => by
        change (coeff i)⁻¹ * (coeff i * w i) = w i
        rw [← mul_assoc, inv_mul_cancel₀ (h i), one_mul]
      right_inv := fun w => funext fun i => by
        change coeff i * ((coeff i)⁻¹ * w i) = w i
        rw [← mul_assoc, mul_inv_cancel₀ (h i), one_mul]
      map_add' := fun x y => funext fun i => by
        simp only [Pi.add_apply, mul_add]
      map_smul' := fun a x => funext fun i => by
        simp only [RingHom.id_apply, Pi.smul_apply, smul_eq_mul]
        rw [mul_left_comm] }
  refine ⟨e.toContinuousLinearEquiv, ?_⟩
  let L (i : Fin r) :
      ((Fin d → ℝ) × (Fin r → ℝ)) →L[ℝ] ℝ :=
    fderiv ℝ (fun x => eval x (P i)) (adjoiningCoordinate i z) ∘L adjoiningCoordinate i
  have hscalar (i : Fin r) :
      HasFDerivAt (fun w => eval (adjoiningCoordinate i w) (P i)) (L i) z :=
    (((Jets.contDiff_eval (P i)).differentiable (by simp)
      (adjoiningCoordinate i z)).hasFDerivAt).comp z (adjoiningCoordinate i).hasFDerivAt
  have hD : HasFDerivAt (triangularPolynomialMap P) (ContinuousLinearMap.pi L) z :=
    hasFDerivAt_pi.mpr hscalar
  rw [hD.fderiv]
  ext w i
  change coeff i * w i = L i (0, w)
  rw [show L i (0, w) =
    fderiv ℝ (fun x => eval x (P i)) (adjoiningCoordinate i z)
      (adjoiningCoordinate i (0, w)) from rfl]
  rw [adjoiningCoordinate_inr, map_smul, Jets.fderiv_eval_single, smul_eq_mul, mul_comm]
  rfl

/-- The part of a triangular polynomial zero set where each dependent
coordinate is a simple root admits a countable differentiable cover of
dimension at most the number of free coordinates. -/
theorem exists_countable_triangularPolynomial_cover
    (P : Fin r → MvPolynomial (Fin (d + 1)) ℝ)
    {S : Set ((Fin d → ℝ) × (Fin r → ℝ))}
    (hS : ∀ z ∈ S, triangularPolynomialMap P z = 0 ∧
      ∀ i, eval (adjoiningCoordinate i z) (pderiv 0 (P i)) ≠ 0) :
    ∃ I : Set S, I.Countable ∧
      ∃ (V : I → Set (Fin d → ℝ))
        (φ : I → (Fin d → ℝ) → (Fin d → ℝ) × (Fin r → ℝ)),
        (∀ i, IsOpen (V i)) ∧ (∀ i, DifferentiableOn ℝ (φ i) (V i)) ∧
        S ⊆ ⋃ i, φ i '' V i := by
  apply GenericRigidity.exists_countable_differentiable_cover_of_regular_level
    (f := triangularPolynomialMap P) (value := 0)
  intro z hz
  obtain ⟨hval, hsimple⟩ := hS z hz
  exact ⟨hval, ((contDiff_triangularPolynomialMap P).of_le (by simp)).contDiffAt,
    triangularPolynomialMap_partial_invertible P z hsimple⟩

end GenericRigidity.Exceptional
