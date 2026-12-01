# Frame reconstruction contract

Session 20261201-1946-459fdc10. Paper commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, Section 4, Extending the motion. Code base b52eb4c8b694dd35e5acd546be7b85e9e52b7b56. Proposed before cross-module use.

The integrating declaration in namespace GenericRigidity.Globalization has this type. The variables X, E, F are normed real vector spaces (normed additive commutative groups), E is finite dimensional, ι is finite, and n : WithTop ℕ∞.

```lean
theorem exists_local_frame_recovery {u : Set X} {x : X} (hu : IsOpen u)
    (hx : x ∈ u) (V : ι → X → E) (W : ι → X → F)
    (hV : ∀ i, ContDiffOn ℝ n (V i) u) (hW : ∀ i, ContDiffOn ℝ n (W i) u)
    (hspan : Submodule.span ℝ (Set.range (fun i => V i x)) = ⊤) :
    ∃ o : Set X, IsOpen o ∧ x ∈ o ∧ o ⊆ u ∧ ∃ A : X → E →L[ℝ] F,
      ContDiffOn ℝ n A o ∧ ∀ y ∈ o, ∀ L : E →L[ℝ] F,
        (∀ i, L (V i y) = W i y) → A y = L
```

The conclusion determines the field against every compatible linear map, whether or not a compatible map exists off the good set. The proof chooses actual indices in the supplied columns and uses continuous-linear-map composition and inversion. The input neighborhood may be an arbitrary open set in a chart. The statement alone makes no assertion of orthogonality, local motions, constancy or genericity.

## Dense compatibility corollary

Additive contract, keeping the original declaration unchanged. The following inputs are as above, with D an arbitrary dense subset. This local corollary recovers all columns even where the input only guarantees the existence of a compatible operator on D. It does not glue coordinate charts or assert constancy.

```lean
theorem exists_local_frame_interpolant_of_dense [Finite ι] [FiniteDimensional ℝ E]
    {u D : Set X} {x : X} (hu : IsOpen u) (hx : x ∈ u) (hD : Dense D)
    (V : ι → X → E) (W : ι → X → F)
    (hV : ∀ i, ContDiffOn ℝ n (V i) u) (hW : ∀ i, ContDiffOn ℝ n (W i) u)
    (hspan : Submodule.span ℝ (Set.range (fun i => V i x)) = ⊤)
    (hcompatible : ∀ y ∈ D ∩ u, ∃ L : E →L[ℝ] F, ∀ i, L (V i y) = W i y) :
    ∃ o : Set X, IsOpen o ∧ x ∈ o ∧ o ⊆ u ∧ ∃ A : X → E →L[ℝ] F,
      ContDiffOn ℝ n A o ∧ ∀ y ∈ o, ∀ i, A y (V i y) = W i y
```
