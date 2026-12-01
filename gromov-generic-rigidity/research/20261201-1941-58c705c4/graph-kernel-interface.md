# Numerical kernel at the model jet

The target of GenericRigidity.GraphKernel is the literal equality
```lean
theorem model_kernel_eq_affineJetSpan (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (x : Fin n → ℝ) (ht : x ∈ coordinateTorus e) :
    let d := k+2
    let F := jetAt (2+d) (modelMap e τ) x
    LinearMap.ker (Local.evaluatedProlongation (modelRows e τ) d F).mulVecLin =
      Submodule.span ℝ (Set.range (Local.affineJetFamily F))
```
Every numerical scalar jet at x has a translated Taylor polynomial representative. The map from graph polynomials to ordinary jets is real-linear, and maps the polynomial graph space onto the span of the constant and true component jets. GraphMinorRows supplies the actual model kernel on representatives. No maximal-rank hypothesis on a previously unspecified minor enters this specialization.
