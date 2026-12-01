# One genuine ordinary-jet polynomial for the local scalar criterion

Owner: root, session20261201-1941-58c705c4. Interface version1, draft, not compiled.

Inputs: fixed stage5 metricSymbolCoefficient, actual common-metric symbol and NormalHessian matching; new GenericPencil, GenericElimination, ResidualElimination, JointPolynomial and GraphDimensions. The published PolynomialRank dependency is fixed at d0e87820c7107d3a74c3ec3a73ec9d4941524bf9; no unreviewed remote continuation is used here.

`exists_commonMetricScalarJetPolynomial`: given graph coordinate enumerations e, τ, ν, r=q-n, and a genuine universal metric relation with a surviving order-K coefficient, construct s=max(K+1,D) and a nonzero ordinary-jet polynomial R. Nonvanishing of R(jetAt s F x) implies selectedDet I F x≠0. On any source-open set of such nonzero evaluations, for every smooth G with the same actual coordinate metric, every component of jetAt D G x belongs to span{jetAt D 1 x, jetAt D F x a}. No immersion or genericity is required of G. The model kernel and pencil hypotheses are discharged by the existing graph proofs.

`exists_maximalTargetScalarJetPolynomial`: for each n≥2, take k=n-2,N=n(n+1)/2-1 and instantiate the coordinate enumerations and the already proved positive-order relation. Produce the preceding R without a relation or model hypothesis. D=2+(k+2)=n+2, so D≥3.

Mathematical review boundary: these are the local polynomial conditions in Section3. They do not assert strong-topology genericity, avoidance, dense good points, or the final global theorem. Those remain separate actual obligations.
