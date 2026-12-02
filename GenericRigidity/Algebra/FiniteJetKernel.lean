module

public import GenericRigidity.Algebra.ScalarDimension
public import GenericRigidity.Jets.FiniteDeterminacy

/-! The linear kernel of the explicit graph equations prolonged to finite jets. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open MvPolynomial
open scoped BigOperators

variable {n k : ℕ}

def scalarTaylorLinear (n s : ℕ) :
    OrdinaryJet n 1 s →ₗ[ℝ] MvPolynomial (Fin n) ℝ where
  toFun J := taylorPolynomial J 0
  map_add' J K := by
    simp [taylorPolynomial, add_div, Finset.sum_add_distrib]
  map_smul' r J := by
    simp [taylorPolynomial, Finset.smul_sum, smul_monomial, mul_div_assoc]

/-- The ordinary scalar Taylor jet at c as a linear function taking values in the
original graph-coordinate polynomial algebra. -/
def graphJetRepresentative (k s : ℕ) (c : Fin (k+2) → ℝ) :
    OrdinaryJet (k+2) 1 s →ₗ[ℝ] GenericRigidity.Algebra.ScalarModel.Poly k :=
  (renameEquiv ℝ (graphCoordinates k).symm).toLinearEquiv.toLinearMap.comp
    ((translatePolynomial (-c)).toLinearMap.comp (scalarTaylorLinear _ _))

theorem graphJetRepresentative_apply (s : ℕ) (c : Fin (k+2) → ℝ) (J : OrdinaryJet (k+2) 1 s) :
    graphJetRepresentative k s c J = (graphJetEquiv k s c J).val := rfl

def mixedLinear (i j : GenericRigidity.Algebra.ScalarModel.Var k) : GenericRigidity.Algebra.ScalarModel.Poly k →ₗ[ℝ] GenericRigidity.Algebra.ScalarModel.Poly k :=
  (LinearMap.mul ℝ _ (X i * X j)).comp ((pderiv i).toLinearMap.comp (pderiv j).toLinearMap)

def graphLLinear (k : ℕ) : GenericRigidity.Algebra.ScalarModel.Poly k →ₗ[ℝ] GenericRigidity.Algebra.ScalarModel.Poly k :=
  (∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, mixedLinear (GenericRigidity.Algebra.ScalarModel.x i) (GenericRigidity.Algebra.ScalarModel.x j)) -
    (∑ i : Fin k, mixedLinear GenericRigidity.Algebra.ScalarModel.A (GenericRigidity.Algebra.ScalarModel.x i)) +
      mixedLinear GenericRigidity.Algebra.ScalarModel.A GenericRigidity.Algebra.ScalarModel.B

theorem graphLLinear_apply (p : GenericRigidity.Algebra.ScalarModel.Poly k) : graphLLinear k p = GenericRigidity.Algebra.ScalarModel.L p := by
  simp [graphLLinear, GenericRigidity.Algebra.ScalarModel.L, mixedLinear, GenericRigidity.Algebra.ScalarModel.mixed]

/-- Actual ordinary coordinate partial word on polynomial evaluations at c. -/
def evalWordLinear (c : Fin n → ℝ) : List (Fin n) → MvPolynomial (Fin n) ℝ →ₗ[ℝ] ℝ
  | [] => (aeval c).toLinearMap
  | i :: w => (evalWordLinear c w).comp (pderiv i).toLinearMap

theorem evalWordLinear_apply (c : Fin n → ℝ) (w : List (Fin n)) (p : MvPolynomial (Fin n) ℝ) :
    evalWordLinear c w p = partialWord w (fun x => eval x p) c := by
  induction w generalizing p with
  | nil => simp [evalWordLinear, partialWord, aeval_eq_eval]
  | cons i w ih =>
    simp [evalWordLinear, partialWord, coordinatePartial_eval, ih]

def graphResidualCoordinates (c : Fin (k+2) → ℝ) (s : ℕ) :
    GenericRigidity.Algebra.ScalarModel.Poly k →ₗ[ℝ] (MultiIndex (k+2) s → ℝ) :=
  LinearMap.pi fun α => (evalWordLinear c (directions α)).comp
    (renameEquiv ℝ (graphCoordinates k)).toLinearEquiv.toLinearMap

theorem graphResidualCoordinates_eq_zero_iff (c : Fin (k+2) → ℝ) (s : ℕ)
    (p : GenericRigidity.Algebra.ScalarModel.Poly k) :
    graphResidualCoordinates c s p = 0 ↔ graphResidualVanishes c s p := by
  change (fun α => evalWordLinear c (directions α) ((renameEquiv ℝ (graphCoordinates k)) p)) = _ ↔ _
  simp only [funext_iff, evalWordLinear_apply, Pi.zero_apply, graphResidualVanishes]

abbrev GraphResidualList (k : ℕ) := MultiIndex (k+2) (k+2) → ℝ

