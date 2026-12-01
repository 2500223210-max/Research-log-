module

public import GenericRigidity.GraphNormal
public import GenericRigidity.Local.SymmetricPencilCoordinates
public import GenericRigidity.Local.KernelChartCoordinates
public import GenericRigidity.Local.CommonSymbolRows

/-! # The graph normal-Hessian range in actual Euclidean chart coordinates -/

@[expose] public noncomputable section

open GenericRigidity.ScalarModel MvPolynomial Set
open scoped ContDiff InnerProductSpace

namespace GenericRigidity.LocalRigidity

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)
variable {k : ℕ}

/-- The actual target reindexing preserves the Euclidean inner product. -/
def graphTargetIsometry (k : ℕ) : Graph.Ambient k ≃ₗᵢ[ℝ] E[GraphRows.modelTarget k] :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (GraphRows.componentEquiv k)

/-- The published graph with both source and target in the analytic chart convention. -/
def euclideanGraphModel (k : ℕ) : E[k+2] → E[GraphRows.modelTarget k] :=
  graphTargetIsometry k ∘ Graph.graphMap (Jets.Ordinary.graphCoordinates k) ∘ euclideanTuple (k+2)

/-- The marked graph point whose tuple coordinates are all one. -/
def graphOne (k : ℕ) : E[k+2] := (euclideanTuple (k+2)).symm 1

theorem contDiff_euclideanGraphModel (k : ℕ) : ContDiff ℝ ∞ (euclideanGraphModel k) :=
  (graphTargetIsometry k).toContinuousLinearEquiv.contDiff.comp
    ((Graph.graphMap_contDiff _).comp (euclideanTuple (k+2)).contDiff)

private theorem fderiv_graphModel (x a : E[k+2]) :
    fderiv ℝ (euclideanGraphModel k) x a = graphTargetIsometry k
      (fderiv ℝ (Graph.graphMap (Jets.Ordinary.graphCoordinates k)) (euclideanTuple (k+2) x)
        (euclideanTuple (k+2) a)) := by
  let c := euclideanTuple (k+2)
  let L := (graphTargetIsometry k).toContinuousLinearEquiv.toContinuousLinearMap
  have hG := (Graph.graphMap_contDiff (Jets.Ordinary.graphCoordinates k)).differentiable (by simp) (c x)
  have h := L.hasFDerivAt.comp x (hG.hasFDerivAt.comp x c.toContinuousLinearMap.hasFDerivAt)
  exact congrArg (fun T : E[k+2] →L[ℝ] E[GraphRows.modelTarget k] => T a) h.fderiv

theorem euclideanGraphModel_fderiv_injective (x : E[k+2]) :
    Function.Injective (fderiv ℝ (euclideanGraphModel k) x) := by
  intro a b h
  rw [fderiv_graphModel, fderiv_graphModel] at h
  exact (euclideanTuple (k+2)).injective (Graph.graphMap_fderiv_injective _ _
    ((graphTargetIsometry k).injective h))

