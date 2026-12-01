module

public import GenericRigidity.Local.NormalMinorCoordinates
public import GenericRigidity.Local.GraphNormalCoordinates

/-! # The selected conormal polynomial at the marked graph jet -/

@[expose] public noncomputable section

open GenericRigidity.Jets GenericRigidity.ScalarModel Set Module Matrix MvPolynomial
open scoped ContDiff Topology

namespace GenericRigidity.LocalRigidity

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)

/-- The ordinary target ordering puts the graph's horizontal coordinates first
and uses the finite enumeration of its genuine vertical variables after them. -/
def graphNormalMinorEquiv (k : ℕ) :
    Fin (k+2) ⊕ Fin (Fintype.card (Graph.Vertical k)) ≃ Fin (GraphRows.modelTarget k) :=
  ((Jets.Ordinary.graphCoordinates k).symm.sumCongr (Fintype.equivFin (Graph.Vertical k)).symm).trans
    (GraphRows.componentEquiv k)

/-- The horizontal components in this partition are globally the actual chart variables. -/
theorem euclideanGraphModel_horizontal_minor (k : ℕ) (x : E[k+2]) (i : Fin (k+2)) :
    euclideanGraphModel k x (graphNormalMinorEquiv k (.inl i)) = x i := by
  let c := Jets.Ordinary.graphCoordinates k
  change Graph.graphMap c (euclideanTuple (k+2) x)
    ((GraphRows.componentEquiv k).symm (GraphRows.componentEquiv k (.inl (c.symm i)))) = _
  rw [Equiv.symm_apply_apply, Graph.graphMap_horizontal, Equiv.apply_symm_apply]
  rfl

/-- The tangent pivot is one and the polynomial conormal rows give exactly the
vertical ordinary Hessian array at the same marked primary jet as the scalar kernel. -/
theorem normalMinorRows_at_primaryModelJet (k : ℕ) :
    eval (Function.uncurry (GraphRows.primaryModelJet k))
      (normalMinorTangentDet (s := k+4) (by omega) (graphNormalMinorEquiv k)) = 1 ∧
    evalMatrix (normalMinorHessianRows (s := k+4) (by omega) (graphNormalMinorEquiv k))
      (Function.uncurry (GraphRows.primaryModelJet k)) =
      (basisHessianRows (graphNormalMinorEquiv k) (euclideanGraphModel k) (graphOne k)).submatrix Sum.inr id := by
  rw [← rawEuclideanJet_euclideanGraphModel]
  exact eval_normalMinorRows_of_horizontal_graph isOpen_univ (contDiff_euclideanGraphModel k).contDiffOn
    (mem_univ _) (by omega) _ (fun x _ i => euclideanGraphModel_horizontal_minor k x i)

/-- The tangent-minor polynomial is nonzero in the full ordinary jet polynomial ring. -/
theorem graph_normalMinorTangentDet_ne_zero (k : ℕ) :
    normalMinorTangentDet (s := k+4) (by omega) (graphNormalMinorEquiv k) ≠ 0 := by
  intro h
  have ht := (normalMinorRows_at_primaryModelJet k).1
  rw [h, map_zero] at ht
  exact zero_ne_one ht

/-- Matrix of the selected polynomial generators specialized at the fixed graph jet. -/
def markedNormalMinorRows (k : ℕ) :
    Matrix (Fin (Fintype.card (Graph.Vertical k))) (Sym2 (Fin (k+2))) ℝ :=
  evalMatrix (normalMinorHessianRows (s := k+4) (by omega) (graphNormalMinorEquiv k))
    (Function.uncurry (GraphRows.primaryModelJet k))

