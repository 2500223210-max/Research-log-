module

public import GenericRigidity.Jets.Truncation
public import GenericRigidity.Topology.BlockAvoidance

/-! # Avoiding closed jet fibers with different truncation orders -/

@[expose] public section

open Set
open scoped ContDiff Manifold Topology

namespace GenericRigidity.Jets

abbrev HigherJetCoordinates (n q s t : ℕ) :=
  Fin q → {α : JetIndex n t // s < order α.val} → ℝ

/-- Restrict an ordinary jet by retaining the published inclusion of lower-order jet variables. -/
def truncateOrdinary {n q s t : ℕ} (h : s ≤ t) (u : OrdinaryJet n q t) : OrdinaryJet n q s :=
  fun j α => Function.uncurry u (includeJetVariable h (j, α))

@[simp] theorem truncateOrdinary_jetAt {n q s t : ℕ} (h : s ≤ t)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    truncateOrdinary h (jetAt t f x) = jetAt s f x := by
  funext j α
  exact congrFun (jetAt_includeVariable h f x) (j,α)

/-- The retained lower jet and the discarded higher derivatives form independent linear coordinates. -/
noncomputable def splitTruncation (n q : ℕ) {s t : ℕ} (h : s ≤ t) :
    OrdinaryJet n q t ≃L[ℝ] OrdinaryJet n q s × HigherJetCoordinates n q s t := by
  classical
  apply LinearEquiv.toContinuousLinearEquiv
  exact {
    toFun := fun u => (truncateOrdinary h u, fun j α => u j α.val)
    invFun := fun v j α => if hl : order α.val ≤ s then v.1 j ⟨α.val, hl⟩
      else v.2 j ⟨α, Nat.lt_of_not_ge hl⟩
    left_inv := fun u => by ext j α; dsimp only; split <;> rfl
    right_inv := fun v => by
      apply Prod.ext
      · ext j α
        exact dite_eq_left α.prop
      · ext j α
        exact dite_eq_right (Nat.not_le_of_lt α.prop)
    map_add' := fun _ _ => rfl
    map_smul' := fun _ _ => rfl }

theorem isClosed_preimage_truncateOrdinary {n q s t : ℕ} (h : s ≤ t)
    {Z : Set (OrdinaryJet n q s)} (hZ : IsClosed Z) :
    IsClosed (truncateOrdinary (n := n) (q := q) h ⁻¹' Z) :=
  hZ.preimage (continuous_fst.comp (splitTruncation n q h).continuous)

/-- A smooth parameter chart lifts to a chart of the truncated preimage by adjoining arbitrary
higher-order coordinates. Codimension in full ordinary jet space is thereby preserved. -/
theorem lift_truncation_cover {n q s t : ℕ} (h : s ≤ t) {ι : Type*} {D : ι → Type*}
    [∀ i, NormedAddCommGroup (D i)] [∀ i, NormedSpace ℝ (D i)] [∀ i, FiniteDimensional ℝ (D i)]
    (Z : Set (OrdinaryJet n q s)) (U : ∀ i, Set (D i)) (φ : ∀ i, D i → OrdinaryJet n q s)
    (hφ : ∀ i, DifferentiableOn ℝ (φ i) (U i)) (hc : Z ⊆ ⋃ i, φ i '' U i)
    (hd : ∀ i, n + Module.finrank ℝ (D i) < Module.finrank ℝ (OrdinaryJet n q s)) :
    ∃ ψ : ∀ i, D i × HigherJetCoordinates n q s t → OrdinaryJet n q t,
      (∀ i, DifferentiableOn ℝ (ψ i) (U i ×ˢ univ)) ∧
      (truncateOrdinary h ⁻¹' Z ⊆ ⋃ i, ψ i '' (U i ×ˢ univ)) ∧
      ∀ i, n + Module.finrank ℝ (D i × HigherJetCoordinates n q s t) <
        Module.finrank ℝ (OrdinaryJet n q t) := by
  let S := splitTruncation n q h
  refine ⟨fun i p => S.symm (φ i p.1, p.2), ?_, ?_, ?_⟩
  · intro i
    exact S.symm.differentiable.comp_differentiableOn
      (((hφ i).comp differentiable_fst.differentiableOn mapsTo_fst_prod).prodMk
        differentiable_snd.differentiableOn)
  · intro u hu
    obtain ⟨i,v,hv,he⟩ := mem_iUnion.mp (hc hu)
    exact mem_iUnion.mpr ⟨i, ⟨(v,(S u).2), ⟨hv, mem_univ _⟩, by
      change S.symm (φ i v, (S u).2) = u
      rw [he]; exact S.symm_apply_apply u⟩⟩
  · intro i
    have := hd i
    rw [S.toLinearEquiv.finrank_eq, Module.finrank_prod, Module.finrank_prod]
    omega

end GenericRigidity.Jets

namespace GenericRigidity.Whitney

variable {E F M ι κ : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace M] [ChartedSpace E M]
  [Countable ι] [Finite κ] [FiniteDimensional ℝ E] [T2Space M] [SecondCountableTopology M]
  [IsManifold 𝓘(ℝ,E) ∞ M] {n q : ℕ}

/-- Simultaneous avoidance of any finite family of closed, countably parametrized
exceptional fibers is strongly open and dense. Each test can use its own jet order. -/
theorem CompactChartCover.isOpen_dense_avoiding_mixed_orders
    (C : CompactChartCover ι E M) (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (r : κ → ℕ) (Z : ∀ k, ι → Set (Jets.OrdinaryJet n q (r k))) (hZ : ∀ k i, IsClosed (Z k i))
    {γ : κ → ι → Type*} [∀ k i, Countable (γ k i)] {D : ∀ k i, γ k i → Type*}
    [∀ k i j, NormedAddCommGroup (D k i j)] [∀ k i j, NormedSpace ℝ (D k i j)]
    [∀ k i j, FiniteDimensional ℝ (D k i j)] (U : ∀ k i j, Set (D k i j))
    (φ : ∀ k i j, D k i j → Jets.OrdinaryJet n q (r k))
    (hφ : ∀ k i j, DifferentiableOn ℝ (φ k i j) (U k i j))
    (hc : ∀ k i, Z k i ⊆ ⋃ j, φ k i j '' U k i j)
    (hd : ∀ k i j, n + Module.finrank ℝ (D k i j) < Module.finrank ℝ (Jets.OrdinaryJet n q (r k))) :
    let O := {f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯ | ∀ k i, ∀ x ∈ C.block i,
      coordinateJet X Y (C.chart i) (r k) f x ∉ Z k i}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O := by
  let := strongTopology E M F
  let A (k : κ) := {f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯ | ∀ i, ∀ x ∈ C.block i,
    coordinateJet X Y (C.chart i) (r k) f x ∉ Z k i}
  have ha (k : κ) : IsOpen (A k) ∧ Dense (A k) :=
    C.isOpen_dense_avoiding_parametrized_fibers X Y (Z k) (hZ k) (U k) (φ k) (hφ k) (hc k) (hd k)
  have h := (finite_range A).dense_sInter (forall_mem_range.mpr fun k => (ha k).1)
    (forall_mem_range.mpr fun k => (ha k).2)
  have eqO : ⋂ k, A k = {f | ∀ k i, ∀ x ∈ C.block i,
      coordinateJet X Y (C.chart i) (r k) f x ∉ Z k i} := by ext; simp [A]
  rw [sInter_range] at h
  exact eqO ▸ ⟨isOpen_iInter_of_finite fun k => (ha k).1, h⟩

end GenericRigidity.Whitney
