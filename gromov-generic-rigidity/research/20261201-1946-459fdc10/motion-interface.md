# Affine-motion derivative transport

Session 20261201-1946-459fdc10, branch lean-dense-globalization-20261201-1946-459fdc10, code base b52eb4c8b694dd35e5acd546be7b85e9e52b7b56, Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Manuscript 98f2a08cd9771f65dffec2af562e912dc3ec6385, Section 4, “Extending the motion”.

## Declaration contract

Namespace `GenericRigidity.Globalization` in `GenericRigidity/Globalization/MotionDerivatives.lean`. Here E, F, G are arbitrary real normed vector spaces, f : E → F, g : E → G, x : E. Standard mathlib Fréchet calculus and neighborhood filters are sufficient.

```lean
theorem fderiv_eq_of_eventuallyEq_affine (Q : F →L[ℝ] G) (b : G)
    (hf : DifferentiableAt ℝ f x) (h : g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    fderiv ℝ g x = Q.comp (fderiv ℝ f x)

theorem iteratedFDeriv_eq_of_eventuallyEq_affine {k : ℕ} (Q : F →L[ℝ] G) (b : G)
    (hk : k ≠ 0) (hf : ContDiffAt ℝ k f x) (h : g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    iteratedFDeriv ℝ k g x = Q.compContinuousMultilinearMap (iteratedFDeriv ℝ k f x)
```

A Euclidean motion supplies the continuous linear map by Q.toContinuousLinearEquiv.toContinuousLinearMap. Both lemmas are germ-local in ordinary source coordinates. Translation disappears in every positive order. Neither lemma assumes the comparison map's regularity independently.

## Ordinary derivative family

The coordinator agreed to the following common representation. Directions need no basis hypothesis for these identities. Choosing a coordinate basis yields the manuscript's first- and second-order columns, including all ordered pairs.

```lean
noncomputable def derivativeColumn (directions : ι → E) (f : E → F) (x : E) :
    ι ⊕ (ι × ι) → F
theorem derivativeColumn_eq_of_eventuallyEq_affine (directions : ι → E) (Q : F →L[ℝ] G)
    (b : G) (hf : ContDiffAt ℝ 2 f x) (h : g =ᶠ[𝓝 x] fun y => Q (f y) + b)
    (i : ι ⊕ (ι × ι)) : derivativeColumn directions g x i = Q (derivativeColumn directions f x i)
theorem contDiffAt_derivativeColumn (directions : ι → E) (hf : ContDiffAt ℝ 3 f x)
    (i : ι ⊕ (ι × ι)) : ContDiffAt ℝ 1 (fun y => derivativeColumn directions f y i) x
```

## Uniqueness and orthogonality API

For actual affine germs with linear parts Q, R and translations b, c:

```lean
theorem affine_eq_of_eventuallyEq_of_derivativeColumn_span (directions : ι → E)
    (hf : ContDiffAt ℝ 2 f x)
    (hspan : Submodule.span ℝ (Set.range (derivativeColumn directions f x)) = ⊤)
    {Q R : F →L[ℝ] G} {b c : G}
    (hQ : g =ᶠ[𝓝 x] fun y => Q (f y) + b) (hR : g =ᶠ[𝓝 x] fun y => R (f y) + c) :
    Q = R ∧ b = c

theorem exists_linearIsometryEquiv_of_dense {X : Type*} [TopologicalSpace X]
    [FiniteDimensional ℝ F] {s t : Set X} {A : X → F →L[ℝ] F}
    (hA : ContinuousOn A t) (hst : s ⊆ t) (hd : t ⊆ closure s)
    (hnorm : ∀ x ∈ s, ∀ v : F, ‖A x v‖ = ‖v‖) (x : X) (hx : x ∈ t) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∀ v, Q v = A x v
```

The second has no assumptions of connectedness, openness or nonemptiness. Orthogonality is expressed as norm preservation by a linear equivalence.

The coordinator requested an open-patch convenience form derived from the C³-at-a-point lemma.

```lean
theorem contDiffOn_derivativeColumn (directions : ι → E) {s : Set E} (hs : IsOpen s)
    (hf : ContDiffOn ℝ 3 f s) (i : ι ⊕ (ι × ι)) :
    ContDiffOn ℝ 1 (fun y => derivativeColumn directions f y i) s
```

## Supplied chart gluing

Review of `GlobalMotion.lean` identified a difference between rank in `chartAt` and rank in the cover chart used by the manuscript's avoidance hypothesis. The coordinator assigned a new module `GenericRigidity/Globalization/ChartGluing.lean`. It imports the existing GlobalMotion module and leaves its declarations unchanged. No second-order change-of-charts assertion is required. Under the same variables as the manifold theorem, the new public contracts are:

```lean
theorem existsUnique_local_motion_of_dense_chart {x : M} (directions : ι → E)
    (e : OpenPartialHomeomorph M E) (hx : x ∈ e.source)
    (he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 3 e.symm e.target)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g) (hd : Dense D)
    (hs : Submodule.span ℝ (range (derivativeColumn directions (f ∘ e.symm) (e x))) = ⊤)
    (hm : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃! p : (F ≃ₗᵢ[ℝ] F) × F, g =ᶠ[𝓝 x] fun z => p.1 (f z) + p.2

theorem exists_global_motion_of_dense_charts [PreconnectedSpace M] (directions : ι → E)
    (c : M → OpenPartialHomeomorph M E) (hx : ∀ x, x ∈ (c x).source)
    (hc : ∀ x, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) 3 (c x).symm (c x).target)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g) (hd : Dense D)
    (hs : ∀ x, Submodule.span ℝ
      (range (derivativeColumn directions (f ∘ (c x).symm) (c x x))) = ⊤)
    (hm : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b

theorem exists_global_motion_of_dense_atlas [PreconnectedSpace M] (directions : ι → E)
    (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 3 g) (hd : Dense D)
    (hcover : ∀ x, ∃ e : OpenPartialHomeomorph M E, x ∈ e.source ∧
      e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) 3 M ∧
      Submodule.span ℝ (range (derivativeColumn directions (f ∘ e.symm) (e x))) = ⊤)
    (hm : ∀ y ∈ D, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 y] fun z => Q (f z) + b) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b
```

Only the supplied chart's inverse must be smooth for the first two statements. The atlas wrapper obtains that property from mathlib. None requires the selected chart to vary continuously with the marked point.

The compiler established that the explicit C³ smoothness of the inverse, f and g suffices without an extra `[IsManifold 𝓘(ℝ, E) 3 M]` instance in these three supplied-chart declarations. Their public context uses `[TopologicalSpace M] [ChartedSpace E M]`. The atlas formulation uses maximal C³ atlas membership directly. Every C³ or smooth boundaryless manifold satisfies the resulting context.