/-- Evaluate all partial derivatives of each graph equation, through order D−2,
on the unique polynomial representative of the scalar D-jet. -/
def finiteGraphResidual (k : ℕ) (c : Fin (k+2) → ℝ) :
    OrdinaryJet (k+2) 1 (k+4) →ₗ[ℝ] (GenericRigidity.Algebra.ScalarModel.Var k → GraphResidualList k) × GraphResidualList k :=
  let coordinates := graphResidualCoordinates c (k+2)
  let diag := LinearMap.pi fun v : GenericRigidity.Algebra.ScalarModel.Var k =>
    coordinates.comp ((pderiv v).toLinearMap.comp (pderiv v).toLinearMap)
  (diag.prod (coordinates.comp (graphLLinear k))).comp (graphJetRepresentative k (k+4) c)

/-- Coordinate-level identification of the two blocks with the genuine ordinary
derivatives of the corresponding residual polynomials. -/
theorem finiteGraphResidual_apply (c : Fin (k+2) → ℝ) (J : OrdinaryJet (k+2) 1 (k+4)) :
    let U := graphJetRepresentative k (k+4) c J
    let chartEval (p : GenericRigidity.Algebra.ScalarModel.Poly k) (x : Fin (k+2) → ℝ) :=
      eval x (renameEquiv ℝ (graphCoordinates k) p)
    finiteGraphResidual k c J =
      (fun v α => partialWord (directions α) (chartEval (pderiv v (pderiv v U))) c,
       fun α => partialWord (directions α) (chartEval (GenericRigidity.Algebra.ScalarModel.L U)) c) := by
  apply Prod.ext
  · funext v α
    exact evalWordLinear_apply _ _ _
  · funext α
    change evalWordLinear c _ (renameEquiv ℝ _ (graphLLinear k _)) = _
    rw [graphLLinear_apply, evalWordLinear_apply]

/-- Membership in the standard kernel is the truncated residual test on the jet's
representative. In particular the submodule is defined by the equations themselves. -/
theorem mem_finiteGraphKernel_iff (c : Fin (k+2) → ℝ) (J : OrdinaryJet (k+2) 1 (k+4)) :
    J ∈ LinearMap.ker (finiteGraphResidual k c) ↔
      graphJetRepresentative k (k+4) c J ∈ GenericRigidity.Algebra.ScalarModel.solutionSpace k := by
  let U := graphJetRepresentative k (k+4) c J
  change ((fun v => graphResidualCoordinates c (k+2) (pderiv v (pderiv v U))),
    graphResidualCoordinates c (k+2) (graphLLinear k U)) = (0, 0) ↔ _
  rw [Prod.mk.injEq, funext_iff]
  simp only [Pi.zero_apply, graphLLinear_apply, graphResidualCoordinates_eq_zero_iff]
  exact finite_graph_jet_iff c J

theorem degree_solution_le (p : GenericRigidity.Algebra.ScalarModel.solutionSpace k) : p.val.totalDegree ≤ k+4 := by
  have hd := ((GenericRigidity.Algebra.ScalarModel.mem_solutionSpace p.val).mp p.property).1
  apply (totalDegree_le_of_squarefree p.val ((GenericRigidity.Algebra.ScalarModel.diagonal_iff p.val).mp hd)).trans
  omega

/-- Polynomial representation maps the finite graph residual kernel linearly and
bijectively onto the full graph solution space, at any marked point. -/
def finiteGraphKernelEquiv (k : ℕ) (c : Fin (k+2) → ℝ) :
    LinearMap.ker (finiteGraphResidual k c) ≃ₗ[ℝ] GenericRigidity.Algebra.ScalarModel.solutionSpace k where
  toFun J := ⟨graphJetRepresentative k (k+4) c J.val, (mem_finiteGraphKernel_iff c J.val).mp J.property⟩
  invFun p :=
    let t := (graphJetEquiv k (k+4) c).symm ⟨p.val, degree_solution_le p⟩
    ⟨t, (mem_finiteGraphKernel_iff c t).mpr (by
      rw [graphJetRepresentative_apply]
      simp [t])⟩
  left_inv J := by
    apply Subtype.ext
    apply (graphJetEquiv k (k+4) c).injective
    exact (graphJetEquiv k (k+4) c).apply_symm_apply _
  right_inv p := by
    apply Subtype.ext
    let e := graphJetEquiv k (k+4) c
    change (e (e.symm ⟨p.val, degree_solution_le p⟩)).val = p.val
    rw [e.apply_symm_apply]
  map_add' J K := Subtype.ext ((graphJetRepresentative k (k+4) c).map_add J.val K.val)
  map_smul' r J := Subtype.ext ((graphJetRepresentative k (k+4) c).map_smul r J.val)

theorem finrank_finiteGraphKernel (k : ℕ) (c : Fin (k+2) → ℝ) :
    Module.finrank ℝ (LinearMap.ker (finiteGraphResidual k c)) = (k+2)*(k+3)/2 := by
  rw [(finiteGraphKernelEquiv k c).finrank_eq, GenericRigidity.Algebra.ScalarModel.finrank_solutionSpace_eq_target_succ]

end GenericRigidity.Jets.Ordinary
