module

public import GenericRigidity.Topology.Basic
public import Mathlib.Geometry.Manifold.ContMDiff.Atlas

/-! # Centered Whitney neighborhoods -/

@[expose] public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem contDiffOn_inChart (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) :
    ContDiffOn ℝ ∞ (fun y => f (e.symm y)) e.target :=
  (f.contMDiff.comp_contMDiffOn (contMDiffOn_symm_of_mem_maximalAtlas he)).contDiffOn

theorem continuousOn_chartDerivative (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) (k : ℕ) :
    ContinuousOn (fun x => iteratedFDeriv ℝ k (fun y => f (e.symm y)) (e x)) e.source := by
  intro x hx
  have h := (contDiffOn_inChart f e he).contDiffAt (e.open_target.mem_nhds (e.map_source hx))
  exact (h.continuousAt_iteratedFDeriv (k := k) (by simp)).comp_continuousWithinAt
    (e.continuousOn x hx)

/-- Strict bounds on all derivatives through a finite order over one compact chart set
leave a uniform positive margin. -/
theorem exists_chart_margin (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (t : ChartTest E M)
    (r : ℕ) (h : ∀ x ∈ t.carrier, ∀ k ≤ r,
      ‖iteratedFDeriv ℝ k (fun y => g (t.chart.symm y)) (t.chart x) -
       iteratedFDeriv ℝ k (fun y => f (t.chart.symm y)) (t.chart x)‖ < t.radius) :
    ∃ δ > 0, ∀ x ∈ t.carrier, ∀ k ≤ r,
      δ + ‖iteratedFDeriv ℝ k (fun y => g (t.chart.symm y)) (t.chart x) -
           iteratedFDeriv ℝ k (fun y => f (t.chart.symm y)) (t.chart x)‖ ≤ t.radius := by
  let d (k : ℕ) (x : M) := ‖iteratedFDeriv ℝ k (fun y => g (t.chart.symm y)) (t.chart x) -
    iteratedFDeriv ℝ k (fun y => f (t.chart.symm y)) (t.chart x)‖
  let K := t.carrier ×ˢ (Iic r : Set ℕ)
  have hc : IsCompact K := t.isCompact.prod (finite_Iic r).isCompact
  have hn : K.Nonempty := t.nonempty.prod ⟨r, mem_Iic.mpr le_rfl⟩
  have hd : ContinuousOn (fun p : M × ℕ => d p.2 p.1) K := by
    apply continuousOn_prod_of_discrete_right.mpr
    intro k
    exact ((continuousOn_chartDerivative g t.chart t.compatible k).sub
      (continuousOn_chartDerivative f t.chart t.compatible k)).norm.mono
      (fun x hx => t.subset_source hx.1)
  obtain ⟨⟨a,j⟩, haj, hmax⟩ := hc.exists_isMaxOn hn hd
  refine ⟨t.radius - d j a, sub_pos.mpr (h a haj.1 j haj.2), ?_⟩
  intro x hx k hk
  change t.radius - d j a + d k x ≤ t.radius
  have hle : d k x ≤ d j a := hmax (show (x,k) ∈ K from ⟨hx,hk⟩)
  linarith


/-- Change the tolerance while retaining the compact set and its chart. -/
def ChartTest.withRadius (t : ChartTest E M) (δ : ℝ) (hδ : 0 < δ) : ChartTest E M :=
  {t with radius := δ, radius_pos := hδ}

/-- The family obtained by changing the tolerances independently. -/
def withRadii (S : Set (ChartTest E M)) (δ : S → ℝ) (hδ : ∀ i, 0 < δ i) :
    Set (ChartTest E M) := range (fun i : S => i.val.withRadius (δ i) (hδ i))

theorem locallyFinite_withRadii {S : Set (ChartTest E M)}
    (h : LocallyFinite (fun i : S => i.val.carrier)) (δ : S → ℝ) (hδ : ∀ i, 0 < δ i) :
    LocallyFinite (fun i : withRadii S δ hδ => i.val.carrier) := by
  exact LocallyFinite.of_comp_surjective rangeFactorization_surjective h

theorem finite_withRadii {S : Set (ChartTest E M)} (h : S.Finite)
    (δ : S → ℝ) (hδ : ∀ i, 0 < δ i) : (withRadii S δ hδ).Finite := by
  have := h.to_subtype
  exact finite_range _

/-- A point of a chart neighborhood admits a centered chart neighborhood contained
in it, with the same common derivative order and the same compact sets and charts. -/
theorem exists_recenter_chartNeighborhood
    {f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯} {r : ℕ} {S : Set (ChartTest E M)}
    (hg : g ∈ chartNeighborhood E M F f r S) :
    ∃ (δ : S → ℝ) (hδ : ∀ i, 0 < δ i),
      chartNeighborhood E M F g r (withRadii S δ hδ) ⊆ chartNeighborhood E M F f r S := by
  classical
  let m (i : S) := exists_chart_margin f g i.val r (hg i.val i.prop)
  let δ (i : S) := (m i).choose
  have hδ (i : S) : 0 < δ i := (m i).choose_spec.1
  refine ⟨δ, hδ, ?_⟩
  intro u hu t ht x hx k hk
  let i : S := ⟨t,ht⟩
  let D (v : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :=
    iteratedFDeriv ℝ k (fun y => v (t.chart.symm y)) (t.chart x)
  have hlt : ‖D u - D g‖ < δ i :=
    hu (i.val.withRadius (δ i) (hδ i)) ⟨i,rfl⟩ x hx k hk
  have hle : δ i + ‖D g - D f‖ ≤ t.radius := (m i).choose_spec.2 x hx k hk
  change ‖D u - D f‖ < t.radius
  have htri : ‖D u - D f‖ ≤ ‖D u - D g‖ + ‖D g - D f‖ := by
    simpa only [dist_eq_norm] using dist_triangle (D u) (D g) (D f)
  exact htri.trans_lt ((add_lt_add_left hlt _).trans_le hle)

/-- Finite union of families with locally finite compact carriers. -/
theorem locallyFinite_union_chartTests {S T : Set (ChartTest E M)}
    (hS : LocallyFinite (fun i : S => i.val.carrier))
    (hT : LocallyFinite (fun i : T => i.val.carrier)) :
    LocallyFinite (fun i : (S ∪ T : Set (ChartTest E M)) => i.val.carrier) := by
  let σ : S ⊕ T → (S ∪ T : Set (ChartTest E M)) := Sum.elim
    (fun i => ⟨i.val, Or.inl i.prop⟩) (fun i => ⟨i.val, Or.inr i.prop⟩)
  have hs : Function.Surjective σ := by
    rintro ⟨t, h | h⟩
    · exact ⟨Sum.inl ⟨t,h⟩, rfl⟩
    · exact ⟨Sum.inr ⟨t,h⟩, rfl⟩
  apply LocallyFinite.of_comp_surjective hs
  exact locallyFinite_sum.mpr ⟨hS, hT⟩


private theorem centered_hasBasis (P : Set (ChartTest E M) → Prop) (h₀ : P ∅)
    (hu : ∀ S T, P S → P T → P (S ∪ T))
    (hr : ∀ (S : Set (ChartTest E M)) (δ : S → ℝ) (hδ : ∀ i, 0 < δ i), P S → P (withRadii S δ hδ))
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
    let τ := TopologicalSpace.generateFrom {U | ∃ g r, ∃ S : Set (ChartTest E M),
      P S ∧ U = chartNeighborhood E M F g r S}
    (@nhds _ τ f).HasBasis (fun p : ℕ × Set (ChartTest E M) => P p.2)
      (fun p => chartNeighborhood E M F f p.1 p.2) := by
  let τ := TopologicalSpace.generateFrom {U | ∃ g r, ∃ S : Set (ChartTest E M),
    P S ∧ U = chartNeighborhood E M F g r S}
  let : TopologicalSpace C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ := τ
  constructor
  intro V
  constructor
  · intro hV
    obtain ⟨U, hUV, ho, hf⟩ := mem_nhds_iff.mp hV
    suffices ∃ p : ℕ × Set (ChartTest E M), P p.2 ∧ chartNeighborhood E M F f p.1 p.2 ⊆ U by
      obtain ⟨p,hp,hs⟩ := this
      exact ⟨p,hp,hs.trans hUV⟩
    change TopologicalSpace.GenerateOpen _ U at ho
    clear hV hUV V
    induction ho with
    | basic U h =>
      rcases h with ⟨g, r, S, hS, rfl⟩
      obtain ⟨δ, hδ, hs⟩ := exists_recenter_chartNeighborhood hf
      exact ⟨(r,withRadii S δ hδ), hr S δ hδ hS, hs⟩
    | univ => exact ⟨(0,∅),h₀,subset_univ _⟩
    | inter U V _ _ ihU ihV =>
      obtain ⟨⟨r,S⟩, hS, hs⟩ := ihU hf.1
      obtain ⟨⟨j,T⟩, hT, ht⟩ := ihV hf.2
      refine ⟨(max r j, S ∪ T), hu _ _ hS hT, ?_⟩
      intro g hg
      exact ⟨hs (fun t h x hx k hk => hg t (Or.inl h) x hx k (hk.trans (le_max_left _ _))),
        ht (fun t h x hx k hk => hg t (Or.inr h) x hx k (hk.trans (le_max_right _ _)))⟩
    | sUnion W _ ih =>
      obtain ⟨U, hU, hfU⟩ := hf
      obtain ⟨p,hp,hs⟩ := ih U hU hfU
      exact ⟨p, hp, hs.trans (subset_sUnion_of_mem hU)⟩
  · rintro ⟨⟨r,S⟩,hS,hs⟩
    have ho : IsOpen (chartNeighborhood E M F f r S) :=
      TopologicalSpace.GenerateOpen.basic _ ⟨f,r,S,hS,rfl⟩
    exact mem_of_superset (ho.mem_nhds (mem_chartNeighborhood_self f r S)) hs

/-- Locally finite centered chart neighborhoods form a neighborhood basis
in the strong Whitney topology. -/
theorem nhds_basis_strong (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
    (@nhds _ (strongTopology E M F) f).HasBasis
      (fun p : ℕ × Set (ChartTest E M) => LocallyFinite (fun t : p.2 => t.val.carrier))
      (fun p => chartNeighborhood E M F f p.1 p.2) :=
  centered_hasBasis _ (locallyFinite_of_finite _) (fun _ _ => locallyFinite_union_chartTests)
    (fun _ δ hδ h => locallyFinite_withRadii h δ hδ) f

/-- Finite centered chart neighborhoods form a neighborhood basis in the
compact-open smooth topology. -/
theorem nhds_basis_weak (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
    (@nhds _ (weakTopology E M F) f).HasBasis
      (fun p : ℕ × Set (ChartTest E M) => _root_.Finite p.2)
      (fun p => chartNeighborhood E M F f p.1 p.2) :=
  centered_hasBasis _ (finite_coe_iff.mpr finite_empty)
    (fun _ _ hS hT => finite_coe_iff.mpr ((finite_coe_iff.mp hS).union (finite_coe_iff.mp hT)))
    (fun _ δ hδ h => finite_coe_iff.mpr (finite_withRadii (finite_coe_iff.mp h) δ hδ)) f

end GenericRigidity.Whitney
