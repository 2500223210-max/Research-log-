module

public import GenericRigidity.Exceptional.CombinedBadSet
public import GenericRigidity.Gluing.FromOrdinaryJets

/-! # Global motions for maps avoiding the combined closed chart fibers -/

@[expose] public section

open Set Filter MvPolynomial GenericRigidity.Jets GenericRigidity.Exceptional
open scoped Topology Manifold ContDiff

namespace GenericRigidity.Gluing

variable {n d s : ℕ} {E M F ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

local notation "JPoly" => MvPolynomial (Fin (d+1) × JetIndex n s) ℝ
local notation "SmoothMap" => C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯

/-- Combined avoidance is tested over the full compact carrier of each chart. -/
noncomputable def combinedChartAvoidance (hs : 2 ≤ s+1) (A : E ≃L[ℝ] (Fin n → ℝ))
    (B : F ≃L[ℝ] (Fin (d+1) → ℝ)) (c : ι → Whitney.ChartTest E M)
    (r : ι → ℕ → JPoly) (m : ι → ℕ) : Set SmoothMap :=
  {f | ∀ i x, x ∈ (c i).carrier → Function.uncurry (jetAt (s+1)
    (fun y => B (f ((c i).chart.symm (A.symm y)))) (A ((c i).chart x))) ∉
      combinedBadFiber hs (r i) (m i)}

/-- The chartwise polynomial nonzero loci are taken on the open covering portions. -/
noncomputable def chartPolynomialGood (A : E ≃L[ℝ] (Fin n → ℝ))
    (B : F ≃L[ℝ] (Fin (d+1) → ℝ)) (c : ι → Whitney.ChartTest E M)
    (U : ι → Set M) (R : ι → JPoly) (f : SmoothMap) : Set M :=
  ⋃ i, U i ∩ {x | eval (Function.uncurry (jetAt s
    (fun y => B (f ((c i).chart.symm (A.symm y)))) (A ((c i).chart x)))) (R i) ≠ 0}

variable (hs : 2 ≤ s+1) (A : E ≃L[ℝ] (Fin n → ℝ))
  (B : F ≃L[ℝ] (Fin (d+1) → ℝ)) (c : ι → Whitney.ChartTest E M)

theorem isOpen_combinedChartAvoidance_strongAtOrder (hc : LocallyFinite (fun i => (c i).carrier))
    (r : ι → ℕ → JPoly) (m : ι → ℕ) :
    (Whitney.strongTopologyAtOrder E M F (s+1)).IsOpen (combinedChartAvoidance hs A B c r m) :=
  isOpen_ordinaryJet_avoidance_strongAtOrder (s+1) A B c hc _
    (fun i => isClosed_combinedBadFiber hs (r i) (m i))

theorem isOpen_combinedChartAvoidance_strong (hc : LocallyFinite (fun i => (c i).carrier))
    (r : ι → ℕ → JPoly) (m : ι → ℕ) :
    (Whitney.strongTopology E M F).IsOpen (combinedChartAvoidance hs A B c r m) :=
  isOpen_ordinaryJet_avoidance_strong (s+1) A B c hc _
    (fun i => isClosed_combinedBadFiber hs (r i) (m i))

variable (U : ι → Set M) (hU : ∀ i, IsOpen (U i)) (hUc : ∀ i, U i ⊆ (c i).carrier)
  (hcover : ∀ x, ∃ i, x ∈ U i)

include hU hUc hcover

/-- The two consequences use different summands of the same combined fiber. -/
theorem good_and_rank_of_combinedChartAvoidance
    (r : ι → ℕ → JPoly) (m : ι → ℕ) (a : ι → ℝ)
    (ha : ∀ i, a i ≠ 0) (hend : ∀ i, r i (m i) = C (a i))
    (f : SmoothMap) (hf : f ∈ combinedChartAvoidance hs A B c r m) :
    IsOpen (chartPolynomialGood A B c U (fun i => r i 0) f) ∧
    Dense (chartPolynomialGood A B c U (fun i => r i 0) f) ∧
    ∀ i x, x ∈ (c i).carrier →
      ¬ (Matrix.of (fun j a => jetAt (s+1) (fun y => B (f ((c i).chart.symm (A.symm y))))
        (A ((c i).chart x)) a (firstSecondSelector n hs j))).rank < d+1 := by
  have hcrit : f ∈ criticalChainAvoidanceSet A B c r m :=
    fun i x hx hz => hf i x hx (Or.inl hz)
  obtain ⟨ho, hd⟩ := open_dense_good_locus_of_mem_criticalChainAvoidanceSet A B c U hU hUc
    hcover r m a ha hend f hcrit
  exact ⟨ho, hd, fun i x hx hr => hf i x hx (Or.inr hr)⟩

variable [IsManifold 𝓘(ℝ, E) ∞ M] [PreconnectedSpace M]

/-- Local motions at the actual good points of an avoiding map extend to one motion. -/
theorem global_motion_of_combinedChartAvoidance
    (r : ι → ℕ → JPoly) (m : ι → ℕ) (a : ι → ℝ)
    (ha : ∀ i, a i ≠ 0) (hend : ∀ i, r i (m i) = C (a i))
    (f g : SmoothMap) (hf : f ∈ combinedChartAvoidance hs A B c r m)
    (hg : ∀ x ∈ chartPolynomialGood A B c U (fun i => r i 0) f,
      ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, (⇑g) =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  obtain ⟨_, hd, hr⟩ := good_and_rank_of_combinedChartAvoidance hs A B c U hU hUc hcover
    r m a ha hend f hf
  exact exists_global_motion_of_dense_local_motion_and_chartTest_rank hs A B f g c
    (fun x => (hcover x).imp fun i hi => hUc i hi) hr hd hg

/-- Choose every exceptional chain from its chart polynomial before quantifying over
maps. All members of the resulting strong-open set have an open dense good locus,
and actual local-motion germs there suffice for global congruence. -/
theorem exists_open_combinedChartAvoidance_global_motion
    (hc : LocallyFinite (fun i => (c i).carrier)) (R : ι → JPoly) (hR : ∀ i, R i ≠ 0) :
    ∃ (m : ι → ℕ) (r : ι → ℕ → JPoly), (∀ i, m i ≤ (R i).totalDegree ∧ r i 0 = R i) ∧
      (Whitney.strongTopology E M F).IsOpen (combinedChartAvoidance hs A B c r m) ∧
      ∀ f ∈ combinedChartAvoidance hs A B c r m,
        IsOpen (chartPolynomialGood A B c U R f) ∧ Dense (chartPolynomialGood A B c U R f) ∧
        ∀ g : SmoothMap,
          (∀ x ∈ chartPolynomialGood A B c U R f,
            ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, (⇑g) =ᶠ[𝓝 x] fun y => Q (f y) + b) →
          ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  classical
  have H (i : ι) : ∃ m : ℕ, ∃ r : ℕ → JPoly, ∃ a : ℝ,
      m ≤ (R i).totalDegree ∧ r 0 = R i ∧ a ≠ 0 ∧ r m = C a := by
    obtain ⟨m, hm, r, hr, ⟨a, ha, he⟩, _⟩ := exists_finite_critical_bad_family (R i) (hR i)
    exact ⟨m, r, a, hm, hr, ha, he⟩
  choose m r a h using H
  have heq : (fun i => r i 0) = R := funext fun i => (h i).2.1
  refine ⟨m, r, fun i => ⟨(h i).1, (h i).2.1⟩, isOpen_combinedChartAvoidance_strong hs A B c hc r m, ?_⟩
  intro f hf
  rw [← heq]
  have ha := fun i => (h i).2.2.1
  have hend := fun i => (h i).2.2.2
  obtain ⟨ho, hd, _⟩ := good_and_rank_of_combinedChartAvoidance hs A B c U hU hUc hcover
    r m a ha hend f hf
  exact ⟨ho, hd, fun g => global_motion_of_combinedChartAvoidance hs A B c U hU hUc hcover
    r m a ha hend f g hf⟩

/-- At the maximal target, choose the chains and terminal constants together with
the algebraic relations on those very combined fibers. This retains the input
needed to prove density of the same strong-open avoidance set. -/
theorem exists_open_combinedChartAvoidance_with_relations_global_motion
    (htarget : d+2 = n*(n+1)/2) (hc : LocallyFinite (fun i => (c i).carrier))
    (R : ι → JPoly) (hR : ∀ i, R i ≠ 0) :
    ∃ (m : ι → ℕ) (r : ι → ℕ → JPoly) (a : ι → ℝ),
      (∀ i, m i ≤ (R i).totalDegree ∧ r i 0 = R i ∧ a i ≠ 0 ∧ r i (m i) = C (a i) ∧
        HasCoordinateRelations (Fintype.card (Fin (d+1) × JetIndex n (s+1)) - (n+1))
          (combinedBadFiber hs (r i) (m i))) ∧
      (Whitney.strongTopology E M F).IsOpen (combinedChartAvoidance hs A B c r m) ∧
      ∀ f ∈ combinedChartAvoidance hs A B c r m,
        IsOpen (chartPolynomialGood A B c U R f) ∧ Dense (chartPolynomialGood A B c U R f) ∧
        ∀ g : SmoothMap,
          (∀ x ∈ chartPolynomialGood A B c U R f,
            ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, (⇑g) =ᶠ[𝓝 x] fun y => Q (f y) + b) →
          ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  classical
  have H (i : ι) : ∃ m : ℕ, ∃ r : ℕ → JPoly, ∃ a : ℝ,
      m ≤ (R i).totalDegree ∧ r 0 = R i ∧ a ≠ 0 ∧ r m = C a ∧
      HasCoordinateRelations (Fintype.card (Fin (d+1) × JetIndex n (s+1)) - (n+1))
        (combinedBadFiber hs r m) := by
    obtain ⟨m, hm, r, hr, ⟨a, ha, he⟩, _, hcrit, _, _⟩ :=
      exists_finite_critical_bad_family (R i) (hR i)
    refine ⟨m, r, a, hm, hr, ha, he, coordinateRelations_combinedBadFiber hs htarget r m ?_⟩
    simpa only [Fintype.card_prod, Fintype.card_fin, card_jetIndex] using hcrit
  choose m r a h using H
  refine ⟨m, r, a, h, isOpen_combinedChartAvoidance_strong hs A B c hc r m, ?_⟩
  intro f hf
  have heq : (fun i => r i 0) = R := funext fun i => (h i).2.1
  rw [← heq]
  have ha := fun i => (h i).2.2.1
  have hend := fun i => (h i).2.2.2.1
  obtain ⟨ho, hd, _⟩ := good_and_rank_of_combinedChartAvoidance hs A B c U hU hUc hcover
    r m a ha hend f hf
  exact ⟨ho, hd, fun g => global_motion_of_combinedChartAvoidance hs A B c U hU hUc hcover
    r m a ha hend f g hf⟩

end GenericRigidity.Gluing
