# Actual ordinary jets, rank deficiency, and algebraic closure bounds

Session 20261201-1946-e4cbbadd remains **active** under the user's instruction to
continue until the whole formalization is complete or they stop it. This is a
checked checkpoint, not completion of the main generic rigidity theorem.

## Checked code and exact mathematical scope

The bundle now imports 27 implementation modules. Fourteen new modules contribute
101 named top-level declarations. The full inventory contains 201 declarations,
including definitions. Stage3's inventory omitted the two attributed declarations
`orthogonalOfDense` and `orthogonalOfDense_apply` in the unchanged Frames source.
They already occurred transitively in audited global-motion proofs. This stage
includes both explicitly. Thus the earlier number 98 was the number actually
listed in that audit, not the complete export count of the old source. The old
logs remain unchanged and this inventory correction is not a mathematical change.

### Ordinary jets and the actual open avoidance set

JetTower identifies the Finsupp ordinary coordinates with evaluations of the
actual finite Fréchet derivative tower. The projection is a continuous linear
map, is surjective by Taylor realization, and has a pointwise holonomic equality.
For arbitrary fixed continuous linear source and target equivalences A and B,
the chart representative is exactly `B ∘ f ∘ e.symm ∘ A.symm`, evaluated at
`A (e x)`. The manifold, target and strong topology retain their original models
and norms; a convenient finite coordinate norm is not silently substituted.

ChartBadSet carries closed-fiber avoidance through any compatible chart and any
open subset of its source. Actual jet smoothness makes the nonzero locus open;
the critical chain makes it dense in that open subset. A covering family gives
an open dense source good locus. ChartAvoidanceSet defines the finite union of
the actual closed critical fibers for each chain and the corresponding set of
maps. This concrete map set is open at the common finite order s+1 and hence in
the strong smooth topology. Compact blocks are locally finite and their positive
tolerances are independent; chain lengths may vary, but derivative orders do
not vary without bound. Mapping-space density is not part of these statements.

### The genuine highest-order rank and the raw critical fiber

HighestOrderBlock computes the derivatives of the actual polynomial total
derivatives. Variation of only the chosen target component at one higher order
kills the scalar row and gives the shared homogeneous coefficient contraction.
The selected nonzero partial supplies a lower-order direction; correcting the
other rows with the high block proves surjectivity of the actual derivative of
`prolongedEquation R`. Its target has dimension n+1. No abstract block identity
is supplied as an extra hypothesis.

RegularFiberDimension constructs a regular-level chart from the analytic
implicit function theorem, then a local Lipschitz parameterization and a
countable cover. RawCriticalDimension applies this to the real equations
R=0, selected partial nonzero, and D_i R=0. It proves the Hausdorff bound
`q * choose(n+s+1,n) - (n+1)` for the **raw** critical fiber, and identifies
its ordinary closure with the previously defined `criticalBadFiber`.
This raw bound is not relabeled as a bound for the closure.

### Rank-deficient ordinary jets and the global analytic implication

MatrixRankDimension covers every deficient r-by-(d+1) matrix by finitely many
polynomial images: choose a redundant column, retain the other d columns and
the d coefficients of its expression in their span. The parameter dimension
is (r+1)d. Free coordinates can be added explicitly.

RankJet embeds this calculation in the actual ordinary-jet fiber. It enumerates
each first derivative and each symmetric second derivative once, with exactly
n+n(n+1)/2 rows. In maximal target q=p−1, writing q=d+1 and p=n(n+1)/2, it proves
that the exceptional dimension plus n+2 is at most the full jet dimension.
No coordinate splitting assumption is handed to the theorem; the split is
constructed by the injective row selector.

RankFrameBridge translates actual ordinary-jet rank to the original manifold
derivative columns spanning F. FromOrdinaryJets then proves one global
`Q : F ≃ₗᵢ[ℝ] F` and b from full jet rank everywhere and genuine local motion
germs on a dense source subset. Charts may vary with the point. The source can
be noncompact or empty and g is any smooth comparison map satisfying the stated
local-germ premise. Producing those local germs from equal pullback metrics
remains a separate local-rigidity task; it is not assumed to be the main target.

