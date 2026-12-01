module
public import GenericRigidity.GraphMinorRows
public import GenericRigidity.Local.EliminationKernel

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open ScalarModel Jets MvPolynomial Matrix
open scoped ContDiff
variable {k n q s : ℕ}

theorem scalarJet_at_center (x : Fin n → ℝ) (b : JetIndex n s → ℝ) :
    ∃ u : (Fin n → ℝ) → ℝ, ContDiff ℝ ∞ u ∧ ∀ α, smoothCoordinate u x α.val = b α := by
  let T := taylorPolynomial (fun (_ : Fin 1) => b) 0
  let P := shift (-x) T
  refine ⟨fun z => eval z P, contDiff_eval _, fun α => ?_⟩
  let l := α.val.toMultiset.toList
  change coordinatePartials (fun z => eval z P) l x = _
  rw [coordinatePartials_eq_eval_derivativeWord]
  change eval x (derivativeWord (shift (-x) T) l) = _
  rw [← eval_zero_shift x, derivativeWord_shift]
  have h (Q : MvPolynomial (Fin n) ℝ) : shift x (shift (-x) Q) = Q := by
    simpa using shift_neg_shift (-x) Q
  rw [h]
  have hjet := congrFun (congrFun (jetAt_taylorPolynomial (fun (_ : Fin 1) => b)) 0) α
  change coordinatePartials (fun z => eval z T) l 0 = _ at hjet
  simpa only [coordinatePartials_eq_eval_derivativeWord] using hjet

def derivativeWordLinear (l : List (Fin n)) :
    MvPolynomial (Fin n) ℝ →ₗ[ℝ] MvPolynomial (Fin n) ℝ where
  toFun P := derivativeWord P l
  map_add' P Q := by
    induction l generalizing P Q with
    | nil => rfl
    | cons i l ih => simp [derivativeWord,ih]
  map_smul' r P := by
    induction l generalizing P with
    | nil => rfl
    | cons i l ih => simp [derivativeWord,ih]

def graphJetMap (e : Var k ≃ Fin n) (s : ℕ) (x : Fin n → ℝ) :
    Poly k →ₗ[ℝ] (JetIndex n s → ℝ) :=
  LinearMap.pi fun α =>
    ((aeval x).toLinearMap.comp (derivativeWordLinear α.val.toMultiset.toList)).comp
      (rename e).toLinearMap

theorem graphJetMap_apply (e : Var k ≃ Fin n) (P : Poly k) (x : Fin n → ℝ)
    (α : JetIndex n s) :
    graphJetMap e s x P α = smoothCoordinate (chartEval e P) x α.val := by
  rw [chartEval_eq,smoothCoordinate,coordinatePartials_eq_eval_derivativeWord]
  rfl

theorem graphJetMap_image (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (s : ℕ) (x : Fin n → ℝ) :
    (graphSpace k).map (graphJetMap e s x) =
      Submodule.span ℝ (Set.range (Local.affineJetFamily (jetAt s (modelMap e τ) x))) := by
  have hone : chartEval e (1 : Poly k) = fun _ => 1 := by funext z; simp [chartEval]
  rw [graphSpace_eq_span_coordinates, Submodule.map_span]
  congr 1
  ext b
  constructor
  · rintro ⟨P,hP,rfl⟩
    rcases hP with hp | ⟨a,rfl⟩
    · obtain rfl : P = 1 := hp
      refine ⟨none,funext fun α => ?_⟩
      rw [graphJetMap_apply, ← Local.affineComponent_jet]
      simp [Local.affineComponent,hone]
    · refine ⟨some (τ a),funext fun α => ?_⟩
      rw [graphJetMap_apply, ← Local.affineComponent_jet]
      simp [Local.affineComponent,modelMap]
  · rintro ⟨_ | a,rfl⟩
    · refine ⟨1,Or.inl rfl,funext fun α => ?_⟩
      rw [graphJetMap_apply, ← Local.affineComponent_jet]
      simp [Local.affineComponent,hone]
    · refine ⟨coordinatePolynomial (τ.symm a),Or.inr ⟨_,rfl⟩,funext fun α => ?_⟩
      rw [graphJetMap_apply, ← Local.affineComponent_jet]
      rfl

theorem model_kernel_eq_affineJetSpan (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (x : Fin n → ℝ) (ht : x ∈ coordinateTorus e) :
    let d := k+2
    let F := jetAt (2+d) (modelMap e τ) x
    LinearMap.ker (Local.evaluatedProlongation (modelRows e τ) d F).mulVecLin =
      Submodule.span ℝ (Set.range (Local.affineJetFamily F)) := by
  dsimp only
  apply le_antisymm
  · intro b hb
    obtain ⟨u,hu,huα⟩ := scalarJet_at_center x b
    have he : (fun α : JetIndex n (2+(k+2)) => smoothCoordinate u x α.val) = b := funext huα
    have hk := (model_evaluatedProlongation_kernel_iff e τ isOpen_univ (Set.mem_univ x) ht hu.contDiffOn).mp
    rw [he] at hk
    obtain ⟨P,hP,hm⟩ := hk hb
    rw [← graphJetMap_image e τ]
    refine ⟨P,hP,funext fun α => ?_⟩
    rw [graphJetMap_apply, ← huα]
    apply (hm _ _).symm
    have hl : α.val.toMultiset.toList.length ≤ 2+(k+2) := by
      simpa only [Multiset.length_toList,Finsupp.card_toMultiset,Function.id_def,order] using α.property
    omega
  · apply Submodule.span_le.mpr
    rintro _ ⟨a,rfl⟩
    apply Local.evaluatedProlongation_affineJet
    exact model_selectedDet_ne_zero e τ x ht

end GenericRigidity.Graph
