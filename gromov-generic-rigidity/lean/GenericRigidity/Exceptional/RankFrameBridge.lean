module

public import GenericRigidity.Exceptional.JetTower
public import GenericRigidity.Exceptional.RankJet
public import GenericRigidity.Gluing.ManifoldFrames

/-! # A full-rank matrix of ordinary jet coefficients gives the local gluing frame -/

@[expose] public section

open GenericRigidity.Jets GenericRigidity.Gluing Set
open scoped ContDiff Manifold

namespace GenericRigidity.Exceptional

variable {n q s : ℕ} {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace M] [ChartedSpace E M]

/-- Reading one ordinary jet index in linear coordinates gives the corresponding
multilinear tensor on the prescribed directions, transformed in the source and target. -/
theorem ordinaryJetProjectionInCoordinates_column (A : E ≃L[ℝ] (Fin n → ℝ))
    (B : F ≃L[ℝ] (Fin q → ℝ)) (t : DerivativeTower E F s) (α : JetIndex n s) :
    (fun a => ordinaryJetProjectionInCoordinates s A B t a α) =
      B (t ⟨α.val.toMultiset.toList.length, Nat.lt_succ_of_le (jetIndex_listLength_le α)⟩
        (fun i => A.symm (listDirections α.val.toMultiset.toList i))) := by
  funext a
  simp [ordinaryJetProjectionInCoordinates, ordinaryJetProjection, derivativeTowerInCoordinates]

omit [ChartedSpace E M] in
/-- A first or second tensor evaluated on any tuple is one of the actual columns
used by the manifold gluing theorem. -/
theorem iteratedFDeriv_mem_derivativeColumnsInChart (e : OpenPartialHomeomorph M E) (f : M → F)
    (x : M) {k : ℕ} (hk : k = 1 ∨ k = 2) (v : Fin k → E) :
    iteratedFDeriv ℝ k (f ∘ e.symm) (e x) v ∈ range (fun a => derivativeColumnsInChart e f a x) := by
  rcases hk with rfl | rfl
  · exact ⟨Sum.inl (v 0), (iteratedFDeriv_one_apply v).symm⟩
  · exact ⟨Sum.inr (v 0, v 1), (iteratedFDeriv_two_apply (f ∘ e.symm) (e x) v).symm⟩

/-- Avoidance of the actual first/second rank-deficient jet locus implies the concrete
full-span hypothesis required for dense local motions to glue. -/
theorem span_derivativeColumnsInChart_of_jet_rank (hs : 2 ≤ s)
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) {x : M} (hx : x ∈ e.source)
    (hr : ¬ (Matrix.of (fun i a => jetAt s (fun y => B (f (e.symm (A.symm y)))) (A (e x))
      a (firstSecondSelector n hs i))).rank < q) :
    Submodule.span ℝ (range fun a => derivativeColumnsInChart e (⇑f) a x) = ⊤ := by
  let u := jetAt s (fun y => B (f (e.symm (A.symm y)))) (A (e x))
  let H := Matrix.of (fun i a => u a (firstSecondSelector n hs i))
  have hfin : H.rank = q :=
    Nat.le_antisymm (by simpa using Matrix.rank_le_card_width H) (Nat.le_of_not_gt hr)
  have hspan : Submodule.span ℝ (range H.row) = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    simpa only [← Matrix.rank_eq_finrank_span_row, Module.finrank_fintype_fun_eq_card,
      Fintype.card_fin] using hfin
  have ht : u = ordinaryJetProjectionInCoordinates s A B (chartDerivativeTower s e f x) :=
    (ordinaryJetProjectionInCoordinates_chartDerivativeTower s A B e he f hx).symm
  let C := fun a => derivativeColumnsInChart e (⇑f) a x
  have hincl : range H.row ⊆ B '' range C := by
    rintro _ ⟨i, rfl⟩
    let α := firstSecondSelector n hs i
    have hord := (mem_range_firstSecondSelector_iff hs α).mp ⟨i,rfl⟩
    have hlen : α.val.toMultiset.toList.length = 1 ∨ α.val.toMultiset.toList.length = 2 := by
      rwa [Multiset.length_toList, Finsupp.card_toMultiset]
    change (fun a => u a α) ∈ B '' range C
    rw [ht, ordinaryJetProjectionInCoordinates_column]
    exact ⟨_, iteratedFDeriv_mem_derivativeColumnsInChart e f x hlen _, rfl⟩
  apply (Submodule.map_eq_top_iff (e := B.toLinearEquiv)).mp
  rw [Submodule.map_span]
  exact top_unique (hspan ▸ Submodule.span_mono hincl)

end GenericRigidity.Exceptional
