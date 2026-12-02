module

public import GenericRigidity.Topology.Postcompose
public import Mathlib.Geometry.Manifold.Algebra.SMul

/-! # Finite-dimensional perturbations in the Whitney topologies -/

@[expose] public section

open Set Filter
open scoped Manifold ContDiff Topology BigOperators

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]
  {A : Type*} [TopologicalSpace A]

/-- For a family of maps with a common germ off a fixed compact closed set,
weak continuity already implies strong continuity. -/
theorem continuous_strong_of_fixed_off_compact
    {p : A → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯} {K : Set M}
    (hK : IsCompact K) (hclosed : IsClosed K)
    (hfixed : ∀ a b x, x ∉ K → p a x = p b x)
    (hp : Continuous[inferInstance, weakTopology E M F] p) :
    Continuous[inferInstance, strongTopology E M F] p := by
  let := strongTopology E M F
  apply continuous_iff_continuousAt.mpr
  intro a
  apply (nhds_basis_strong (p a)).tendsto_right_iff.mpr
  rintro ⟨r, S⟩ hS
  let active : Set S := {i | (i.val.carrier ∩ K).Nonempty}
  have hfin : active.Finite := hS.finite_nonempty_inter_compact hK
  let T : Set (ChartTest E M) := Subtype.val '' active
  have hT : T.Finite := hfin.image _
  have hw : ∀ᶠ b in 𝓝 a, p b ∈ chartNeighborhood E M F (p a) r T := by
    let := weakTopology E M F
    apply (hp.continuousAt (x := a)).preimage_mem_nhds
    exact (nhds_basis_weak (p a)).mem_iff.mpr
      ⟨⟨r,T⟩, finite_coe_iff.mpr hT, Subset.rfl⟩
  filter_upwards [hw] with b hb
  intro t ht x hx k hk
  by_cases hhit : (t.carrier ∩ K).Nonempty
  · exact hb t ⟨⟨t, ht⟩, hhit, rfl⟩ x hx k hk
  · have hxK : x ∉ K := fun hxK => hhit ⟨x, hx, hxK⟩
    have heq : (fun y => p b (t.chart.symm y)) =ᶠ[𝓝 (t.chart x)]
        (fun y => p a (t.chart.symm y)) := by
      filter_upwards [(t.chart.tendsto_symm (t.subset_source hx))
        (hclosed.isOpen_compl.mem_nhds hxK)] with y hy
      exact hfixed b a _ hy
    rw [(heq.iteratedFDeriv ℝ k).self_of_nhds, sub_self, norm_zero]
    exact t.radius_pos

