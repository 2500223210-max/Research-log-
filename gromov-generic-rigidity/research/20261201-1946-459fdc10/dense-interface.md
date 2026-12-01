# Dense continuation contract

Session 20261201-1946-459fdc10. Module `GenericRigidity.Globalization.DenseConstancy`; namespace `GenericRigidity.Globalization`. Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Paper blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, Section 4, Extending the motion. Fixed base b52eb4c8b694dd35e5acd546be7b85e9e52b7b56.

Proposed declarations before integration. All variables below are implicit. The normed real vector spaces are E and F, the charted space M has charts in E and satisfies `IsManifold 𝓘(ℝ, E) 1 M`. No finite-dimensionality, compactness or countability is required. The manifold declarations use ordinary boundaryless charts. An order of one suffices.

```lean
theorem fderiv_eq_zero_of_denseOn {f : E → F} {U D : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 1 f U)
    (hDU : D ⊆ U) (hd : U ⊆ closure D) (hz : D.EqOn (fderiv ℝ f) 0) :
    U.EqOn (fderiv ℝ f) 0

theorem exists_const_of_fderiv_eq_zero_denseOn {f : E → F} {U D : Set E}
    (hU : IsOpen U) (hc : IsPreconnected U) (hf : ContDiffOn ℝ 1 f U)
    (hDU : D ⊆ U) (hd : U ⊆ closure D) (hz : D.EqOn (fderiv ℝ f) 0) :
    ∃ c, ∀ x ∈ U, f x = c

theorem isLocallyConstant_of_mfderiv_eq_zero_dense {f : M → F} {D : Set M}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hd : Dense D)
    (hz : ∀ x ∈ D, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) :
    IsLocallyConstant f

theorem exists_const_of_locally_constant_dense [PreconnectedSpace M] {f : M → F} {D : Set M}
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f) (hd : Dense D)
    (hloc : ∀ x ∈ D, ∀ᶠ y in 𝓝 x, f y = f x) :
    ∃ c, ∀ x, f x = c
```

The last declaration includes the empty source. It can be applied to a recovered matrix field or to the difference between the comparison map and its fixed linear part. The locality assumption at a good point concerns its ambient neighborhood.

Requested coordinate integration entry point. The good set D may extend outside the chart patch U. Pointwise conclusions hold without any connectedness hypothesis on U.

```lean
theorem eventually_eq_of_locally_constant_denseOn {f : E → F} {U D : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ 1 f U) (hd : U ⊆ closure D)
    (hloc : ∀ x ∈ U ∩ D, ∀ᶠ y in 𝓝 x, f y = f x) {x : E} (hx : x ∈ U) :
    ∀ᶠ y in 𝓝 x, f y = f x
```

The following two additional manifold declarations were checked. They strengthen the local statement to allow a field defined smoothly only on one open patch. The previously proposed public declarations retain their types.

```lean
theorem eventually_eq_of_mfderiv_eq_zero_denseOn {f : M → F} {U D : Set M}
    (hU : IsOpen U) (hf : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f U) (hd : U ⊆ closure D)
    (hz : ∀ x ∈ U ∩ D, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) {x : M} (hxU : x ∈ U) :
    ∀ᶠ y in 𝓝 x, f y = f x

theorem mfderiv_eq_zero_of_denseOn {f : M → F} {U D : Set M}
    (hU : IsOpen U) (hf : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f U) (hd : U ⊆ closure D)
    (hz : ∀ x ∈ U ∩ D, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0) {x : M} (hx : x ∈ U) :
    mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) f x = 0
```
