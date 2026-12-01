module

public import GenericRigidity.GraphMinorRows
public import GenericRigidity.GraphNormal
public import GenericRigidity.Local.PencilPolynomial

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open ScalarModel Jets Local MvPolynomial Matrix
variable {k n r : ℕ}

def modelPencilEntries (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r) :
    PencilIndex r n ≃ Sym2 (Fin n) := by
  let f (a : PencilIndex r n) : Sym2 (Fin n) := Sym2.map e (a.elim
    (fun v => pivotPair (ν.symm v))
    (fun j => j.elim (fun i => complementPair (.inl (e.symm i))) (fun _ => complementPair (.inr ()))))
  refine Equiv.ofBijective f ⟨?_,?_⟩
  · intro a b h
    have he := Sym2.map.injective e.injective h
    rcases a with v | (i | ⟨⟩) <;> rcases b with w | (j | ⟨⟩)
    all_goals simp only [Sum.elim_inl,Sum.elim_inr] at he
    all_goals first
      | exact congrArg Sum.inl (ν.symm.injective (pivotPair_injective he))
      | exact (pivotPair_ne_complementPair _ _ he).elim
      | exact (pivotPair_ne_complementPair _ _ he.symm).elim
      | have h' := complementPair_injective he; simp_all
      | rfl
  · intro p
    obtain ⟨⟨i,j⟩,rfl⟩ := Sym2.mk_surjective p
    rcases pivotPair_or_complementPair (Sym2.mk (e.symm i) (e.symm j)) with ⟨v,hv⟩ | ⟨w,hw⟩
    · exact ⟨.inl (ν v),by simp [f,hv]⟩
    · rcases w with a | ⟨⟩
      · exact ⟨.inr (.inl (e a)),by simp [f,hw]⟩
      · exact ⟨.inr (.inr ()),by simp [f,hw]⟩

def modelPencilBasis (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r) (a : Fin r) :
    Sym2 (Fin n) → ℝ :=
  Sym2.lift ⟨fun i j => hessian (verticalPolynomial (ν.symm a)) (e.symm i) (e.symm j),
    fun i j => hessianAt_symmetric 1 _ (e.symm i) (e.symm j)⟩

theorem modelPencilBasis_apply (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r) (a : Fin r)
    (i j : Var k) :
    modelPencilBasis e ν a (Sym2.mk (e i) (e j)) = hessian (verticalPolynomial (ν.symm a)) i j := by
  simp [modelPencilBasis]

theorem modelPencilBasis_normal (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r) (a : Fin r)
    (i j : Var k) :
    modelPencilBasis e ν a (Sym2.mk (e i) (e j)) =
      inner ℝ (normalParam 1 (Pi.single (ν.symm a) 1)) (normalSecond 1 i j) := by
  rw [modelPencilBasis_apply,normalSecond_pair _ ((normalParam_iff _ _).mpr ⟨_,rfl⟩),normal_second_inner]
  classical
  simp [Pi.single_apply,hessianAt,hessian]
  rfl

def orderedForm (e : Var k ≃ Fin n) : (Sym2 (Fin n) → ℝ) →ₗ[ℝ] (Var k → Var k → ℝ) where
  toFun b i j := b (Sym2.mk (e i) (e j))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem orderedForm_injective (e : Var k ≃ Fin n) : Function.Injective (orderedForm e) := by
  intro b c h
  funext p
  induction p using Sym2.inductionOn with
  | _ i j =>
    simpa [orderedForm] using congrFun (congrFun h (e.symm i)) (e.symm j)

theorem map_modelPencilBasis_span (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r) :
    (Submodule.span ℝ (Set.range (modelPencilBasis e ν))).map (orderedForm e) = HessianSpace k := by
  rw [Submodule.map_span]
  congr 1
  ext b
  constructor
  · rintro ⟨_,⟨a,rfl⟩,rfl⟩
    exact ⟨ν.symm a, (funext fun i => funext fun j => (modelPencilBasis_apply e ν a i j).symm)⟩
  · rintro ⟨v,rfl⟩
    refine ⟨_,⟨ν v,rfl⟩,funext fun i => funext fun j => ?_⟩
    simpa [orderedForm] using modelPencilBasis_apply e ν (ν v) i j

