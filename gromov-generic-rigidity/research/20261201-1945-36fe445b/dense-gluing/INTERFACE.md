# Frozen interface v1, before implementation

Namespace `GenericRigidity`. All scalar fields below are real. X and Y are topological spaces, E and F are normed real vector spaces. M is a boundaryless manifold in the standard identity model on E. U and good are sets in the relevant source. No project-specific definitions or topology.

```lean
eqOn_of_dense_inter_open (hd : Dense good) (hU : IsOpen U)
  (hf : ContinuousOn f U) (hg : ContinuousOn g U) (he : EqOn f g (U ∩ good)) : EqOn f g U
mapsTo_of_dense_inter_open (hd : Dense good) (hU : IsOpen U)
  (hf : ContinuousOn f U) (hc : IsClosed C) (h : MapsTo f (U ∩ good) C) : MapsTo f U C
fderiv_eq_zero_of_dense (hU : IsOpen U) (hd : Dense good) (hf : ContDiffOn ℝ 1 f U)
  (h : EqOn (fderiv ℝ f) 0 (U ∩ good)) : EqOn (fderiv ℝ f) 0 U
exists_const_of_dense_fderiv_zero (hU : IsOpen U) (hconn : IsPreconnected U)
  (hd : Dense good) (hf : ContDiffOn ℝ 1 f U) (h : EqOn (fderiv ℝ f) 0 (U ∩ good)) :
  ∃ a, ∀ x ∈ U, f x = a
isLocallyConstant_of_dense_eventuallyEq (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f)
  (hd : Dense good) (h : ∀ x ∈ good, ∀ᶠ y in 𝓝 x, f y = f x) : IsLocallyConstant f
exists_const_of_dense_eventuallyEq [PreconnectedSpace M] (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f)
  (hd : Dense good) (h : ∀ x ∈ good, ∀ᶠ y in 𝓝 x, f y = f x) : ∃ a, f = Function.const M a
```

First theorem uses Hausdorff Y. Moreover target an open-cover gluing theorem in versioned addendum, composing these results. C¹ is sufficient. Chart fields may be matrix-valued through a normed-space representation. Orthogonality requires an actual closed predicate. The selected derivative-frame construction remains separate.

## v2, before open-cover and motion implementation

The C¹ identity-model structure is an explicit `[IsManifold 𝓘(ℝ,E) 1 M]` prerequisite in the last two statements. Additionally freeze the following conditional field-gluing statements. The full spanning-jets-to-frame implication is still outside the interface.

```lean
exists_const_of_dense_compatible_fields [PreconnectedSpace M]
  (U : ι → Set M) (a : ι → M → F) (hU : ∀ i, IsOpen (U i))
  (hcover : ∀ x, ∃ i, x ∈ U i) (hd : Dense good)
  (hreg : ∀ i, ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,F) 1 (a i) (U i))
  (hagree : ∀ i j, EqOn (a i) (a j) ((U i ∩ U j) ∩ good))
  (hlocal : ∀ i x, x ∈ U i ∩ good → ∀ᶠ y in 𝓝 x, a i y = a i x) :
  ∃ c, ∀ i x, x ∈ U i → a i x = c

exists_motion_of_dense_local_fields [PreconnectedSpace M]
  (U : ι → Set M) (a : ι → M → F →L[ℝ] F) (hU : ∀ i, IsOpen (U i))
  (hcover : ∀ x, ∃ i, x ∈ U i) (hd : Dense good)
  (hreg : ∀ i, ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,F →L[ℝ] F) 1 (a i) (U i))
  (hf : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) 1 f) (hg : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) 1 g)
  (hgood : ∀ x ∈ good, ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
    (∀ᶠ y in 𝓝 x, g y = Q (f y) + b) ∧
    ∀ i, x ∈ U i → ∀ᶠ y in 𝓝 x, a i y = Q.toLinearIsometry.toContinuousLinearMap) :
  ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x, g x = Q (f x) + b
```

No good-jet polynomial/new topology, no compactness/dimension bound, and no restriction on comparison proximity. In applications F is Euclidean space. Each chart field is represented by a total function with regularity imposed only on U i, as in mathlib's on-set API. The local data asserts both the paper's local motion and its identification with the reconstructed field near the good point.
