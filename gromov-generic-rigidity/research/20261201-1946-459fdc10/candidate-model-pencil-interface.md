# Interface from the candidate pencil to the intrinsic model

Uncompiled interface, fixed candidate 9cca913d9dd1c596c95d94d8c0974304c0f55bcf. The owner's three local CI repairs in that revision adjust the complement predicate, derivative-word length, scalar aeval/eval, and entries and vanishing predicates of the prolonged system. Their hypotheses and conclusions are unchanged. The 71d patch applies only to its own base.

| Source | Candidate Git blob |
|---|---|
| Local/GraphPencil, graph_finite_pencil_model | 666226671055712fc115617ab8953edd70e64de9 |
| Local/HessianSymbol, hessianGraphWeight | 01726d0fa55d0c8e7f54d11f2297181823b51774 |
| Local/HessianModelDimension | 89fd1c5f2bc953ffe5dc260d02250fc3496e74b6 |
| Local/HessianPencil, appended-row determinant | 2793d800d3f89be5e2cf72e640b07219a551eba6 |
| Local/MetricPencil, symmetric rows | 3ad2f66715ff5b2b39914da4592d5eba42f2846a |
| Local/JetPivotPolynomial | a31b63f142a89d495b11042566796c0d20757c91 |
| Local/PrescribedSecondJet, horizontalModelJet | 6152014326b119c04da0af121bd89ce8ba48d9ee |

Fixed own sources are GraphNormalCoordinates af1b255c969f6761c3a8bf1f8ce0dbca8ed06c1c, SymmetricPencilCoordinates 7014b947c3023c9c443d09edb18dba832fe889e2, CommonSymbolRecovery ccd40ddac4f448fece53df7317bb36480c922d4a, GraphPencil 5af45083336cc853548efd9cfdcdb4b766f4c929 and GraphConstraints 8a74868967cd76f1a3256b04363b9b68031329d6. The following proposed signatures use namespace GenericRigidity.LocalRigidity, with GenericRigidity and GenericRigidity.Local.MetricSymbol open.

~~~lean
theorem graphModel_normalSpace_eq_candidate (k : ℕ) :
    coordinateNormalHessianSpace (euclideanGraphModel k) (graphOne k) =
      (hessianGraphNormalSpace (K := ℝ) k).comap
        (graphTensorEquiv (Jets.Ordinary.graphCoordinates k).symm).toLinearMap

theorem hasSeparatingHessianPencils_graphModel (k : ℕ) :
    HasSeparatingHessianPencils (euclideanGraphModel k) (graphOne k)
~~~

The reusable input is graph_finite_pencil_model, allowing a chosen enumeration and basis. The outer exists_maximalTarget_pivotPencilChart returns a parameter polynomial tested on the different horizontalModelJet. Its nonvanishing at the actual graphOne is not immediate. For the first proposed statement both graph coordinate types reduce to Fin k ⊕ Bool. The underlying ordered array of graphTensorEquiv with the displayed enumeration is graphHessianReadback. On symmetric arrays the candidate weightedHessianEntries hessianGraphWeight b is twice Graph.weighted 1 b. Two distinct finite indices have weight 2 on both orderings, the false/finite pairs weight -1 on both, and the two distinct Boolean orderings weight 1. The remaining weights vanish. Apply the existing intrinsic model space identity and Graph.hessian_span_iff at the all-ones mark.

For the second statement, use the product of coordinates and graphCoordinatePencil_codim_one. Choose a basis B of the candidate normal space. Put A = metricPencilRows rows columns (graphNormalBasisEntries e B), with e as just specified. Take Δ b = hessianPencilDeterminant A (fun j => b (columns j)) directly on independent symmetric entries. Basis expansion and the coordinate evaluation formula for tangent products put every pencil member in the span of the evaluated rows of A, at every covector. Hence its appended determinant vanishes, by eval_hessianPencilDeterminant and hessianPencilMatrix_det_ne_zero_iff, even where rank drops. A factor 2 in the tangent normalization leaves the span unchanged.

The existential H exported by graph_finite_pencil_model can be identified with the intrinsic coordinate normal space: every constant basis row lies in H because appending a repeated row has zero determinant for all covectors. The equality of dimensions proved there gives the reverse inclusion. This gives Δ b = 0 → b lies in the intrinsic normal space, and retains the actual appended determinant witness at all ones for any later coefficient-minor consumer. Empty basis k=0 is included.

The two branches have distinct implementations at module path GenericRigidity.Local.HessianPencil (own 5fe4ff8ac90b47c1d3af9f25130f6fe3ead15bc6, candidate 2793d800d3f89be5e2cf72e640b07219a551eba6). Joint import requires owner coordination. An own-branch proof may instead use Local/PencilPolynomial e48560d60d0437f30a70d635e6dfdd8c5277672e and its test-column determinant Local.formPencilLinear, with Graph.iInf_pencil_eq and the same tangent-scaling identification. A second independent route is clearing Graph.pencilEquation with an explicit polynomial and proving its specialization vanishes everywhere on the pencil, including all coordinate hyperplanes. The orthogonality agent owns the implementation of GraphPencilSeparation. This note adds no code.
