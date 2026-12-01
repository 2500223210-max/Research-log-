# Model coefficient matrix for the paper's symmetric form pencil

All declarations are in GenericRigidity.Graph. Let e : Var k ≃ Fin n reindex source coordinates, ν : Vertical k ≃ Fin r reindex the vertical graph coordinates and E : Local.PencilIndex r n ≃ Sym2 (Fin n) provide independent symmetric entries. The canonical E will be obtained by the already proved pivot-pair versus complement-pair bijection: first the r pivot pairs, then the n diagonals, and lastly (A,B). This works for empty vertical index types.

```lean
modelPencilBasis (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r) :
  Fin r → Sym2 (Fin n) → ℝ

theorem model_formPencil_kernel (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin r)
    (E : Local.PencilIndex r n ≃ Sym2 (Fin n)) :
    LinearMap.ker (Local.formPencilLinear E (modelPencilBasis e ν)) =
      Submodule.span ℝ (Set.range (modelPencilBasis e ν))
```

Each column a evaluates at (e i,e j) to the actual Hessian at one of verticalPolynomial (ν.symm a). It is also the real Euclidean pairing of the graph's projected normal second derivative with the constant ambient vector normalParam 1 (Pi.single (ν.symm a) 1). Its span recovers HessianSpace k in the ordered graph chart. By Local.ker_formPencilLinear this gives the evaluated universal coefficient matrix kernel. A covector on the coordinate torus yields independent fixed columns via disjointness of the graph Hessian space and the symmetric tangent subspace; a zero determinant implies span membership in each such pencil. Taking their proved intersection gives the stated equality.
