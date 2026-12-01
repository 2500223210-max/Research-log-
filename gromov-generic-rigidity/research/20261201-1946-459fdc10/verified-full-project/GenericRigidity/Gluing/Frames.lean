module

public import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! Reconstruction from selected derivative columns, and propagation across a dense good locus. -/

public section

namespace GenericRigidity.Gluing

open Set Filter
open scoped Manifold Topology

variable {P E H V : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup H] [NormedSpace ℝ H]
  [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The columns of the reconstructed map in the source frame are the comparison columns. -/
noncomputable def frameMap (F : P →L[ℝ] E) (G : P →L[ℝ] H) : E →L[ℝ] H :=
  G.comp F.inverse

theorem frameMap_comp {F : P →L[ℝ] E} (hF : F.IsInvertible) (G : P →L[ℝ] H) :
    (frameMap F G).comp F = G := by
  ext v
  simp [frameMap, hF.inverse_apply_self]

theorem frameMap_eq_of_comp {F : P →L[ℝ] E} {G : P →L[ℝ] H} {Q : E →L[ℝ] H}
    (hF : F.IsInvertible) (hQ : Q.comp F = G) : frameMap F G = Q := by
  subst G
  ext v
  simp [frameMap, hF.self_apply_inverse]

/-- Only the individual basis columns need to be checked. -/
theorem frameMap_eq_of_columns {ι : Type*} (b : Module.Basis ι ℝ P)
    {F : P →L[ℝ] E} {G : P →L[ℝ] H} {Q : E →L[ℝ] H} (hF : F.IsInvertible)
    (hQ : ∀ i, Q (F (b i)) = G (b i)) : frameMap F G = Q := by
  apply frameMap_eq_of_comp hF
  apply ContinuousLinearMap.coe_injective
  exact b.ext hQ

/-- Smoothness at an invertible frame uses smooth inversion in the operator norm topology. -/
theorem contDiffAt_frameMap [CompleteSpace P] {n : WithTop ℕ∞} {x : V}
    {F : V → P →L[ℝ] E} {G : V → P →L[ℝ] H}
    (hF : ContDiffAt ℝ n F x) (hG : ContDiffAt ℝ n G x) (hinv : (F x).IsInvertible) :
    ContDiffAt ℝ n (fun y => frameMap (F y) (G y)) x :=
  hG.clm_comp (hinv.contDiffAt_map_inverse.comp x hF)

/-- Manifold-source version for a local chart of selected derivative columns. -/
theorem contMDiffAt_frameMap [CompleteSpace P] {model M : Type*} [TopologicalSpace model]
    [TopologicalSpace M] [ChartedSpace model M] {I : ModelWithCorners ℝ V model}
    {n : WithTop ℕ∞} {x : M} {F : M → P →L[ℝ] E} {G : M → P →L[ℝ] H}
    (hF : ContMDiffAt I 𝓘(ℝ, P →L[ℝ] E) n F x)
    (hG : ContMDiffAt I 𝓘(ℝ, P →L[ℝ] H) n G x) (hinv : (F x).IsInvertible) :
    ContMDiffAt I 𝓘(ℝ, E →L[ℝ] H) n (fun y => frameMap (F y) (G y)) x :=
  hG.clm_comp (hinv.contDiffAt_map_inverse.comp_contMDiffAt hF)

/-- A smoothly varying list of vectors gives a smoothly varying linear map with these
values on a fixed finite basis. -/
theorem contMDiffAt_constrL {ι model M : Type*} [Fintype ι] [FiniteDimensional ℝ H]
    [TopologicalSpace model] [TopologicalSpace M] [ChartedSpace model M]
    {I : ModelWithCorners ℝ V model} {n : WithTop ℕ∞} {x : M} (b : Module.Basis ι ℝ E)
    {col : ι → M → H} (hc : ∀ i, ContMDiffAt I 𝓘(ℝ, H) n (col i) x) :
    ContMDiffAt I 𝓘(ℝ, E →L[ℝ] H) n (fun y => b.constrL (fun i => col i y)) x := by
  let : FiniteDimensional ℝ E := b.finiteDimensional_of_finite
  let L : (ι → H) →L[ℝ] (E →L[ℝ] H) :=
    LinearMap.toContinuousLinearMap
      (LinearMap.toContinuousLinearMap.toLinearMap.comp (b.constr ℝ).toLinearMap)
  exact L.contDiff.contDiffAt.comp_contMDiffAt (contMDiffAt_pi_module_iff.mpr hc)

/-- From full span at one point, select a single subfamily which stays invertible on a
neighborhood. There is a smooth operator there with the following uniqueness property:
any map intertwining all columns equals that operator at the point in question. -/
theorem exists_frameMap_of_spanning_on {ι model M : Type*} [FiniteDimensional ℝ E]
    [FiniteDimensional ℝ H] [TopologicalSpace model] [TopologicalSpace M]
    [ChartedSpace model M] {I : ModelWithCorners ℝ V model} {n : WithTop ℕ∞}
    {x : M} {f : ι → M → E} {g : ι → M → H}
    {U : Set M} (hU : IsOpen U) (hx : x ∈ U)
    (hf : ∀ i, ContMDiffOn I 𝓘(ℝ, E) n (f i) U)
    (hg : ∀ i, ContMDiffOn I 𝓘(ℝ, H) n (g i) U)
    (hspan : Submodule.span ℝ (range fun i => f i x) = ⊤) :
    ∃ A : M → E →L[ℝ] H, ∀ᶠ y in 𝓝 x,
      ContMDiffAt I 𝓘(ℝ, E →L[ℝ] H) n A y ∧
      ∀ Q : E →L[ℝ] H, (∀ i, Q (f i y) = g i y) → A y = Q := by
  classical
  obtain ⟨κ, pick, _, hs, hi⟩ := exists_linearIndependent' ℝ (fun i => f i x)
  let b : Module.Basis κ ℝ E := Module.Basis.mk hi (by rw [hs, hspan])
  let : Fintype κ := FiniteDimensional.fintypeBasisIndex b
  let F := fun y => b.constrL (fun j => f (pick j) y)
  let G := fun y => b.constrL (fun j => g (pick j) y)
  have hF (y : M) (hy : y ∈ U) : ContMDiffAt I 𝓘(ℝ, E →L[ℝ] E) n F y :=
    contMDiffAt_constrL b fun j => (hf (pick j) y hy).contMDiffAt (hU.mem_nhds hy)
  have hG (y : M) (hy : y ∈ U) : ContMDiffAt I 𝓘(ℝ, E →L[ℝ] H) n G y :=
    contMDiffAt_constrL b fun j => (hg (pick j) y hy).contMDiffAt (hU.mem_nhds hy)
  have he : F x = ContinuousLinearMap.id ℝ E := by
    apply ContinuousLinearMap.coe_injective
    apply b.ext
    intro j
    change b.constrL _ (b j) = b j
    rw [Module.Basis.constrL_basis]
    exact (Module.Basis.mk_apply hi _ j).symm
  have hbase : (F x).IsInvertible := he ▸ ⟨ContinuousLinearEquiv.refl ℝ E, rfl⟩
  refine ⟨fun y => frameMap (F y) (G y), ?_⟩
  filter_upwards [hU.mem_nhds hx, (hF x hx).continuousAt hbase.eventually_nhds] with y hy hFy
  refine ⟨contMDiffAt_frameMap (hF y hy) (hG y hy) hFy, fun Q hQ => ?_⟩
  apply frameMap_eq_of_columns b hFy
  intro j
  simpa only [F, G, Module.Basis.constrL_basis] using hQ (pick j)

/-- Full-source version of the local frame reconstruction theorem. -/
theorem exists_frameMap_of_spanning {ι model M : Type*} [FiniteDimensional ℝ E]
    [FiniteDimensional ℝ H] [TopologicalSpace model] [TopologicalSpace M]
    [ChartedSpace model M] {I : ModelWithCorners ℝ V model} {n : WithTop ℕ∞}
    {x : M} {f : ι → M → E} {g : ι → M → H}
    (hf : ∀ i, ContMDiff I 𝓘(ℝ, E) n (f i)) (hg : ∀ i, ContMDiff I 𝓘(ℝ, H) n (g i))
    (hspan : Submodule.span ℝ (range fun i => f i x) = ⊤) :
    ∃ A : M → E →L[ℝ] H, ∀ᶠ y in 𝓝 x,
      ContMDiffAt I 𝓘(ℝ, E →L[ℝ] H) n A y ∧
      ∀ Q : E →L[ℝ] H, (∀ i, Q (f i y) = g i y) → A y = Q :=
  exists_frameMap_of_spanning_on isOpen_univ (mem_univ x)
    (fun i => (hf i).contMDiffOn) (fun i => (hg i).contMDiffOn) hspan

variable {X : Type*} [TopologicalSpace X] {s : Set X}

/-- Frame independence on overlaps. Each good point has one local motion for both frames.
The two parameter spaces may differ. Use the overlap subtype for X. -/
theorem frameMap_overlap {F₁ : X → P →L[ℝ] E} {G₁ : X → P →L[ℝ] H}
    {F₂ : X → V →L[ℝ] E} {G₂ : X → V →L[ℝ] H}
    (hs : Dense s) (h₁ : Continuous fun x => frameMap (F₁ x) (G₁ x))
    (h₂ : Continuous fun x => frameMap (F₂ x) (G₂ x))
    (hgood : ∀ x ∈ s, (F₁ x).IsInvertible ∧ (F₂ x).IsInvertible ∧
      ∃ Q : E →L[ℝ] H, Q.comp (F₁ x) = G₁ x ∧ Q.comp (F₂ x) = G₂ x) :
    (fun x => frameMap (F₁ x) (G₁ x)) = fun x => frameMap (F₂ x) (G₂ x) := by
  apply Continuous.ext_on hs h₁ h₂
  intro x hx
  obtain ⟨ha, hb, Q, hQa, hQb⟩ := hgood x hx
  exact (frameMap_eq_of_comp ha hQa).trans (frameMap_eq_of_comp hb hQb).symm

/-- Compatibility with another continuous family of columns, e.g. all first derivatives. -/
theorem comp_eq_of_dense {Q : X → E →L[ℝ] H} {A : X → P →L[ℝ] E}
    {B : X → P →L[ℝ] H} (hs : Dense s) (hQ : Continuous Q) (hA : Continuous A)
    (hB : Continuous B) (hgood : ∀ x ∈ s, (Q x).comp (A x) = B x) :
    ∀ x, (Q x).comp (A x) = B x :=
  congrFun (Continuous.ext_on hs (hQ.clm_comp hA) hB hgood)

/-- Norm preservation is a closed identity, even for exceptional points where only the
reconstructed operator is available. -/
theorem norm_eq_of_dense {Q : X → E →L[ℝ] H} (hs : Dense s) (hQ : Continuous Q)
    (hgood : ∀ x ∈ s, ∀ v, ‖Q x v‖ = ‖v‖) (x : X) (v : E) : ‖Q x v‖ = ‖v‖ := by
  exact congrFun (Continuous.ext_on hs (hQ.clm_apply (continuous_const (y := v))).norm
    (continuous_const (y := ‖v‖)) (fun y hy => hgood y hy v)) x

/-- A norm-preserving reconstructed endomorphism in finite dimension is an actual
orthogonal equivalence, including at every exceptional point. -/
@[expose] noncomputable def orthogonalOfDense [FiniteDimensional ℝ E] {Q : X → E →L[ℝ] E}
    (hs : Dense s) (hQ : Continuous Q) (hgood : ∀ x ∈ s, ∀ v, ‖Q x v‖ = ‖v‖)
    (x : X) : E ≃ₗᵢ[ℝ] E :=
  let L : E →ₗᵢ[ℝ] E := ⟨(Q x).toLinearMap, norm_eq_of_dense hs hQ hgood x⟩
  L.toLinearIsometryEquiv rfl

@[simp] theorem orthogonalOfDense_apply [FiniteDimensional ℝ E] {Q : X → E →L[ℝ] E}
    (hs : Dense s) (hQ : Continuous Q) (hgood : ∀ x ∈ s, ∀ v, ‖Q x v‖ = ‖v‖)
    (x : X) (v : E) : orthogonalOfDense hs hQ hgood x v = Q x v := rfl

end GenericRigidity.Gluing
