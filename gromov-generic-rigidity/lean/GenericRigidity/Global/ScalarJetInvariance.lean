module

public import GenericRigidity.Global.ScalarJetRigidity
public import GenericRigidity.Jets.LocalSmoothJet

/-! Criticality of the actual scalar two-jet is invariant under smooth changes of source chart. -/

public noncomputable section
open Set Filter
open scoped ContDiff Manifold Topology

namespace GenericRigidity

open Jets Jets.ScalarCriticalJet

local notation "V" n:max => EuclideanSpace ℝ (Fin n)
local notation "T" n:max => (Fin n → ℝ)

private def FlatAt {n : ℕ} (f : T n → ℝ) (x : T n) : Prop :=
  fderiv ℝ f x = 0 ∧ fderiv ℝ (fderiv ℝ f) x = 0

private theorem flat_congr {n : ℕ} {f g : T n → ℝ} {x : T n} (h : f =ᶠ[𝓝 x] g) :
    FlatAt f x ↔ FlatAt g x := by
  simp only [FlatAt, h.fderiv_eq (𝕜 := ℝ), (h.fderiv (𝕜 := ℝ)).fderiv_eq (𝕜 := ℝ)]

private theorem zero_of_axes {n : ℕ} {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (L : T n →L[ℝ] F) (h : ∀ i, L (Pi.single i 1) = 0) : L = 0 := by
  apply ContinuousLinearMap.coe_injective
  apply (Pi.basisFun ℝ (Fin n)).ext
  intro i
  rw [Pi.basisFun_apply]
  exact h i

private theorem jet_flat_smooth {n : ℕ} (f : T n → ℝ) (hf : ContDiff ℝ ∞ f) (x : T n) :
    jetAt 2 (fun z (_ : Fin 1) => f z) x ∈ critical n 2 ↔ FlatAt f x := by
  have hdf := (hf.fderiv_right (m := ∞) (by simp)).differentiable (by simp) x
  have hh (i j : Fin n) : coordinatePartials f [i,j] x =
      fderiv ℝ (fderiv ℝ f) x (Pi.single j 1) (Pi.single i 1) := by
    change fderiv ℝ (fun z => fderiv ℝ f z (Pi.single i 1)) x (Pi.single j 1) = _
    rw [fderiv_clm_apply hdf (differentiableAt_const _)]
    simp
  constructor
  · intro hc
    have hw (w : List (Fin n)) (hw : w.length = 1 ∨ w.length = 2) : coordinatePartials f w x = 0 := by
      have horder : order (w : Multiset (Fin n)).toFinsupp = w.length := by
        change Finsupp.sum _ (fun _ => id) = _
        rw [← Finsupp.card_toMultiset]
        simp
      have hle : order (w : Multiset (Fin n)).toFinsupp ≤ 2 := by omega
      let j : Selected n 2 := ⟨⟨_,hle⟩,horder ▸ hw⟩
      rw [coordinatePartials_eq_jetAt (F := fun z (_ : Fin 1) => f z) (contDiff_pi.mpr fun _ => hf) 0 w x hle]
      exact congrFun (LinearMap.mem_ker.mp hc) j
    refine ⟨zero_of_axes _ (fun i => hw [i] (Or.inl rfl)),zero_of_axes _ ?_⟩
    intro j
    exact zero_of_axes _ (fun i => (hh i j).symm.trans (hw [i,j] (Or.inr rfl)))
  · rintro ⟨h1,h2⟩
    funext j
    change coordinatePartials f j.val.val.toMultiset.toList x = 0
    have hlen : j.val.val.toMultiset.toList.length = 1 ∨ j.val.val.toMultiset.toList.length = 2 := by
      rw [Multiset.length_toList,Finsupp.card_toMultiset]
      exact j.property
    generalize he : j.val.val.toMultiset.toList = w at hlen ⊢
    rcases w with _ | ⟨i,w⟩
    · simp at hlen
    rcases w with _ | ⟨k,w⟩
    · change fderiv ℝ f x _ = 0
      rw [h1]; rfl
    rcases w with _ | ⟨l,w⟩
    · rw [hh,h2]; rfl
    · simp at hlen

private theorem jet_flat_on {n : ℕ} {f : T n → ℝ} {U : Set (T n)} (ho : IsOpen U)
    {x : T n} (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U) :
    jetAt 2 (fun z (_ : Fin 1) => f z) x ∈ critical n 2 ↔ FlatAt f x := by
  obtain ⟨g,hg,he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn ho hx hf
  have hj : jetAt 2 (fun z (_ : Fin 1) => g z) x = jetAt 2 (fun z (_ : Fin 1) => f z) x := by
    funext a j
    exact (Jets.coordinatePartials_eventuallyEq he _).eq_of_nhds
  rw [← hj,jet_flat_smooth g hg, flat_congr he]

private theorem flat_comp {n : ℕ} {f : T n → ℝ} {g : T n → T n} {x : T n}
    (hf : ContDiffAt ℝ ∞ f (g x)) (hg : ContDiffAt ℝ ∞ g x) (hflat : FlatAt f (g x)) :
    FlatAt (f ∘ g) x := by
  have hfd := hf.differentiableAt (by simp)
  have hgd := hg.differentiableAt (by simp)
  have hgrad : fderiv ℝ (f ∘ g) =ᶠ[𝓝 x] fun z => (fderiv ℝ f (g z)).comp (fderiv ℝ g z) := by
    have hf1 := (hf.of_le (show (1 : WithTop ℕ∞) ≤ ∞ by simp)).eventually (by simp)
    have hg1 := (hg.of_le (show (1 : WithTop ℕ∞) ≤ ∞ by simp)).eventually (by simp)
    filter_upwards [hg.continuousAt.tendsto.eventually hf1,hg1] with z hF hG
    exact fderiv_comp z (hF.differentiableAt (by simp)) (hG.differentiableAt (by simp))
  refine ⟨by rw [hgrad.eq_of_nhds,hflat.1,ContinuousLinearMap.zero_comp],?_⟩
  have hdf := (hf.fderiv_right (m := 1) (by simp)).differentiableAt (by simp)
  have hdg := (hg.fderiv_right (m := 1) (by simp)).differentiableAt (by simp)
  rw [hgrad.fderiv_eq]
  have hcomp : DifferentiableAt ℝ (fun z => fderiv ℝ f (g z)) x := hdf.comp x hgd
  rw [fderiv_clm_comp hcomp hdg]
  have hc : fderiv ℝ (fun z => fderiv ℝ f (g z)) x = 0 := by
    rw [fderiv_fun_comp x hdf hgd, hflat.2, ContinuousLinearMap.zero_comp]
  simp [hflat.1,hc]


variable {n : ℕ} {M : Type*} [TopologicalSpace M] [ChartedSpace (V n) M]
private abbrev A (n : ℕ) := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)