private theorem primaryModel_jet_vertical (k : ℕ) (v : Graph.Vertical k) (i j : Var k) :
    let c := Jets.Ordinary.graphCoordinates k
    GraphRows.primaryModelJet k (GraphRows.componentEquiv k (.inr v))
      (GenericRigidity.Local.rowIndex (s := k+4) (by omega) (.inr s(c i,c j))) =
      Graph.hessianAt 1 (Graph.verticalPolynomial v) i j := by
  let c := Jets.Ordinary.graphCoordinates k
  let a := GraphRows.componentEquiv k (.inr v)
  let F := fun (y : Fin (k+2) → ℝ) (b : Fin (GraphRows.modelTarget k)) =>
    eval y (rename c (GraphRows.coordinateFamily k b))
  have hF : ContDiff ℝ ∞ F := contDiff_pi.mpr fun b => contDiff_eval _
  let l : List (Fin (k+2)) := [c j, c i]
  let α := GenericRigidity.Local.rowIndex (s := k+4) (by omega) (.inr s(c i,c j))
  have he : (l : Multiset (Fin (k+2))).toFinsupp = α.val := by
    change (({c j} : Multiset (Fin (k+2))) + {c i}).toFinsupp = _
    rw [map_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton]
    simp [α, GenericRigidity.Local.rowIndex, GenericRigidity.Local.rowExponent, add_comm]
  have hl : order (l : Multiset (Fin (k+2))).toFinsupp ≤ k+4 := he.symm ▸ α.property
  have hjet := coordinatePartials_eq_jetAt (s := k+4) hF a l 1 hl
  have heα : (⟨(l : Multiset (Fin (k+2))).toFinsupp, hl⟩ : JetIndex (k+2) (k+4)) = α :=
    Subtype.ext he
  rw [heα] at hjet
  have hcomp : (fun y => F y a) = chartEval c (Graph.verticalPolynomial v) := by
    rw [chartEval_eq]
    simp [F, a, GraphRows.coordinateFamily, Graph.coordinatePolynomial]
  rw [GraphRows.primaryModelJet_eq_jetAt]
  change jetAt (k+4) F 1 a α = _
  rw [← hjet, hcomp]
  change smoothHessian c (chartEval c (Graph.verticalPolynomial v)) i j 1 = _
  rw [smoothHessian_chartEval]
  rfl

/-- Reading the polynomial row indexed by a vertical coordinate recovers that
specific original vertical polynomial's Hessian at all ones, as a full array. -/
theorem graphHessianReadback_markedNormalMinorRow (k : ℕ) (v : Graph.Vertical k) :
    graphHessianReadback k ((markedNormalMinorRows k).row (Fintype.equivFin _ v)) =
      Graph.hessianAt 1 (Graph.verticalPolynomial v) := by
  funext i j
  let c := Jets.Ordinary.graphCoordinates k
  let e := graphNormalMinorEquiv k
  let t := Fintype.equivFin (Graph.Vertical k) v
  let d : Sym2 (Fin (k+2)) := s(c i,c j)
  let F := euclideanGraphModel k
  let x := graphOne k
  have hentry : basisHessianRows e F x (.inr t) d =
      evalMatrix (normalMinorSecond (s := k+4) (by omega) e)
        (Function.uncurry (rawEuclideanJet (k+4) F x)) (.inr t) d := by
    have h := eval_normalMinorSecond isOpen_univ (contDiff_euclideanGraphModel k).contDiffOn
      (mem_univ x) (s := k+4) (by omega) e (.inr t) d.out.1 d.out.2
    rw [d.mk_fst_out_snd_out] at h
    exact h.symm
  change (markedNormalMinorRows k) t d = _
  rw [markedNormalMinorRows, (normalMinorRows_at_primaryModelJet k).2]
  change basisHessianRows e F x (.inr t) d = _
  rw [hentry, show rawEuclideanJet (k+4) F x = GraphRows.primaryModelJet k from rawEuclideanJet_euclideanGraphModel k]
  change eval _ (X _) = _
  rw [eval_X]
  have het : e (.inr t) = GraphRows.componentEquiv k (.inr v) := by simp [e, t, graphNormalMinorEquiv]
  change GraphRows.primaryModelJet k (e (.inr t)) _ = _
  rw [het]
  exact primaryModel_jet_vertical k v i j

/-- The polynomial rows on this marked parameter span the independent-coordinate
copy of the original graph Hessian space. -/
theorem span_markedNormalMinorRows (k : ℕ) :
    Submodule.span ℝ (Set.range (markedNormalMinorRows k).row) =
      (Graph.HessianSpace k).comap (graphHessianReadback k) := by
  let F := euclideanGraphModel k
  let x := graphOne k
  let e := graphNormalMinorEquiv k
  have hB : eval (Function.uncurry (rawEuclideanJet (k+4) F x)) (normalMinorTangentDet (by omega) e) ≠ 0 := by
    rw [show rawEuclideanJet (k+4) F x = GraphRows.primaryModelJet k from rawEuclideanJet_euclideanGraphModel k,
      (normalMinorRows_at_primaryModelJet k).1]
    exact one_ne_zero
  have hr := (normalMinorHessianRows_spans_of_jet isOpen_univ (contDiff_euclideanGraphModel k).contDiffOn
    (mem_univ x) (s := k+4) (by omega) e hB).2.1
  rw [← coordinateNormalHessianSpace_euclideanGraphModel]
  simpa only [F, x, e, rawEuclideanJet_euclideanGraphModel, markedNormalMinorRows] using hr

end GenericRigidity.LocalRigidity
