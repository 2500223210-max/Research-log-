module

public import GenericRigidity.Local.GraphPolynomialModel
public import GenericRigidity.Local.ScalarModelResidual
public import GenericRigidity.Local.PivotRows
public import GenericRigidity.Jets.TaylorParameters

/-! The polynomial graph supplies a concrete witness for the prolonged residual chart. -/

@[expose] public section

open MvPolynomial GenericRigidity.Jets GenericRigidity.ScalarModel
open Sum (inl inr)

namespace GenericRigidity.Local

/-- All first derivative rows and ordered pairs of second derivative rows. -/
abbrev DerivativeRow (n : ℕ) := Fin n ⊕ (Fin n × Fin n)

/-- The word of source directions for a derivative row. -/
def derivativeRowWord {n : ℕ} : DerivativeRow n → List (Fin n)
  | inl i => [i]
  | inr p => [p.2, p.1]

/-- The largest target dimension in the paper's theorem in source dimension `k + 2`. -/
abbrev GraphTargetSize (k : ℕ) := (k + 2) * (k + 3) / 2 - 1

private noncomputable def sourceEquiv (k : ℕ) : Fin (k + 2) ≃ Var k :=
  Fintype.equivOfCardEq (by simp [Var])

private noncomputable def targetEquiv (k : ℕ) : Fin (GraphTargetSize k) ≃ GraphTargetIndex k :=
  Fintype.equivOfCardEq (by
    have h := card_graphTargetIndex k
    simp only [Fintype.card_fin, GraphTargetSize]
    omega)

private noncomputable def targetReindex (k : ℕ) :
    (Fin (GraphTargetSize k) → ℝ) →ₗ[ℝ] (GraphTargetIndex k → ℝ) where
  toFun a := a ∘ (targetEquiv k).symm
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private noncomputable def centeredGraphPolynomial (k : ℕ) (P : Poly k) :
    MvPolynomial (Fin (k + 2)) ℝ :=
  rename (sourceEquiv k).symm (shift (fun _ => 1) P)

private theorem uncenter_centerGraphPolynomial {k : ℕ} (P : Poly k) :
    uncenterModelPolynomial (sourceEquiv k) (fun _ => 1) (centeredGraphPolynomial k P) = P := by
  let e := sourceEquiv k
  change shift (-(fun _ : Var k => 1))
    (rename e (rename e.symm (shift (fun _ => 1) P))) = P
  have h : rename e (rename e.symm (shift (fun _ => 1) P)) = shift (fun _ => 1) P := by
    simpa only [renameEquiv_apply, renameEquiv_symm] using
      (renameEquiv ℝ e).apply_symm_apply (shift (fun _ => 1) P)
  rw [h, shift_neg_shift]

private theorem eval_zero_centeredGraphPolynomial {k : ℕ} (P : Poly k) (l : List (Fin (k + 2))) :
    eval 0 (formalPartials (centeredGraphPolynomial k P) l) =
      eval (fun _ => 1) (derivativeWord P (l.map (sourceEquiv k))) := by
  rw [formalPartials_eq_derivativeWord, centeredGraphPolynomial, derivativeWord_rename,
    eval_rename, derivativeWord_shift]
  exact eval_zero_shift _ _

private noncomputable def graphDerivativeLinear (k : ℕ) :
    Poly k →ₗ[ℝ] (DerivativeRow (k + 2) → ℝ) :=
  LinearMap.pi fun j =>
    (MvPolynomial.aeval (R := ℝ) (fun _ : Var k => 1)).toLinearMap.comp <|
      match j with
      | inl i => (pderiv (sourceEquiv k i)).toLinearMap
      | inr p => (pderiv (sourceEquiv k p.1)).toLinearMap.comp
          (pderiv (sourceEquiv k p.2)).toLinearMap