def evaluatedModelPencil (E : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ)
    (b : Sym2 (Fin n) → ℝ) (ξ : Fin n → ℝ) : Matrix (PencilIndex r n) (PencilIndex r n) ℝ :=
  fun i j => j.elim (fun a => B a (E i))
    (fun j => j.elim (fun a => eval ξ (symmetricPencilColumn a (E i))) (fun _ => b (E i)))

theorem eval_modelPencil_det (E : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ)
    (b : Sym2 (Fin n) → ℝ) (ξ : Fin n → ℝ) :
    eval ξ (formPencilLinear E B b) = (evaluatedModelPencil E B b ξ).det :=
  eval_pencilLinear _ _ _ _

def orderedColumn (e : Var k ≃ Fin n) (E : PencilIndex r n ≃ Sym2 (Fin n)) :
    (PencilIndex r n → ℝ) →ₗ[ℝ] (Var k → Var k → ℝ) where
  toFun b i j := b (E.symm (Sym2.mk (e i) (e j)))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private theorem model_column_mem (e : Var k ≃ Fin n) (E : PencilIndex r n ≃ Sym2 (Fin n))
    (A : Matrix (PencilIndex r n) (PencilIndex r n) ℝ) (j : PencilIndex r n) :
    orderedColumn e E (A.col j) ∈ (LinearMap.range A.mulVecLin).map (orderedColumn e E) := by
  refine ⟨A.col j, ?_, rfl⟩
  rw [Matrix.range_mulVecLin]
  exact Submodule.subset_span ⟨j,rfl⟩

private theorem normal_column_eq (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r)
    (E : PencilIndex r n ≃ Sym2 (Fin n)) (b : Sym2 (Fin n) → ℝ) (ξ : Var k → ℝ)
    (v : Vertical k) :
    orderedColumn e E ((evaluatedModelPencil E (modelPencilBasis e ν) b (ξ ∘ e.symm)).col (.inl (ν v))) =
      hessian (verticalPolynomial v) := by
  funext i j
  simp [orderedColumn, Matrix.col,evaluatedModelPencil,modelPencilBasis]

private theorem tangent_column_eq (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r)
    (E : PencilIndex r n ≃ Sym2 (Fin n)) (b : Sym2 (Fin n) → ℝ) (ξ : Var k → ℝ)
    (a : Var k) :
    orderedColumn e E ((evaluatedModelPencil E (modelPencilBasis e ν) b (ξ ∘ e.symm)).col
        (.inr (.inl (e a)))) = (2 : ℝ) • tangentMap ξ (Pi.single a 1) := by
  classical
  funext i j
  simp [orderedColumn, Matrix.col,evaluatedModelPencil,eval_symmetricPencilColumn,tangentMap,
    symProduct,Pi.single_apply]
  split_ifs <;> ring

private theorem test_column_eq (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r)
    (E : PencilIndex r n ≃ Sym2 (Fin n)) (b : Sym2 (Fin n) → ℝ) (ξ : Var k → ℝ) :
    orderedColumn e E ((evaluatedModelPencil E (modelPencilBasis e ν) b (ξ ∘ e.symm)).col
      (.inr (.inr ()))) = orderedForm e b := by
  funext i j
  simp [orderedColumn, Matrix.col,evaluatedModelPencil,orderedForm]


