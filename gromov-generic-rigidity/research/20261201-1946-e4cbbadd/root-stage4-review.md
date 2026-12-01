# Root mathematical correspondence review — stage4

The root author read the complete fixed manuscript, including the full Section4 proof and its first/second derivative prerequisites. This record separates source correspondence from the successful compiler/audit checks.

Independent review of MatrixRankDimension and RankJet: a deficient r-by-(d+1) matrix has one column in the span of the others, so finite polynomial parametrizations have (r+1)d parameters. The selected ordinary coordinates are genuinely independent slots, including all first derivatives and each symmetric second multi-index once. In maximal target d+2=p=n(n+1)/2, the deficit is n+p-d=n+2. Natural subtraction is used only with an explicit injective coordinate selection and the cardinal bound; no lower rank stratum is omitted. Equality of the bound is not claimed.

Independent review of RankFrameBridge and FromOrdinaryJets: the endpoint A(e(x)) and representative B∘f∘e⁻¹∘A⁻¹ agree with JetTower. Each selected column is an actual first/second Fréchet derivative vector transformed by B. Full row span transfers back under B's linear equivalence. The global result still assumes dense genuine local affine-isometry germs; g is arbitrary smooth, the source need only be preconnected, and no compactness is introduced. This is the final analytic propagation step, not the local-metric or genericity theorem.

Independent review of the algebraic-chart closure composition: the relation on each chosen output tuple is common to every point in that chart, not point-dependent. Nonvanishing scalar derivative prevents the specialized scalar polynomial from being zero. Finite chart unions preserve a nonzero relation by products in the real polynomial domain. The criterion controls ordinary closure directly and therefore does not assume semialgebraic dimension preservation. Its application to the actual critical fiber remains an excluded next-stage construction.

Root authored ChartBadSet, ChartAvoidanceSet and CoordinateRelationProducts. Their cross-author reviews are in independent-chart-bad-set-review.md and independent-coordinate-relation-products-review.md; root does not describe those self-authored components as independent review. Other real author-distinct reviews cover actual highest-order rank, raw level dimension, generic algebraic germs and the closure criterion. These are same-session checks, not an external referee or Danus fact admission.

Frozen inputs:

- gromov-generic-rigidity/lean/GenericRigidity/Gluing/DenseDerivative.lean: 605d4992d2d6d4595eab81b88c9df993919e6db350630ad5be47a4236913b892
- gromov-generic-rigidity/lean/GenericRigidity/Gluing/DerivativeTransport.lean: 923dd1ed09ccd5f4dc7159311edf585874612f7f3d5e9da3e44ba05aac298fb3
- gromov-generic-rigidity/lean/GenericRigidity/Gluing/Frames.lean: c4cf5abf100a8d6510e79bfe440e071ba805e792365097ed2b2acdbfef0f5533
- gromov-generic-rigidity/lean/GenericRigidity/Gluing/LocalToGlobal.lean: 523a252ca6e223082fdeb8f509ebfd83caa44bfbd113eaa676fbc09f1d9fad4f
- gromov-generic-rigidity/lean/GenericRigidity/Gluing/ManifoldFrames.lean: 30eac52fa919a061e13861fb4654e263a52188ee73847a8a33bbda8060caee46
- gromov-generic-rigidity/lean/GenericRigidity/Gluing/GlobalMotion.lean: 6eb592e210ae8a385222e8f084f895b1d1ed0bff15a596277234392e076e4a26
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/PolynomialSymbol.lean: b0e223b45252d4486fab46dbf38ca70d79b5b0579564d40a59c7b3b865c52079
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/DenseNonvanishing.lean: e556919462c81e7887b17149d6468ea9a25e6853b99a79aff846c12f70c56034
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/PolynomialDescent.lean: 7e8959f3b469f858c39ac214ec29a003f23f3a561bbfbccce7f438a459c617a2
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/TotalDerivative.lean: be4a762d0c99979a50e7bbc6198b6a98d72a911eefbc51fbffe084e18a32951b
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/AugmentedSymbol.lean: 8c2e27eed05798d4629c58d7fc236b7d3676532e8205c0228037baa8f43c25e9
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/AvoidanceOpenness.lean: 4be3c49a3695caeb0b76568578a5633341a146bea3d22d11fa1d125c807c2134
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/PolynomialBadSet.lean: 5821a479cb8d31c78fad38f3f93e55f0a19307d8b026711810509414e22a2c16
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/JetTower.lean: 4bcb172e27425ccc2d5c1c07d4be08440b01fafb024df10880a85cc1529b69b5
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/HighestOrderBlock.lean: 6a43f3191fd759919aee40e4fc3e16ad9dd3b492951efe94d9579f064a12f666
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/ChartBadSet.lean: c3f68ceb0f1be1590d613d59fd1374a484081421175ca146ef391ce250fff48f
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/ChartAvoidanceSet.lean: 22b384a0cf29455e0bb999003d7ee59e4917af0a43d270853396d8d6e4deef51
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/RegularFiberDimension.lean: 527bd5c20f73996b4c30c7096ecaf0c7fda181db19bb532d29d0a6498ad35f51
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/RawCriticalDimension.lean: 52c01313b6e876526f0b441ddc7ea4227a76513e3b54e8f903b41b59e79236fb
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/MatrixRankDimension.lean: ddf69e379da65dd8d4c824703e84a35fe6a5538fe832112be00d2d9e0384dbec
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/RankJet.lean: 3834b7d9fdcde7b5ab17abd0827e22b99236e04074027491173a26bb39f386dd
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/RankFrameBridge.lean: eab730aa636246ce758bf60d51bf156a7e6ba8287d356e0bad057d291e715606
- gromov-generic-rigidity/lean/GenericRigidity/Gluing/FromOrdinaryJets.lean: d8ab8e458a3262f330364416bab19a077a8d9ee4b17988ab4a8bdae95e378914
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/AlgebraicClosureDimension.lean: 96ec077580de64b7f54e1e1e6842798f1c3f65b8032750a025315eaf01942289
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/AlgebraicProjectionRelations.lean: b123d622301f991c325b7374087550d06df6aa89a22accad12a45a624bb9866e
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/AlgebraicChartDimension.lean: ecf302ce15eb58a84e5018c945fbd960867d468f5b08114968b00f4bb0dbc975
- gromov-generic-rigidity/lean/GenericRigidity/Exceptional/CoordinateRelationProducts.lean: 7c5b3717b7525c4c0af88c5a8a8fefb68118dbdd09e1a11f2316f2423442332e
