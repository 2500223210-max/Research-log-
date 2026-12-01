module

public import GenericRigidity.Global.ScalarRigidity
public import GenericRigidity.Topology.Postcompose
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-! Conditional scalar rigidity in the one-dimensional Euclidean target used by the main statement. -/

public section

open Set
open scoped Manifold ContDiff

namespace GenericRigidity

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]

theorem directionalColumn_comp_linearIsometryEquiv (Q : F ≃ₗᵢ[ℝ] G) (d : E ⊕ E × E)
    (h : E → F) (x : E) :
    directionalColumn d (Q ∘ h) x = Q (directionalColumn d h x) := by
  rcases d with v | ⟨v,w⟩
  · exact congrArg (fun l : E →L[ℝ] G => l v) Q.comp_fderiv
  · change fderiv ℝ (fun y => fderiv ℝ (Q ∘ h) y v) x w = _
    simp_rw [Q.comp_fderiv]
    exact congrArg (fun l : E →L[ℝ] G => l w)
      (Q.comp_fderiv (f := fun y => fderiv ℝ h y v))

variable {M : Type*} [TopologicalSpace M] [ChartedSpace E M]
    [IsManifold 𝓘(ℝ,E) ∞ M] [PreconnectedSpace M]

local notation "H" => EuclideanSpace ℝ (Fin 1)

/-- A global Euclidean motion relating two maps with the same pullback metric,
under the first/second derivative spanning premise on the given map. -/
theorem euclideanScalar_motion_of_spanning_derivatives (f g : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,H), H⟯)
    (hfg : pullbackMetric f = pullbackMetric g)
    (hspan : ∀ p : M, Submodule.span ℝ (range (fun d : E ⊕ E × E ↦
      directionalColumn d ((f : M → H) ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤) :
    ∃ (Q : H ≃ₗᵢ[ℝ] H) (b : H), ∀ x, g x = Q (f x) + b := by
  let e : H ≃ₗᵢ[ℝ] ℝ := (OrthonormalBasis.singleton (Fin 1) ℝ).repr.symm
  let L := e.toLinearIsometry.toContinuousLinearMap
  let f' := Whitney.postcomposeLinear L f
  let g' := Whitney.postcomposeLinear L g
  have hmetric (h : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,H), H⟯) :
      pullbackMetric (Whitney.postcomposeLinear L h) = pullbackMetric h :=
    pullbackMetric_eq_of_isometricEmbedding h _ e.toLinearIsometry 0 (fun x => (add_zero _).symm)
  have hspan' (p : M) : Submodule.span ℝ (range (fun d : E ⊕ E × E ↦
      directionalColumn d ((f' : M → ℝ) ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤ := by
    let C := fun d : E ⊕ E × E => directionalColumn d
      ((f : M → H) ∘ (chartAt E p).symm) (chartAt E p p)
    have hr : range (fun d : E ⊕ E × E => directionalColumn d
        ((f' : M → ℝ) ∘ (chartAt E p).symm) (chartAt E p p)) = e.toLinearEquiv.toLinearMap '' range C := by
      rw [← range_comp]
      exact congrArg range (funext fun d => directionalColumn_comp_linearIsometryEquiv e d _ _)
    rw [hr, ← Submodule.map_span, show Submodule.span ℝ (range C) = ⊤ from hspan p,
      Submodule.map_top, LinearMap.range_eq_top.mpr e.surjective]
  obtain ⟨Q,b,hm⟩ := scalar_motion_of_spanning_derivatives f' g'
    ((hmetric f).trans (hfg.trans (hmetric g).symm)) hspan'
  refine ⟨(e.trans Q).trans e.symm,e.symm b,fun x => ?_⟩
  have he := congrArg e.symm (hm x)
  change e.symm (e (g x)) = e.symm (Q (e (f x)) + b) at he
  simpa only [map_add, LinearIsometryEquiv.trans_apply, LinearIsometryEquiv.symm_apply_apply] using he

end GenericRigidity
