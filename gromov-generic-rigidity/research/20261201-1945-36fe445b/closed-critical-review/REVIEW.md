# Independent source review of the closed critical fiber

**Result.** At a897bc6968f0e4d8911031181109c26e014457fc the codimension-at-least-(n+1) estimate is proved for the actual ordinary closed next-jet fiber of the paper. The interface supplies algebraic coordinate relations and a Hausdorff dimension inequality. It does not export a countable differentiable parametrization of the closed bad fiber. Its finite-parameter recovery theorem uses a different, sufficient premise.

## From the selected partial to the closed fiber

1. RawCriticalDimension.rawCriticalFiber says lifted R vanishes, the lifted selected derivative is nonzero, and each of the n evaluations of totalDerivative i R is zero. closure_rawCriticalFiber identifies its ordinary topological closure with criticalBadFiber by rfl. TotalDerivative connects the formal total derivative with the real coordinate derivative of R on a smooth jet section. The extra order is s+1.
2. PolynomialDescent chooses an occurring variable (a,α) whose order t is maximal among occurring variables of that component. The concrete ClosedCriticalDimension hypothesis binds w∈R.vars and w.1=a; it does not require t=s or maximality in other components. HighestOrderBlock shows that neither the lifted R nor its differentiated coefficient polynomials depend on order-(t+1) coordinates of this component. Other components can contain higher-order derivatives. At each raw point the coefficient indexed by α in the degree-t symbol is nonzero. Multiplication of that symbol by a linear form has no nonzero kernel in the polynomial domain; its dual contraction is surjective. FiniteMinorCover realizes this contraction by columns of the actual highestShiftMatrix, not the full prolonged matrix with arbitrary columns. Choosing a basis from its spanning columns gives n distinct order-(t+1) pivot coordinates, disjoint from the distinguished order-t scalar.
3. A finite index type of relabelings covers the raw locus by nonzero-minor patches. It need only cover the raw locus; no determinant persists on all closure points. JetEliminationChart specializes the n pivots to zero while preserving the polynomial in the remaining k=D−(n+1) free coordinates and one distinguished scalar. Because the coefficients omit the pivots, each prolonged equation is affine in them; highNumerator_identity is Cramer's polynomial identity and denominators are nonzero precisely on the patch. The derivative of the specialized scalar equation is the selected partial of R, nonzero there.
4. AlgebraicRationalChart describes each point's base coordinates, a simple scalar root, and rational expressions for remaining coordinates. Its b and u go **from** the patch: the structure does not choose smooth forward branches on a k-dimensional Euclidean domain. AlgebraicProjectionRelations proves a common formal polynomial relation for any k+1 coordinate projections by contradiction: absent a relation, nonzero polynomial loci have the finite-intersection property, yielding an ultrafilter where the projected germs are algebraically independent. The simple root gives a nonzero polynomial over the k base generators, and each rational coordinate with nonzero denominator is algebraic over them. The algebraic-independence rank contradiction produces a single nonzero relation on the whole patch for that projection.
5. Products of those relations over finitely many patches are nonzero formal polynomials. Their zero sets are closed by continuity. This is the step permitting minor denominators and the selected partial to vanish on boundary points. AlgebraicClosureDimension then inducts in ambient cardinality and polynomial degree. At regular zeros an inverse-function neighborhood bounds dimension by the projection dropping a nonzero-derivative coordinate; second countability reduces local dimension bounds to a countable union. At singular zeros the relation descends to a nonzero lower degree derivative. This is not an appeal to preservation of Hausdorff dimension under arbitrary closure. The final bound is dimH(criticalBadFiber)≤D−(n+1), D=q*choose(n+s+1,n).
6. FiniteBadFamily chooses the finite descent from the nonzero R before its universal quantifiers over f and the open chart domain. Its terminal polynomial is a nonzero constant. Missing strata give vacuous covers; for constant R the length can be zero, the critical union is empty, and the representing product of zero many relations is 1. CombinedBadSet adds the closed matrix rank defect at the same order; the independent normalized omitted-column charts in PolynomialImageRelations parametrize the deficient rank locus (not the closed critical locus) by actual polynomial maps. They leave all unused jet coefficients free. At maximal target the rank part has ambient-minus-(n+2) as an upper bound and its union uses ambient-minus-(n+1). For n=2 the target d+1 is 2 (d=1), there are five first/second rows, and the two deficits are four for rank and three for the critical bound. With positive q the separate value-plus-first slot embedding gives D≥n+1, so natural subtraction does not spuriously establish strictness.

## Parameter avoidance and remaining interface

CoordinateRelationProducts adds n genuine free source coordinates to the coordinate-relation bound by selecting d+1 constrained coordinates out of any n+d+1. RelationParameterAvoidance consequently proves dimH(U×B)≤n+d for every source subset U, using the actual product norm through a linear equivalence. It takes one recovery function on the ambient source×jet space, differentiable on U×B, and an inverse identity on the bad incidence. Its image need only cover the bad *parameters*. This directly permits an arbitrary small perturbation parameter when n+d is strictly below parameter dimension. The countable cover in the local inverse-function proof above is for a dimension inequality; it is not an exported countable collection of low-dimensional smooth images of B. Finite minor/branch identities on the raw set do not by closure produce such a parametrization either.