private theorem second_graphModel_basis (i j : Var k) :
    let e := Jets.Ordinary.graphCoordinates k
    fderiv ℝ (fderiv ℝ (euclideanGraphModel k)) (graphOne k)
      (symbolCoordinateBasis (k+2) (e i)) (symbolCoordinateBasis (k+2) (e j)) =
        graphTargetIsometry k (Graph.secondVector 1 i j) := by
  let e := Jets.Ordinary.graphCoordinates k
  let c := euclideanTuple (k+2)
  let x := graphOne k
  let F := euclideanGraphModel k
  let L := (graphTargetIsometry k).toContinuousLinearEquiv.toContinuousLinearMap
  let a := symbolCoordinateBasis (k+2) (e i)
  let b := symbolCoordinateBasis (k+2) (e j)
  let W (z : Fin (k+2) → ℝ) := fderiv ℝ (Graph.graphMap e) z (Pi.single (e j) 1)
  have he : (fun y => fderiv ℝ F y b) = L ∘ W ∘ c := by
    funext y
    rw [fderiv_graphModel]
    simp [b, symbolCoordinateBasis_apply, c, W, L, e]
  have hW : DifferentiableAt ℝ W (c x) := by
    exact (((Graph.graphMap_contDiff e).fderiv_right (m := ∞) (by simp)).clm_apply
      contDiff_const).differentiable (by simp) _
  have hR := L.hasFDerivAt.comp x (hW.hasFDerivAt.comp x c.toContinuousLinearMap.hasFDerivAt)
  have hd := congrArg (fun T => T a) hR.fderiv
  rw [← he, fderiv_clm_apply ((contDiff_euclideanGraphModel k).fderiv_right (m := ∞)
    (by simp) |>.differentiable (by simp) x) (differentiableAt_const b)] at hd
  change fderiv ℝ (fderiv ℝ F) x a b = _
  simpa [F, a, b, x, c, L, W, graphOne, symbolCoordinateBasis_apply,
    Graph.secondVector_fderiv, e, Function.comp_def, Pi.one_def] using hd

/-- Exactly the primary marked parameter jet previously used for the scalar kernel. -/
theorem rawEuclideanJet_euclideanGraphModel (k : ℕ) :
    rawEuclideanJet (k+4) (euclideanGraphModel k) (graphOne k) = GraphRows.primaryModelJet k := by
  rw [GraphRows.primaryModelJet_eq_jetAt]
  unfold rawEuclideanJet
  congr 1
  · funext z a
    change (graphTargetIsometry k (Graph.graphMap _ ((euclideanTuple (k+2)) ((euclideanTuple (k+2)).symm z)))) a = _
    rw [ContinuousLinearEquiv.apply_symm_apply]
    change ScalarModel.chartEval _ (Graph.coordinatePolynomial ((GraphRows.componentEquiv k).symm a)) z = _
    rw [ScalarModel.chartEval_eq]
    rfl

