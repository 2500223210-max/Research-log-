# Proposed blueprint links for coordinator review

No blueprint or completion flags are modified by this session. Link only after importing the aggregate and running the pinned build/audit at the actual integration commit.

| Blueprint item | Checked declarations | Exact coverage |
| --- | --- | --- |
| def:jets | Jets.Ordinary.MultiIndex, Jets.Ordinary.OrdinaryJet | Ordinary coordinate array through a common finite order; no metric/immersion conditions |
| lem:realization | Jets.Ordinary.finrank_ordinaryJet, Jets.Ordinary.exists_contDiff_realizing_jet_at | Full coordinate dimension and smooth polynomial realization at any marked Euclidean point and every order of the multi-index |
| lem:relation | Jets.Ordinary.metricJetPolynomial, Jets.Ordinary.rename_metricJetPolynomial | Formal polynomial expression only; analytic identification, quadratic degree bound and existence/minimality of a nonzero relation remain open; do not mark full lemma complete |
| lem:kernel, model part | Algebra.ScalarModel.solutionSpace_eq_span, Algebra.ScalarModel.finrank_solutionSpace_eq_target_succ, Jets.Ordinary.finite_graph_system_iff | Actual model scalar polynomial system, exact N+1 dimension, and finite residual tests on bounded-degree polynomial representatives; the full generic-jet lemma remains open |
| lem:glue | GenericRigidity.exists_motion_of_dense_local_motion_of_spanning_coordinate_partials | Actual global propagation on a preconnected smooth boundaryless manifold, from dense local motion germs and spanning first/second derivatives in the marked charts; no supplied frame assumption |

In particular a completed **model** kernel does not justify a green flag on the whole generic kernel node. Split out a model node if useful. The last gluing theorem allows a finite-dimensional real normed target, so specializing to Euclidean target gives the paper's orthogonal motion. Empty source is handled by the earlier gluing theorem. The eventual avoidance proof must supply the marked-chart spanning premise, or prove coordinate covariance from its own atlas convention.

The additional stage-2 model endpoint is now checked: `Jets.Ordinary.finiteGraphKernelEquiv` and `Jets.Ordinary.finrank_finiteGraphKernel` give an actual linear equivalence from `LinearMap.ker` of the finite residual and its exact N+1 dimension at every center. See STAGE2 and its current 157-declaration axiom audit. The arbitrary-smooth-representative and geometric row-system bridges remain open.
