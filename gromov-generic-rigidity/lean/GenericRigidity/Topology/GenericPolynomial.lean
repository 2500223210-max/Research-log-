module

public import GenericRigidity.Exceptional.HighContactDirections
public import GenericRigidity.Topology.BlockAvoidance

/-!
# Dense nonvanishing of ordinary-jet polynomials in manifold charts

Finite high-contact avoidance is transported through the actual chart and the
chosen linear coordinates. The local coordinate representative is required to
be smooth only on its natural open domain.
-/

@[expose] public section

open Set Filter MvPolynomial
open scoped ContDiff Manifold Topology

namespace GenericRigidity.Whitney

variable {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [TopologicalSpace M] [ChartedSpace E M] {n q s S : ℕ}

/-- Avoidance of a finite high-contact fiber forces the original jet
polynomial to be nonzero densely in every open subset of the chart source. -/
theorem subset_closure_jetPolynomial_ne_zero_of_avoids_highContact
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M)
    (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    {κ : Type*} (i : Fin n) (P : MvPolynomial (Jets.JetVariable n q s) ℝ)
    (orders : κ → ℕ) (h : ∀ j, s + orders j ≤ S)
    {W : Set M} (hW : IsOpen W) (hWs : W ⊆ e.source)
    (havoid : ∀ x ∈ W, coordinateJet X Y e S f x ∉
      Exceptional.HighContact.badFiber i P orders h) :
    W ⊆ closure (W ∩ {x | eval (Function.uncurry (coordinateJet X Y e s f x)) P ≠ 0}) := by
  let V := X '' (e '' W)
  have hV : IsOpen V := X.isOpenMap _ (e.isOpen_image_of_subset_source hW hWs)
  have hVt : V ⊆ X.symm ⁻¹' e.target := by
    rintro z ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    simpa only [mem_preimage, X.symm_apply_apply] using e.map_source (hWs hx)
  have ha : ∀ z ∈ V, Jets.jetAt S (coordinateMap X Y e f) z ∉
      Exceptional.HighContact.badFiber i P orders h := by
    rintro z ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    exact havoid x hx
  have hd := Exceptional.HighContact.subset_closure_nonzero_of_avoids_badFiber
    i P orders h hV ((contDiffOn_coordinateMap X Y e he f).mono hVt) ha
  intro x hx
  have hz : X (e x) ∈ V := ⟨e x, ⟨x, hx, rfl⟩, rfl⟩
  have hc : ContinuousAt (fun z => e.symm (X.symm z)) (X (e x)) := by
    exact (e.continuousAt_symm (by simpa using e.map_source (hWs hx))).comp
      X.symm.continuous.continuousAt
  have hm : MapsTo (fun z => e.symm (X.symm z))
      (V ∩ {z | eval (Function.uncurry (Jets.jetAt s (coordinateMap X Y e f) z)) P ≠ 0})
      (W ∩ {y | eval (Function.uncurry (coordinateJet X Y e s f y)) P ≠ 0}) := by
    rintro z ⟨⟨_, ⟨y, hy, rfl⟩, rfl⟩, hne⟩
    simpa only [X.symm_apply_apply, e.left_inv (hWs hy)] using
      (show y ∈ W ∩ {y | eval (Function.uncurry (coordinateJet X Y e s f y)) P ≠ 0}
        from ⟨hy, hne⟩)
  simpa only [X.symm_apply_apply, e.left_inv (hWs hx)] using
    hc.continuousWithinAt.mem_closure (hd hz) hm

/-- A nonzero ordinary-jet polynomial is densely nonzero in every chart block
for every map in one strongly open dense set. The finite contact order, closed
fiber and low-dimensional parametrizations are constructed from the polynomial;
none are assumptions of this theorem. -/
theorem CompactChartCover.exists_isOpen_dense_jetPolynomial_nonzero
    {ι : Type*} [Countable ι] [FiniteDimensional ℝ E]
    [T2Space M] [SecondCountableTopology M] [IsManifold 𝓘(ℝ,E) ∞ M]
    (C : CompactChartCover ι E M)
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (hn : 0 < n) (P : MvPolynomial (Jets.JetVariable n q s) ℝ) (hP : P ≠ 0) :
    ∃ O : Set C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯,
      (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O ∧
      ∀ f ∈ O, ∀ i, interior (C.block i) ⊆
        closure (interior (C.block i) ∩ {x |
          eval (Function.uncurry (coordinateJet X Y (C.chart i) s f x)) P ≠ 0}) := by
  let i : Fin n := ⟨0, hn⟩
  obtain ⟨S, orders, h, V, I, hI, U, φ, hdim, hU, hφ, hcover⟩ :=
    Exceptional.HighContact.exists_parametrized_highContact_badFiber i hP
  let : Countable I := hI
  let bad := Exceptional.HighContact.badFiber i P orders h
  let O := {f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯ | ∀ j, ∀ x ∈ C.block j,
    coordinateJet X Y (C.chart j) S f x ∉ bad}
  obtain ⟨hopen, hdense⟩ := C.isOpen_dense_avoiding_parametrized_fibers X Y
    (fun _ => bad) (fun _ => Exceptional.HighContact.isClosed_badFiber i P orders h)
    (fun _ => U) (fun _ => φ) (fun _ => hφ) (fun _ => hcover) (fun _ => hdim)
  refine ⟨O, hopen, hdense, ?_⟩
  intro f hf j
  exact subset_closure_jetPolynomial_ne_zero_of_avoids_highContact X Y (C.chart j)
    (C.compatible j) f i P orders h isOpen_interior
    (interior_subset.trans (C.block_subset_source j))
    (fun x hx => hf j x (interior_subset hx))

end GenericRigidity.Whitney