private theorem graphDerivativeLinear_apply {k : ℕ} (P : Poly k) (j : DerivativeRow (k + 2)) :
    graphDerivativeLinear k P j =
      eval (fun _ => 1) (derivativeWord P ((derivativeRowWord j).map (sourceEquiv k))) := by
  cases j <;> rfl

private noncomputable def graphDerivativeFrame (k : ℕ) :
    (Fin (GraphTargetSize k) → ℝ) →ₗ[ℝ] (DerivativeRow (k + 2) → ℝ) :=
  (graphDerivativeLinear k).comp ((graphPolynomialLinear k).comp (targetReindex k))

private theorem graphDerivativeFrame_injective (k : ℕ) :
    Function.Injective (graphDerivativeFrame k) := by
  intro a b h
  let w := a - b
  have hz : graphDerivativeFrame k w = 0 := by
    change graphDerivativeFrame k (a - b) = 0
    rw [map_sub, h, sub_self]
  let p := targetReindex k w
  have hJ : graphDerivativeLinear k (graphPolynomial p) = 0 := hz
  have h₁ (i : Var k) : eval (fun _ => 1) (pderiv i (graphPolynomial p)) = 0 := by
    have h := congrFun hJ (inl ((sourceEquiv k).symm i))
    rw [graphDerivativeLinear_apply] at h
    simpa [derivativeRowWord, derivativeWord] using h
  have h₂ : polynomialHessianAtOne (graphPolynomial p) = 0 := by
    funext i j
    have h := congrFun hJ (inr ((sourceEquiv k).symm i, (sourceEquiv k).symm j))
    rw [graphDerivativeLinear_apply] at h
    simpa [derivativeRowWord, derivativeWord, polynomialHessianAtOne] using h
  have hzero := graphPolynomial_eq_zero_coefficients_of_firstSecond_zero p h₁ h₂
  apply sub_eq_zero.mp
  funext i
  have hi := congrFun hzero (targetEquiv k i)
  change w ((targetEquiv k).symm (targetEquiv k i)) = 0 at hi
  simpa [w] using hi

