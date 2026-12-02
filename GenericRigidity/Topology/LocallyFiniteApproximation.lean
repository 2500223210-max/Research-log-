module

public import GenericRigidity.Topology.JetConditions
public import GenericRigidity.Topology.ChartCover

/-! # Simultaneous approximation by changes with locally finite supports -/

@[expose] public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A sequence of smooth maps with locally finite changes stabilizes as a germ
near each compact set. Its limit is smooth, even on a noncompact source. -/
theorem exists_smooth_locally_stable_limit
    (f : ℕ → C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (hf : LocallyFinite fun n => {x | f (n+1) x ≠ f n x}) :
    ∃ g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯, ∀ K : Set M, IsCompact K →
      ∀ᶠ n in atTop, (f n : M → F) =ᶠ[𝓝ˢ K] (g : M → F) := by
  obtain ⟨g,hg⟩ := LocallyFinite.exists_forall_eventually_eq_prod
    (f := fun n => (f n : M → F)) hf
  have smooth : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ g := by
    intro x
    obtain ⟨n,hn⟩ := (hg x).curry.exists
    change (f n : M → F) =ᶠ[𝓝 x] g at hn
    exact (f n).contMDiff.contMDiffAt.congr_of_eventuallyEq hn.symm
  refine ⟨⟨g,smooth⟩, fun K hK => ?_⟩
  have ht : ∀ᶠ p : ℕ × M in atTop ×ˢ 𝓝ˢ K, f p.1 p.2 = g p.2 :=
    hK.mem_prod_nhdsSet_of_forall (fun x _ => hg x)
  exact ht.curry

omit [ChartedSpace E M] in
/-- Equality of germs in the source gives equality of all ordinary derivatives
in a chart containing the point. -/
theorem iteratedFDeriv_inChart_congr {f g : M → F} {x : M}
    (h : f =ᶠ[𝓝 x] g) (e : OpenPartialHomeomorph M E) (hx : x ∈ e.source) (k : ℕ) :
    iteratedFDeriv ℝ k (f ∘ e.symm) (e x) = iteratedFDeriv ℝ k (g ∘ e.symm) (e x) := by
  have ht := (e.symm.continuousAt (e.map_source hx)).tendsto
  rw [e.left_inv hx] at ht
  exact ((h.comp_tendsto ht).iteratedFDeriv ℝ k).eq_of_nhds

/-- If each compactly localized open condition can be achieved by an arbitrarily
small change supported in its designated region, all the conditions can be
achieved simultaneously. The designated regions must be locally finite. -/
theorem dense_iInter_of_locallyFinite_approximation {ι : Type*} [Countable ι]
    (K U : ι → Set M) (hK : ∀ i, IsCompact (K i)) (hU : LocallyFinite U)
    (W : ι → Set C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (ho : ∀ i, (strongTopology E M F).IsOpen (W i))
    (hgerm : ∀ i, ∀ f ∈ W i, ∀ g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
      (f : M → F) =ᶠ[𝓝ˢ (K i)] (g : M → F) → g ∈ W i)
    (hlocal : ∀ i, ∀ f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
      f ∈ closure[strongTopology E M F] {g | g ∈ W i ∧ EqOn (g : M → F) f (U i)ᶜ}) :
    @Dense _ (strongTopology E M F) (⋂ i, W i) := by
  classical
  let := strongTopology E M F
  obtain ⟨code,hinj⟩ := exists_injective_nat ι
  intro f
  apply (mem_closure_iff_nhds_basis (nhds_basis_strong f)).mpr
  rintro ⟨r,S⟩ hS
  let V := chartNeighborhood E M F f r S
  have hV : IsOpen V := isOpen_chartNeighborhood_strong f r S hS
  let stage (n : ℕ) := V ∩ ⋂ i ∈ (code ⁻¹' Iio n), W i
  have hs (n) : IsOpen (stage n) :=
    hV.inter (((finite_Iio n).preimage hinj.injOn).isOpen_biInter (fun i _ => ho i))
  have step (n) (u : stage n) :
      ∃ v : stage (n+1), ∀ x : M, (∀ i, code i = n → x ∉ U i) → v.val x = u.val x := by
    by_cases hex : ∃ i, code i = n
    · obtain ⟨i,hi⟩ := hex
      obtain ⟨v,hv,hW,hout⟩ := (mem_closure_iff_nhds.mp (hlocal i u.val)) _ ((hs n).mem_nhds u.prop)
      refine ⟨⟨v,hv.1,mem_iInter₂.mpr (fun j hj => ?_)⟩,fun x hx => hout (hx i hi)⟩
      by_cases hji : code j = n
      · exact hinj (hji.trans hi.symm) ▸ hW
      · exact mem_iInter₂.mp hv.2 j (show code j < n by
          have : code j < n+1 := hj
          omega)
    · refine ⟨⟨u.val,u.prop.1,mem_iInter₂.mpr (fun j hj => ?_)⟩,fun _ _ => rfl⟩
      apply mem_iInter₂.mp u.prop.2 j
      have hne : code j ≠ n := fun h => hex ⟨j,h⟩
      have : code j < n+1 := hj
      change code j < n
      omega
  let seq : ∀ n, stage n := Nat.rec
    ⟨f, mem_chartNeighborhood_self f r S, mem_iInter₂.mpr (fun i hi => by
      have : code i < 0 := hi
      omega)⟩ (fun n u => (step n u).choose)
  have hchanges : LocallyFinite fun n => {x | (seq (n+1)).val x ≠ (seq n).val x} := by
    intro x
    obtain ⟨T,hT,hfin⟩ := hU x
    refine ⟨T,hT,(hfin.image code).subset ?_⟩
    rintro n ⟨y,hy,hyt⟩
    by_contra hn
    apply hy
    apply (step n (seq n)).choose_spec
    intro i hi hyU
    exact hn ⟨i,⟨y,hyU,hyt⟩,hi⟩
  obtain ⟨g,hg⟩ := exists_smooth_locally_stable_limit (fun n => (seq n).val) hchanges
  refine ⟨g,mem_iInter.mpr (fun i => ?_),?_⟩
  · obtain ⟨n,hge,hn⟩ := ((eventually_gt_atTop (code i)).and (hg (K i) (hK i))).exists
    exact hgerm i (seq n).val (mem_iInter₂.mp (seq n).prop.2 i hge) g hn
  · intro t ht x hx k hk
    obtain ⟨n,hn⟩ := (hg t.carrier t.isCompact).exists
    have hd := iteratedFDeriv_inChart_congr
      (hn.filter_mono (nhds_le_nhdsSet hx)) t.chart (t.subset_source hx) k
    change ‖iteratedFDeriv ℝ k ((g : M → F) ∘ t.chart.symm) (t.chart x) - _‖ < t.radius
    rw [← hd]
    exact (seq n).prop.1 t ht x hx k hk

/-- On a countable compact chart cover, finite-jet avoidance is open and dense
once each individual block admits arbitrarily small successful perturbations
supported in its larger neighborhood. -/
theorem CompactChartCover.isOpen_dense_derivativesInChart_of_local
    {ι : Type*} [Countable ι] (C : CompactChartCover ι E M) (r : ℕ)
    (A : ι → Set (E × DerivativeTuple E F r)) (hA : ∀ i, IsOpen (A i))
    (hlocal : ∀ i, ∀ f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
      f ∈ closure[strongTopology E M F] {g |
        MapsTo (derivativesInChart (C.chart i) r g) (C.block i) (A i) ∧
        EqOn (g : M → F) f (C.outer i)ᶜ}) :
    let O := {f | ∀ i, MapsTo (derivativesInChart (C.chart i) r f) (C.block i) (A i)}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O := by
  let W (i : ι) : Set C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ :=
    {f | MapsTo (derivativesInChart (C.chart i) r f) (C.block i) (A i)}
  have hopen (i : ι) : (strongTopology E M F).IsOpen (W i) := by
    simpa [W] using isOpen_derivativesInChart_strong r (fun _ : Unit => C.chart i)
      (fun _ => C.compatible i) (fun _ => C.block i) (fun _ => C.compact_block i)
      (fun _ => C.block_subset_source i) (locallyFinite_of_finite _) (fun _ => A i)
      (fun _ => hA i)
  have hcongr : ∀ i, ∀ f ∈ W i, ∀ g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
      (f : M → F) =ᶠ[𝓝ˢ (C.block i)] (g : M → F) → g ∈ W i := by
    intro i f hf g hg x hx
    have he : derivativesInChart (C.chart i) r g x = derivativesInChart (C.chart i) r f x := by
      refine Prod.ext (by rfl) ?_
      funext k
      exact iteratedFDeriv_inChart_congr (hg.symm.filter_mono (nhds_le_nhdsSet hx))
        (C.chart i) (C.block_subset_source i hx) k.val
    rw [he]
    exact hf hx
  constructor
  · exact isOpen_derivativesInChart_strong r C.chart C.compatible C.block C.compact_block
      C.block_subset_source C.locallyFinite_block A hA
  · have h := dense_iInter_of_locallyFinite_approximation C.block C.outer C.compact_block
      C.locallyFinite_outer W hopen hcongr hlocal
    simpa only [iInter_ofPred, W] using h

end GenericRigidity.Whitney
