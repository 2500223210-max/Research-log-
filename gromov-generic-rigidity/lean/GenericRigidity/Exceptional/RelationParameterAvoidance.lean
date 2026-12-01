module

public import GenericRigidity.Exceptional.CoordinateRelationProducts
public import Mathlib.Topology.Algebra.Module.FiniteDimension

/-! # Dense avoidance by finite-dimensional parameter recovery -/

@[expose] public section

open Set
open scoped ENNReal

namespace GenericRigidity.Exceptional

variable {κ ι P : Type*} [Fintype κ] [Fintype ι]
    [NormedAddCommGroup P] [NormedSpace ℝ P]

/-- Transfer the sum-index bound for algebraic coordinate relations to the usual
product of source and jet spaces. The source subset can be arbitrary. -/
theorem dimH_prod_le_of_coordinate_relations {d : ℕ} {B : Set (ι → ℝ)}
    (hB : HasCoordinateRelations d B) (u : Set (κ → ℝ)) :
    dimH (u ×ˢ B) ≤ (Fintype.card κ + d : ℕ) := by
  let e := (LinearEquiv.sumArrowLequivProdArrow κ ι ℝ ℝ).toContinuousLinearEquiv
  let S := {z : κ ⊕ ι → ℝ | (fun i => z (Sum.inr i)) ∈ B}
  have hsub : u ×ˢ B ⊆ e '' S := by
    rintro ⟨x,j⟩ hj
    refine ⟨e.symm (x,j), ?_, e.apply_symm_apply _⟩
    exact hj.2
  calc
    _ ≤ dimH (e '' S) := dimH_mono hsub
    _ ≤ dimH S := e.lipschitzWith.dimH_image_le S
    _ ≤ dimH (closure S) := dimH_mono subset_closure
    _ ≤ _ := dimH_closure_free_coordinates_le hB

/-- The bad parameters lie in the differentiable recovery image of the incidence
set. Its dimension is strictly smaller than the parameter dimension. -/
theorem dense_parameters_avoiding_of_coordinate_relations {d : ℕ} {B : Set (ι → ℝ)}
    {u : Set (κ → ℝ)} (hB : HasCoordinateRelations d B)
    (jet : (κ → ℝ) → P → (ι → ℝ)) (recover : (κ → ℝ) × (ι → ℝ) → P)
    (hrec : DifferentiableOn ℝ recover (u ×ˢ B))
    (hinv : ∀ x ∈ u, ∀ a, jet x a ∈ B → recover (x, jet x a) = a)
    (hlt : Fintype.card κ + d < Module.finrank ℝ P) :
    Dense {a : P | ∀ x ∈ u, jet x a ∉ B} := by
  have hdim : dimH (u ×ˢ B) < Module.finrank ℝ P :=
    (dimH_prod_le_of_coordinate_relations hB u).trans_lt (Nat.cast_lt.mpr hlt)
  apply (hrec.dense_compl_image_of_dimH_lt_finrank hdim).mono
  intro a ha x hx hbad
  exact ha ⟨(x, jet x a), ⟨hx,hbad⟩, hinv x hx a hbad⟩

/-- The ordinary closure of the constrained fiber can be avoided under the same
dimension inequality when recovery is differentiable and valid there. -/
theorem dense_parameters_avoiding_closure_of_coordinate_relations {d : ℕ} {B : Set (ι → ℝ)}
    {u : Set (κ → ℝ)} (hB : HasCoordinateRelations d B)
    (jet : (κ → ℝ) → P → (ι → ℝ)) (recover : (κ → ℝ) × (ι → ℝ) → P)
    (hrec : DifferentiableOn ℝ recover (u ×ˢ closure B))
    (hinv : ∀ x ∈ u, ∀ a, jet x a ∈ closure B → recover (x, jet x a) = a)
    (hlt : Fintype.card κ + d < Module.finrank ℝ P) :
    Dense {a : P | ∀ x ∈ u, jet x a ∉ closure B} :=
  dense_parameters_avoiding_of_coordinate_relations hB.closure jet recover hrec hinv hlt

end GenericRigidity.Exceptional