/-- Joint continuity of the coordinate derivatives in the parameter and source
point gives a continuous family for the weak smooth topology. -/
theorem continuous_weak_of_continuousAt_chartDerivatives
    (p : A → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (hp : ∀ (e : OpenPartialHomeomorph M E), e ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M →
      ∀ (k : ℕ) (a : A) (x : M), x ∈ e.source →
        ContinuousAt (fun z : A × M =>
          iteratedFDeriv ℝ k (fun y => p z.1 (e.symm y)) (e z.2)) (a,x)) :
    Continuous[inferInstance, weakTopology E M F] p := by
  let := weakTopology E M F
  apply continuous_iff_continuousAt.mpr
  intro a
  apply (nhds_basis_weak (p a)).tendsto_right_iff.mpr
  rintro ⟨r,S⟩ hS
  let : _root_.Finite S := hS
  have htest (i : S) (j : Fin (r+1)) : ∀ᶠ b in 𝓝 a, ∀ x ∈ i.val.carrier,
      ‖iteratedFDeriv ℝ j.val (fun y => p b (i.val.chart.symm y)) (i.val.chart x) -
        iteratedFDeriv ℝ j.val (fun y => p a (i.val.chart.symm y)) (i.val.chart x)‖ <
          i.val.radius := by
    apply i.val.isCompact.eventually_forall_of_forall_eventually
    intro x hx
    have hx' := i.val.subset_source hx
    have h1 := hp i.val.chart i.val.compatible j.val a x hx'
    have h2 := ((continuousOn_chartDerivative (p a) i.val.chart i.val.compatible j.val).continuousAt
      (i.val.chart.open_source.mem_nhds hx')).comp (continuous_snd.continuousAt (x := (a,x)))
    apply ((h1.sub h2).norm).eventually_lt continuousAt_const
    simpa using i.val.radius_pos
  have hall := eventually_all.mpr fun i : S => eventually_all.mpr fun j : Fin (r+1) => htest i j
  filter_upwards [hall] with b hb
  exact fun t ht x hx k hk => hb ⟨t,ht⟩ ⟨k,Nat.lt_succ_of_le hk⟩ x hx

variable {ι : Type*} [Fintype ι]

/-- Perturb a smooth map by finitely many fixed smooth directions. -/
def finitePerturbation (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (h : ι → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) (a : ι → ℝ) :
    C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯ :=
  ⟨fun x => f x + ∑ i, a i • h i x, f.contMDiff.add <|
    ContMDiff.sum fun i _ => (a i • ContinuousLinearMap.id ℝ F).contMDiff.comp (h i).contMDiff⟩

@[simp] theorem finitePerturbation_apply (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (h : ι → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) (a : ι → ℝ) (x : M) :
    finitePerturbation f h a x = f x + ∑ i, a i • h i x := rfl

/-- Ordinary chart derivatives differentiate a finite linear combination term by term. -/
theorem iteratedFDeriv_finitePerturbation (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (h : ι → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) (a : ι → ℝ) (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M) {x : M} (hx : x ∈ e.source) (k : ℕ) :
    iteratedFDeriv ℝ k (fun y => finitePerturbation f h a (e.symm y)) (e x) =
      iteratedFDeriv ℝ k (fun y => f (e.symm y)) (e x) +
        ∑ i, a i • iteratedFDeriv ℝ k (fun y => h i (e.symm y)) (e x) := by
  have hs (u : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) :
      ContDiffAt ℝ k (fun y => u (e.symm y)) (e x) :=
    ((contDiffOn_inChart u e he).contDiffAt (e.open_target.mem_nhds (e.map_source hx))).of_le
      (by simp)
  have hd (i : ι) : ContDiffAt ℝ k (fun y => a i • h i (e.symm y)) (e x) :=
    contDiffAt_const.smul (hs (h i))
  change iteratedFDeriv ℝ k ((fun y => f (e.symm y)) +
    (fun y => ∑ i, a i • h i (e.symm y))) (e x) = _
  rw [iteratedFDeriv_add_apply (hs f) (ContDiffAt.sum fun i _ => hd i),
    iteratedFDeriv_fun_sum_apply (fun i _ => hd i)]
  congr 1
  exact Finset.sum_congr rfl fun i _ => iteratedFDeriv_const_smul_apply' (hs (h i))

/-- Weak smooth continuity of finite-parameter perturbations requires no support assumption. -/
theorem continuous_finitePerturbation_weak (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (h : ι → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) :
    Continuous[inferInstance, weakTopology E M F] (finitePerturbation f h) := by
  apply continuous_weak_of_continuousAt_chartDerivatives
  intro e he k a x hx
  have hc (u : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) :
      ContinuousAt (fun z : (ι → ℝ) × M =>
        iteratedFDeriv ℝ k (fun y => u (e.symm y)) (e z.2)) (a,x) := by
    let D (z : M) := iteratedFDeriv ℝ k (fun y => u (e.symm y)) (e z)
    have hD : ContinuousAt D x := (continuousOn_chartDerivative u e he k).continuousAt
      (e.open_source.mem_nhds hx)
    change ContinuousAt (D ∘ Prod.snd) (a,x)
    exact ContinuousAt.comp (f := Prod.snd) (g := D) (x := (a,x)) hD continuous_snd.continuousAt
  have hp (i : ι) : ContinuousAt (fun z : (ι → ℝ) × M => z.1 i) (a,x) :=
    ((continuous_apply i).comp continuous_fst).continuousAt
  have hsum : ContinuousAt (fun z : (ι → ℝ) × M =>
      ∑ i, z.1 i • iteratedFDeriv ℝ k (fun y => h i (e.symm y)) (e z.2)) (a,x) :=
    tendsto_finsetSum Finset.univ fun i _ => (hp i).smul (hc (h i))
  apply ((hc f).add hsum).congr
  filter_upwards [continuous_snd.continuousAt.preimage_mem_nhds
    (e.open_source.mem_nhds hx)] with z hz
  exact (iteratedFDeriv_finitePerturbation f h z.1 e he hz k).symm

/-- Finitely many compactly supported smooth directions give a continuous family even in
the strong Whitney topology on a noncompact source. The center may have arbitrary support. -/
theorem continuous_finitePerturbation_strong (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (h : ι → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) (hsupp : ∀ i, HasCompactSupport (h i : M → F)) :
    Continuous[inferInstance, strongTopology E M F] (finitePerturbation f h) := by
  let K := ⋃ i, tsupport (h i : M → F)
  apply continuous_strong_of_fixed_off_compact (K := K) (isCompact_iUnion hsupp)
    (isClosed_iUnion_of_finite fun i => isClosed_tsupport _) _ (continuous_finitePerturbation_weak f h)
  intro a b x hx
  have h0 (i : ι) : h i x = 0 := image_eq_zero_of_notMem_tsupport fun hi => hx (mem_iUnion.mpr ⟨i,hi⟩)
  simp [h0]

@[simp] theorem finitePerturbation_zero (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (h : ι → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) : finitePerturbation f h 0 = f := by
  ext x
  simp

/-- A dense family of good parameters supplies an admissible perturbation inside
any prescribed strong neighborhood of the center. -/
theorem exists_finitePerturbation_mem_of_dense (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (h : ι → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) (hsupp : ∀ i, HasCompactSupport (h i : M → F))
    {D : Set (ι → ℝ)} (hD : Dense D) {U : Set C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯}
    (hU : U ∈ @nhds _ (strongTopology E M F) f) :
    ∃ a ∈ D, finitePerturbation f h a ∈ U := by
  let := strongTopology E M F
  have hn : finitePerturbation f h ⁻¹' U ∈ 𝓝 (0 : ι → ℝ) :=
    (continuous_finitePerturbation_strong f h hsupp).continuousAt.preimage_mem_nhds
      (by simpa only [finitePerturbation_zero] using hU)
  obtain ⟨a, ha, hd⟩ := mem_closure_iff_nhds.mp (hD 0) _ hn
  exact ⟨a, hd, ha⟩

end GenericRigidity.Whitney
