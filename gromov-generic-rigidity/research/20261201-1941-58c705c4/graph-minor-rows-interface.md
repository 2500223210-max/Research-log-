# Linking the graph's actual selected rows to the general eliminated jet

Module GenericRigidity.GraphMinorRows, namespace GenericRigidity.Graph. Let e : Var k ≃ Fin n reindex the source and τ : (Var k ⊕ Vertical k) ≃ Fin q reindex the target. The graph map has component a given by chartEval e (coordinatePolynomial (τ.symm a)). Selected rows are an embedding
```lean
modelRows (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q) :
  Fin q ↪ GenericRigidity.Local.DerivativeRow n
```
carrying horizontal i to Sum.inl (e i) and each vertical label v to Sum.inr (Sym2.mk (e (pivotRow v).1) (e (pivotRow v).2)). Its complement is equivalent to Var k ⊕ Unit; in the first branch i labels (i,i), in the second branch Unit labels (A,B). At a coordinate-torus point this submatrix is nonsingular. Target the equality of the general eliminatedOnMaps for each complementary row and Graph.eliminated evaluated at that row; combine the existing determinant-cleared polynomial prolonged matrix, scalar-model kernel and genuine smooth finite jet. The independence data are actual graph rows, including k=0.
