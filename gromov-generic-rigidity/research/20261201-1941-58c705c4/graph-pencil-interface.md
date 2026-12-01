# The model normal Hessian pencil at one

Namespace GenericRigidity.Graph. Define HessianSpace k as the span of hessian at one of verticalPolynomial v. Define symProduct ξ η i j := (ξ i * η j + ξ j * η i) / 2. For symmetric b, target
```lean
theorem model_pencil_intersection (b : Var k → Var k → ℝ)
    (hs : ∀ i j, b i j = b j i) :
    (∀ ξ : Var k → ℝ, (∀ i, ξ i ≠ 0) →
      ∃ η : Var k → ℝ, b - symProduct ξ η ∈ HessianSpace k) ↔ b ∈ HessianSpace k
```
Use GraphConstraints.hessian_span_iff at one, requiring a symmetric array. Elimination of the diagonal determines η_i=b_ii/ξ_i. Compare directions with A-coordinate ±1, keeping ordinary coordinates z and B-coordinate t fixed. The ordinary-ordinary terms cancel; the exact remaining relation is sum_i(d_i/z_i + z_i*d_A) = d_B/t + t*d_A. At z_i=1, t=1,-1,2 recover d_A=d_B=0. Flipping the sign of one ordinary coordinate then forces each d_i=0. The fixed model and all nonzero-coordinate directions are the first scope. Smaller Zariski-open sets and general map jets need independent bridges.

Planned strengthenings in the same module: encode η ↦ ξ⊙η as a linear map, identify the tangent range intersection as zero and compute the rank of the sum as k choose 2 + 3k + 2. For a dense subset of directions, extend the recovered rational scalar identity pointwise on the coordinate torus by continuity. A nonzero real polynomial has dense nonvanishing locus by MvPolynomial.funext_set on every open product box. This supplies an explicit principal-open specialization independently of defining an entire Zariski topology.
