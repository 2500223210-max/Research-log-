# Stage 5: the actual closed exceptional fibers

This is an active intermediate checkpoint. The full generic metric rigidity theorem is not yet proved. The manuscript input is commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Lean4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 remain fixed; no lake update occurred.

## Exact checked scope

Eight new implementation modules add46 named declarations to the previous201. The resulting35-module inventory contains247 named top-level declarations. All previous source hashes are unchanged; GlobalGluing imports the eight additions and the coordinator-owned ordinary root already imports GlobalGluing. The root itself is unchanged. checked-sources-stage5.json lists every declaration and exact Git/SHA256 source identity.

FiniteMinorCover chooses n independent high-coordinate columns from the actual surjective symbol block. The selected scalar variable is disjoint from those columns. A finite coordinate equivalence places that scalar in one distinguished slot, these n high variables in n slots and every other jet coordinate in the free block. This is an actual finite cover by nonzero minors, including empty fibers.

JetEliminationChart specializes the selected scalar to one polynomial variable, the remaining free coordinates to polynomial coefficients, and the n selected high variables to zero. Maximality of the chosen derivative order makes R and its partials independent of those high variables; the total derivative equations are affine linear in them. Cramer's rule supplies their rational numerators and common nonzero determinant denominator. The selected partial of R is exactly the derivative of the one-variable specialized polynomial and remains nonzero on the raw locus. Each minor patch therefore satisfies the explicit AlgebraicRationalChart contract from stage4.

ClosedCriticalDimension combines these concrete patches with the proved algebraic coordinate-relation criterion. Its main numerical conclusion is

    dimH (criticalBadFiber R (pderiv (a, alpha) R))
      <= q * choose(n+s+1,n) - (n+1).

Here criticalBadFiber is the ordinary closure of the actual locus R=0, selected partial !=0 and all n total derivatives zero. This is now a bound for that genuine closed fiber, not only the raw regular locus and not an extra closure-dimension hypothesis. The proof retains HasCoordinateRelations at the same bound, allowing source coordinates to be added later. Only maximality within the selected target component is needed. No semialgebraic closure theorem or general stratification is assumed.

FiniteBadFamily selects the whole finite derivative chain and its closed bad union from a nonzero R before quantifying over smooth maps and open coordinate domains. The chain ends at a nonzero constant. Avoidance gives density of R-nonzero source points. A zero-length chain is included.

PolynomialImageRelations proves coordinate relations for finite polynomial images and applies explicit normalized dependence charts to rank-deficient selected jet rows. Every unselected jet coordinate is free. If L=choose(n+s,n), r rows are selected, and the target has d+1 columns, the parameter count is (d+1)(L-r)+(r+1)d. The actual first/second selector has r=n+n(n+1)/2 rows. Under d+2=n(n+1)/2 this is ambient jet dimension minus n+2. This is an upper bound, with no unnecessary equality claim about the rank stratum dimension.

CombinedBadSet takes the union of those rank-deficient jets and the finite closed critical fibers. The union is closed and has coordinate relations, hence Hausdorff dimension, bounded by ambient dimension minus n+1. exists_combined_bad_family fixes that fiber before all maps. Any smooth map avoiding it on an open domain has a dense polynomial-good locus and full first/second derivative rank at every point of that domain. These are consequences for an avoiding map; they do not assert that avoiding maps are dense in the mapping space.

RelationParameterAvoidance proves a separate actual dimension argument: bad parameters are contained in the differentiable recovery image of U times B. HasCoordinateRelations bounds the dimension of U times B, including all source coordinates. Recovery need only invert the parameter on actual bad incidences. If source dimension plus the relation cutoff is less than the parameter dimension, avoiding parameters form a dense set. JetAmbientDimension proves this strict inequality for positive target dimension and ordinary next-jet parameters, without hidden natural-subtraction assumptions. This criterion does not assert the actual bump-family recovery or its strong Whitney continuity.

## Machine validation

The actual project default pinned lake build passed6302 jobs, exit0 (build-stage5.log). The same fixed sources were subjected to247 explicit check/axiom commands by direct pinned Lean with one compiler thread, exit0 (Audit-stage5.lean, axioms-stage5.log). Every transitive axiom list is contained in propext, Classical.choice, Quot.sound. No completed declaration uses sorry, admit or a custom axiom. Sources were rehashed after the build and audit.

The previous published stage4 commit6b73286 passed GitHub Actions run46658094688, verify job142679907198, including imported-project axiom audit and blueprint gates. ci-stage4-confirmation.json records this separately. No subsequent stage5 cloud result is claimed before publication.

## Mathematical and authorship review

The root reread the complete manuscript and checked the closed-fiber, finite-chain, rank-union and parameter statements separately from compiler acceptance. Cross-author notes are independent-combined-bad-set-review.md, frame-author-closed-fiber-review.md and independent-closed-critical-dimension-review.md, with their explicit shared-input authorship disclosures. The finite-dimensional parameter and cardinal arithmetic were also reviewed by the exceptional-symbol author. This is real within-session cross-author checking, not fabricated external Danus fact admission. The three collaborators are the same actual gpt-6.2-astra agents.

The paper obtains closure dimension and density through semialgebraic stratification and jet transversality. This implementation instead proves the required ordinary closure bound through explicit polynomial relations and elimination charts. The generic finite-parameter dimension criterion is proved. Its complete supported/global Whitney application remains unfinished; it must not yet be called an established replacement for transversality in the main theorem.

## Failed routes and repaired issues

FiniteMinorCover first lacked the coefficient import and had untyped dependent binders, then needed an isolated rewrite of a conditional coefficient. JetEliminationChart initially had two dependent-rewrite orientation issues. ClosedCriticalDimension needed an explicit change between RingHom.mapMatrix and Matrix.map before mapping determinants. PolynomialImageRelations needed explicit Sum constructors and a constant motive for Fin.insertNth; failed error-recovery terms were not treated as completed proofs. JetAmbientDimension required noncomputable because its embedding uses Finsupp.single. The cleaned final sources rebuilt successfully. All actual attempt logs remain intact.

A proposed determinant helper was withdrawn before implementation when the latest primary TASK revealed ownership of Local/PencilPolynomial despite the absent prospective file. No foreign file was overwritten. New narrow consumers remain registered separately.

## Continuing work

TranslatedJetAvoidance will verify the explicit affine Taylor-jet recovery, while actual map-jet additivity, supported Taylor families and one-block/global strong approximation stay coordinator-owned. FromCombinedAvoidance will compose the concrete closed fiber with chart cover density, rank and the previously proved global gluing implication. FinitePencilTests is a generic finite-dimensional test extraction helper, not a competing determinant or rational-Hessian construction. These three next-stage files are excluded from the247-declaration manifest.

Remaining full-theorem work includes the actual generic local metric-symbol/Hessian/prolonged-kernel bridge, a common nonzero local rigidity polynomial, supported one-block/global avoidance in the fixed strong topology, and final maximal-target assembly followed by the already specified smaller-target reduction. No quantifier, noncompactness requirement, open density or comparison-map scope is weakened. Runtime remains active.