private def row (f : M → V 1) (e : OpenPartialHomeomorph M (V n)) (y : T n) : ℝ :=
  f (ordinaryChartParam e y) 0

private theorem row_smooth (f : C^∞⟮𝓘(ℝ,V n),M;𝓘(ℝ,V 1),V 1⟯) {e : OpenPartialHomeomorph M (V n)}
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,V n) ∞ M) :
    ContDiffOn ℝ ∞ (row f e) ((A n).symm ⁻¹' e.target) := by
  have h := (f.contMDiff.comp_contMDiffOn (contMDiffOn_symm_of_mem_maximalAtlas he)).contDiffOn
  exact (PiLp.proj (𝕜 := ℝ) 2 (fun _ : Fin 1 => ℝ) 0).contDiff.comp_contDiffOn
    (h.comp (A n).symm.contDiff.contDiffOn (fun _ hy => hy))

private theorem chart_critical_flat (f : C^∞⟮𝓘(ℝ,V n),M;𝓘(ℝ,V 1),V 1⟯)
    {e : OpenPartialHomeomorph M (V n)} (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,V n) ∞ M)
    {x : M} (hx : x ∈ e.source) :
    chartScalarJet f e x ∈ critical n 2 ↔ FlatAt (row f e) (A n (e x)) := by
  change (restriction n 2 (chartScalarJet f e x) = 0) ↔ _
  exact jet_flat_on (e.open_target.preimage (A n).symm.continuous) (x := A n (e x))
    (by simpa only [mem_preimage, ContinuousLinearEquiv.symm_apply_apply] using e.map_source hx)
    (row_smooth f he)

