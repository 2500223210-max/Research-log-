module

public import GenericRigidity.Local.ModelResidualTranslation
public import GenericRigidity.GraphDerivatives

/-! # A nonempty finite scalar-kernel chart for the polynomial graph

Use the actual graph columns to choose an invertible pivot among the first derivatives and
unordered second derivatives. The primary graph space and the alternate finite graph
solution space have the same support condition in the same variables.
-/

@[expose] public noncomputable section

namespace GenericRigidity.LocalRigidity.GraphRows

open MvPolynomial Matrix Module Submodule GenericRigidity.Jets.Ordinary
open GenericRigidity.Algebra.ScalarModel

/-- Complete independent pivot rows to a partition of the whole finite row index. -/
theorem exists_row_partition_of_independent_cols {m t : Type*} [Fintype m] [Fintype t] {q : ℕ}
    (M : Matrix m (Fin q) ℝ) (h : LinearIndependent ℝ M.col)
    (hcard : Fintype.card m = q + Fintype.card t) :
    ∃ e : Fin q ⊕ t ≃ m, (M.submatrix (e ∘ Sum.inl) id).det ≠ 0 := by
  classical
  have hr : M.rank = q := by rw [M.rank_eq_finrank_span_cols, finrank_span_eq_card h, Fintype.card_fin]
  obtain ⟨s, a, ha, hspan, hli⟩ := exists_linearIndependent' ℝ M.row
  let : Finite s := Finite.of_injective a ha
  let := Fintype.ofFinite s
  have hs : Fintype.card s = q := calc
    _ = finrank ℝ (span ℝ (Set.range (M.row ∘ a))) := (finrank_span_eq_card hli).symm
    _ = q := by rw [hspan, ← M.rank_eq_finrank_span_row, hr]
  let p := (Fintype.equivFinOfCardEq hs).symm
  let b : Fin q → m := a ∘ p
  have hb : Function.Injective b := ha.comp p.injective
  let s' := Set.range b
  let e1 : Fin q ≃ s' := Equiv.ofInjective b hb
  have hc : Fintype.card (↥s'ᶜ : Type _) = Fintype.card t := by
    rw [Fintype.card_compl_set, ← Fintype.card_congr e1, Fintype.card_fin, hcard]
    omega
  let e2 := Fintype.equivOfCardEq hc.symm
  let e := (e1.sumCongr e2).trans (Equiv.Set.sumCompl s')
  have hli' : LinearIndependent ℝ (M.submatrix (e ∘ Sum.inl) id).row := hli.comp p p.injective
  exact ⟨e, ((Matrix.isUnit_iff_isUnit_det _).mp (Matrix.linearIndependent_row_iff_isUnit.mp hli')).ne_zero⟩


/-- Primary and alternate graph variables are Fin k ⊕ Bool, with the same A,B ordering.
Their support descriptions give equality of the scalar solution submodules. -/
theorem primary_graphSpace_eq_solutionSpace (k : ℕ) :
    GenericRigidity.ScalarModel.graphSpace k = solutionSpace k := by
  have hs : Set.range (GenericRigidity.ScalarModel.graphExponent (k := k)) = graphExponents := by
    ext m
    exact GenericRigidity.ScalarModel.graphExponent_modes m
  exact congrArg (MvPolynomial.restrictSupport ℝ) hs

/-- Component indices of the explicit primary graph. -/
abbrev ModelComponent (k : ℕ) := Var k ⊕ GenericRigidity.Graph.Vertical k

/-- The maximal target dimension N for d=k+2. -/
def modelTarget (k : ℕ) := (k+2)*(k+3)/2 - 1

theorem card_modelComponent_succ (k : ℕ) :
    Fintype.card (ModelComponent k) + 1 = (k+2)*(k+3)/2 := by
  rw [← GenericRigidity.ScalarModel.graphSpace_finrank_eq_metric_count,
    GenericRigidity.ScalarModel.graphSpace_finrank]
  simp [ModelComponent, Var, GenericRigidity.Graph.Vertical, GenericRigidity.ScalarModel.Selection,
    Fintype.card_finset_len]
  omega

/-- Enumerate the genuine graph components in the common target coordinate convention. -/
def componentEquiv (k : ℕ) : ModelComponent k ≃ Fin (modelTarget k) :=
  Fintype.equivFinOfCardEq (by rw [modelTarget, ← card_modelComponent_succ]; omega)

def coordinateFamily (k : ℕ) (a : Fin (modelTarget k)) : Poly k :=
  GenericRigidity.Graph.coordinatePolynomial ((componentEquiv k).symm a)

theorem coordinateFamily_mem_solutionSpace (k : ℕ) (a : Fin (modelTarget k)) :
    coordinateFamily k a ∈ solutionSpace k := by
  unfold coordinateFamily
  rcases (componentEquiv k).symm a with i|v
  · change (X i : Poly k) ∈ solutionSpace k
    have h (b c : Var k) : pderiv b (pderiv c (X i : Poly k)) = 0 := by
      by_cases e : i = c <;> simp [pderiv_X, e]
    apply (mem_solutionSpace _).mpr
    refine ⟨fun v ↦ h v v, ?_⟩
    simp only [L, mixed, h, mul_zero, Finset.sum_const_zero, sub_zero, add_zero]
  · rw [← primary_graphSpace_eq_solutionSpace]
    exact GenericRigidity.Graph.verticalPolynomial_mem_graphSpace v

/-- A row for each first derivative and each unordered second derivative. -/
abbrev PackedDerivativeRow (d : ℕ) := Fin d ⊕ Sym2 (Fin d)

/-- Use the nondecreasing representative of each unordered derivative pair. -/
def unpackDerivativeRow {d : ℕ} : PackedDerivativeRow d → DerivativeRow d :=
  Sum.elim Sum.inl (fun pair ↦ Sum.inr (Sym2.lift
    ⟨fun i j : Fin d ↦ (min i j, max i j), fun i j ↦ by simp [min_comm, max_comm]⟩ pair))

def packedMixed {k : ℕ} (v w : Var k) : PackedDerivativeRow (k+2) :=
  .inr s(graphCoordinates k v, graphCoordinates k w)

theorem packedMixed_picks (k : ℕ) : PicksMixedRows (k := k) unpackDerivativeRow packedMixed := by
  intro v w
  rcases le_total (graphCoordinates k v) (graphCoordinates k w) with h|h
  · right; simp [packedMixed, unpackDerivativeRow, min_eq_left h, max_eq_right h]
  · left; simp [packedMixed, unpackDerivativeRow, min_eq_right h, max_eq_left h]

private theorem center_eval_one {k : ℕ} (p : Poly k) :
    eval 0 (centerGraphPolynomial (fun _ ↦ 1) p) = eval (fun _ ↦ 1) p := by
  change eval 0 (translatePolynomial _ (rename (graphCoordinates k) p)) = _
  rw [eval_translatePolynomial, zero_add, eval_rename]
  rfl

/-- The packed derivative matrix at the marked point on the actual graph. -/
def packedModelMatrix (k : ℕ) : Matrix (PackedDerivativeRow (k+2)) (Fin (modelTarget k)) ℝ :=
  (spatialRows unpackDerivativeRow (fun a ↦ centerGraphPolynomial (fun _ ↦ 1)
    (coordinateFamily k a))).map (eval 0)

/-- Read back all the gradient and ordered Hessian entries used by the primary graph proof. -/
private def unpackColumn (k : ℕ) :
    (PackedDerivativeRow (k+2) → ℝ) →ₗ[ℝ] (Var k → ℝ) × (Var k → Var k → ℝ) :=
  (LinearMap.pi fun v ↦ LinearMap.proj (Sum.inl (graphCoordinates k v))).prod
    (LinearMap.pi fun v ↦ LinearMap.pi fun w ↦ LinearMap.proj (packedMixed v w))

private theorem unpack_modelColumn (k : ℕ) (a : Fin (modelTarget k)) :
    unpackColumn k ((packedModelMatrix k).col a) =
      GenericRigidity.Graph.derivativeColumn (coordinateFamily k a) := by
  apply Prod.ext
  · funext v
    change eval 0 (pderiv (graphCoordinates k v) (centerGraphPolynomial _ _)) = _
    rw [← centerGraphPolynomial_pderiv, center_eval_one]
    rfl
  · funext v w
    change eval 0 (applyDerivativeRow (unpackDerivativeRow (packedMixed v w))
      (centerGraphPolynomial _ _)) = _
    have h : ∀ p : MvPolynomial (Fin (k+2)) ℝ, applyDerivativeRow (unpackDerivativeRow (packedMixed v w)) p =
        pderiv (graphCoordinates k v) (pderiv (graphCoordinates k w) p) := by
      intro p
      rcases packedMixed_picks k v w with h|h
      · rw [h]; rfl
      · rw [h]; exact pderiv_comm _ _ _
    rw [h, ← centerGraphPolynomial_pderiv, ← centerGraphPolynomial_pderiv, center_eval_one]
    rfl

/-- Packing unordered second derivatives preserves the established independence of all
first/second derivative columns of the graph. -/
theorem packedModelMatrix_cols_independent (k : ℕ) :
    LinearIndependent ℝ (packedModelMatrix k).col := by
  apply LinearIndependent.of_comp (unpackColumn k)
  have he : unpackColumn k ∘ (packedModelMatrix k).col =
      fun a ↦ GenericRigidity.Graph.derivativeColumn (coordinateFamily k a) :=
    _root_.funext (unpack_modelColumn k)
  rw [he]
  exact (GenericRigidity.Graph.graphColumns_linearIndependent k).comp
    (componentEquiv k).symm (componentEquiv k).symm.injective

/-- The paper's algebraic finite scalar-kernel conclusion. For each source dimension
k+2 there is a genuine pivot partition and a polynomial explicitly nonzero at the
model jet, with exact prolonged kernel at every jet of its nonvanishing locus. -/
theorem exists_graph_scalar_kernel_chart (k : ℕ) :
    ∃ e : Fin (modelTarget k) ⊕ Equation k ≃ PackedDerivativeRow (k+2),
      ∃ P : MvPolynomial (JetParameter (k+2) (modelTarget k) (k+4)) ℝ, P ≠ 0 ∧
        eval (modelParameterJet (k+4) (fun _ ↦ 1) (coordinateFamily k)) P ≠ 0 ∧
        ∀ J, eval J P ≠ 0 →
          eval J (pivotJetPolynomial (k+4) (unpackDerivativeRow ∘ e)) ≠ 0 ∧
          (evalMatrix (polynomialProlongation (k+2) (unpackDerivativeRow ∘ e)) J).mulVecLin.ker =
            Submodule.span ℝ (Set.range (affineScalarJets J)) := by
  classical
  have hdim : (k+2)*(k+3)/2 = modelTarget k + 1 := by
    rw [modelTarget, ← card_modelComponent_succ]
    omega
  have hcard : Fintype.card (PackedDerivativeRow (k+2)) = modelTarget k + Fintype.card (Equation k) := by
    simp [PackedDerivativeRow, Equation, Var, Sym2.card, Nat.choose_two_right]
    rw [Nat.mul_comm (k+2+1) (k+2)]
    change k + 2 + ((k + 2) * (k + 3) / 2) = _
    omega
  obtain ⟨e, he⟩ := exists_row_partition_of_independent_cols (packedModelMatrix k)
    (packedModelMatrix_cols_independent k) hcard
  let rows := unpackDerivativeRow ∘ e
  let pick := fun v w ↦ e.symm (packedMixed v w)
  have hp : PicksMixedRows rows pick := by
    intro v w
    simpa [rows, pick] using packedMixed_picks k v w
  let f := coordinateFamily k
  have hf (a) : (f a).totalDegree ≤ k+4 := degree_solution_le ⟨f a, coordinateFamily_mem_solutionSpace k a⟩
  have ht : taylorPolynomial (fun a γ ↦ modelParameterJet (k+4) (fun _ ↦ 1) f (a,γ)) =
      fun a ↦ centerGraphPolynomial (fun _ ↦ 1) (f a) :=
    _root_.funext (taylor_modelParameterJet _ f hf)
  have hPivot : eval (modelParameterJet (k+4) (fun _ ↦ 1) f) (pivotJetPolynomial (k+4) rows) ≠ 0 := by
    rw [eval_pivotJetPolynomial, ht]
    exact he
  exact ⟨e, exists_prolongation_kernel_locus_at_graph_model rows pick hp f
    (coordinateFamily_mem_solutionSpace k) hPivot hdim⟩

end GenericRigidity.LocalRigidity.GraphRows