private theorem orthogonal_graphModel_iff (w : Graph.Ambient k) :
    w ∈ (Graph.tangentSpace (1 : Var k → ℝ))ᗮ ↔ ∀ a,
      inner ℝ (graphTargetIsometry k w) (fderiv ℝ (euclideanGraphModel k) (graphOne k) a) = 0 := by
  let e := Jets.Ordinary.graphCoordinates k
  let c := euclideanTuple (k+2)
  have hr : Graph.tangentSpace (1 : Var k → ℝ) = LinearMap.range (fderiv ℝ (Graph.graphMap e) 1).toLinearMap :=
    Graph.tangentSpace_eq_range e 1
  rw [hr, Submodule.mem_orthogonal']
  constructor
  · intro hw a
    rw [fderiv_graphModel, LinearIsometryEquiv.inner_map_map]
    simp only [graphOne, ContinuousLinearEquiv.apply_symm_apply]
    exact hw _ ⟨_, rfl⟩
  · rintro hw _ ⟨a,rfl⟩
    have h := hw (c.symm a)
    simpa [fderiv_graphModel, c, graphOne, e] using h

private theorem graphReadback_normal_pair (w : Graph.Ambient k)
    (hw : w ∈ (Graph.tangentSpace (1 : Var k → ℝ))ᗮ) :
    graphHessianReadback k (hessianCoordinateTable (k+2)
      (normalHessianPairing (euclideanGraphModel k) (graphOne k) (graphTargetIsometry k w))) =
      fun i j => inner ℝ w (Graph.normalSecond 1 i j) := by
  let e := Jets.Ordinary.graphCoordinates k
  let F := euclideanGraphModel k
  let x := graphOne k
  let H := normalHessianPairing F x (graphTargetIsometry k w)
  have hf : ContDiffAt ℝ 2 F x := (contDiff_euclideanGraphModel k).contDiffAt.of_le (by simp)
  have hs : ∀ a b, H a b = H b a := by
    dsimp only [H]
    rw [normalHessianPairing_eq_covariantHessian hf]
    apply scalarCovariantHessian_symmetric hf
    exact (innerSLFlip ℝ (graphTargetIsometry k w)).contDiff.contDiffAt.comp x hf
  have htable (a b : Fin (k+2)) : hessianCoordinateTable (k+2) H s(a,b) =
      H (symbolCoordinateBasis (k+2) a) (symbolCoordinateBasis (k+2) b) := by
    rcases Sym2.eq_iff.mp (Sym2.mk_fst_out_snd_out s(a,b)) with ⟨ha,hb⟩ | ⟨ha,hb⟩
    · simp [hessianCoordinateTable, ha, hb]
    · simpa [hessianCoordinateTable, ha, hb] using hs (symbolCoordinateBasis (k+2) b) (symbolCoordinateBasis (k+2) a)
  funext i j
  change hessianCoordinateTable (k+2) H s(e i, e j) = _
  rw [htable, Graph.normalSecond_pair 1 hw]
  change inner ℝ (graphTargetIsometry k w) (_ - _) = _
  rw [inner_sub_right, (orthogonal_graphModel_iff w).mp hw, sub_zero, second_graphModel_basis,
    LinearIsometryEquiv.inner_map_map]

/-- At the common model mark the analytic normal-Hessian space agrees with the
published span of vertical graph Hessians, in independent chart coordinates. -/
theorem coordinateNormalHessianSpace_euclideanGraphModel (k : ℕ) :
    coordinateNormalHessianSpace (euclideanGraphModel k) (graphOne k) =
      (Graph.HessianSpace k).comap (graphHessianReadback k) := by
  let F := euclideanGraphModel k
  let x := graphOne k
  let τ := graphTargetIsometry k
  have hi := euclideanGraphModel_fderiv_injective x
  ext b
  change b ∈ LinearMap.range ((hessianCoordinateTable (k+2)).comp (normalHessianPairing F x)) ↔
    graphHessianReadback k b ∈ (Graph.HessianSpace k : Set _)
  rw [← Graph.normal_hessian_range_one]
  constructor
  · rintro ⟨v,rfl⟩
    let z := canonicalNormalPart F x v
    let w := τ.symm z
    have hw : w ∈ (Graph.tangentSpace (1 : Var k → ℝ))ᗮ := by
      apply (orthogonal_graphModel_iff w).mpr
      intro a
      change inner ℝ (τ (τ.symm z)) _ = 0
      rw [τ.apply_symm_apply]
      exact canonicalNormalPart_normal hi v a
    refine ⟨⟨w,hw⟩, ?_⟩
    have he := graphReadback_normal_pair w hw
    change graphHessianReadback k (hessianCoordinateTable (k+2)
      (normalHessianPairing F x (τ (τ.symm z)))) = _ at he
    rw [τ.apply_symm_apply, normalHessianPairing_canonicalNormalPart hi v] at he
    exact he.symm
  · rintro ⟨⟨w,hw⟩, hb⟩
    refine ⟨τ w, graphHessianReadback_injective k ?_⟩
    exact (graphReadback_normal_pair w hw).trans hb

/-- The graph model now needs only the polynomial separation input on full arrays. -/
theorem hasSeparatingHessianPencils_euclideanGraphModel (k : ℕ)
    (Δ : (Var k → Var k → ℝ) → MvPolynomial (Var k) ℝ)
    (hker : ∀ b, (∀ i j, b i j = b j i) → Δ b = 0 → b ∈ Graph.HessianSpace k)
    (hvan : ∀ ξ b, b ∈ Graph.pencil ξ → eval ξ (Δ b) = 0) :
    HasSeparatingHessianPencils (euclideanGraphModel k) (graphOne k) :=
  hasSeparatingHessianPencils_of_graph_polynomial (coordinateNormalHessianSpace_euclideanGraphModel k)
    Δ hker hvan

end GenericRigidity.LocalRigidity
