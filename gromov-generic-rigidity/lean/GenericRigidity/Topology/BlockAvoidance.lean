module

public import GenericRigidity.Topology.CanonicalJets
public import GenericRigidity.Topology.TaylorPerturbation
public import GenericRigidity.Topology.TaylorIncidence
public import GenericRigidity.Jets.LocalAdditivity
public import GenericRigidity.Exceptional.TotalDerivative

/-! # Approximation of a manifold map by jet avoidance on one compact chart block -/

@[expose] public section

open Set Filter Function
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]
  {ι : Type*} {n q r : ℕ}

/-- Express the source chart and the vector target in ordinary real coordinates. -/
def coordinateMap (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E) (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) :
    (Fin n → ℝ) → Fin q → ℝ := fun z => Y (f (e.symm (X.symm z)))

/-- The actual ordinary jet using the chart, the chosen Euclidean coordinates, and the
recursive coordinate derivatives of the manuscript's jet algebra. -/
noncomputable def coordinateJet (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E) (r : ℕ) (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (x : M) : Jets.OrdinaryJet n q r :=
  Jets.jetAt r (coordinateMap X Y e f) (X (e x))

theorem contDiffOn_coordinateMap (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M)
    (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) :
    ContDiffOn ℝ ∞ (coordinateMap X Y e f) (X.symm ⁻¹' e.target) :=
  Y.contDiff.comp_contDiffOn ((contDiffOn_inChart f e he).comp X.symm.contDiff.contDiffOn
    (mapsTo_preimage _ _))

/-- Equality of source germs implies equality of ordinary chart jets. -/
theorem coordinateJet_eq_of_eventuallyEq (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E) (r : ℕ) {f g : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯}
    {x : M} (hx : x ∈ e.source) (h : (f : M → F) =ᶠ[𝓝 x] (g : M → F)) :
    coordinateJet X Y e r f x = coordinateJet X Y e r g x := by
  have hX : Tendsto X.symm (𝓝 (X (e x))) (𝓝 (e x)) := by
    simpa using (X.symm.continuous.continuousAt (x := X (e x))).tendsto
  have heq : coordinateMap X Y e f =ᶠ[𝓝 (X (e x))] coordinateMap X Y e g := by
    filter_upwards [((e.tendsto_symm hx).comp hX) h] with z hz
    exact congrArg Y hz
  exact (Exceptional.jetAt_eventuallyEq heq r).self_of_nhds

/-- On the compact block, every jet in the Taylor family is the base jet plus the
translated Taylor parameter at that point. -/
theorem TaylorPerturbation.coordinateJet_eq {C : CompactChartCover ι E M} {i : ι}
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    {f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯}
    (P : TaylorPerturbation C i X.toContinuousLinearMap Y.symm.toContinuousLinearMap r f)
    (a : Jets.OrdinaryJet n q r) {x : M} (hx : x ∈ C.block i) :
    coordinateJet X Y (C.chart i) r (P.family a) x =
      coordinateJet X Y (C.chart i) r f x + translateJet (X (C.chart i x)) a := by
  let e := C.chart i
  let z := X (e x)
  have hxe := C.block_subset_source i hx
  have htarget : Tendsto X.symm (𝓝 z) (𝓝 (e x)) := by
    simpa [z] using (X.symm.continuous.continuousAt (x := z)).tendsto
  have hg : coordinateMap X Y e (P.family a) =ᶠ[𝓝 z] (coordinateMap X Y e f + taylorValue a) := by
    have ht := (e.tendsto_symm hxe).comp htarget
    filter_upwards [ht (P.agree_near.filter_mono (nhds_le_nhdsSet hx)),
      htarget (e.open_target.mem_nhds (e.map_source hxe))] with w hw hwt
    change Y (P.family a (e.symm (X.symm w))) = Y (f (e.symm (X.symm w))) + taylorValue a w
    have hw' : P.family a (e.symm (X.symm w)) = f (e.symm (X.symm w)) +
        Y.symm (taylorValue a (X (e (e.symm (X.symm w))))) := hw a
    rw [hw', map_add, Y.apply_symm_apply, e.right_inv hwt, X.apply_symm_apply]
  have htaylor : ContDiff ℝ ∞ (taylorValue a) :=
    contDiff_pi.mpr fun b => Jets.contDiff_eval (Jets.taylorPolynomial a b)
  have hz : z ∈ X.symm ⁻¹' e.target := by
    change X.symm (X (e x)) ∈ e.target
    simpa only [X.symm_apply_apply] using e.map_source hxe
  change Jets.jetAt r (coordinateMap X Y e (P.family a)) z =
    Jets.jetAt r (coordinateMap X Y e f) z + translateJet z a
  rw [(Exceptional.jetAt_eventuallyEq hg r).self_of_nhds,
    Jets.jetAt_add_of_contDiffOn (e.open_target.preimage X.symm.continuous)
      (contDiffOn_coordinateMap X Y e (C.compatible i) f) htaylor.contDiffOn hz,
    jetAt_taylorValue_eq_translateJet]

/-- A bad ordinary-jet fiber covered by countably many differentiable charts of
codimension greater than n can be avoided on a whole compact chart block by a
perturbation in any strong neighborhood, fixed off the chosen outer set. -/
theorem CompactChartCover.mem_closure_avoiding_block
    [FiniteDimensional ℝ E] [T2Space M] [SecondCountableTopology M]
    [IsManifold 𝓘(ℝ,E) ∞ M]
    (C : CompactChartCover ι E M) (i : ι) (X : E ≃L[ℝ] (Fin n → ℝ))
    (Y : F ≃L[ℝ] (Fin q → ℝ)) (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (bad : Set (Jets.OrdinaryJet n q r)) {γ : Type*} [Countable γ]
    {D : γ → Type*} [∀ j, NormedAddCommGroup (D j)] [∀ j, NormedSpace ℝ (D j)]
    [∀ j, FiniteDimensional ℝ (D j)] (U : ∀ j, Set (D j)) (φ : ∀ j, D j → Jets.OrdinaryJet n q r)
    (hφ : ∀ j, DifferentiableOn ℝ (φ j) (U j)) (hcover : bad ⊆ ⋃ j, φ j '' U j)
    (hcodim : ∀ j, n + Module.finrank ℝ (D j) < Module.finrank ℝ (Jets.OrdinaryJet n q r)) :
    f ∈ closure[strongTopology E M F] {g |
      (∀ x ∈ C.block i, coordinateJet X Y (C.chart i) r g x ∉ bad) ∧
      EqOn (g : M → F) f (C.outer i)ᶜ} := by
  let := strongTopology E M F
  obtain ⟨P⟩ := C.nonempty_taylorPerturbation i X.toContinuousLinearMap Y.symm.toContinuousLinearMap r f
  let e := C.chart i
  let K := (fun x => X (e x)) '' C.block i
  let O := X.symm ⁻¹' e.target
  let B := Jets.jetAt r (coordinateMap X Y e f)
  have hop : IsOpen O := e.open_target.preimage X.symm.continuous
  have hKO : K ⊆ O := by
    rintro _ ⟨x,hx,rfl⟩
    change X.symm (X (e x)) ∈ e.target
    rw [X.symm_apply_apply]
    exact e.map_source (C.block_subset_source i hx)
  have hB : ContDiffOn ℝ ∞ B O :=
    Exceptional.contDiffOn_jetAt hop (contDiffOn_coordinateMap X Y e (C.compatible i) f) r
  have hdB : DifferentiableOn ℝ B K := (hB.differentiableOn (by simp)).mono hKO
  have hg := dense_taylorParameters_avoiding K B hdB bad U φ hφ hcover hcodim
  apply mem_closure_iff_nhds.mpr
  intro W hW
  have hW' : P.family ⁻¹' W ∈ 𝓝 (0 : Jets.OrdinaryJet n q r) :=
    P.continuous_family.continuousAt.preimage_mem_nhds (P.zero_eq.symm ▸ hW)
  obtain ⟨a,haW,hgood⟩ := mem_closure_iff_nhds.mp (hg 0) _ hW'
  refine ⟨P.family a, haW, ?_, fun x hx => P.eq_outside a x hx⟩
  intro x hx
  rw [P.coordinateJet_eq X Y a hx]
  exact hgood (X (e x)) ⟨x,hx,rfl⟩

/-- On a countable compact chart cover, avoiding closed ordinary-jet fibers is a
strongly open and dense condition on all smooth maps whenever each fiber admits a
countable differentiable parametrization of codimension greater than n. -/
theorem CompactChartCover.isOpen_dense_avoiding_parametrized_fibers
    [Countable ι] [FiniteDimensional ℝ E] [T2Space M] [SecondCountableTopology M]
    [IsManifold 𝓘(ℝ,E) ∞ M] (C : CompactChartCover ι E M)
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (bad : ι → Set (Jets.OrdinaryJet n q r)) (hclosed : ∀ i, IsClosed (bad i))
    {γ : ι → Type*} [∀ i, Countable (γ i)] {D : ∀ i, γ i → Type*}
    [∀ i j, NormedAddCommGroup (D i j)] [∀ i j, NormedSpace ℝ (D i j)]
    [∀ i j, FiniteDimensional ℝ (D i j)] (U : ∀ i j, Set (D i j))
    (φ : ∀ i j, D i j → Jets.OrdinaryJet n q r)
    (hφ : ∀ i j, DifferentiableOn ℝ (φ i j) (U i j))
    (hcover : ∀ i, bad i ⊆ ⋃ j, φ i j '' U i j)
    (hcodim : ∀ i j, n + Module.finrank ℝ (D i j) < Module.finrank ℝ (Jets.OrdinaryJet n q r)) :
    let O := {f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯ | ∀ i, ∀ x ∈ C.block i,
      coordinateJet X Y (C.chart i) r f x ∉ bad i}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O :=
  C.isOpen_dense_jetAt_of_local X Y r bad hclosed fun i f =>
    C.mem_closure_avoiding_block i X Y f (bad i) (U i) (φ i) (hφ i) (hcover i) (hcodim i)

end GenericRigidity.Whitney