theorem model_mem_pencil_of_eval_eq_zero (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r)
    (E : PencilIndex r n ≃ Sym2 (Fin n)) (b : Sym2 (Fin n) → ℝ) (ξ : Var k → ℝ)
    (hξ : ∀ i, ξ i ≠ 0) (hz : eval (ξ ∘ e.symm) (formPencilLinear E (modelPencilBasis e ν) b) = 0) :
    orderedForm e b ∈ pencil ξ := by
  classical
  let A := evaluatedModelPencil E (modelPencilBasis e ν) b (ξ ∘ e.symm)
  let V := (LinearMap.range A.mulVecLin).map (orderedColumn e E)
  have hcol (j : PencilIndex r n) : orderedColumn e E (A.col j) ∈ V := model_column_mem _ _ _ _
  have hsub : pencil ξ ≤ V := by
    apply sup_le
    · apply Submodule.span_le.mpr
      rintro _ ⟨v,rfl⟩
      change hessian (verticalPolynomial v) ∈ V
      rw [← normal_column_eq e ν E b ξ v]
      exact hcol _
    · rintro _ ⟨η,rfl⟩
      have hs : ∀ i : Var k, tangentMap ξ (Pi.single i 1) ∈ V := by
        intro i
        have h := hcol (.inr (.inl (e i)))
        rw [show orderedColumn e E (A.col _) = _ from tangent_column_eq e ν E b ξ i] at h
        simpa [smul_smul] using V.smul_mem (2⁻¹ : ℝ) h
      have he : η = ∑ i, η i • Pi.single i 1 := by
        funext j
        simp [Finset.sum_apply,Pi.single_apply]
      rw [he,map_sum]
      apply Submodule.sum_mem
      intro i _
      rw [map_smul]
      exact V.smul_mem _ (hs i)
  have hdet : A.det = 0 := by simpa [A,← eval_modelPencil_det] using hz
  have hproper : LinearMap.range A.mulVecLin < ⊤ := by
    apply lt_top_iff_ne_top.mpr
    intro h
    have hu := Matrix.mulVec_surjective_iff_isUnit.mp (LinearMap.range_eq_top.mp h)
    exact (Matrix.isUnit_iff_isUnit_det A).mp hu |>.ne_zero hdet
  have hlt := Submodule.finrank_lt_finrank_of_lt hproper
  have hr := Fintype.card_congr ν
  have hn := Fintype.card_congr e
  simp [Var] at hn
  simp [Vertical,Selection,Fintype.card_finset_len] at hr
  have hcard : Module.finrank ℝ (⊤ : Submodule ℝ (PencilIndex r n → ℝ)) = r+n+1 := by
    simp [PencilIndex,Nat.add_assoc]
  rw [hcard] at hlt
  have hdim := Submodule.finrank_map_le (orderedColumn e E) (LinearMap.range A.mulVecLin)
  have heq : pencil ξ = V := by
    apply Submodule.eq_of_le_of_finrank_le hsub
    rw [pencil_finrank ξ hξ]
    change Module.finrank ℝ ((LinearMap.range A.mulVecLin).map _) ≤ _
    omega
  rw [heq,← test_column_eq e ν E b ξ]
  exact hcol _

theorem model_formPencil_kernel (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r)
    (E : PencilIndex r n ≃ Sym2 (Fin n)) :
    LinearMap.ker (formPencilLinear E (modelPencilBasis e ν)) =
      Submodule.span ℝ (Set.range (modelPencilBasis e ν)) := by
  apply le_antisymm _ (span_le_ker_formPencilLinear _ _)
  intro b hb
  have hs i j : orderedForm e b i j = orderedForm e b j i :=
    congrArg b Sym2.eq_swap
  have hh := (model_pencil_intersection (orderedForm e b) hs).mp
    (fun ξ hξ => (mem_pencil_iff _ _).mp (model_mem_pencil_of_eval_eq_zero e ν E b ξ hξ
      (by rw [show formPencilLinear E _ b = 0 from hb,map_zero])))
  rw [← map_modelPencilBasis_span e ν] at hh
  obtain ⟨c,hc,he⟩ := hh
  exact (orderedForm_injective e he) ▸ hc

theorem model_coefficientMatrix_kernel (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r)
    (E : PencilIndex r n ≃ Sym2 (Fin n)) :
    LinearMap.ker ((pencilCoefficientMatrix E).map
      (eval (Function.uncurry (modelPencilBasis e ν)))).mulVecLin =
      Submodule.span ℝ (Set.range (modelPencilBasis e ν)) := by
  rw [← ker_formPencilLinear,model_formPencil_kernel]


theorem modelPencilBasis_linearIndependent (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r) :
    LinearIndependent ℝ (modelPencilBasis e ν) := by
  apply LinearIndependent.of_comp (orderedForm e)
  have h : orderedForm e ∘ modelPencilBasis e ν =
      (fun v : Vertical k => hessian (verticalPolynomial v)) ∘ ν.symm := by
    funext a i j
    exact modelPencilBasis_apply e ν a i j
  rw [h]
  exact (linearIndependent_equiv ν.symm).mpr (verticalHessian_linearIndependent k)

theorem model_coefficientMatrix_ker_finrank (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r)
    (E : PencilIndex r n ≃ Sym2 (Fin n)) :
    Module.finrank ℝ (LinearMap.ker ((pencilCoefficientMatrix E).map
      (eval (Function.uncurry (modelPencilBasis e ν)))).mulVecLin) = r := by
  rw [model_coefficientMatrix_kernel,finrank_span_eq_card (modelPencilBasis_linearIndependent e ν)]
  simp

end GenericRigidity.Graph
