module

public import GenericRigidity.Topology.OrdinaryJets
public import GenericRigidity.Topology.LocallyFiniteApproximation
public import GenericRigidity.Jets.SmoothJet
public import GenericRigidity.Exceptional.TotalDerivative

/-! # The canonical multi-index jet as a continuous readout of chart derivatives -/

@[expose] public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {n q r : ℕ}

theorem length_word_le (α : Jets.JetIndex n r) : α.val.toMultiset.toList.length ≤ r := by
  rw [Multiset.length_toList, Finsupp.card_toMultiset]
  exact α.prop

/-- Read the ordered derivative word used by the canonical multi-index jet
in the chosen source and target linear coordinates. -/
noncomputable def canonicalJetReadout (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (D : DerivativeTuple E F r) : Jets.OrdinaryJet n q r :=
  fun a α => Y (D ⟨α.val.toMultiset.toList.length, Nat.lt_succ_of_le (length_word_le α)⟩
    (fun j => X.symm (Jets.wordDirections α.val.toMultiset.toList j))) a

theorem continuous_canonicalJetReadout (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (r : ℕ) : Continuous (canonicalJetReadout (r := r) X Y) := by
  apply continuous_pi
  intro a
  let L : F →L[ℝ] ℝ := (ContinuousLinearMap.proj a).comp Y.toContinuousLinearMap
  exact continuous_derivativeReadout (fun α : Jets.JetIndex n r =>
    ⟨α.val.toMultiset.toList.length, Nat.lt_succ_of_le (length_word_le α)⟩)
    (fun α j => X.symm (Jets.wordDirections α.val.toMultiset.toList j)) (fun _ => L)

/-- For a globally smooth coordinate representative, the canonical readout
is its ordinary jet in the indicated linear coordinates. -/
theorem canonicalJetReadout_eq_jetAt (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    {f : E → F} (hf : ContDiff ℝ ∞ f) (x : E) (r : ℕ) :
    canonicalJetReadout X Y (fun k : Fin (r+1) => iteratedFDeriv ℝ k.val f x) =
      Jets.jetAt r (fun z => Y (f (X.symm z))) (X x) := by
  funext a α
  let l := α.val.toMultiset.toList
  let L : F →L[ℝ] ℝ := (ContinuousLinearMap.proj a).comp Y.toContinuousLinearMap
  let B := X.symm.toContinuousLinearMap
  have hb : ContDiff ℝ ∞ (f ∘ B) := hf.comp B.contDiff
  change L (iteratedFDeriv ℝ l.length f x (fun j => B (Jets.wordDirections l j))) =
    Jets.coordinatePartials (L ∘ (f ∘ B)) l (X x)
  rw [Jets.coordinatePartials_eq_iteratedFDeriv (L.contDiff.comp hb) l (X x),
    L.iteratedFDeriv_comp_left hb.contDiffAt (by simp),
    B.iteratedFDeriv_comp_right hf (X x) (by simp)]
  change L (iteratedFDeriv ℝ l.length f x _) =
    L (iteratedFDeriv ℝ l.length f (X.symm (X x)) _)
  rw [X.symm_apply_apply]
  rfl

/-- Actual chart representatives need only be smooth on their open domains.
Replacing a coordinate representative by a global smooth representative of
its germ preserves both its ordinary jet and its Fréchet derivatives. -/
theorem canonicalJetReadout_eq_jetAt_on (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    {f : E → F} {V : Set E} (hV : IsOpen V) (hf : ContDiffOn ℝ ∞ f V)
    {x : E} (hx : x ∈ V) (r : ℕ) :
    canonicalJetReadout X Y (fun k : Fin (r+1) => iteratedFDeriv ℝ k.val f x) =
      Jets.jetAt r (fun z => Y (f (X.symm z))) (X x) := by
  let : FiniteDimensional ℝ E := FiniteDimensional.of_injective X.toLinearMap X.injective
  obtain ⟨g,hg,he⟩ := Exceptional.exists_contDiff_of_contDiffOn_open hV hf hx
  have hD : (fun k : Fin (r+1) => iteratedFDeriv ℝ k.val f x) =
      fun k : Fin (r+1) => iteratedFDeriv ℝ k.val g x :=
    funext fun k => (he.iteratedFDeriv ℝ k.val).eq_of_nhds
  have ht : Tendsto X.symm (𝓝 (X x)) (𝓝 x) := by
    simpa only [X.symm_apply_apply] using X.symm.continuous.continuousAt (x := X x) |>.tendsto
  have hc : (fun z => Y (f (X.symm z))) =ᶠ[𝓝 (X x)] (fun z => Y (g (X.symm z))) :=
    (he.comp_tendsto ht).mono (fun _ h => congrArg Y h)
  rw [hD, canonicalJetReadout_eq_jetAt X Y hg]
  exact (Exceptional.jetAt_eventuallyEq hc r).eq_of_nhds.symm

/-- At each point of a compatible source chart, the continuous multilinear-tuple
readout is exactly the canonical ordinary jet of the smooth map in coordinates. -/
theorem canonicalJetReadout_eq_jetAt_inChart
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ)) (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) {x : M} (hx : x ∈ e.source) (r : ℕ) :
    canonicalJetReadout X Y (derivativesInChart e r f x).2 =
      Jets.jetAt r (fun z => Y (f (e.symm (X.symm z)))) (X (e x)) :=
  canonicalJetReadout_eq_jetAt_on X Y e.open_target (contDiffOn_inChart f e he) (e.map_source hx) r

/-- For the actual canonical ordinary jets, simultaneous avoidance of closed
exceptional sets on a countable compact chart cover is strongly open and dense
provided every single block admits arbitrarily small supported avoidance. -/
theorem CompactChartCover.isOpen_dense_jetAt_of_local {ι : Type*} [Countable ι]
    (C : CompactChartCover ι E M) (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (r : ℕ) (Z : ι → Set (Jets.OrdinaryJet n q r)) (hZ : ∀ i, IsClosed (Z i))
    (hlocal : ∀ i, ∀ f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
      f ∈ closure[strongTopology E M F] {g |
        (∀ x ∈ C.block i,
          Jets.jetAt r (fun z => Y (g ((C.chart i).symm (X.symm z)))) (X (C.chart i x)) ∉ Z i) ∧
        EqOn (g : M → F) f (C.outer i)ᶜ}) :
    let O := {f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ | ∀ i, ∀ x ∈ C.block i,
      Jets.jetAt r (fun z => Y (f ((C.chart i).symm (X.symm z)))) (X (C.chart i x)) ∉ Z i}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O := by
  let A (i : ι) := (fun p : E × DerivativeTuple E F r => canonicalJetReadout X Y p.2) ⁻¹' (Z i)ᶜ
  have hA (i : ι) : IsOpen (A i) := (hZ i).isOpen_compl.preimage
    ((continuous_canonicalJetReadout X Y r).comp continuous_snd)
  have hblock (i : ι) (g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
      MapsTo (derivativesInChart (C.chart i) r g) (C.block i) (A i) ↔
      ∀ x ∈ C.block i, Jets.jetAt r (fun z => Y (g ((C.chart i).symm (X.symm z))))
        (X (C.chart i x)) ∉ Z i := by
    constructor <;> intro h x hx
    · rw [← canonicalJetReadout_eq_jetAt_inChart X Y _ (C.compatible i) g
        (C.block_subset_source i hx) r]
      exact h hx
    · change canonicalJetReadout X Y (derivativesInChart (C.chart i) r g x).2 ∉ Z i
      rw [canonicalJetReadout_eq_jetAt_inChart X Y _ (C.compatible i) g
        (C.block_subset_source i hx) r]
      exact h x hx
  have h := C.isOpen_dense_derivativesInChart_of_local r A hA (fun i f => by
    simpa only [hblock] using hlocal i f)
  simpa only [hblock] using h

end GenericRigidity.Whitney
