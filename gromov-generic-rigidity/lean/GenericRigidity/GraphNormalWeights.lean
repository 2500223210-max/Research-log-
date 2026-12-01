module

public import GenericRigidity.GraphPencilKernel
public import GenericRigidity.Jets.NormalPolynomial

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open Jets ScalarModel Matrix MvPolynomial
open scoped ContDiff
variable {k n r q : ℕ}

def modelNormalWeights (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r)
    (a : Fin r) (j : Fin q) : ℝ := normalParam 1 (Pi.single (ν.symm a) 1) (τ.symm j)

theorem modelMap_fderiv_injective (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) : Function.Injective (fderiv ℝ (modelMap e τ) z) := by
  have hd := (modelMap_contDiff e τ).differentiable (by simp) z
  intro v w hv
  funext j
  obtain ⟨i,rfl⟩ := e.surjective j
  have hf : (fun y => modelMap e τ y (τ (.inl i))) =
      (ContinuousLinearMap.proj (R := ℝ) (e i) : (Fin n → ℝ) →L[ℝ] ℝ) := by
    funext y; simp [modelMap,chartEval,coordinatePolynomial]
  have he := congrArg (fun f : (Fin n → ℝ) → ℝ => fderiv ℝ f z) hf
  rw [fderiv_apply hd,ContinuousLinearMap.fderiv] at he
  exact (congrArg (fun L : (Fin n → ℝ) →L[ℝ] ℝ => L v) he).symm.trans
    ((congrFun hv (τ (.inl i))).trans (congrArg (fun L : (Fin n → ℝ) →L[ℝ] ℝ => L w) he))

private theorem inner_model_entries (w v : Ambient k) : inner ℝ w v = ∑ a, w a * v a := by
  rw [EuclideanSpace.inner_eq_star_dotProduct]
  simp [dotProduct,mul_comm]

private theorem model_jacobian_entry (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (i : Var k) (a : Var k ⊕ Vertical k) :
    coordinateJacobian (modelMap e τ) 1 (τ a) (e i) = firstVector 1 i a := by
  simpa [coordinateJacobian,modelMap] using (firstVector_chart e 1 i a).symm

private theorem model_second_entry (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (i j : Var k) (a : Var k ⊕ Vertical k) :
    secondDerivativeVector (modelMap e τ) 1 (e i) (e j) (τ a) = secondVector 1 j i a := by
  simpa [secondDerivativeVector,modelMap,smoothHessian] using (secondVector_chart e 1 j i a).symm

theorem modelNormalWeights_vecMul_jacobian (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (ν : Vertical k ≃ Fin r) (a : Fin r) :
    modelNormalWeights τ ν a ᵥ* coordinateJacobian (modelMap e τ) 1 = 0 := by
  classical
  let w := normalParam (1 : Var k → ℝ) (Pi.single (ν.symm a) 1)
  have hw : w ∈ (tangentSpace 1)ᗮ := (normalParam_iff 1 _).mpr ⟨_,rfl⟩
  funext j
  obtain ⟨i,rfl⟩ := e.surjective j
  have hi := ((Submodule.mem_orthogonal' _ _).mp hw) _ (Submodule.subset_span ⟨i,rfl⟩)
  rw [inner_model_entries] at hi
  change (∑ b, modelNormalWeights τ ν a b * coordinateJacobian (modelMap e τ) 1 b (e i)) = 0
  rw [← τ.sum_comp]
  simpa [modelNormalWeights,model_jacobian_entry,w] using hi

theorem modelNormalWeights_vecMul_normalProjector (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r) (a : Fin r) :
    modelNormalWeights τ ν a ᵥ* normalProjector (coordinateJacobian (modelMap e τ) 1) =
      modelNormalWeights τ ν a := by
  rw [normalProjector,tangentProjector,vecMul_sub,vecMul_one,← vecMul_vecMul,← vecMul_vecMul,
    modelNormalWeights_vecMul_jacobian,zero_vecMul,zero_vecMul,sub_zero]

theorem modelPencilBasis_eq_weighted_residual (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r) (a : Fin r) :
    modelPencilBasis e ν a = ∑ j, modelNormalWeights τ ν a j •
      scalarResidual (modelMap e τ) (fun z => modelMap e τ z j) 1 := by
  classical
  let F := modelMap e τ
  let w := normalParam (1 : Var k → ℝ) (Pi.single (ν.symm a) 1)
  funext p
  induction p using Sym2.inductionOn with
  | _ i j =>
    obtain ⟨i,rfl⟩ := e.surjective i
    obtain ⟨j,rfl⟩ := e.surjective j
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,
      componentResidual_eq_normalProjector isOpen_univ (Set.mem_univ _) (modelMap_contDiff e τ).contDiffOn]
    change _ = modelNormalWeights τ ν a ⬝ᵥ (normalProjector (coordinateJacobian F 1) *ᵥ
      secondDerivativeVector F 1 (e i) (e j))
    rw [dotProduct_mulVec,modelNormalWeights_vecMul_normalProjector]
    have he : modelNormalWeights τ ν a ⬝ᵥ secondDerivativeVector F 1 (e i) (e j) =
        inner ℝ w (secondVector 1 j i) := by
      rw [inner_model_entries,dotProduct,← τ.sum_comp]
      simp [modelNormalWeights,w,F,model_second_entry]
    rw [he,normal_second_inner,modelPencilBasis_apply]
    simp only [Pi.single_apply,ite_mul,zero_mul,one_mul,Finset.sum_ite_eq',Finset.mem_univ,ite_true]
    exact hessianAt_symmetric 1 _ i j

theorem model_normalJetDenominator_ne_zero (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) :
    eval (Function.uncurry (jetAt 2 (modelMap e τ) 1)) (normalJetDenominator n q) ≠ 0 := by
  rw [eval_normalJetDenominator,twoJetJacobian_jetAt]
  exact coordinateGram_det_ne_zero_of_injective ((modelMap_contDiff e τ).differentiable (by simp) _)
    (modelMap_fderiv_injective e τ _)

theorem model_normalHessianNumerator_weights (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r) (a : Fin r) (b : Sym2 (Fin n)) :
    let x := Function.uncurry (jetAt 2 (modelMap e τ) 1)
    eval x (∑ j, C (modelNormalWeights τ ν a j) * normalHessianNumerator n q j b) =
      eval x (normalJetDenominator n q) * modelPencilBasis e ν a b := by
  dsimp only
  rw [modelPencilBasis_eq_weighted_residual e τ ν a]
  simp only [map_sum,map_mul,eval_C,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have hj := eval_normalHessianNumerator_smooth_on isOpen_univ (Set.mem_univ (1 : Fin n → ℝ))
    (modelMap_contDiff e τ).contDiffOn (modelMap_fderiv_injective e τ _) j b
  have hr := (div_eq_iff (model_normalJetDenominator_ne_zero e τ)).mp hj
  rw [hr]
  ring

end GenericRigidity.Graph