private theorem graphDerivativeFrame_columns_independent (k : ℕ) :
    LinearIndependent ℝ (LinearMap.toMatrix' (graphDerivativeFrame k)).col := by
  apply Fintype.linearIndependent_iff.mpr
  intro w hw i
  have he : graphDerivativeFrame k w = 0 := by
    rw [← LinearMap.toMatrix'_mulVec]
    funext j
    simpa [Matrix.mulVec, dotProduct, Finset.sum_apply, mul_comm] using congrFun hw j
  have hw₀ := graphDerivativeFrame_injective k (he.trans (map_zero (graphDerivativeFrame k)).symm)
  exact congrFun hw₀ i

private noncomputable def centeredGraphTuple (k : ℕ) (a : Fin (GraphTargetSize k)) :
    MvPolynomial (Fin (k + 2)) ℝ :=
  centeredGraphPolynomial k (graphPolynomial (targetReindex k (Pi.single a 1)))

private theorem centeredGraphTuple_degree (k : ℕ) (a : Fin (GraphTargetSize k)) :
    (centeredGraphTuple k a).totalDegree ≤ k + 4 := by
  let P := graphPolynomial (targetReindex k (Pi.single a 1))
  have hmem : P ∈ graphSpace k := graphPolynomial_mem_graphSpace _
  have h₂ := ((scalar_equations_iff_mem_graphSpace P).mpr hmem).1
  have hdeg := totalDegree_multiaffine_le P ((pure_second_eq_zero_iff P).mp h₂)
  change (rename (sourceEquiv k).symm (shift (fun _ => 1) P)).totalDegree ≤ k + 4
  exact (totalDegree_rename_le _ _).trans ((totalDegree_shift_le _ _).trans (hdeg.trans (by omega)))

private noncomputable def centeredGraphJet (k : ℕ) :
    OrdinaryJet (k + 2) (GraphTargetSize k) (k + 4) :=
  fun a α => polynomialCoordinate (centeredGraphTuple k a) α.val

private theorem taylor_centeredGraphJet (k : ℕ) (a : Fin (GraphTargetSize k)) :
    taylorPolynomial (centeredGraphJet k) a = centeredGraphTuple k a :=
  taylorPolynomial_of_polynomialCoordinates _ (centeredGraphTuple_degree k) a

/-- The model jet, pivot selection, and rank bound required to build the generic local motion chart. -/
theorem exists_scalarGraph_residual_model (k : ℕ) :
    ∃ (r : ℕ) (rows : Fin (GraphTargetSize k) ⊕ Fin r → List (Fin (k + 2)))
      (F : OrdinaryJet (k + 2) (GraphTargetSize k) (k + 4)),
      (∀ j, rows j ≠ []) ∧ (∀ j, (rows j).length ≤ 2) ∧
      eval 0 (modelPivotRows rows F).det ≠ 0 ∧
      Module.finrank ℝ (prolongedResidualAt (e := k + 2) rows F).ker ≤ 1 + GraphTargetSize k := by
  classical
  let M := LinearMap.toMatrix' (graphDerivativeFrame k)
  obtain ⟨p, hp⟩ := exists_pivotRows_of_independent_columns M (graphDerivativeFrame_columns_independent k)
  let Rem := {j : DerivativeRow (k + 2) // j ∉ Set.range p}
  let r := Fintype.card Rem
  let E : (Fin (GraphTargetSize k) ⊕ Fin r) ≃ DerivativeRow (k + 2) :=
    (Equiv.sumCongr (Equiv.refl _) (Fintype.equivFin Rem).symm).trans (pivotRowEnumeration p)
  let rows := derivativeRowWord ∘ E
  let F := centeredGraphJet k
  have hr (j : Fin (GraphTargetSize k) ⊕ Fin r) : rows j ≠ [] ∧ (rows j).length ≤ 2 := by
    change derivativeRowWord (E j) ≠ [] ∧ (derivativeRowWord (E j)).length ≤ 2
    cases E j <;> simp [derivativeRowWord]
  have hEin (i : Fin (GraphTargetSize k)) : E (inl i) = p i := by
    change pivotRowEnumeration p (inl i) = p i
    exact pivotRowEnumeration_inl p i
  have hM : (eval (0 : Fin (k + 2) → ℝ)).mapMatrix (modelPivotRows rows F) =
      M.submatrix p id := by
    apply Matrix.ext
    intro i j
    rw [RingHom.mapMatrix_apply]
    change eval 0 (formalPartials (taylorPolynomial F j) (derivativeRowWord (E (inl i)))) = _
    rw [hEin, taylor_centeredGraphJet]
    exact (eval_zero_centeredGraphPolynomial _ _).trans
      (graphDerivativeLinear_apply _ _).symm
  have hdet : eval 0 (modelPivotRows rows F).det ≠ 0 := by
    rw [RingHom.map_det, hM]
    exact hp
  let pick (i j : Var k) := E.symm (inr ((sourceEquiv k).symm i, (sourceEquiv k).symm j))
  have hPick i j : rows (pick i j) = [(sourceEquiv k).symm j, (sourceEquiv k).symm i] := by
    simp [rows, pick, derivativeRowWord]
  have hF (a : Fin (GraphTargetSize k)) :
      uncenterModelPolynomial (sourceEquiv k) (fun _ => 1) (taylorPolynomial F a) ∈ graphSpace k := by
    rw [taylor_centeredGraphJet, centeredGraphTuple, uncenter_centerGraphPolynomial]
    exact graphPolynomial_mem_graphSpace _
  have hbound := prolongedResidual_model_nullity_le (sourceEquiv k) (fun _ => 1)
    rows pick hPick F hF hdet
  refine ⟨r, rows, F, fun j => (hr j).1, fun j => (hr j).2, hdet, ?_⟩
  have he := card_graphTargetIndex k
  unfold GraphTargetSize
  omega

end GenericRigidity.Local
