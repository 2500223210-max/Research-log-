module

public import GenericRigidity.Local.DerivativeRankFiber
public import GenericRigidity.Local.KernelChartRigidity
public import GenericRigidity.Gluing.FromOrdinaryJets

/-! # Global motion from a concrete scalar chart and the ordinary derivative matrix -/

@[expose] public noncomputable section

namespace GenericRigidity.LocalRigidity

open Set Filter Matrix MvPolynomial MeasureTheory
open scoped Topology ContDiff Manifold ENNReal

variable {n q s : ℕ}

/-- The published selectors give the very same primary ordinary derivative coordinates.
The unordered-pair selector remembers the actual rows of the elimination system. -/
theorem rowIndex_range_eq_firstSecondSelector (hs : 2 ≤ s) :
    range (Local.rowIndex (n := n) hs) = range (Exceptional.firstSecondSelector n hs) := by
  refine Set.eq_of_subset_of_ncard_le ?_ ?_ (Set.finite_range _)
  · rintro _ ⟨r, rfl⟩
    apply (Exceptional.mem_range_firstSecondSelector_iff hs _).mpr
    rcases r with i|p
    · left
      simp [Local.rowIndex, Local.rowExponent, Jets.order]
    · right
      induction p using Sym2.inductionOn with
      | _ i j =>
        change Finsupp.degree (Finsupp.single i 1 + Finsupp.single j 1 : Fin n →₀ ℕ) = 2
        simp [Finsupp.degree_single]
  · rw [Set.ncard_range_of_injective (Exceptional.firstSecondSelector n hs).injective,
      Set.ncard_range_of_injective (derivativeRowIndex_injective hs)]
    simp [Local.DerivativeRow, Nat.card_eq_fintype_card, Sym2.card, Nat.choose_two_right, Nat.mul_comm]

/-- The rank measured by the ordinary exceptional-fiber theorem agrees with the
matrix entering the polynomial scalar PDE, for every jet. -/
theorem derivativeMatrix_rank_eq_firstSecondSelector (hs : 2 ≤ s) (J : Jets.OrdinaryJet n q s) :
    (Local.derivativeMatrix hs J).rank =
      (Matrix.of fun i a ↦ J a (Exceptional.firstSecondSelector n hs i)).rank := by
  let readRow := fun (α : Jets.JetIndex n s) (a : Fin q) ↦ J a α
  have hh : range (readRow ∘ Local.rowIndex hs) = range (readRow ∘ Exceptional.firstSecondSelector n hs) := by
    rw [Set.range_comp, Set.range_comp, rowIndex_range_eq_firstSecondSelector]
  rw [Matrix.rank_eq_finrank_span_row, Matrix.rank_eq_finrank_span_row]
  exact congrArg (fun S ↦ Module.finrank ℝ (Submodule.span ℝ S)) hh

/-- The published n+2 Hausdorff-dimension deficit now has the actual elimination
matrix as its defining rank condition. -/
theorem dimH_derivativeMatrix_rank_add_n_add_two_le (n d : ℕ) (hs : 2 ≤ s)
    (htarget : d+2 = n*(n+1)/2) :
    dimH {J : Jets.OrdinaryJet n (d+1) s | (Local.derivativeMatrix hs J).rank < d+1} +
      ↑(n+2 : ℕ) ≤ ↑((d+1)*(n+s).choose n : ℕ) := by
  simp_rw [derivativeMatrix_rank_eq_firstSecondSelector]
  exact Exceptional.dimH_firstSecondJetRank_add_n_add_two_le n d hs htarget

namespace GraphRows

variable {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M] [PreconnectedSpace M] {k : ℕ}

/-- Concrete everywhere jet rank and dense regular scalar-kernel germs suffice
for one global Euclidean motion on a preconnected source. -/
theorem exists_global_motion_of_full_rank_and_scalarChart_kernel (hs : 2 ≤ s)
    (c : E ≃L[ℝ] (Fin (k+2) → ℝ)) (b : F ≃L[ℝ] (Fin (modelTarget k) → ℝ))
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (hmetric : pullbackMetric g = pullbackMetric f)
    (hrank : ∀ x : M, ∃ e : OpenPartialHomeomorph M E, e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M ∧
      x ∈ e.source ∧ ¬ (Local.derivativeMatrix hs (coordinateJetAt s c b (f ∘ e.symm) (e x))).rank < modelTarget k)
    {good : Set M} (hd : Dense good)
    (hgood : ∀ x ∈ good, ∃ e : OpenPartialHomeomorph M E, e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M ∧
      x ∈ e.source ∧ eval (Function.uncurry (coordinateJetAt (k+4) c b (f ∘ e.symm) (e x)))
        (scalarKernelChart k).polynomial ≠ 0 ∧
      ∃ U : Set E, IsOpen U ∧ e x ∈ U ∧ U ⊆ e.target ∧
        ∀ y ∈ U, ∀ j, coordinateJetAt (k+4) c b (g ∘ e.symm) y j ∈
          (scalarChartOperator k (coordinateJetAt (k+4) c b (f ∘ e.symm) y)).ker) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ v : F, ∀ x, g x = Q (f x) + v := by
  refine Gluing.exists_global_motion_of_dense_local_motion_and_ordinaryJet_rank hs c b f g ?_ hd ?_
  · intro x
    obtain ⟨e, he, hx, h⟩ := hrank x
    rw [derivativeMatrix_rank_eq_firstSecondSelector] at h
    exact ⟨e, he, hx, h⟩
  · intro x hx
    obtain ⟨e, he, hxe, hP, U, hU, hxU, hUt, hker⟩ := hgood x hx
    exact exists_motion_germ_of_scalarChart_kernel c b f g hmetric e hxe
      (contMDiffOn_symm_of_mem_maximalAtlas he) hU hxU hUt hP hker

end GraphRows
end GenericRigidity.LocalRigidity
