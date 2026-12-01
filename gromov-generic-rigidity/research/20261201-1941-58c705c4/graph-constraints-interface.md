# Graph scalar constraints

Namespace GenericRigidity.Graph. Continue GraphDerivatives in the separately owned module GraphConstraints.
```lean
def pivotMap (k : ℕ) : (Vertical k → ℝ) →ₗ[ℝ] (Vertical k → ℝ)
theorem pivotMap_bijective (k : ℕ) : Function.Bijective (pivotMap k)
def hessianAt (x : Var k → ℝ) (P : Poly k) (i j : Var k) : ℝ
def weighted (x : Var k → ℝ) (H : Var k → Var k → ℝ) : ℝ
theorem eval_operator (x : Var k → ℝ) (P : Poly k) :
  eval x (operator P) = weighted x (hessianAt x P)
```
The pivot row labels are ordinary distinct mixed pairs and all B-i, A-i. The objective is to identify the span of actual Hessian columns at any point with nonzero coordinates with the symmetric forms annihilated by the diagonal and weighted scalar constraints; adding horizontal coordinates freely matches gradients. No assumption of equality of the two systems.
