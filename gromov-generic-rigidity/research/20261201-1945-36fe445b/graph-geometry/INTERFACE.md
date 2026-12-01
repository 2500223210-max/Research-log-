# Fixed v1 signatures before implementation

Base e31ed878fe9fcc406a344d02ff1ff1c6155f3de1. Namespace GenericRigidity.Algebra.GraphGeometry. Reuse Algebra.ScalarModel.{Var,Poly,A,B,x,L}. k=n−2 may be zero. All derivatives are actual MvPolynomial.pderiv evaluated at the all-ones point in the individual coordinate variables.

```lean
abbrev PairIndex (k : ℕ) := {p : Fin k × Fin k // p.1 < p.2}
abbrev Vertical (k : ℕ) := PairIndex k ⊕ (Fin k ⊕ Fin k)
abbrev Component (k : ℕ) := Var k ⊕ Vertical k
verticalPolynomial : Vertical k → Poly k
graphPolynomial : Component k → Poly k
hessianAtOne (p : Poly k) (row : Var k × Var k) : ℝ
derivativeColumn (p : Poly k) (row : Var k ⊕ (Var k × Var k)) : ℝ
verticalHessians_linearIndependent (k : ℕ) :
  LinearIndependent ℝ (fun c : Vertical k ↦ hessianAtOne (verticalPolynomial c))
graphDerivativeColumns_linearIndependent (k : ℕ) :
  LinearIndependent ℝ (fun c : Component k ↦ derivativeColumn (graphPolynomial c))
finrank_graphDerivativeColumns (k : ℕ) :
  Module.finrank ℝ (Submodule.span ℝ (Set.range
    (fun c : Component k ↦ derivativeColumn (graphPolynomial c)))) = (k+2)*(k+3)/2-1
```

Component rows include both orders of mixed derivatives, and later may be trimmed to upper-triangular/subset rows. Vertical labels are A*x_i*x_j (strictly increasing i,j), B*x_i, A*B*x_i; horizontal labels are the source variables themselves. The rank proof must establish the input from explicit derivative formulas. No generic-jet transfer or proof of intersection over covectors is presumed. Coordinate-jet notation and scalar residual facts use the fixed paper at 98f2a08c, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1.

## v2 before the constraint and restricted-Hessian proof

```lean
graphPolynomial_solves (c : Component k) :
  (∀ v, pderiv v (pderiv v (graphPolynomial c)) = 0) ∧ L (graphPolynomial c) = 0
abbrev HessianRow (k : ℕ) := Var k ⊕ (Vertical k ⊕ Unit)
rowPair : HessianRow k → Var k × Var k
packedHessian (p : Poly k) : HessianRow k → ℝ
hessianConstraints (k : ℕ) : (HessianRow k → ℝ) →ₗ[ℝ] (Var k → ℝ) × ℝ
span_verticalHessians_eq_ker (k : ℕ) :
  Submodule.span ℝ (Set.range (fun c : Vertical k ↦ packedHessian (verticalPolynomial c))) =
    LinearMap.ker (hessianConstraints k)
```

Packed entries record, once each, all diagonals, horizontal mixed pairs, Bi, Ai, and AB. The scalar constraint is exactly 2Σᵢ<ⱼhᵢⱼ−Σᵢh_Ai+h_AB. This is the vertical *ordinary* Hessian span; no claim yet of identification with the normal covariant Hessians of an arbitrary immersion.

## v3 normal-pairing interface before implementation

```lean
normalAtOne (N : Component k → ℝ) : Prop :=
  ∀ i : Var k, ∑ c, N c * derivativeColumn (graphPolynomial c) (.inl i) = 0
normalLift (w : Vertical k → ℝ) : Component k → ℝ
normalLift_normalAtOne (w : Vertical k → ℝ) : normalAtOne (normalLift w)
normalHessianImage_eq_ker (k : ℕ) :
  {H : HessianRow k → ℝ | ∃ N : Component k → ℝ, normalAtOne N ∧
    H = ∑ c, N c • packedHessian (graphPolynomial c)} =
  (LinearMap.ker (hessianConstraints k) : Set (HessianRow k → ℝ))
```

Normality is an explicit Euclidean dot product against each first derivative of the graph. The lift selects its horizontal part as minus the transposed vertical derivative applied to w. Its inner products with the second derivatives are consequently precisely the w-linear combinations of the vertical Hessians. This identifies the explicit tangent-normal pairing in the paper without introducing a connection on general manifolds.

## v4 column-image criterion at the model point

Let a first/second row vector be encoded by `(Var k → ℝ) × (HessianRow k → ℝ)`, with all mixed rows represented once. Before implementation freeze
```lean
packedDerivativeColumn (p : Poly k) :
  (Var k → ℝ) × (HessianRow k → ℝ)
mem_graphDerivativeSpan_iff (g : Var k → ℝ) (H : HessianRow k → ℝ) :
  (g,H) ∈ Submodule.span ℝ (Set.range
    (fun c : Component k ↦ packedDerivativeColumn (graphPolynomial c))) ↔
  H ∈ LinearMap.ker (hessianConstraints k)
```
A nonzero horizontal polynomial column corrects its corresponding gradient component independently without changing Hessian data. This gives the actual fixed-point scalar membership equivalence on arbitrary first/second arrays, beyond annihilation of the graph polynomial coordinates.

## v5 torus and analytic-row bridge before implementation

In the following signatures Data k abbreviates (Var k → ℝ) × (HessianRow k → ℝ). Define the linear map scaleData z by multiplying first rows by zᵢ and second rows by zᵢzⱼ. Define packedDerivativeAt z p by evaluating the actual first/second polynomial derivatives at z. The leading constraint rows are the unscaled pure seconds. The last row is the same mixedConstraint evaluated on the mixed Hessians multiplied by zᵢzⱼ. Thus its last row is the variable-coefficient L. No coefficient matrix is taken constant in x when prolonging it.
```lean
graphColumnMap (z : Var k → ℝ) : (Component k → ℝ) →ₗ[ℝ] Data k
graphConstraintMap (z : Var k → ℝ) : Data k →ₗ[ℝ] (Var k → ℝ) × ℝ
range_graphColumnMap_eq_ker (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) :
  LinearMap.range (graphColumnMap z) = LinearMap.ker (graphConstraintMap z)
```
Under ordinary.graphCoordinates reindexing, expose all-ones first and second derivative coordinatePartial evaluations via MvPolynomial.pderiv_rename.
