# Frame-reconstruction interface v1 (before implementation)

Namespace GenericRigidity. Write E, K, F, G for real normed spaces, M for a boundaryless manifold with identity model on E, U for sets, r for the mathlib smoothness index. Input DenseGluing SHA256 dd23ff26841e6fffdc5235dc4cd8174ab56ecdd63d65081f79167e72f0f093af. Generic smoothness is on a set, with no regularity off it.

```lean
reconstructedFrame (B : K →L[ℝ] F) (C : K →L[ℝ] G) : F →L[ℝ] G
reconstructedFrame_eq (hB : B.IsInvertible) (hC : C = Q.comp B) :
  reconstructedFrame B C = Q
contMDiffOn_reconstructedFrame [CompleteSpace K]
  (hB : ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,K →L[ℝ] F) r B U)
  (hC : ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,K →L[ℝ] G) r C U)
  (hinv : ∀ x ∈ U, (B x).IsInvertible) :
  ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,F →L[ℝ] G) r (fun x ↦ reconstructedFrame (B x) (C x)) U

exists_motion_of_dense_frames [PreconnectedSpace M] [IsManifold 𝓘(ℝ,E) 1 M] [CompleteSpace K]
  (U : ι → Set M) (B C : ι → M → K →L[ℝ] F)
  (hU : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i) (hd : Dense good)
  (hB : ∀ i, ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,K →L[ℝ] F) 1 (B i) (U i))
  (hC : ∀ i, ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,K →L[ℝ] F) 1 (C i) (U i))
  (hinv : ∀ i x, x ∈ U i → (B i x).IsInvertible)
  (hf : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) 1 f) (hg : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) 1 g)
  (hgood : ∀ x ∈ good, ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
    (∀ᶠ y in 𝓝 x, g y = Q (f y) + b) ∧
    ∀ i, x ∈ U i → ∀ᶠ y in 𝓝 x, C i y = Q.toLinearIsometry.toContinuousLinearMap.comp (B i y)) :
  ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x, g x = Q (f x) + b
```

Only invertibility of the source frame B is assumed. The last hypothesis expresses the transformed columns, not prior smoothness or agreement of the inverse reconstruction.

## v2, concrete derivative-column extension (before implementation)

Use all fixed directional first derivatives and fixed double directional derivatives. In coordinates, selecting standard coordinate vectors gives the ordinary first/second partials. For a smooth function on an open set the second directional expression differentiates the first derivative field with both directions held constant. A spanning assumption on all such columns is sufficient and follows from span of standard coordinate columns.

```lean
directionalColumn (d : E ⊕ E × E) (f : E → F) (x : E) : F
columnOperator {m : ℕ} (c : Fin m → F) : (Fin m → ℝ) →L[ℝ] F
chartDerivativeFrame {m : ℕ} (p : M) (d : Fin m → E ⊕ E × E) (f : M → F) (x : M) :
  (Fin m → ℝ) →L[ℝ] F
exists_motion_of_dense_local_motion_of_spanning_derivatives
  [IsManifold 𝓘(ℝ,E) ∞ M] [PreconnectedSpace M] [FiniteDimensional ℝ F]
  (hf : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) ∞ f) (hg : ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) ∞ g)
  (hd : Dense good)
  (hspan : ∀ p : M, Submodule.span ℝ (Set.range (fun d : E ⊕ E × E ↦
     directionalColumn d (f ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤)
  (hgood : ∀ x ∈ good, ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ᶠ y in 𝓝 x, g y = Q (f y) + b) :
  ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x, g x = Q (f x) + b
```

Select finrank(F) independent columns pointwise, use openness of bounded invertibility, differentiate each actual local affine identity twice on a chart, and use the preceding constructed-frame theorem. This is a target until this whole implementation passes compilation and checks; Section 4's avoidance/spanning/good-set existence remains upstream.

## v3, coordinate-column criterion (before the corollary)

With the same smoothness, source, target, density and germ hypotheses as v2, add
`exists_motion_of_dense_local_motion_of_spanning_coordinate_partials (axes : ι → E)`.
Its hspan premise is the full span of the union of the range of
`fun i ↦ directionalColumn (.inl (axes i)) (f ∘ (chartAt E p).symm) (chartAt E p p)`
and the range of `fun ij : ι × ι ↦ directionalColumn (.inr (axes ij.1, axes ij.2)) (f ∘ (chartAt E p).symm) (chartAt E p p)`.
Conclusion unchanged. Choosing coordinate basis vectors yields exactly first and second coordinate columns. No basis hypothesis is necessary for this sufficient condition. The containing family in v2 is larger, so this follows by monotonicity of span.
