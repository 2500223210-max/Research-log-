module

public import GenericRigidity.GraphPencil
public import GenericRigidity.Jets.FiniteDeterminacy
public import GenericRigidity.Local.CommonSymbolRecovery

/-! # Transport of the graph pencil to independent symmetric coordinates -/

@[expose] public noncomputable section

open Module MvPolynomial GenericRigidity.ScalarModel

namespace GenericRigidity.LocalRigidity

variable {k q : ℕ}

/-- Read independent symmetric entries in the source ordering of the graph. -/
def graphHessianReadback (k : ℕ) :
    (Sym2 (Fin (k+2)) → ℝ) →ₗ[ℝ] (Var k → Var k → ℝ) where
  toFun b i j := b s(Jets.Ordinary.graphCoordinates k i, Jets.Ordinary.graphCoordinates k j)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem graphHessianReadback_injective (k : ℕ) : Function.Injective (graphHessianReadback k) := by
  intro b c h
  funext d
  induction d using Sym2.inductionOn with
  | _ i j =>
    let e := Jets.Ordinary.graphCoordinates k
    simpa [graphHessianReadback, e] using congrFun (congrFun h (e.symm i)) (e.symm j)

theorem mem_range_graphHessianReadback_iff (b : Var k → Var k → ℝ) :
    b ∈ LinearMap.range (graphHessianReadback k) ↔ ∀ i j, b i j = b j i := by
  constructor
  · rintro ⟨c, rfl⟩ i j
    exact congrArg c (Sym2.eq_swap)
  · intro hb
    let e := Jets.Ordinary.graphCoordinates k
    refine ⟨Sym2.lift ⟨fun i j => b (e.symm i) (e.symm j), fun i j => hb _ _⟩, ?_⟩
    funext i j
    simp [graphHessianReadback, e]

/-- The primary metric pencil uses the sum of the two products. The graph pencil
uses half that sum, so their tangent images agree after doubling the second covector. -/
theorem map_graphCoordinateTangent (ξ : Fin (k+2) → ℝ) :
    (LinearMap.range (coordinateHessianPencilMap ξ)).map (graphHessianReadback k) =
      LinearMap.range (Graph.tangentMap (ξ ∘ Jets.Ordinary.graphCoordinates k)) := by
  let e := Jets.Ordinary.graphCoordinates k
  ext b
  constructor
  · rintro ⟨_, ⟨η, rfl⟩, rfl⟩
    refine ⟨fun i => 2 * η (e i), ?_⟩
    funext i j
    change (_ * (2 * _) + _ * (2 * _)) / 2 = Jets.symCovectors ξ η s(e i,e j)
    simp only [Jets.symCovectors, Sym2.lift_mk, Function.comp_apply]
    ring
  · rintro ⟨η, rfl⟩
    let θ (i : Fin (k+2)) := η (e.symm i) / 2
    refine ⟨_, ⟨θ,rfl⟩, ?_⟩
    funext i j
    change Jets.symCovectors ξ θ s(e i,e j) = (ξ (e i) * η j + ξ (e j) * η i) / 2
    simp only [Jets.symCovectors, Sym2.lift_mk, θ, Equiv.symm_apply_apply]
    ring

/-- The independent coordinate pencil maps onto the entire ordered-array pencil. -/
theorem map_graphCoordinatePencil (ξ : Fin (k+2) → ℝ) :
    (((Graph.HessianSpace k).comap (graphHessianReadback k) ⊔
        LinearMap.range (coordinateHessianPencilMap ξ)).map (graphHessianReadback k)) =
      Graph.pencil (ξ ∘ Jets.Ordinary.graphCoordinates k) := by
  rw [Submodule.map_sup, map_graphCoordinateTangent, Submodule.map_comap_eq_of_le]
  · rfl
  · intro b hb
    exact (mem_range_graphHessianReadback_iff b).mpr (Graph.hessianSpace_symmetric hb)

/-- Codimension one holds inside the independent symmetric entries on the coordinate torus. -/
theorem graphCoordinatePencil_codim_one (ξ : Fin (k+2) → ℝ) (hξ : ∀ i, ξ i ≠ 0) :
    finrank ℝ ((Graph.HessianSpace k).comap (graphHessianReadback k) ⊔
      LinearMap.range (coordinateHessianPencilMap ξ) : Submodule ℝ (Sym2 (Fin (k+2)) → ℝ)) + 1 =
      finrank ℝ (Sym2 (Fin (k+2)) → ℝ) := by
  let S := (Graph.HessianSpace k).comap (graphHessianReadback k) ⊔
      LinearMap.range (coordinateHessianPencilMap ξ)
  have h := (Submodule.equivMapOfInjective (graphHessianReadback k)
    (graphHessianReadback_injective k) S).finrank_eq
  change finrank ℝ S = finrank ℝ (S.map (graphHessianReadback k)) at h
  rw [show S.map (graphHessianReadback k) = _ from map_graphCoordinatePencil ξ,
    Graph.pencil_finrank (ξ ∘ Jets.Ordinary.graphCoordinates k) (fun i => hξ _)] at h
  change finrank ℝ S + 1 = _
  rw [h, Module.finrank_pi]
  simp only [Sym2.card, Fintype.card_fin]
  simp [Nat.choose_succ_succ]
  omega

/-- A full-array coefficient polynomial supplied by the graph model transports to a
separating pencil on the analytic Hessian space. The vanishing condition on the
supplied polynomial covers every covector, including those off the coordinate torus. -/
theorem hasSeparatingHessianPencils_of_graph_polynomial
    {f : EuclideanSpace ℝ (Fin (k+2)) → EuclideanSpace ℝ (Fin q)}
    {x : EuclideanSpace ℝ (Fin (k+2))}
    (hmodel : coordinateNormalHessianSpace f x = (Graph.HessianSpace k).comap (graphHessianReadback k))
    (Δ : (Var k → Var k → ℝ) → MvPolynomial (Var k) ℝ)
    (hker : ∀ b, (∀ i j, b i j = b j i) → Δ b = 0 → b ∈ Graph.HessianSpace k)
    (hvan : ∀ ξ b, b ∈ Graph.pencil ξ → eval ξ (Δ b) = 0) : HasSeparatingHessianPencils f x := by
  classical
  let e := Jets.Ordinary.graphCoordinates k
  change ∃ p : MvPolynomial (Fin (k+2)) ℝ, p ≠ 0 ∧ _
  refine ⟨∏ i : Fin (k+2), X i, Finset.prod_ne_zero_iff.mpr (fun i _ => X_ne_zero i), ?_, ?_⟩
  · intro ξ hξ
    rw [hmodel]
    apply graphCoordinatePencil_codim_one
    simpa only [map_prod, eval_X, Finset.prod_ne_zero_iff, Finset.mem_univ, forall_true_left] using hξ
  · refine ⟨fun b => rename e (Δ (graphHessianReadback k b)), ?_, ?_⟩
    · intro b hb
      rw [hmodel]
      exact hker _ ((mem_range_graphHessianReadback_iff _).mp ⟨b, rfl⟩)
        ((rename_eq_zero_iff_of_injective _ e.injective).mp hb)
    · intro ξ b hb
      rw [eval_rename]
      apply hvan
      rw [← map_graphCoordinatePencil ξ]
      exact ⟨b, hmodel ▸ hb, rfl⟩

end GenericRigidity.LocalRigidity
