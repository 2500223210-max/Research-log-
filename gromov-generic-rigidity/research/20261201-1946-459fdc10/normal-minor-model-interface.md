# The target-minor polynomial on the marked graph model

Use NormalMinorCoordinates blob 6a967e1f5840c686c2c7169796e4c5b983203859, GraphNormalCoordinates af1b255c969f6761c3a8bf1f8ce0dbca8ed06c1c, ModelPivot 5df4d93b74dfd636fe64e6443766cce569058e39, KernelChartCoordinates 2aa75b0d345d2d2462b01a57d3a36f6ac35100b5 and published primary GraphNormal 5b3f3259a7665416ae7bcbf5a82061b590531127 at 37fbd3ce7daf313caaaa9b0e2ea2764056ac598a.

Let R(k)=Fintype.card (Graph.Vertical k), n=k+2, q=GraphRows.modelTarget k and D=k+4. The exact partition graphNormalMinorEquiv k : Fin (k+2) ⊕ Fin (Fintype.card (Graph.Vertical k)) ≃ Fin (GraphRows.modelTarget k) is ((Jets.Ordinary.graphCoordinates k).symm.sumCongr (Fintype.equivFin (Graph.Vertical k)).symm).trans (GraphRows.componentEquiv k). The marked ordinary tuple is GraphRows.primaryModelJet k, which is rawEuclideanJet D (euclideanGraphModel k) (graphOne k) by the published same-model equality.

Specialize the true horizontal graph identity to prove
  eval (Function.uncurry (GraphRows.primaryModelJet k)) (normalMinorTangentDet (s := k+4) (by omega) (graphNormalMinorEquiv k)) = 1
and
  evalMatrix (normalMinorHessianRows (s := k+4) (by omega) (graphNormalMinorEquiv k)) (Function.uncurry (GraphRows.primaryModelJet k)) = (basisHessianRows (graphNormalMinorEquiv k) (euclideanGraphModel k) (graphOne k)).submatrix Sum.inr id.
Identify a selected row indexed by the enumeration of a genuine vertical coordinate v explicitly with the ordinary Hessian of Graph.verticalPolynomial v at all ones, via graphHessianReadback. Conclude the span of those evaluated rows at this same jet is the comap under graphHessianReadback of Graph.HessianSpace k. The index R(0) is zero; the result includes the determinant-one chart of the true two-dimensional graph, with no vertical generators. Formal generic-pencilling and generic rank transfer remain separate.
