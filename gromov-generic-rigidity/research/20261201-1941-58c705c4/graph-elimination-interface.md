# Explicit residual rows for the graph pivot

GenericRigidity.GraphElimination, namespace GenericRigidity.Graph. Use the already bijective vertical pivot minors on the coordinate torus. Define a coefficient selector on torus points as the inverse pivotMapAt applied to the selected Hessian entries. Horizontal coefficients match the gradients after subtracting the vertical contribution. Define the model eliminated second derivative array by subtracting the matching vertical array. Aim for the following concrete identities:
```lean
theorem eliminated_diagonal (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0)
    (H : Var k → Var k → ℝ) (i : Var k) :
    eliminated x H i i = H i i
theorem eliminated_AB (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0)
    (H : Var k → Var k → ℝ) (hs : ∀ i j, H i j = H j i) :
    x (.inr false) * x (.inr true) * eliminated x H (.inr false) (.inr true) = weighted x H
```
For smooth-coordinate prolongation transport variables using e : Var k ≃ Fin n. Derivative-vanishing equivalence should work at any center in the coordinate torus and any finite order d. It will use the open-domain row-change lemma with the reciprocal AB weight, so no smoothness of a nonconstructively chosen matrix inverse has to be assumed.
