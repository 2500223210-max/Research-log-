module

public import GenericRigidity.Exceptional.AlgebraicClosureDimension

/-! # Adding finite free coordinates to polynomial coordinate relations

Any choice of more than m+d coordinates in a product with m free coordinates
includes d+1 constrained coordinates. Their nonzero polynomial relation remains
nonzero after the injective renaming into the larger coordinate tuple.
-/

@[expose] public section

open Set MvPolynomial
open scoped ENNReal

namespace GenericRigidity.Exceptional

variable {κ ι : Type*} [Fintype κ]

/-- Independent free coordinates do not add algebraic relations. The number of
coordinates required for a relation increases by the number of free coordinates. -/
theorem HasCoordinateRelations.add_free {d : ℕ} {S : Set (ι → ℝ)}
    (hS : HasCoordinateRelations d S) :
    HasCoordinateRelations (Fintype.card κ + d)
      {z : κ ⊕ ι → ℝ | (fun i => z (Sum.inr i)) ∈ S} := by
  classical
  intro e
  let L := {j : Fin (Fintype.card κ + d + 1) // ∃ a, e j = Sum.inl a}
  let R := {j : Fin (Fintype.card κ + d + 1) // ¬ ∃ a, e j = Sum.inl a}
  let l : L ↪ κ :=
    { toFun := fun j => Classical.choose j.property
      inj' := by
        intro x y h
        apply Subtype.ext
        apply e.injective
        exact (Classical.choose_spec x.property).trans
          ((congrArg Sum.inl h).trans (Classical.choose_spec y.property).symm) }
  have hL : Fintype.card L ≤ Fintype.card κ := Fintype.card_le_of_embedding l
  have hR : Fintype.card R = Fintype.card (Fin (Fintype.card κ + d + 1)) -
      Fintype.card L := Fintype.card_subtype_compl _
  have hr : d + 1 ≤ Fintype.card R := by
    rw [hR, Fintype.card_fin]
    omega
  obtain ⟨t : Fin (d + 1) ↪ R⟩ := Function.Embedding.nonempty_of_card_le
    (α := Fin (d + 1)) (β := R)
    (by simpa only [Fintype.card_fin] using hr)
  have hex (j : R) : ∃ a, e j = Sum.inr a := by
    cases he : e j with
    | inl a => exact False.elim (j.property ⟨a, he⟩)
    | inr a => exact ⟨a, rfl⟩
  let r : R ↪ ι :=
    { toFun := fun j => Classical.choose (hex j)
      inj' := by
        intro x y h
        apply Subtype.ext
        apply e.injective
        exact (Classical.choose_spec (hex x)).trans
          ((congrArg Sum.inr h).trans (Classical.choose_spec (hex y)).symm) }
  let pos : Fin (d + 1) ↪ Fin (Fintype.card κ + d + 1) :=
    t.trans (Function.Embedding.subtype _)
  have hpos (j : Fin (d + 1)) : e (pos j) = Sum.inr ((t.trans r) j) :=
    Classical.choose_spec (hex (t j))
  obtain ⟨P, hP, hz⟩ := hS (t.trans r)
  refine ⟨rename pos P, ?_, ?_⟩
  · intro hzero
    apply hP
    apply rename_injective pos pos.injective
    simpa only [map_zero] using hzero
  · intro z hzS
    have heq : (z ∘ e) ∘ pos = (fun i => z (Sum.inr i)) ∘ (t.trans r) := by
      funext j
      exact congrArg z (hpos j)
    rw [eval_rename, heq]
    exact hz _ hzS

/-- The ordinary closure of the product with m free real coordinates has
Hausdorff dimension at most m+d. The constrained set need not be closed. -/
theorem dimH_closure_free_coordinates_le [Fintype ι] {d : ℕ} {S : Set (ι → ℝ)}
    (hS : HasCoordinateRelations d S) :
    dimH (closure {z : κ ⊕ ι → ℝ | (fun i => z (Sum.inr i)) ∈ S}) ≤
      (Fintype.card κ + d : ℕ) :=
  dimH_closure_le_of_coordinate_relations _ hS.add_free

end GenericRigidity.Exceptional
