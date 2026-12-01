module

public import GenericRigidity.Exceptional.ChartBadSet

/-! # The explicit open set of maps avoiding finite critical chains

Each compact chart block has a finite polynomial chain, but the order of the
ordinary jets is common to the whole locally finite family. The topology is the
existing strong Whitney topology. Density of this set in the mapping space is
a separate theorem; the last result here concerns good points of a member map.
-/

@[expose] public section

open Set MvPolynomial
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

variable {n q s : ℕ}

/-- A finite union of the actual closed exceptional fibers in a descent chain. -/
noncomputable def criticalChainBadFiber
    (r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ℕ) :
    Set ((Fin q × JetIndex n (s + 1)) → ℝ) :=
  ⋃ j : Fin m, criticalBadFiber (r j) (r (j.val + 1))

theorem isClosed_criticalChainBadFiber
    (r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ℕ) :
    IsClosed (criticalChainBadFiber r m) :=
  isClosed_iUnion_of_finite fun _ => isClosed_criticalBadFiber _ _

theorem not_mem_criticalChainBadFiber_iff
    (r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ℕ)
    (z : (Fin q × JetIndex n (s + 1)) → ℝ) :
    z ∉ criticalChainBadFiber r m ↔
      ∀ j < m, z ∉ criticalBadFiber (r j) (r (j + 1)) := by
  simp only [criticalChainBadFiber, mem_iUnion, not_exists]
  constructor
  · intro h j hj
    exact h ⟨j, hj⟩
  · intro h j
    exact h j j.isLt

section Manifold

variable {E M F ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Maps whose genuine ordinary jets avoid the finite closed critical-chain
fiber on every compact chart block. All blocks use the same finite jet order. -/
noncomputable def criticalChainAvoidanceSet
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (c : ι → Whitney.ChartTest E M)
    (r : ι → ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ι → ℕ) :
    Set C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ :=
  {f | ∀ i x, x ∈ (c i).carrier →
    Function.uncurry (jetAt (s + 1)
      (fun y => B (f ((c i).chart.symm (A.symm y)))) (A ((c i).chart x))) ∉
      criticalChainBadFiber (r i) (m i)}

theorem isOpen_criticalChainAvoidanceSet_strongAtOrder
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (c : ι → Whitney.ChartTest E M) (hc : LocallyFinite (fun i => (c i).carrier))
    (r : ι → ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ι → ℕ) :
    (Whitney.strongTopologyAtOrder E M F (s + 1)).IsOpen
      (criticalChainAvoidanceSet A B c r m) :=
  isOpen_ordinaryJet_avoidance_strongAtOrder (s + 1) A B c hc
    (fun i => criticalChainBadFiber (r i) (m i))
    (fun _ => isClosed_criticalChainBadFiber _ _)

theorem isOpen_criticalChainAvoidanceSet_strong
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (c : ι → Whitney.ChartTest E M) (hc : LocallyFinite (fun i => (c i).carrier))
    (r : ι → ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ι → ℕ) :
    (Whitney.strongTopology E M F).IsOpen (criticalChainAvoidanceSet A B c r m) :=
  isOpen_ordinaryJet_avoidance_strong (s + 1) A B c hc
    (fun i => criticalChainBadFiber (r i) (m i))
    (fun _ => isClosed_criticalChainBadFiber _ _)

/-- Every member has an open dense union of initial-polynomial good loci,
provided the open chart portions cover and each finite chain ends at a nonzero
constant. This conclusion also covers a noncompact or empty source. -/
theorem open_dense_good_locus_of_mem_criticalChainAvoidanceSet
    (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (c : ι → Whitney.ChartTest E M)
    (U : ι → Set M) (hU : ∀ i, IsOpen (U i)) (hUc : ∀ i, U i ⊆ (c i).carrier)
    (hcover : ∀ x, ∃ i, x ∈ U i)
    (r : ι → ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ι → ℕ)
    (a : ι → ℝ) (ha : ∀ i, a i ≠ 0) (hend : ∀ i, r i (m i) = C (a i))
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (hf : f ∈ criticalChainAvoidanceSet A B c r m) :
    IsOpen (⋃ i, U i ∩ {x |
      eval (Function.uncurry (jetAt s
        (fun y => B (f ((c i).chart.symm (A.symm y))))
        (A ((c i).chart x)))) (r i 0) ≠ 0}) ∧
    Dense (⋃ i, U i ∩ {x |
      eval (Function.uncurry (jetAt s
        (fun y => B (f ((c i).chart.symm (A.symm y))))
        (A ((c i).chart x)))) (r i 0) ≠ 0}) := by
  apply open_dense_chart_good_locus_in_coordinates A B (fun i => (c i).chart)
    (fun i => (c i).compatible) f U hU
    (fun i => (hUc i).trans (c i).subset_source) hcover r m a ha hend
  intro i j hj x hx
  exact (not_mem_criticalChainBadFiber_iff (r i) (m i) _).mp
    (hf i x (hUc i hx)) j hj

end Manifold

end GenericRigidity.Exceptional
