module

public import GenericRigidity.Gluing.FromCombinedAvoidance
public import GenericRigidity.Gluing.NonemptyChartCover
public import GenericRigidity.Topology.LocallyFiniteApproximation

/-! # The combined exceptional fibers on a compact chart cover

This module consumes the existing locally finite approximation theorem. Its
single-block supported approximation premise is explicit; constructing those
approximations is a separate theorem about the actual Taylor perturbations.
-/

@[expose] public section

open Set Filter MvPolynomial GenericRigidity.Jets GenericRigidity.Exceptional
open scoped Topology Manifold ContDiff

namespace GenericRigidity.Gluing

variable {n d s : ℕ} {E M F ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

local notation "JPoly" => MvPolynomial (Fin (d+1) × JetIndex n s) ℝ
local notation "SmoothMap" => C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯

/-- Avoid the same fixed combined fiber on each entire compact block, using
ordinary jets in the specified source and target linear coordinates. -/
noncomputable def combinedCoverAvoidance (hs : 2 ≤ s+1)
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin (d+1) → ℝ))
    (C : Whitney.CompactChartCover ι E M) (r : ι → ℕ → JPoly) (m : ι → ℕ) : Set SmoothMap :=
  {f | ∀ i x, x ∈ C.block i → Function.uncurry (jetAt (s+1)
    (fun y => B (f ((C.chart i).symm (A.symm y)))) (A (C.chart i x))) ∉
      combinedBadFiber hs (r i) (m i)}

/-- The general countable approximation theorem applies to the actual combined
ordinary-jet fibers. The local premise uses those very same chosen chains and
requires equality outside the designated larger chart neighborhood. -/
theorem isOpen_dense_combinedCoverAvoidance_of_local [Countable ι]
    (hs : 2 ≤ s+1) (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin (d+1) → ℝ))
    (C : Whitney.CompactChartCover ι E M) (r : ι → ℕ → JPoly) (m : ι → ℕ)
    (hlocal : ∀ i, ∀ f : SmoothMap,
      f ∈ closure[Whitney.strongTopology E M F] {g : SmoothMap |
        (∀ x ∈ C.block i, Function.uncurry (jetAt (s+1)
          (fun y => B (g ((C.chart i).symm (A.symm y)))) (A (C.chart i x))) ∉
            combinedBadFiber hs (r i) (m i)) ∧ EqOn (g : M → F) f (C.outer i)ᶜ}) :
    (Whitney.strongTopology E M F).IsOpen (combinedCoverAvoidance hs A B C r m) ∧
      @Dense _ (Whitney.strongTopology E M F) (combinedCoverAvoidance hs A B C r m) := by
  let p := ordinaryJetProjectionInCoordinates (s+1) A B
  let V (i : ι) : Set (E × Whitney.DerivativeTuple E F (s+1)) :=
    {z | Function.uncurry (p z.2) ∉ combinedBadFiber hs (r i) (m i)}
  have hp : Continuous (fun z : E × Whitney.DerivativeTuple E F (s+1) =>
      Function.uncurry (p z.2)) :=
    continuous_pi fun j => (continuous_apply j.2).comp
      ((continuous_apply j.1).comp (p.continuous.comp continuous_snd))
  have hV (i : ι) : IsOpen (V i) :=
    (isClosed_combinedBadFiber hs (r i) (m i)).isOpen_compl.preimage hp
  have hj (i : ι) (f : SmoothMap) (x : M) (hx : x ∈ C.block i) :
      Function.uncurry (p (Whitney.derivativesInChart (C.chart i) (s+1) f x).2) =
        Function.uncurry (jetAt (s+1)
          (fun y => B (f ((C.chart i).symm (A.symm y)))) (A (C.chart i x))) := by
    exact congrArg Function.uncurry
      (ordinaryJetProjectionInCoordinates_chartDerivativeTower (s+1) A B
        (C.chart i) (C.compatible i) f (C.block_subset_source i hx))
  have hmem (i : ι) (f : SmoothMap) :
      MapsTo (Whitney.derivativesInChart (C.chart i) (s+1) f) (C.block i) (V i) ↔
        ∀ x ∈ C.block i, Function.uncurry (jetAt (s+1)
          (fun y => B (f ((C.chart i).symm (A.symm y)))) (A (C.chart i x))) ∉
            combinedBadFiber hs (r i) (m i) := by
    constructor
    · intro h x hx
      have h' := h hx
      change Function.uncurry (p (Whitney.derivativesInChart (C.chart i) (s+1) f x).2) ∉ _ at h'
      rwa [hj i f x hx] at h'
    · intro h x hx
      change Function.uncurry (p (Whitney.derivativesInChart (C.chart i) (s+1) f x).2) ∉ _
      rw [hj i f x hx]
      exact h x hx
  have hl : ∀ i, ∀ f : SmoothMap,
      f ∈ closure[Whitney.strongTopology E M F] {g : SmoothMap |
        MapsTo (Whitney.derivativesInChart (C.chart i) (s+1) g) (C.block i) (V i) ∧
          EqOn (g : M → F) f (C.outer i)ᶜ} := by
    intro i f
    simpa only [hmem] using hlocal i f
  have H := C.isOpen_dense_derivativesInChart_of_local (s+1) V hV hl
  have he : {f : SmoothMap | ∀ i,
      MapsTo (Whitney.derivativesInChart (C.chart i) (s+1) f) (C.block i) (V i)} =
      combinedCoverAvoidance hs A B C r m := by
    ext f
    simp only [mem_setOf_eq, hmem, combinedCoverAvoidance]
  simpa only [he] using H