Concretely for an actual primary map jet of order r=s+1 on open U, set jet(x,a)=uncurry(jetAt r (f+parameterPolynomial a) x), recover(x,z)=solveParameter r f (Function.curry z,x). To instantiate the fixed generic theorem one must prove DifferentiableOn ℝ recover (U ×ˢ B) with only ContDiffOn ℝ ∞ f U, and recover(x,jet(x,a))=a for x∈U, then identify the coefficient finrank with D. These can be obtained by composing the known smooth inverse recentering with the smooth-on-U background jet and using jetAt_add_parameterPolynomial_on. No stratification witness is needed. At this fixed commit the actual supported family and one-block/strong Whitney density for general q are not established by these modules; the session records a subsequent owner for TranslatedJetAvoidance. A nonzero common R with actual general local rigidity implications remains an independent prerequisite. No discrepancy in the claimed closed-fiber estimate.

## Verification provenance

I inspected source as immutable git blobs, not an independent rebuild. The immutable build-stage5.log ends with a successful 6302-job default build, and the checked-in axioms-stage5.log contains the expected declarations and standard axioms. These are the implementing session's evidence. The fixed commit does not imply an independent current-main integration result. The checked session identifies Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. The source and coordination blob list follows.

| Fixed file | Git blob |
| --- | --- |
| lean/GenericRigidity/Exceptional/PolynomialBadSet.lean | 3fce5a54c48adb2d9a8d3d9e02ad2347e2393a71 |
| lean/GenericRigidity/Exceptional/PolynomialDescent.lean | 2d2fa55389323e9d69d8698fbfde5b2930082a8c |
| lean/GenericRigidity/Exceptional/TotalDerivative.lean | 2bfe998ef77fba3d97dea9d02f717d093ce538bf |
| lean/GenericRigidity/Exceptional/HighestOrderBlock.lean | 8522834626d0e517658baaeb7a5c52fe9de91577 |
| lean/GenericRigidity/Exceptional/AugmentedSymbol.lean | 73f5db69822143528371cacaabb35a3a6fdf0e37 |
| lean/GenericRigidity/Exceptional/PolynomialSymbol.lean | 30e3c648e89fe2cb07237f5d735dd55abca670c4 |
| lean/GenericRigidity/Exceptional/RawCriticalDimension.lean | 2fae38f3cb5c35b6faf2867074aeb124b6acb881 |
| lean/GenericRigidity/Exceptional/FiniteMinorCover.lean | 9744e1b78db37a7856d7e946afd0f9c10e12ff46 |
| lean/GenericRigidity/Exceptional/JetEliminationChart.lean | 268c75e72ad165eb196e674e70329163e5dcdecd |
| lean/GenericRigidity/Exceptional/AlgebraicProjectionRelations.lean | 0ab43e2611f23b89f79afd4b7451f77be64188c5 |
| lean/GenericRigidity/Exceptional/AlgebraicChartDimension.lean | 3a960c80efe4cc28df90b8a1cfa0edb286943203 |
| lean/GenericRigidity/Exceptional/AlgebraicClosureDimension.lean | aa9722536fb2a44c486e61ae89dd2b7ae8b25afb |
| lean/GenericRigidity/Exceptional/ClosedCriticalDimension.lean | c517495864c7a205fbee2aaddb9cbf0d926fe0df |
| lean/GenericRigidity/Exceptional/FiniteBadFamily.lean | 68cbae56ae7fe235fce822c8fe000b38b1d48369 |
| lean/GenericRigidity/Exceptional/ChartAvoidanceSet.lean | ff63157d74dd706aeb2d6a2687cdf2ede0dc418b |
| lean/GenericRigidity/Exceptional/CoordinateRelationProducts.lean | 5d551df8cd7e60631cf93784c8ef3632b26d3b31 |
| lean/GenericRigidity/Exceptional/RankJet.lean | 1f72adff88274dd6a64f43c63473d833a99fb19e |
| lean/GenericRigidity/Exceptional/MatrixRankDimension.lean | f4495c1aa07ee618b897f0627dc9098ba1e63a1c |
| lean/GenericRigidity/Exceptional/PolynomialImageRelations.lean | b581ddeeaee0498b3496afe2a3dcdf6eefb9b9b2 |
| lean/GenericRigidity/Exceptional/CombinedBadSet.lean | 03d6a23bc43a61325544a50b388cb314e0086b48 |
| lean/GenericRigidity/Exceptional/JetAmbientDimension.lean | 1d26e5bc5e6a554cb279998aea13e39b811eb274 |
| lean/GenericRigidity/Exceptional/RelationParameterAvoidance.lean | 85a53a0ea35c5937a4c2b876a83d3084270b00ff |
| danus/workers/20261201-1946-e4cbbadd/SESSION.json | ada1e81310ef889f5912096184c2881f08343ddd |
| danus/workers/20261201-1946-e4cbbadd/TASK.md | a8883d8603f38d4de57b0f569fb49daabb924eb7 |
| danus/workers/20261201-1946-e4cbbadd/HANDOFF.md | 32dc6758e3c7f23097f17b5d8f54f8383dbd4bf3 |
| research/20261201-1946-e4cbbadd/PHASE5.md | e76807648b1585cd64f5a83ff9c5649323d4e53e |
| research/20261201-1946-e4cbbadd/build-stage5.log | cf238511ee8e75019c742a11f9c99d459b62d890 |
| research/20261201-1946-e4cbbadd/axioms-stage5.log | 86fd74a93e8b61c2058e5956109769db71c594fd |
| research/20261201-1946-e4cbbadd/checked-sources-stage5.json | f5a665a379951ff9b6c00b204639b730387c6f08 |
