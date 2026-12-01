# Graph normal vectors and scalar Hessians

Module GenericRigidity.GraphNormal. Use the standard EuclideanSpace ℝ (Var k ⊕ Vertical k) and the orthogonal complement of the submodule spanned by the actual graph tangent vectors. Define firstVector and secondVector by the gradientAt and hessianAt of coordinatePolynomial, assembled with WithLp.toLp 2. Identify their entries with actual coordinate derivatives through ScalarSmoothJet.coordDeriv_chartEval and smoothHessian_chartEval.
```lean
def normalParam (x : Var k → ℝ) (v : Vertical k → ℝ) : Ambient k
theorem normalParam_iff (x : Var k → ℝ) (w : Ambient k) :
    w ∈ (tangentSpace x)ᗮ ↔ ∃ v, w = normalParam x v
theorem normal_second_inner (x : Var k → ℝ) (v : Vertical k → ℝ) (i j : Var k) :
    inner ℝ (normalParam x v) (secondVector x i j) =
      ∑ a, v a * hessianAt x (verticalPolynomial a) i j
```
The horizontal block of normalParam is −DZᵀv and its vertical block is v. Prove the actual Euclidean orthogonal projection statement using subtraction of tangential components. The resulting set of normal pairings of second derivatives equals the vertical Hessian span at every x, including k=0; at one it is the subspace used by GraphPencil. No genericity assertion is needed.

The implementation also targets graphMap : (Fin n → ℝ) → Ambient k for an explicit coordinate equivalence e, identifies the first and iterated second ambient Fréchet derivatives, proves injectivity and that tangentSpace equals the actual derivative image. graphChristoffel uses horizontal entries of the tangent projection. graphChristoffel_unique expresses uniqueness of the coefficients giving a normal remainder. normalParamEquiv packages the vertical parametrization as a linear equivalence and normal_hessian_range_one identifies the actual all-ones geometric Hessian space with GraphPencil.HessianSpace.
