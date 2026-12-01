# FromCombinedAvoidance v1

Inputs: ordinary Euclidean coordinate isomorphisms A,B; ChartTest family c with locally finite carriers; chart portions Uᵢ open, contained in carriers, covering M. combinedChartAvoidance hs A B c r m requires genuine s+1 jets to avoid combinedBadFiber hs (r i) (m i) on every carrier. chartPolynomialGood A B c U R f is the union of Uᵢ intersected with the nonvanishing chart tests for Rᵢ on the actual s-jet.

Finite-order and full strong openness apply to the combined avoidance set. At each member, nonzero terminal constants give an open dense chartPolynomialGood for the initial polynomials, and avoidance of the rank summand gives ordinary rank everywhere. Preconnected M and affine-isometry germs of f,g on chartPolynomialGood suffice for one global Q,b. The existential theorem chooses all chart chains from arbitrary nonzero Rᵢ before f or g; only finitely many descent steps per chart, with length at most totalDegree(Rᵢ). No mapping-space density hypothesis or conclusion, no full rank/good-locus density assumption.

Inputs frozen at ChartAvoidanceSet 22b384a0cf29455e0bb999003d7ee59e4917af0a43d270853396d8d6e4deef51, FiniteBadFamily 5fec438c35bd01562fb9c8db2cb57a4b573217994c7c01e4286c6ce2a43c0b7d, CombinedBadSet 112f7e34da497e93c02d67acf76cacd466fe979a7d987b2f1e3167e45739bc67, FromOrdinaryJets d8ab8e458a3262f330364416bab19a077a8d9ee4b17988ab4a8bdae95e378914.

## v2 same-chain incidence input

exists_open_combinedChartAvoidance_with_relations_global_motion takes, in addition, htarget : d+2=n*(n+1)/2. It returns m,r and terminal scalars a once. For every i it records mᵢ≤totalDegree Rᵢ, rᵢ0=Rᵢ, aᵢ≠0, rᵢ(mᵢ)=C aᵢ, and HasCoordinateRelations (card(Fin(d+1)×JetIndex n (s+1))−(n+1)) (combinedBadFiber hs (r i) (m i)). It records strong openness, open/dense source good points and conditional global motion for exactly these m,r. The first existential theorem remains usable without the maximal-target equality.
