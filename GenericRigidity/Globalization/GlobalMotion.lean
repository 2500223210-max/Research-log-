module

public import GenericRigidity.Globalization.Frames
public import GenericRigidity.Globalization.DenseConstancy
public import GenericRigidity.Globalization.MotionDerivatives

/-!
# Extending local motions across a dense set

The analytic input is a dense set of genuine local affine motions and spanning
first- and second-order derivative columns. No genericity or mapping-space
topology is assumed in these continuation lemmas.
-/

public section

open Set Filter
open scoped Topology Manifold

namespace GenericRigidity.Globalization

/-- Locally unique witnesses glue to one witness on a preconnected space.
The empty-source case only requires the parameter type to be nonempty. -/
theorem exists_global_of_unique_local {X P : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [Nonempty P] (R : X → P → Prop)
    (hex : ∀ x, ∃ p, ∀ᶠ y in 𝓝 x, R y p)
    (huniq : ∀ x p q, (∀ᶠ y in 𝓝 x, R y p) →
      (∀ᶠ y in 𝓝 x, R y q) → p = q) :
    ∃ p, ∀ x, R x p := by
  classical
  choose p hp using hex
  have hconst : IsLocallyConstant p := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro x
    obtain ⟨U, hU, hUopen, hxU⟩ := mem_nhds_iff.mp (hp x)
    filter_upwards [hUopen.mem_nhds hxU] with y hy
    exact huniq y (p y) (p x) (hp y)
      (Filter.mem_of_superset (hUopen.mem_nhds hy) hU)
  obtain ⟨c, hc⟩ := hconst.exists_eq_const
  refine ⟨c, fun x => ?_⟩
  have hpx := (hp x).self_of_nhds
  simpa only [congrFun hc x, Function.const_apply] using hpx

variable {ι E F : Type*} [Finite ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

/-- A dense set of local motions extends across a point whose first and second
derivative columns span the target. Only C³ regularity is needed. -/
theorem exists_local_motion_of_dense {f g : E → F} {U D : Set E} {x : E}
    (directions : ι → E) (hU : IsOpen U) (hx : x ∈ U)
    (hf : ContDiffOn ℝ 3 f U) (hg : ContDiffOn ℝ 3 g U)
    (hd : U ⊆ closure D)
    (hspan : Submodule.span ℝ (range (derivativeColumn directions f x)) = ⊤)
    (hmotion : ∀ y ∈ U ∩ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 x] fun z => Q (f z) + b := by
  have hcol (h : E → F) (hh : ContDiffOn ℝ 3 h U)
      (i : ι ⊕ (ι × ι)) :
      ContDiffOn ℝ 1 (fun y => derivativeColumn directions h y i) U := by
    intro y hy
    exact (contDiffAt_derivativeColumn directions
      (hh.contDiffAt (hU.mem_nhds hy)) i).contDiffWithinAt
  obtain ⟨o, ho, hxo, hoU, A, hA, hrec⟩ := exists_local_frame_recovery hU hx
    (fun i y => derivativeColumn directions f y i)
    (fun i y => derivativeColumn directions g y i) (hcol f hf) (hcol g hg) hspan
  have hrecovery {y : E} (hy : y ∈ o) (Q : F ≃ₗᵢ[ℝ] F) (b : F)
      (h : g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
      A =ᶠ[𝓝 y] fun _ => Q.toContinuousLinearEquiv.toContinuousLinearMap := by
    have hnear : ∀ᶠ z in 𝓝 y, g =ᶠ[𝓝 z] fun w => Q (f w) + b :=
      eventually_eventually_nhds.mpr h
    filter_upwards [ho.mem_nhds hy, hnear] with z hz hzg
    apply hrec z hz Q.toContinuousLinearEquiv.toContinuousLinearMap
    intro i
    exact (derivativeColumn_eq_of_eventuallyEq_affine directions
      Q.toContinuousLinearEquiv.toContinuousLinearMap b
      ((hf.contDiffAt (hU.mem_nhds (hoU hz))).of_le (by decide)) hzg i).symm
  have hAlocal : ∀ y ∈ o ∩ D, ∀ᶠ z in 𝓝 y, A z = A y := by
    intro y hy
    obtain ⟨Q, b, hQ⟩ := hmotion y ⟨hoU hy.1, hy.2⟩
    have ha := hrecovery hy.1 Q b hQ
    exact ha.mono fun _ hz => hz.trans ha.self_of_nhds.symm
  let t : E → F := fun y => g y - A y (f y)
  have ht : ContDiffOn ℝ 1 t o :=
    ((hg.of_le (by decide)).mono hoU).sub
      (hA.clm_apply ((hf.of_le (by decide)).mono hoU))
  have htlocal : ∀ y ∈ o ∩ D, ∀ᶠ z in 𝓝 y, t z = t y := by
    intro y hy
    obtain ⟨Q, b, hQ⟩ := hmotion y ⟨hoU hy.1, hy.2⟩
    have ha := hrecovery hy.1 Q b hQ
    have hb : t =ᶠ[𝓝 y] fun _ => b := by
      filter_upwards [ha, hQ] with z hz hgz
      simp [t, hz, hgz]
    exact hb.mono fun _ hz => hz.trans hb.self_of_nhds.symm
  have hAx := eventually_eq_of_locally_constant_denseOn ho hA (fun _ hy => hd (hoU hy))
    hAlocal hxo
  have htx := eventually_eq_of_locally_constant_denseOn ho ht (fun _ hy => hd (hoU hy))
    htlocal hxo
  obtain ⟨y, ⟨hyo, hAy⟩, hyD⟩ := (mem_closure_iff_nhds.mp (hd hx))
    (o ∩ {y | A y = A x}) (Filter.inter_mem (ho.mem_nhds hxo) hAx)
  obtain ⟨Q, b, hQ⟩ := hmotion y ⟨hoU hyo, hyD⟩
  have hAQ : A x = Q.toContinuousLinearEquiv.toContinuousLinearMap :=
    hAy.symm.trans (hrecovery hyo Q b hQ).self_of_nhds
  refine ⟨Q, t x, ?_⟩
  filter_upwards [hAx, htx] with z hz htz
  have htz' : g z - Q (f z) = t x := by simpa [t, hz, hAQ] using htz
  exact sub_eq_iff_eq_add.mp htz' |>.trans (add_comm _ _)

variable {M : Type*} [TopologicalSpace M] [ChartedSpace E M]
  [IsManifold 𝓘(ℝ, E) 3 M]

/-- The coordinate continuation theorem in the ordinary chart at a point of a
boundaryless manifold. The spanning hypothesis is imposed only at that point. -/
theorem exists_local_motion_of_dense_manifold {f g : M → F} {D : Set M} {x : M}
    (directions : ι → E)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g) (hd : Dense D)
    (hspan : Submodule.span ℝ (range (derivativeColumn directions
      (f ∘ (chartAt E x).symm) (chartAt E x x))) = ⊤)
    (hmotion : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 x] fun z => Q (f z) + b := by
  let e := chartAt E x
  have hx : x ∈ e.source := mem_chart_source E x
  have he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 3 e.symm e.target :=
    contMDiffOn_chart_symm
  have hfc : ContDiffOn ℝ 3 (f ∘ e.symm) e.target :=
    (hf.comp_contMDiffOn he).contDiffOn
  have hgc : ContDiffOn ℝ 3 (g ∘ e.symm) e.target :=
    (hg.comp_contMDiffOn he).contDiffOn
  have hdc : e.target ⊆ closure (e.symm ⁻¹' D) := by
    intro y hy
    have h : y ∈ e.symm.source ∩ e.symm ⁻¹' closure D := ⟨hy, hd _⟩
    rw [e.symm.preimage_closure D] at h
    exact h.2
  have hmc : ∀ y ∈ e.target ∩ e.symm ⁻¹' D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      (g ∘ e.symm) =ᶠ[𝓝 y] fun z => Q ((f ∘ e.symm) z) + b := by
    intro y hy
    obtain ⟨Q, b, hQ⟩ := hmotion (e.symm y) hy.2
    exact ⟨Q, b, (e.symm.continuousAt hy.1).eventually hQ⟩
  obtain ⟨Q, b, hQ⟩ := exists_local_motion_of_dense directions e.open_target
    (e.map_source hx) hfc hgc hdc hspan hmc
  exact ⟨Q, b, (e.eventually_nhds' (fun y => g y = Q (f y) + b) hx).mp hQ⟩

/-- Local Euclidean motions on a dense set extend to one motion on the entire
preconnected boundaryless source. The hypotheses are C³ regularity and spanning
ordinary first/second derivative vectors at every point. The source may be
noncompact or empty. This is the continuation lemma, not a genericity theorem. -/
theorem exists_global_motion_of_dense_manifold [PreconnectedSpace M]
    {f g : M → F} {D : Set M} (directions : ι → E)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g) (hd : Dense D)
    (hspan : ∀ x, Submodule.span ℝ (range (derivativeColumn directions
      (f ∘ (chartAt E x).symm) (chartAt E x x))) = ⊤)
    (hmotion : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  let P := (F ≃ₗᵢ[ℝ] F) × F
  let : Nonempty P := ⟨(LinearIsometryEquiv.refl ℝ F, 0)⟩
  obtain ⟨p, hp⟩ := exists_global_of_unique_local
    (fun x (p : P) => g x = p.1 (f x) + p.2)
    (fun x => by
      obtain ⟨Q, b, hQ⟩ := exists_local_motion_of_dense_manifold directions hf hg hd
        (hspan x) hmotion
      exact ⟨(Q, b), hQ⟩) (fun x p q hp hq => by
        let e := chartAt E x
        have hx : x ∈ e.source := mem_chart_source E x
        have he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 3 e.symm e.target :=
          contMDiffOn_chart_symm
        have hfc : ContDiffOn ℝ 3 (f ∘ e.symm) e.target :=
          (hf.comp_contMDiffOn he).contDiffOn
        have hp' : (g ∘ e.symm) =ᶠ[𝓝 (e x)] fun y => p.1 ((f ∘ e.symm) y) + p.2 :=
          (e.eventually_nhds' (fun y => g y = p.1 (f y) + p.2) hx).mpr hp
        have hq' : (g ∘ e.symm) =ᶠ[𝓝 (e x)] fun y => q.1 ((f ∘ e.symm) y) + q.2 :=
          (e.eventually_nhds' (fun y => g y = q.1 (f y) + q.2) hx).mpr hq
        have heq := affine_eq_of_eventuallyEq_of_derivativeColumn_span directions
          ((hfc.contDiffAt (e.open_target.mem_nhds (e.map_source hx))).of_le
            (by decide : (2 : WithTop ℕ∞) ≤ 3)) (hspan x)
          (Q := p.1.toContinuousLinearEquiv.toContinuousLinearMap)
          (R := q.1.toContinuousLinearEquiv.toContinuousLinearMap) hp' hq'
        apply Prod.ext _ heq.2
        ext v
        exact DFunLike.congr_fun heq.1 v)
  exact ⟨p.1, p.2, hp⟩

end GenericRigidity.Globalization
