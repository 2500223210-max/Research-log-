# A chart-local motion from one polynomial value

The matrix rank and symbol calculation is used only via the genuine finite-jet theorem for the maximal target. The endpoint quantifies over arbitrary source-model spaces E equipped with an ordinary-coordinate equivalence to real n-tuples, arbitrary charted spaces M, and smooth maps to standard Euclidean space of the maximal dimension N. At a chart center with nonzero jet polynomial, the nonzero locus inside the open chart target is itself open. The scalar recovery conclusion at every point of this smaller set and the selected minor at the center are precisely the jet spans and derivative frame needed by OrdinaryRigidity.

Two externally authored source files were read, including the proofs of the needed bridges.

* Exceptional/TotalDerivative.lean, fixed commit 15ed2eb5d778726e734607acadde9fc5968a54e3, blob 2bfe998ef77fba3d97dea9d02f717d093ce538bf. The open-domain contDiffOn_eval_jetAt proof uses a smooth cutoff extension to a global germ at every point, equality of germs of all ordinary partials, and composition of the smooth finite jet coordinate map with polynomial evaluation. Hence local openness applies to the actual charted map.
* Pullback/Coordinates.lean, fixed commit 33b5523dc4709e2c9c72c82eea97a9a23e98461c, blob 3a3b9d2e1d839dd1ca30af54a27ca41ab0abd710. The chart parametrization chain rule identifies ordinary derivatives with the manifold differential along the parametrization. The Euclidean target's product inner product is the sum of products of the coordinate Fréchet derivatives, using the actual continuous projection to each coordinate. This gives the coefficient equality for f and g in any differentiable tuple parametrization from equality of their standard pullback metrics.

Implementation and dependency checks pending. The claimed endpoint is local at a good point; existence of generic maps with a dense set of good points and passage to one global motion are subsequent steps.

First validation draft frozen with the retained order-D lower bound on s. No local compilation was started; the coordinator is arranging a pinned remote CI build including the prerequisite FiniteJetConditions.

Pre-CI static signature review made the model row selector explicit at the motion consumer. Updated source ca370d5f6eb99796f9fe0a0d6bc580636317a060.

CI2 run 46669257570 at 58474d2d reached this theorem and passed all prerequisites. The sole module error was the ordering of the final obligations from apply: Lean presented scalar jet membership before the subset obligation. Revised source 1ad2808ebd69d3c00c69f163ea2104407f1bd830 proves chart-target containment explicitly and uses exact with a pointwise lambda for the jet spans. The theorem signature and upstream polynomial are unchanged. Awaiting CI3.
