module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! # Derivatives of local affine motions

A coordinate germ of the form `g = Q ∘ f + b` transports every derivative of
positive order by the same continuous linear map `Q`.
-/

public section

open Filter Set
open scoped Topology

namespace GenericRigidity.Globalization

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]
  {f : E → F} {g : E → G} {x : E}

/-- The linear part of a germ of an affine motion transports the first derivative. -/
theorem fderiv_eq_of_eventuallyEq_affine (Q : F →L[ℝ] G) (b : G)
    (hf : DifferentiableAt ℝ f x) (h : g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    fderiv ℝ g x = Q.comp (fderiv ℝ f x) := by
  rw [h.fderiv_eq, fderiv_add_const]
  exact Q.fderiv_comp_left hf

/-- The same linear part acts on every positive-order derivative of the germ. -/
theorem iteratedFDeriv_eq_of_eventuallyEq_affine {k : ℕ} (Q : F →L[ℝ] G) (b : G)
    (hk : k ≠ 0) (hf : ContDiffAt ℝ k f x) (h : g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    iteratedFDeriv ℝ k g x = Q.compContinuousMultilinearMap (iteratedFDeriv ℝ k f x) := by
  rw [(h.iteratedFDeriv ℝ k).eq_of_nhds]
  change iteratedFDeriv ℝ k ((Q ∘ f) + fun _ => b) x = _
  rw [iteratedFDeriv_add_apply (hf.continuousLinearMap_comp Q) contDiffAt_const,
    iteratedFDeriv_const_of_ne hk, Pi.zero_apply, add_zero]
  exact Q.iteratedFDeriv_comp_left hf le_rfl

variable {ι : Type*}

/-- First- and second-order derivative columns in a fixed family of source directions. -/
@[expose] noncomputable def derivativeColumn (directions : ι → E) (f : E → F) (x : E) :
    ι ⊕ (ι × ι) → F
  | .inl i => fderiv ℝ f x (directions i)
  | .inr (i, j) => iteratedFDeriv ℝ 2 f x ![directions i, directions j]

/-- All columns of the comparison map transform by the very same linear map. -/
theorem derivativeColumn_eq_of_eventuallyEq_affine (directions : ι → E) (Q : F →L[ℝ] G)
    (b : G) (hf : ContDiffAt ℝ 2 f x) (h : g =ᶠ[𝓝 x] fun y => Q (f y) + b)
    (i : ι ⊕ (ι × ι)) : derivativeColumn directions g x i = Q (derivativeColumn directions f x i) := by
  rcases i with i | ⟨i, j⟩
  · simp only [derivativeColumn, fderiv_eq_of_eventuallyEq_affine Q b
      (hf.differentiableAt (by decide)) h, ContinuousLinearMap.comp_apply]
  · simp only [derivativeColumn, iteratedFDeriv_eq_of_eventuallyEq_affine Q b (by decide : 2 ≠ 0) hf h,
      ContinuousLinearMap.compContinuousMultilinearMap_coe]
    rfl

/-- Each of the freely selected derivative columns is continuously differentiable for a C³ map. -/
theorem contDiffAt_derivativeColumn (directions : ι → E) (hf : ContDiffAt ℝ 3 f x)
    (i : ι ⊕ (ι × ι)) : ContDiffAt ℝ 1 (fun y => derivativeColumn directions f y i) x := by
  rcases i with i | ⟨i, j⟩
  · exact (hf.fderiv_right (by decide : 1 + 1 ≤ (3 : WithTop ℕ∞))).clm_apply contDiffAt_const
  · exact (ContinuousMultilinearMap.apply ℝ (fun _ : Fin 2 => E) F
      ![directions i, directions j]).contDiff.contDiffAt.comp x (hf.iteratedFDeriv_right (by decide))

/-- On an open coordinate patch, every column of a C³ map is C¹ throughout the patch. -/
theorem contDiffOn_derivativeColumn (directions : ι → E) {s : Set E} (hs : IsOpen s)
    (hf : ContDiffOn ℝ 3 f s) (i : ι ⊕ (ι × ι)) :
    ContDiffOn ℝ 1 (fun y => derivativeColumn directions f y i) s := by
  intro x hx
  exact (contDiffAt_derivativeColumn directions (hf.contDiffAt (hs.mem_nhds hx)) i).contDiffWithinAt

/-- The germ of the comparison map determines the entire affine motion as soon as the
derivative columns at the point span the target of the original map. -/
theorem affine_eq_of_eventuallyEq_of_derivativeColumn_span (directions : ι → E)
    (hf : ContDiffAt ℝ 2 f x)
    (hspan : Submodule.span ℝ (Set.range (derivativeColumn directions f x)) = ⊤)
    {Q R : F →L[ℝ] G} {b c : G}
    (hQ : g =ᶠ[𝓝 x] fun y => Q (f y) + b) (hR : g =ᶠ[𝓝 x] fun y => R (f y) + c) :
    Q = R ∧ b = c := by
  have hlinear : Q.toLinearMap = R.toLinearMap := LinearMap.ext_on_range hspan fun i =>
    (derivativeColumn_eq_of_eventuallyEq_affine directions Q b hf hQ i).symm.trans
      (derivativeColumn_eq_of_eventuallyEq_affine directions R c hf hR i)
  have hQR : Q = R := DFunLike.ext _ _ fun v => LinearMap.congr_fun hlinear v
  subst R
  exact ⟨rfl, add_left_cancel (hQ.eq_of_nhds.symm.trans hR.eq_of_nhds)⟩

/-- On a patch, a continuous field of endomorphisms that preserves norms on a relatively
dense subset is everywhere represented by a linear isometry equivalence. -/
theorem exists_linearIsometryEquiv_of_dense {X : Type*} [TopologicalSpace X]
    [FiniteDimensional ℝ F] {s t : Set X} {A : X → F →L[ℝ] F}
    (hA : ContinuousOn A t) (hst : s ⊆ t) (hd : t ⊆ closure s)
    (hnorm : ∀ x ∈ s, ∀ v : F, ‖A x v‖ = ‖v‖) (x : X) (hx : x ∈ t) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∀ v, Q v = A x v := by
  have hnormx (v : F) : ‖A x v‖ = ‖v‖ := by
    have heq : EqOn (fun y => ‖A y v‖) (fun _ => ‖v‖) s := fun y hy => hnorm y hy v
    exact heq.of_subset_closure (hA.clm_apply continuousOn_const).norm continuousOn_const hst hd hx
  let L : F →ₗᵢ[ℝ] F := ⟨(A x).toLinearMap, hnormx⟩
  exact ⟨L.toLinearIsometryEquiv rfl, fun _ => rfl⟩

end GenericRigidity.Globalization
