# Preserving finite-order vanishing under a smooth row transformation

Module GenericRigidity.Jets.Prolongation, namespace GenericRigidity.Jets. Variable n is the dimension of the Euclidean coordinate domain, ι and κ are arbitrary finite row and column index types. Scalar multiindex derivatives are the previously checked smoothCoordinate. Matrix multiplication is represented by its ordinary coordinate sum.

```lean
def VanishesToOrder (d : ℕ) (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) : Prop :=
  ∀ α : MultiIndex n, order α ≤ d → smoothCoordinate f x α = 0

theorem vanishesToOrder_rows_iff [Fintype κ]
    {A : ι → κ → (Fin n → ℝ) → ℝ} {u : κ → (Fin n → ℝ) → ℝ}
    (x : Fin n → ℝ) (d : ℕ)
    (hA : ∀ i j, ContDiff ℝ ∞ (A i j)) (hu : ∀ j, ContDiff ℝ ∞ (u j))
    (hinj : Function.Injective (fun v : κ → ℝ => fun i => ∑ j, A i j x * v j)) :
    (∀ i, VanishesToOrder d (fun z => ∑ j, A i j z * u j z) x) ↔
    ∀ j, VanishesToOrder d (u j) x
```

The target local version has the same conclusion and pointwise injectivity, replacing global smoothness by ContDiffOn on one open neighborhood of x.

Supporting owned module GenericRigidity.Jets.LocalSmoothJet:
```lean
theorem exists_contDiff_eventuallyEq_of_contDiffOn
    {f : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)} {x : Fin n → ℝ}
    (hU : IsOpen U) (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U) :
    ∃ g, ContDiff ℝ ∞ g ∧ g =ᶠ[𝓝 x] f
```
This smooth germ extension and invariance of coordinate derivatives under local equality will support the local row theorem.
