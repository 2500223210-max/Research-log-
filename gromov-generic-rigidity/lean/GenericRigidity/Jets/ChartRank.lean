module

public import GenericRigidity.Topology.CanonicalJets
public import GenericRigidity.Gluing.GlobalMotion
public import GenericRigidity.Exceptional.Rank

/-! # From the first and second ordinary jet rows to spanning chart derivatives -/

@[expose] public section

open Set
open scoped Manifold ContDiff

namespace GenericRigidity.Jets

variable {n q r : ℕ}

/-- The actual first and second partial derivative rows of a bounded ordinary jet. -/
def firstSecondRows (u : OrdinaryJet n q r)
    : Matrix {α : JetIndex n r // order α.val = 1 ∨ order α.val = 2} (Fin q) ℝ :=
  fun α j => u j α.val

variable {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace M] [ChartedSpace E M]

/-- Every first or second coordinate jet row is a sampled chart derivative in target coordinates. -/
theorem firstSecondRows_subset_sampled_derivatives
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ)) (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M)
    (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) {x : M} (hx : x ∈ e.source) (r : ℕ) :
    range (firstSecondRows (jetAt r (fun z => Y (f (e.symm (X.symm z)))) (X (e x)))) ⊆
      Y '' range (fun a : Fin n ⊕ (Fin n × Fin n) => Gluing.derivativeColumnsInChart e f
        (Sum.map (fun i => X.symm (Pi.single i 1))
          (Prod.map (fun i => X.symm (Pi.single i 1)) (fun i => X.symm (Pi.single i 1))) a) x) := by
  rw [← Whitney.canonicalJetReadout_eq_jetAt_inChart X Y e he f hx r]
  rintro _ ⟨⟨α, hα⟩, rfl⟩
  let l := α.val.toMultiset.toList
  have hl : l.length = order α.val := by
    rw [Multiset.length_toList, Finsupp.card_toMultiset]
    rfl
  have hr : l.length = 1 ∨ l.length = 2 := hl ▸ hα
  change Y (iteratedFDeriv ℝ l.length (fun y => f (e.symm y)) (e x)
    (fun j => X.symm (wordDirections l j))) ∈ _
  match l, hr with
  | [u], _ =>
    refine ⟨_, ⟨Sum.inl u, rfl⟩, ?_⟩
    simp [Gluing.derivativeColumnsInChart, wordDirections, Fin.snoc, Function.comp_def]
  | [u,v], _ =>
    refine ⟨_, ⟨Sum.inr (v,u), rfl⟩, ?_⟩
    simp [Gluing.derivativeColumnsInChart, iteratedFDeriv_two_apply, wordDirections, Fin.snoc, Function.comp_def]
  | [], h => simp at h
  | _ :: _ :: _ :: _, h => simp at h

/-- Spanning first and second ordinary jet rows imply the full derivative spanning
condition used to reconstruct a motion from the chart. -/
theorem derivativeColumnsInChart_span_of_firstSecondRows
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ)) (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M)
    (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) {x : M} (hx : x ∈ e.source) (r : ℕ)
    (hspan : Submodule.span ℝ
      (range (firstSecondRows (jetAt r (fun z => Y (f (e.symm (X.symm z)))) (X (e x))))) = ⊤) :
    Submodule.span ℝ (range fun a : E ⊕ (E × E) => Gluing.derivativeColumnsInChart e f a x) = ⊤ := by
  apply Gluing.derivative_span_of_sampled_span (fun i : Fin n => X.symm (Pi.single i 1))
  apply top_unique
  intro v _
  have hm := Submodule.span_mono (R := ℝ) (firstSecondRows_subset_sampled_derivatives X Y e he f hx r)
  rw [hspan] at hm
  have hy := hm (show Y v ∈ (⊤ : Submodule ℝ _) from trivial)
  rw [show (Y : F → Fin q → ℝ) = Y.toLinearMap from rfl, ← Submodule.map_span] at hy
  obtain ⟨w, hw, heq⟩ := hy
  exact Y.injective heq ▸ hw

/-- Full matrix rank of the ordinary jet's first and second rows gives the
spanning hypothesis in the global gluing theorem. -/
theorem derivativeColumnsInChart_span_of_jet_rank
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ)) (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ∞ M)
    (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) {x : M} (hx : x ∈ e.source) (r : ℕ)
    (hrank : (firstSecondRows (jetAt r (fun z => Y (f (e.symm (X.symm z)))) (X (e x)))).rank = q) :
    Submodule.span ℝ (range fun a : E ⊕ (E × E) => Gluing.derivativeColumnsInChart e f a x) = ⊤ := by
  apply derivativeColumnsInChart_span_of_firstSecondRows X Y e he f hx r
  apply Submodule.eq_top_of_finrank_eq
  rw [Matrix.rank_eq_finrank_span_row] at hrank
  rw [Module.finrank_pi ℝ, Fintype.card_fin]
  convert hrank using 1
  rfl

end GenericRigidity.Jets
