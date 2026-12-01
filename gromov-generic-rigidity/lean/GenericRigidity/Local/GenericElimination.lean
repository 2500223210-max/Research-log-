module

public import GenericRigidity.GraphKernel
public import GenericRigidity.Local.PolynomialRank

/-! Transfer the actual prolonged scalar kernel from a model to one principal open set. -/
@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open GenericRigidity.Jets MvPolynomial

variable {n q : ℕ}

/-- Given one model where the affine jets span the whole kernel, a single polynomial
in the ordinary map jet certifies both the selected chart and the same full kernel. -/
theorem exists_genericEliminationPolynomial (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    (F₀ : OrdinaryJet n q (2+d))
    (hI₀ : ((derivativeMatrix (Nat.le_add_right 2 d) F₀).submatrix I id).det ≠ 0)
    (hmodel : LinearMap.ker (evaluatedProlongation I d F₀).mulVecLin =
      Submodule.span ℝ (Set.range (affineJetFamily F₀))) :
    ∃ P : MvPolynomial (JetVariable n q (2+d)) ℝ, P ≠ 0 ∧
      eval (Function.uncurry F₀) P ≠ 0 ∧ ∀ F : OrdinaryJet n q (2+d),
        eval (Function.uncurry F) P ≠ 0 →
          ((derivativeMatrix (Nat.le_add_right 2 d) F).submatrix I id).det ≠ 0 ∧
          LinearMap.ker (evaluatedProlongation I d F).mulVecLin =
            Submodule.span ℝ (Set.range (affineJetFamily F)) := by
  classical
  let A := prolongedMatrix I d
  let Q := selectedDetPolynomial I d
  let v := fun x : JetVariable n q (2+d) → ℝ => affineJetFamily (Function.curry x)
  have hQ : eval (Function.uncurry F₀) Q ≠ 0 := by
    simpa only [Q, eval_selectedDetPolynomial] using hI₀
  have hsel (x : JetVariable n q (2+d) → ℝ) (hx : eval x Q ≠ 0) :
      ((derivativeMatrix (Nat.le_add_right 2 d) (Function.curry x)).submatrix I id).det ≠ 0 := by
    rw [← eval_selectedDetPolynomial I d (Function.curry x)]
    exact hx
  have hind (x) (hx : eval x Q ≠ 0) : LinearIndependent ℝ (v x) :=
    affineJetFamily_linearIndependent _ _ I (hsel x hx)
  have hmem (x) (hx : eval x Q ≠ 0) (a : Option (Fin q)) :
      v x a ∈ (LocalRigidity.evalMatrix A x).mulVecLin.ker :=
    evaluatedProlongation_affineJet I d (Function.curry x) (hsel x hx) a
  obtain ⟨P,hP,hP₀,hgood⟩ := LocalRigidity.exists_kernel_span_locus A Q (Function.uncurry F₀) v
    hQ hind hmem hmodel
  refine ⟨P,hP,hP₀,?_⟩
  intro F hF
  obtain ⟨hQ',hk⟩ := hgood (Function.uncurry F) hF
  exact ⟨hsel _ hQ', hk⟩

/-- The graph at the all-ones point supplies the model for the actual prolonged matrix. -/
theorem exists_graphEliminationPolynomial {k : ℕ} (e : ScalarModel.Var k ≃ Fin n)
    (τ : (ScalarModel.Var k ⊕ Graph.Vertical k) ≃ Fin q) :
    let d := k+2
    let I := Graph.modelRows e τ
    let F₀ := jetAt (2+d) (Graph.modelMap e τ) (fun _ => 1)
    ∃ P : MvPolynomial (JetVariable n q (2+d)) ℝ, P ≠ 0 ∧
      eval (Function.uncurry F₀) P ≠ 0 ∧ ∀ F : OrdinaryJet n q (2+d),
        eval (Function.uncurry F) P ≠ 0 →
          ((derivativeMatrix (Nat.le_add_right 2 d) F).submatrix I id).det ≠ 0 ∧
          LinearMap.ker (evaluatedProlongation I d F).mulVecLin =
            Submodule.span ℝ (Set.range (affineJetFamily F)) := by
  let x : Fin n → ℝ := fun _ => 1
  have ht : x ∈ Graph.coordinateTorus e := by simp [Graph.coordinateTorus, x]
  exact exists_genericEliminationPolynomial (Graph.modelRows e τ) (k+2) _
    (Graph.model_selectedDet_ne_zero e τ x ht) (Graph.model_kernel_eq_affineJetSpan e τ x ht)

end GenericRigidity.Local
