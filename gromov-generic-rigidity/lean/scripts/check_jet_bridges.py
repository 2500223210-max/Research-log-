"""Verify the worker declarations in the pinned project build."""
from pathlib import Path
import re
import subprocess

root = Path(__file__).resolve().parents[1]
names = [
    "GenericRigidity.isOpenMap_of_covering_sections",
    "GenericRigidity.isOpen_dense_image_of_covering_sections",
    "GenericRigidity.dist_eq_of_dist_withLp_pair_eq",
    "GenericRigidity.MultiIndex.entry_le_order",
    "GenericRigidity.MultiIndex.exponent_apply",
    "GenericRigidity.MultiIndex.exponent_injective",
    "GenericRigidity.MultiIndex.card_eq_choose",
    "GenericRigidity.MultiIndex.factorial_ne_zero",
    "GenericRigidity.JetCoordinates.truncate_surjective",
    "GenericRigidity.JetCoordinates.coeff_taylorPolynomial",
    "GenericRigidity.JetCoordinates.taylorPolynomial_recovers",
    "GenericRigidity.JetCoordinates.taylorPolynomial_injective",
    "GenericRigidity.JetCoordinates.totalDegree_taylorPolynomial_le",
    "GenericRigidity.JetCoordinates.taylorPolynomial_ofTaylorPolynomial",
    "GenericRigidity.JetCoordinates.finrank_eq",
    "GenericRigidity.Jets.Leibniz.map_splitSum",
    "GenericRigidity.Jets.Leibniz.eval_metricJetPolynomial",
    "GenericRigidity.Jets.Leibniz.coordinateDerivatives_mul",
    "GenericRigidity.Jets.Leibniz.coordinateDerivatives_metric_eq",
    "GenericRigidity.Jets.Leibniz.coordinateDerivatives_inducedMetric_eq",
    "GenericRigidity.scalarGraphWeight_eq_zero_iff",
    "GenericRigidity.SquarefreeGraphMonomial.card_xSupport_le",
    "GenericRigidity.squarefreeGraphMonomial_exponents_iff",
    "GenericRigidity.scalarMonomialWeight_eq_formula",
    "GenericRigidity.scalarMonomialWeight_eq_zero_iff",
    "GenericRigidity.scalarMixedCoefficient_kernel",
    "GenericRigidity.Glue.linearMap_eq_of_agreeOn_spanning_frame",
    "GenericRigidity.Glue.eq_of_eqOn_dense",
    "GenericRigidity.Glue.constant_of_fderiv_eq_zero_on_dense",
    "GenericRigidity.Glue.constantOn_of_fderiv_eq_zero_on_dense",
    "GenericRigidity.Glue.exists_affineOn_of_dense_local_affine",
    "GenericRigidity.isClosed_rankDeficientByMinors",
    "GenericRigidity.gram_det_eq_zero_iff_rank_lt",
    "GenericRigidity.isClosed_rankDeficient",
    "GenericRigidity.isClosed_rankDeficient_preimage",
    "GenericRigidity.isClosed_not_spanning_rows",
    "GenericRigidity.jet_dimension_lt",
    "GenericRigidity.exists_polynomial_relation",
    "GenericRigidity.exists_jet_polynomial_relation",
    "GenericRigidity.exists_least_jet_polynomial_relation",
    "GenericRigidity.dimH_le_of_countable_differentiable_cover",
    "GenericRigidity.isOpen_dense_compl_of_countable_differentiable_cover",
    "GenericRigidity.dimH_image_snd_le_of_countable_differentiable_cover",
    "GenericRigidity.dimH_le_of_countable_differentiableOn_cover",
    "GenericRigidity.dense_avoiding_of_parameter_recovery",
    "GenericRigidity.rank_lt_iff_exists_rankChart",
    "GenericRigidity.rankDeficient_eq_iUnion_range_rankChart",
    "GenericRigidity.contDiff_rankChart",
    "GenericRigidity.finrank_rankChartParameters",
    "GenericRigidity.eq_zero_of_eval_eq_zero_on_basicOpen",
    "GenericRigidity.laurent_ratio_coefficients_eq_zero",
    "GenericRigidity.hessianCovectorProduct_diag",
    "GenericRigidity.weightedHessianEntries_covectorProduct",
    "GenericRigidity.weighted_hessian_decomposition_iff",
    "GenericRigidity.weighted_hessian_recovery",
    "GenericRigidity.hessianGraphWeight_symm",
    "GenericRigidity.hessianGraphWeight_diag",
    "GenericRigidity.hessianGraphWeight_neighbor",
    "GenericRigidity.hessian_graph_recovery",
    "GenericRigidity.Jets.exists_relation_pderiv_ne_zero_in_block",
    "GenericRigidity.Jets.exists_metricJet_highest_relation",
    "GenericRigidity.dimH_prod_univ_le_of_countable_differentiable_cover",
    "GenericRigidity.dimH_rankDeficient_rows_le",
    "GenericRigidity.rankChart_dimension_sub",
    "GenericRigidity.hessianCovectorProduct_eq_zero_of_diag",
    "GenericRigidity.hessianGraphForm_exists_iff",
    "GenericRigidity.hessianGraphForm_injective",
    "GenericRigidity.hessian_graph_pencil_nonzero",
    "GenericRigidity.Jets.coordinatePartials_perm",
    "GenericRigidity.Jets.coordinatePartials_inducedMetric_polynomial_at_zero",
    "GenericRigidity.Jets.coordinatePartials_inducedMetric_eq_metricJet",
    "GenericRigidity.Jets.inducedMetricJet_eq_eval_metricJetFamily",
    "GenericRigidity.Local.DirectionalDerivatives.ofContDiff_second_comm",
    "GenericRigidity.Local.coefficient_eqOn_of_matching",
    "GenericRigidity.Local.exists_translation_of_first_matching",
    "GenericRigidity.Local.preserves_inner_of_metric",
    "GenericRigidity.Local.exists_motion_of_matching",
    "GenericRigidity.Local.differentiableOn_coefficient_of_spanning",
    "GenericRigidity.Local.exists_motion_of_pointwise_matching",
    "GenericRigidity.Local.MetricSymbol.pderiv_linearForm",
    "GenericRigidity.Local.MetricSymbol.polynomialCoordinate_linearForm_pow",
    "GenericRigidity.Local.MetricSymbol.polynomialCoordinate_linearForm_pow_mul",
    "GenericRigidity.Local.MetricSymbol.tensorJet_power_test",
    "GenericRigidity.Local.MetricSymbol.tensorJet_power_succ_test",
    "GenericRigidity.Local.MetricSymbol.principalSymbol_annihilates_hessian",
    "GenericRigidity.Local.MetricSymbol.tensorJet_tangent_test",
    "GenericRigidity.Local.MetricSymbol.principalSymbol_annihilates_tangent",
    "GenericRigidity.Local.MetricSymbol.linearization_annihilates_curve",
    "GenericRigidity.Local.MetricSymbol.linearization_annihilates_metric_variation",
    "GenericRigidity.Local.MetricSymbol.polynomialCoordinate_zero",
    "GenericRigidity.Local.MetricSymbol.principalSymbol_metric_tangent",
    "GenericRigidity.Jets.metricJetFamily_order_zero_injective",
    "GenericRigidity.Jets.exists_maximal_metricJet_highest_relation",
    "GenericRigidity.contDiff_quadraticPerturbation",
    "GenericRigidity.coordinatePartials_quadraticPerturbation_single",
    "GenericRigidity.coordinatePartials_quadraticPerturbation_pair",
    "GenericRigidity.Jets.eval_inducedMetricJet_of_relation",
    "GenericRigidity.Jets.coordinatePartials_eventuallyEq",
    "GenericRigidity.Jets.jetAt_eventuallyEq",
    "GenericRigidity.Jets.inducedMetricJet_eventuallyEq",
    "GenericRigidity.Jets.exists_contDiff_eventuallyEq_of_contDiffOn",
    "GenericRigidity.Jets.inducedMetricJet_eq_eval_metricJetFamily_of_contDiffOn",
    "GenericRigidity.Jets.eval_inducedMetricJet_of_relation_of_contDiffOn",
    "GenericRigidity.Jets.coordinateMetricJet_eq_inducedMetricJet_of_eventuallyEq",
    "GenericRigidity.Jets.eval_coordinateMetricJet_of_isometric_of_contDiffOn",
    "GenericRigidity.Jets.contDiff_coordinatePartials",
    "GenericRigidity.Jets.contDiff_jetAt",
    "GenericRigidity.Jets.contDiffOn_jetAt",
    "GenericRigidity.Jets.contDiff_jetAt_withParameter",
    "GenericRigidity.Local.affineJetFamily_linearIndependent",
    "GenericRigidity.Local.exists_affineJetMatching_of_finrank_ker_le",
    "GenericRigidity.polynomialGraphCombination_hessian",
    "GenericRigidity.polynomial_graph_hessian_span_iff",
    "GenericRigidity.polynomial_graph_hessian_recovery",
    "GenericRigidity.Jets.jetAt_add",
    "GenericRigidity.Jets.jetAt_add_of_contDiffOn",
    "GenericRigidity.Local.contDiff_euclideanMap",
    "GenericRigidity.Local.vectorCoordinatePartials_comp_clm",
    "GenericRigidity.Local.vectorCoordinatePartials_scalar",
    "GenericRigidity.Local.euclideanMap_coordinatePartial_eq",
    "GenericRigidity.Local.jetAt_eq_coordinatePartials",
    "GenericRigidity.Local.span_coordinateDirections",
    "GenericRigidity.Local.euclideanPartials_eq_of_affineJetMatching",
    "GenericRigidity.Local.span_positiveJetEvaluations_of_span_derivatives",
    "GenericRigidity.Local.exists_euclideanPartials_matching_of_residual",
    "GenericRigidity.Local.exists_euclideanMotion_of_residual_chart",
    "GenericRigidity.Local.MetricSymbol.polynomialCoordinate_linearForm_pow_mul_of_firstJet_zero",
    "GenericRigidity.Local.MetricSymbol.principalSymbol_metric_hessian",
    "GenericRigidity.Local.MetricSymbol.exists_affine_pairing_field",
    "GenericRigidity.Local.MetricSymbol.principalSymbol_metric_hessian_at_base",
    "GenericRigidity.Local.MetricSymbol.tangentCovector_tangentFrame_surjective",
    "GenericRigidity.Local.MetricSymbol.exists_tangent_hessian_symbol",
    "GenericRigidity.Local.MetricSymbol.coeff_symbolPolynomial",
    "GenericRigidity.Local.MetricSymbol.eval_symbolPolynomial",
    "GenericRigidity.Local.MetricSymbol.exists_nonzero_metric_symbol"
]
if not names:
    raise SystemExit("No worker Lean declarations were listed")
for n in names:
    if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_'.]*", n):
        raise SystemExit(f"Unexpected declaration name: {n!r}")

audit = root / ".lake" / "WorkerJetBridgesAudit.lean"
audit.parent.mkdir(exist_ok=True)
audit.write_text("import GenericRigidity\n" +
                 "\n".join(f"#check {n}\n#print axioms {n}" for n in names) + "\n")
run = subprocess.run(["lake", "env", "lean", str(audit)], cwd=root,
                     text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
print(run.stdout, end="")
run.check_returncode()
allowed = {"propext", "Classical.choice", "Quot.sound"}
for n in names:
    prefix = re.escape(f"'{n}'")
    m = re.search(prefix + r"\s+depends on axioms:\s*\[([^\]]*)\]", run.stdout)
    if m:
        found = {a.strip() for a in m.group(1).split(",") if a.strip()}
        if found - allowed:
            raise SystemExit(f"{n}: disallowed axioms {sorted(found - allowed)}")
    elif not re.search(prefix + r"\s+does not depend on any axioms", run.stdout):
        raise SystemExit(f"{n}: missing axiom audit output")
print(f"PASS: {len(names)} worker declarations exist and pass the axiom allowlist")