private theorem chart_critical_imp (f : C^∞⟮𝓘(ℝ,V n),M;𝓘(ℝ,V 1),V 1⟯)
    {e d : OpenPartialHomeomorph M (V n)} (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,V n) ∞ M)
    (hd : d ∈ IsManifold.maximalAtlas 𝓘(ℝ,V n) ∞ M) {x : M} (hxe : x ∈ e.source) (hxd : x ∈ d.source)
    (h : chartScalarJet f e x ∈ critical n 2) : chartScalarJet f d x ∈ critical n 2 := by
  let y := A n (d x)
  let t : T n → T n := fun z => A n (e (ordinaryChartParam d z))
  have hy : ordinaryChartParam d y = x := d.left_inv hxd
  have ht : t y = A n (e x) := congrArg (fun a => A n (e a)) hy
  have hp : ContMDiffAt 𝓘(ℝ,T n) 𝓘(ℝ,V n) ∞ (ordinaryChartParam d) y :=
    (contMDiffAt_symm_of_mem_maximalAtlas hd (d.map_source hxd)).comp y (A n).symm.toContinuousLinearMap.contMDiff.contMDiffAt
  have hT : ContDiffAt ℝ ∞ t y :=
    ((A n).toContinuousLinearMap.contMDiff.contMDiffAt.comp y
      ((contMDiffAt_of_mem_maximalAtlas he (hy ▸ hxe)).comp y hp)).contDiffAt
  have hsrc : t y ∈ (A n).symm ⁻¹' e.target := by
    rw [ht]; exact e.map_source hxe
  have hs := (row_smooth f he).contDiffAt
    ((e.open_target.preimage (A n).symm.continuous).mem_nhds hsrc)
  have hf : FlatAt (row f e) (t y) := ht ▸ (chart_critical_flat f he hxe).mp h
  have hc := flat_comp hs hT hf
  have hEq : row f e ∘ t =ᶠ[𝓝 y] row f d := by
    have hopen := e.open_source.mem_nhds (hy ▸ hxe)
    filter_upwards [hp.continuousAt.tendsto.eventually hopen] with z hz
    exact congrArg (fun a => f a 0) (e.left_inv hz)
  exact (chart_critical_flat f hd hxd).mpr ((flat_congr hEq).mp hc)

theorem chartScalarJet_mem_critical_iff (f : C^∞⟮𝓘(ℝ,V n),M;𝓘(ℝ,V 1),V 1⟯)
    {e d : OpenPartialHomeomorph M (V n)} (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,V n) ∞ M)
    (hd : d ∈ IsManifold.maximalAtlas 𝓘(ℝ,V n) ∞ M) {x : M} (hxe : x ∈ e.source) (hxd : x ∈ d.source) :
    chartScalarJet f e x ∈ critical n 2 ↔ chartScalarJet f d x ∈ critical n 2 :=
  ⟨chart_critical_imp f he hd hxe hxd,chart_critical_imp f hd he hxd hxe⟩

theorem chartAt_avoids_scalarCritical_of_cover [IsManifold 𝓘(ℝ,V n) ∞ M] (f : C^∞⟮𝓘(ℝ,V n),M;𝓘(ℝ,V 1),V 1⟯) {ι : Type*}
    (charts : ι → OpenPartialHomeomorph M (V n)) (hcharts : ∀ i, charts i ∈ IsManifold.maximalAtlas 𝓘(ℝ,V n) ∞ M)
    (h : ∀ x : M, ∃ i, x ∈ (charts i).source ∧ chartScalarJet f (charts i) x ∉ critical n 2) :
    ∀ x : M, chartScalarJet f (chartAt (V n) x) x ∉ critical n 2 := by
  intro x hx
  obtain ⟨i,hi,hn⟩ := h x
  exact hn ((chartScalarJet_mem_critical_iff f (IsManifold.chart_mem_maximalAtlas x)
    (hcharts i) (mem_chart_source _ x) hi).mp hx)

end GenericRigidity
