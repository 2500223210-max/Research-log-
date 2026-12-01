module

public import GenericRigidity.Gluing.DenseDerivative

/-! Density of good points for one finite chain of scalar functions. -/

public section

namespace GenericRigidity.Exceptional

open Set Filter
open scoped Topology Manifold

variable {E M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] {r : ℕ → M → ℝ} {m : ℕ}

/-- Open-set version of the descending-polynomial argument: every nonempty open part
of the chart contains a nonzero point of the first function. -/
theorem subset_closure_nonzero_of_critical_chain {U : Set M} (hU : IsOpen U)
    (hend : ∀ x ∈ U, r m x ≠ 0)
    (hstep : ∀ j < m, ∀ x ∈ U, r j x = 0 →
      mfderiv 𝓘(ℝ, E) 𝓘(ℝ, ℝ) (r j) x = 0 → r (j + 1) x = 0) :
    U ⊆ closure (U ∩ {x | r 0 x ≠ 0}) := by
  intro x hx
  rw [mem_closure_iff]
  intro W hW hxW
  by_contra hnone
  have hzero (j : ℕ) (hj : j ≤ m) : ∀ y ∈ W ∩ U, r j y = 0 := by
    induction j with
    | zero =>
      intro y hy
      by_contra h
      exact hnone ⟨y, hy.1, hy.2, h⟩
    | succ j ih =>
      have hlt : j < m := hj
      have hprev := ih hlt.le
      intro y hy
      apply hstep j hlt y hy.2 (hprev y hy)
      apply Gluing.mfderiv_zero_of_eventually_const (a := 0)
      filter_upwards [(hW.inter hU).mem_nhds hy] with z hz
      exact hprev z hz
  exact hend x hx (hzero m le_rfl x ⟨hxW, hx⟩)

/-- The first member of a finite critical-zero chain is nonzero on a dense set. -/
theorem dense_nonzero_of_critical_chain
    (hend : ∀ x, r m x ≠ 0)
    (hstep : ∀ j < m, ∀ x, r j x = 0 →
      mfderiv 𝓘(ℝ, E) 𝓘(ℝ, ℝ) (r j) x = 0 → r (j + 1) x = 0) :
    Dense {x | r 0 x ≠ 0} := by
  intro x
  have h := subset_closure_nonzero_of_critical_chain (r := r) isOpen_univ
    (fun y _ => hend y) (fun j hj y _ => hstep j hj y) (mem_univ x)
  simpa using h

/-- Continuity makes the dense good locus open. -/
theorem open_dense_nonzero_of_critical_chain (hc : Continuous (r 0))
    (hend : ∀ x, r m x ≠ 0)
    (hstep : ∀ j < m, ∀ x, r j x = 0 →
      mfderiv 𝓘(ℝ, E) 𝓘(ℝ, ℝ) (r j) x = 0 → r (j + 1) x = 0) :
    IsOpen {x | r 0 x ≠ 0} ∧ Dense {x | r 0 x ≠ 0} :=
  ⟨isOpen_ne_fun hc continuous_const, dense_nonzero_of_critical_chain hend hstep⟩

/-- Fiber-closure version for chart data. The functions `R` and `D` are evaluated
at the given section `σ` into a topological fiber `J`. An actual jet application
must prove the displayed compatibility of the total derivatives with `mfderiv`. -/
theorem subset_closure_nonzero_of_fiber_avoidance {J ι : Type*} [TopologicalSpace J]
    {U : Set M} (hU : IsOpen U) (σ : M → J) (R : ℕ → J → ℝ) (D : ℕ → J → ι → ℝ)
    (hend : ∀ x ∈ U, R m (σ x) ≠ 0)
    (hderiv : ∀ j < m, ∀ x ∈ U,
      mfderiv 𝓘(ℝ, E) 𝓘(ℝ, ℝ) (fun z => R j (σ z)) x = 0 → ∀ i, D j (σ x) i = 0)
    (havoid : ∀ j < m, ∀ x ∈ U, σ x ∉ closure
      {p : J | R j p = 0 ∧ R (j + 1) p ≠ 0 ∧ ∀ i, D j p i = 0}) :
    U ⊆ closure (U ∩ {x | R 0 (σ x) ≠ 0}) := by
  apply subset_closure_nonzero_of_critical_chain (E := E) (r := fun j z => R j (σ z)) hU hend
  intro j hj x hx hz hd
  by_contra hnext
  exact havoid j hj x hx (subset_closure ⟨hz, hnext, hderiv j hj x hx hd⟩)

/-- Good points from independently chosen chartwise chains form a dense subset
of the whole source. No compatibility between the chains on overlaps is needed. -/
theorem dense_iUnion_nonzero_of_critical_chains {ι : Type*} {U : ι → Set M}
    (hU : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i)
    (r : ι → ℕ → M → ℝ) (m : ι → ℕ)
    (hend : ∀ i x, x ∈ U i → r i (m i) x ≠ 0)
    (hstep : ∀ i j, j < m i → ∀ x ∈ U i, r i j x = 0 →
      mfderiv 𝓘(ℝ, E) 𝓘(ℝ, ℝ) (r i j) x = 0 → r i (j + 1) x = 0) :
    Dense (⋃ i, U i ∩ {x | r i 0 x ≠ 0}) := by
  intro x
  obtain ⟨i, hi⟩ := hcover x
  apply closure_mono (subset_iUnion (fun j => U j ∩ {z | r j 0 z ≠ 0}) i)
  exact subset_closure_nonzero_of_critical_chain (hU i) (hend i) (hstep i) hi

/-- Chartwise continuity suffices for openness of the union of the good loci. -/
theorem isOpen_iUnion_nonzero_on {ι : Type*} {U : ι → Set M} (hU : ∀ i, IsOpen (U i))
    {f : ι → M → ℝ} (hf : ∀ i, ContinuousOn (f i) (U i)) :
    IsOpen (⋃ i, U i ∩ {x | f i x ≠ 0}) := by
  apply isOpen_iUnion
  intro i
  exact (hf i).isOpen_inter_preimage (hU i) isOpen_ne

end GenericRigidity.Exceptional
