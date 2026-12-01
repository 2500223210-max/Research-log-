# Continuing implementation — exceptional polynomial chains and actual jets

This is a progress checkpoint in active session20261201-1946-e4cbbadd, not the end of the user task. The user explicitly requested continued work until the complete theorem is formalized or they stop it. The previous58-export checkpoint is preserved. This checkpoint adds40 exports, bringing the checked bundle to98.

## Exact new proved scope

`PolynomialDescent.exists_polynomial_descent` (namespace GenericRigidity.Exceptional) gives a finite chain from any nonzero characteristic-zero multivariate polynomial to a nonzero constant. Every step is a nonzero partial derivative; its selected variable has maximal ordinary derivative order among the occurring variables of the chosen target component. Other components may contain higher derivatives. Total polynomial degree strictly decreases and bounds the chain length.

`TotalDerivative` uses the actual Finsupp jet coordinates and jetAt extractor from the unchanged published Jets.Basic/Taylor dependency at87df046f42e62460684752d3eba177b4ca66ab14. Schwarz symmetry proves independence of the list ordering for smooth scalar functions. The finite polynomial chain rule and the coordinate shift produce an actual identity between totalDerivative evaluated on jetAt(s+1) and the Fréchet coordinate derivative of the polynomial evaluated on jetAt(s). The open-domain version assumes only ContDiffOn on an open set. Its local smooth extension is constructed with a bump function, and repeated ordinary derivatives are proved germ-local. No supplied holonomic identity or global extension is assumed.

`AugmentedSymbol` proves joint surjectivity of the scalar differential row and its n prolonged rows from the already proved homogeneous coefficient block. The scalar row kills the top-order block and has one nonzero lower-order direction. That direction may alter the prolonged rows: the proof corrects them by a top-order variation. The finite coefficient-table version retains the common nonzero partial coefficient, and the quotient-kernel dimension is n+1. This is a linear-algebra theorem; its concrete polynomial block identification is being implemented in HighestOrderBlock and is not counted in this98-export checkpoint.

`AvoidanceOpenness` constructs the actual finite Fréchet derivative tower, proves its continuity on compatible chart sources, and obtains positive compact margins against closed fiber sets. A locally finite family of nonempty compact chart blocks has independent positive radii but one common finite derivative order. Closed avoidance is open in strongTopologyAtOrder at that order and hence in strongTopology. A finite-family version is weakly open even on a noncompact source. Continuous observations of the tower are supported by closed preimages. Neither the topology definition nor the theorem's quantifiers are changed. The actual ordinary-coordinate projection, including different finite-dimensional normed models, is in the next JetTower checkpoint.

`PolynomialBadSet.criticalBadFiber R S` is the ordinary closure in the finite order-(s+1) jet fiber of the locus where the lifted R vanishes, the lifted S is nonzero and all actual totalDerivative polynomials vanish. For a chain ending at a nonzero constant, actual smooth jet avoidance on an arbitrary open coordinate domain implies that the initial polynomial is nonzero densely there. Combining with the proved polynomial descent constructs such a finite family for every nonzero R. The chain is selected before quantifying over maps. There is no claim here that the closed fibers have the required dimension or that avoiding maps are dense.

## Validation and correspondence

Lean4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 remain pinned. No lake update was run.

- Required build `lake build GenericRigidity GenericRigidity.GlobalGluing` passed5916 jobs.
- All98 exports were imported and audited with pinned Lean; only propext, Classical.choice, Quot.sound occur. Source hashes and declarations are recorded in checked-sources-stage3.json.
- An isolated project entry with the exact coordinator root plus `public import GenericRigidity.GlobalGluing` passed plain lake build,5916 jobs. The shared root remains coordinator-owned and unchanged.
- Independent same-session, different-author reviews are in independent-avoidance-review.md and independent-total-derivative-bad-set-review.md. Root read the complete descent and augmented-symbol proofs; authors identify their own dependencies. No fabricated external review, automatic Danus admission or full-paper validation is claimed.

## Failed routes and repairs

The first openness implementation used a wrong namespace for the atlas lemma and passed an implicit rangeFactorization parameter explicitly. Both were corrected without changing the statement. The fiber-density integration initially left the chain length implicit and attempted to rewrite the tangent-space-transported manifold derivative as a literal Fréchet derivative. The final proof fixes m and cancels the explicit fromTangentSpace equivalence.

An additional build of the entire imported JetAlgebra bundle began rebuilding unused field-theory dependencies while many default-thread Lean processes were running. It was deliberately interrupted with exit130. The log is retained as build-stage3-aborted-wide.log and is not counted as a passed build. Repeated blocked audit/import attempts were also interrupted. Restricting runtime threads and using one validation process at a time resolved the resource issue. The required narrowed build,98-export audit and actual entry build subsequently passed. Thread limits change no mathematical setting or toolchain version.

## Coordination and continuing obligations

Latest main a0db9da records the resumed coordinator session20261201-2019-bf24bf23. These records were merged unchanged. The coordinator has parallel JetConditions/OrdinaryJets work; both ownership sets are preserved, and the exact jetAt projection here is available for comparison after publication. No other worker's module was edited. Main theorem, CI, root imports and blueprint remain coordinator-owned.

The active next modules are HighestOrderBlock (actual rank n+1), JetTower and ChartBadSet (actual ordinary-jet topology and manifold good-locus density), RegularLevel and RawCriticalDimension (local parametrization and Hausdorff bound before closure), and RankDimension (polynomial parametrizations of the rank-deficient locus). AlgebraicClosureDimension investigates a sufficient condition involving algebraic relations on coordinate projections; constructing those relations for the actual exceptional fibers is a separate unproved obligation.

The remaining central barriers include closed-fiber dimension, dense global avoidance in the specified strong topology, the common metric symbol and Hessian/scalar rank-transfer proofs, and their assembly with the full arbitrary-comparison-map statement. This checkpoint does not assert the full generic rigidity theorem. Work continues.
