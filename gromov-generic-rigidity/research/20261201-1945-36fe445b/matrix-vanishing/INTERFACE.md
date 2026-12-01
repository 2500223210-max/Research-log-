# Matrix-vanishing interface v1 before implementation

Namespace GenericRigidity.Jets.Ordinary. X=(Fin n → ℝ). V,W are real normed vector spaces; assume finite dimensionality for source/codomain when needed. θ denotes the row residual function. Use the already compiled SameDerivatives algebra and the scalar_kernel contributor's LocalGerms cutoff and germ-congruence statements. No custom manifold topology. A vector vanishes through order s when its actual scalar observations vanish in every ordered coordinate direction word of length at most s.

```lean
VanishesThrough (s : ℕ) (c : X) (θ : X → V) : Prop :=
  ∀ ℓ : V →L[ℝ] ℝ, SameDerivatives s c (fun x ↦ ℓ (θ x)) (fun _ ↦ 0)
vanishesThrough_congr_germ (h : θ =ᶠ[𝓝 c] θ') :
  VanishesThrough s c θ ↔ VanishesThrough s c θ'
vanishesThrough_clm_apply_on [FiniteDimensional ℝ V]
  (hU : IsOpen U) (hc : c ∈ U) (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U)
  (hz : VanishesThrough s c θ) : VanishesThrough s c (fun x ↦ A x (θ x))
vanishesThrough_clm_apply_iff_on [FiniteDimensional ℝ V] [FiniteDimensional ℝ W]
  (hU : IsOpen U) (hc : c ∈ U) (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U)
  (hi : (A c).IsInvertible) :
  VanishesThrough s c (fun x ↦ A x (θ x)) ↔ VanishesThrough s c θ
vanishesThrough_iff_coordinates_on {ι : Type*} [Fintype ι] {θ : X → ι → ℝ}
  (hU : IsOpen U) (hc : c ∈ U) (hθ : ContDiffOn ℝ ∞ θ U) :
  VanishesThrough s c θ ↔ ∀ i, SameDerivatives s c (fun x ↦ θ x i) (fun _ ↦ 0)
```

Use a basis expansion of each smooth scalar observation of the operator action, with each coefficient a smooth function, then use SameDerivatives.mul_left and SameDerivatives.sum. For the converse shrink the open patch via openness of bounded invertibility and establish smoothness of the actual inverse there. The statement does not require global smoothness of an inverse or fixed constant row multipliers. An additional interface can connect VanishesThrough to multi-index residual coordinates for arbitrary finite-dimensional representations.

## v2 canonical finite jets and row-equivalence application (before implementation)

```lean
vanishesThrough_iff_smoothJetAt_eq_zero_on {θ : X → Fin q → ℝ}
  (hU : IsOpen U) (hc : c ∈ U) (hθ : ContDiffOn ℝ ∞ θ U) :
  VanishesThrough s c θ ↔ smoothJetAt s θ c = 0
vanishesThrough_iff_of_rowChange_germ [FiniteDimensional ℝ V] [FiniteDimensional ℝ W]
  (hU : IsOpen U) (hc : c ∈ U) (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U)
  (hi : (A c).IsInvertible) (he : ψ =ᶠ[𝓝 c] (fun x ↦ A x (θ x))) :
  VanishesThrough s c ψ ↔ VanishesThrough s c θ
smoothJetAt_eq_zero_iff_of_rowChange_germ {θ : X → Fin q → ℝ} {ψ : X → Fin r → ℝ}
  (hU : IsOpen U) (hc : c ∈ U) (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U)
  (hψ : ContDiffOn ℝ ∞ ψ U) (hi : (A c).IsInvertible) (he : ψ =ᶠ[𝓝 c] (fun x ↦ A x (θ x))) :
  smoothJetAt s ψ c = 0 ↔ smoothJetAt s θ c = 0
```

The direct coordinate application derives equality of the zero tests on canonical multi-index jets using the previously proved commutation of smooth coordinate derivatives; no equality of the raw transformed jet vectors is claimed.

## Coordinator compatibility

At main a0db9da the coordinator selected the 58c Finsupp-coordinate jets for the generic proof. This module stays within the independent ordinary-coordinate namespace and establishes a general local variable-row-change theorem on actual scalar observations. The chosen representation can invoke it after identifying its jet zero predicate with the same derivative observations. Only the Ordinary-specific canonical finite-array corollary presently returns smoothJetAt; it asserts no automatic identification of the two jet APIs. Broad jet/graph extensions and pencil work are owned elsewhere.

## Graph-specific index adapter (pre-implementation)

The model-elimination owner represents the row output as a function on Var k ⊕ Unit. Add the general product-space corollary
```lean
vanishesThrough_iff_multiIndex_on {ι : Type*} [Fintype ι] {θ : X → ι → ℝ}
  (hU : IsOpen U) (hc : c ∈ U) (hθ : ContDiffOn ℝ ∞ θ U) :
  VanishesThrough s c θ ↔ ∀ i (α : MultiIndex n s),
    partialWord (directions α) (fun x ↦ θ x i) c = 0
```
