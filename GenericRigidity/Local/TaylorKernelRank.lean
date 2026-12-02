module

public import GenericRigidity.Local.PolynomialResidualAnnihilation
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-! Embedding a scalar residual kernel into a finite-dimensional polynomial solution space. -/

@[expose] public section

open MvPolynomial GenericRigidity.Jets

namespace GenericRigidity.Local

variable {n d : ℕ}

/-- Scalar Taylor representation as a linear map. -/
noncomputable def scalarJetTaylorLinear :
    (JetIndex n d → ℝ) →ₗ[ℝ] MvPolynomial (Fin n) ℝ :=
  Fintype.linearCombination ℝ (fun β : JetIndex n d =>
    monomial β.val ((multiFactorial β.val : ℝ)⁻¹))

@[simp] theorem scalarJetTaylorLinear_apply (u : JetIndex n d → ℝ) :
    scalarJetTaylorLinear u = scalarJetTaylor u := by
  rw [scalarJetTaylorLinear, Fintype.linearCombination_apply, scalarJetTaylor]

theorem scalarJetTaylor_injective : Function.Injective (scalarJetTaylor (n := n) (d := d)) := by
  intro u v huv
  let U : OrdinaryJet n 1 d := fun _ => u
  let V : OrdinaryJet n 1 d := fun _ => v
  have h : taylorPolynomial U 0 = taylorPolynomial V 0 := by
    rw [← scalarJetTaylor_component U 0, ← scalarJetTaylor_component V 0]
    exact huv
  funext β
  exact (polynomialCoordinate_taylorPolynomial U 0 β).symm.trans
    ((congrArg (fun P => polynomialCoordinate P β.val) h).trans
      (polynomialCoordinate_taylorPolynomial V 0 β))

theorem scalarJetTaylor_totalDegree (u : JetIndex n d → ℝ) :
    (scalarJetTaylor u).totalDegree ≤ d := by
  let U : OrdinaryJet n 1 d := fun _ => u
  rw [show scalarJetTaylor u = taylorPolynomial U 0 from scalarJetTaylor_component U 0]
  exact totalDegree_taylorPolynomial U 0

/-- An injective linear representation of the scalar jets bounds the residual
nullity by the dimension of the polynomial solution space. -/
theorem finiteRank_residualKernel_le_of_mem_solutionSpace
    {W M : Type*} [AddCommGroup W] [Module ℝ W] [AddCommGroup M] [Module ℝ M]
    (L : (JetIndex n d → ℝ) →ₗ[ℝ] W)
    (T : (JetIndex n d → ℝ) →ₗ[ℝ] M) (hT : Function.Injective T)
    (S : Submodule ℝ M) [Module.Finite ℝ ↥S]
    (hker : ∀ u, L u = 0 → T u ∈ S) :
    Module.finrank ℝ L.ker ≤ Module.finrank ℝ S := by
  let I := (T.comp L.ker.subtype).codRestrict S (fun u => hker u u.property)
  apply LinearMap.finrank_le_finrank_of_injective (f := I)
  intro u v h
  exact Subtype.ext (hT (congrArg Subtype.val h))

end GenericRigidity.Local