### A proved route for controlling ordinary closures

AlgebraicClosureDimension proves a general criterion: if every selection of d+1
coordinates on S satisfies a common nonzero real polynomial relation, then the
ordinary closure of S has Hausdorff dimension at most d. Relations extend across
closure by continuity. The proof inducts on ambient dimension and polynomial
degree, using locally Lipschitz inverse charts on the regular part and a smaller
nonzero partial derivative on the singular part. It also proves subset and
finite-union stability of the relation predicate.

AlgebraicProjectionRelations constructs a generic ultrapower point from absence
of polynomial relations. For a chart with k free scalars, one scalar satisfying
a polynomial with nonzero derivative, and rational output formulas with
nonvanishing denominators, this yields a nonzero polynomial relation among any
k+1 outputs. The argument allows coefficient specialization to drop the degree.
AlgebraicChartDimension composes this result with the closure criterion, including
finite chart covers. CoordinateRelationProducts proves that adding m unrestricted
real coordinates increases the bound by m, using a finite coordinate count and
injective polynomial renaming.

These general algebraic-chart results are proved. The finite concrete minor cover
and rational chart formulas for the actual critical fiber are being written in
FiniteMinorCover and JetEliminationChart. ClosedCriticalDimension will compose
them. Those pending files are deliberately excluded from this source manifest.

## Actual validation

Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 stayed pinned;
no lake update was run.

- `lake build GenericRigidity GenericRigidity.GlobalGluing` passed 6144 jobs.
- Pinned Lean imported and printed the types and transitive axioms of all 201
  listed declarations. Every dependency is in the allowlist propext,
  Classical.choice, Quot.sound. No sorryAx or custom axiom occurs.
- An isolated checkout of coordinator 33b5523dc4709e2c9c72c82eea97a9a23e98461c,
  overlaid only with these exact owned module blobs and bundle, passed plain
  `lake build` through its **unchanged actual project entry**, 6286 jobs.
  That published entry already imports GlobalGluing. All overlay hashes match.
- Exact inputs are in checked-sources-stage4.json and entry-input-stage4.json.
  Source correspondence reviews are separate from compiler evidence. They are
  real same-session, different-author reviews, not invented external approval.

The current ordinary-entry test includes all selected peer bundles and the
coordinator's continuation modules. No unobserved cloud CI result is claimed.
No shared blueprint completion flag is changed by this session.

## Failures, repairs and coordination

The initial implicit-function proof attempted to unfold unexposed implementation
definitions. It was replaced by an explicit ImplicitFunctionData record and its
public coercion/application lemmas. The resulting genuine chart proof compiles.
Other retained failures concern subtype-cardinality normalization, nested subtype
equality, ENNReal casts, polynomial/germ evaluation and field coefficient casts;
none was repaired by weakening a statement or adding an axiom. The product
coordinate proof required explicit embedding types and a dependent-case equality.

One earlier multi-target build was interrupted under resource contention and
remains marked exit130. Serialized builds with bounded runtime threads passed.
Missing mathlib artifacts were copied, without overwriting anything, from a
verified exact pinned source/cache; the imported source hashes were compared.

A refresh exposed independently implemented Exceptional/RegularLevel.lean and
RankDimension.lean on a peer's validation branch despite its stale handoff.
Our unpublished files were renamed RegularFiberDimension and MatrixRankDimension;
the peer files were not overwritten. Latest SESSION/HANDOFF/classified records
and the historical revocation log were read. The three historic withdrawals
concern old literature citation endpoints; no relevant new revocation was found.

## Continuing work

The same three Astra-6.2 agents remain assigned to finite minor covers, concrete
highest-coordinate rational elimination, and the finite-dimensional avoidance
criterion using the proved coordinate-relation bounds. Root is integrating the
actual closed-fiber result and publishing this checkpoint. The coordinator owns
actual Taylor perturbation recovery, compact support, global strong-topology
approximation, target reduction, root/CI and blueprint. The principal local
metric-symbol/Hessian/generic-kernel connections and the complete maximal-target
open-dense rigidity assertion remain material proof obligations.