/-- On a countable cover, the supported local approximation premise supplies
an open dense set on which good-point motion germs extend globally. Empty
blocks are removed before forming chart tests; no point of the source is lost.
The chain data and every avoidance condition refer to the same chosen fibers. -/
theorem open_dense_combinedCoverAvoidance_global_motion [Countable ι]
    [IsManifold 𝓘(ℝ, E) ∞ M] [PreconnectedSpace M]
    (hs : 2 ≤ s+1) (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin (d+1) → ℝ))
    (C : Whitney.CompactChartCover ι E M)
    (r : {i // (C.block i).Nonempty} → ℕ → JPoly)
    (m : {i // (C.block i).Nonempty} → ℕ) (a : {i // (C.block i).Nonempty} → ℝ)
    (ha : ∀ i, a i ≠ 0) (hend : ∀ i, r i (m i) = MvPolynomial.C (a i))
    (hlocal : ∀ i, ∀ f : SmoothMap,
      f ∈ closure[Whitney.strongTopology E M F] {g : SmoothMap |
        (∀ x ∈ C.block i.val, Function.uncurry (jetAt (s+1)
          (fun y => B (g ((C.chart i.val).symm (A.symm y)))) (A (C.chart i.val x))) ∉
            combinedBadFiber hs (r i) (m i)) ∧ EqOn (g : M → F) f (C.outer i.val)ᶜ}) :
    let O := combinedCoverAvoidance hs A B (nonemptyChartCover C) r m
    let G := chartPolynomialGood A B (nonemptyChartTest C)
      (fun i => interior (C.block i.val)) (fun i => r i 0)
    (Whitney.strongTopology E M F).IsOpen O ∧
      @Dense _ (Whitney.strongTopology E M F) O ∧
      ∀ f ∈ O, IsOpen (G f) ∧ Dense (G f) ∧
        ∀ g : SmoothMap,
          (∀ x ∈ G f, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
            (⇑g) =ᶠ[𝓝 x] fun y => Q (f y) + b) →
          ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  dsimp only
  obtain ⟨ho, hd⟩ := isOpen_dense_combinedCoverAvoidance_of_local
    hs A B (nonemptyChartCover C) r m hlocal
  refine ⟨ho, hd, ?_⟩
  intro f hf
  have hf' : f ∈ combinedChartAvoidance hs A B (nonemptyChartTest C) r m := hf
  obtain ⟨hgo, hgd, _⟩ := good_and_rank_of_combinedChartAvoidance hs A B
    (nonemptyChartTest C) (fun i => interior (C.block i.val))
    (fun _ => isOpen_interior) (fun _ => interior_subset)
    (exists_nonempty_block_interior C) r m a ha hend f hf'
  refine ⟨hgo, hgd, ?_⟩
  intro g hg
  exact global_motion_of_combinedChartAvoidance hs A B
    (nonemptyChartTest C) (fun i => interior (C.block i.val))
    (fun _ => isOpen_interior) (fun _ => interior_subset)
    (exists_nonempty_block_interior C) r m a ha hend f g hf' hg

end GenericRigidity.Gluing
