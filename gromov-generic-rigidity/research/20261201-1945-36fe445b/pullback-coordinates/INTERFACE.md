# Pullback coordinates

Use namespace GenericRigidity.Jets.Ordinary, fixed existing pullbackMetric in GenericRigidity, normed source E := Fin n → ℝ, genuine Euclidean target H := EuclideanSpace ℝ (Fin q). Write I := 𝓘(ℝ,E), J := 𝓘(ℝ,H), eᵢ := Pi.single i (1:ℝ). Full target uses PiLp/L², continuous coordinate projections, and PiLp.inner_apply. No project-wide norm/inner instance is changed.

Frozen target signatures (using these mathematical abbreviations):
```lean
theorem pullbackMetric_flat_coordinate (f : C^∞⟮I,E;J,H⟯) (y : E) (i j : Fin n) :
    GenericRigidity.pullbackMetric f y (Pi.single i 1) (Pi.single j 1) =
      smoothMetricCoefficient (fun z a => f z a) i j y
theorem formalMetricJet_pullbackMetric_flat (f : C^∞⟮I,E;J,H⟯) (y : E) (α : MultiIndex n s) (i j : Fin n) :
    formalMetricJet (smoothJetAt (s+1) (fun z a => f z a) y) i j α =
      partialWord (directions α) (fun z => GenericRigidity.pullbackMetric f z (Pi.single i 1) (Pi.single j 1)) y
```

Chart version for [TopologicalSpace M] [ChartedSpace E M] [IsManifold I ∞ M], f : C^∞⟮I,M;J,H⟯, chart center x₀:M, inverse ψ := (chartAt E x₀).symm, chart target U, y∈U. Coordinate vectors in the source tangent space at ψ y are mfderiv I I ψ y eᵢ. Define chart metric row at z by evaluating pullbackMetric f at ψ z on these two pushed vectors. Prove that at every y∈U it equals smoothMetricCoefficient (fun z a => f (ψ z) a) i j y. Then prove its finite derivatives at y agree with the formal polynomial of the actual chart jet, via germ equality and formalMetricJet_smoothJetAt_on. The vector target uses its standard L² structure and source coordinate norms are independent of that choice.

Dependencies: mathlib mvfderiv_eq_fderiv, mvfderiv_comp_apply, smoothness of chart inverse on its target, existing smoothJetAt and finite-polynomial compatibility, and scalar agent's pending LocalGerms finite derivative localization. Source scope e31ed878fe9fcc406a344d02ff1ff1c6155f3de1; no changes to the coordinator's sources.

## Scope correction before implementation

Refreshed main a0db9dac09ea6ec01172ec5395abc9c8d91689c9 registers coordinator 20261201-2019-bf24bf23's theorem_interface for Pullback/Coordinates.lean and Local/MetricVariation.lean. Implement only the above two flat theorems and their needed coordinate/projection bridge. The planned general-chart theorem is reassigned and will not be duplicated in this module. Connecting its resulting actual chart rows to the local ordinary-jet evaluator can use our checked LocalGerms after their coordinate theorem is published and independently inspected. The stage-3 scalar agent confirmed the frozen LocalGerms olean and SHA da8957dad656a7a93737e42347df1a0f51c46ed82d4ed7c0c7622af12f9f24cf. This flat module does not require that dependency.
