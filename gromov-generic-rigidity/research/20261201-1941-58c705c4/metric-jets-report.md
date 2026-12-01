# Metric jet computation, 20261201-1941-58c705c4

## Checked deliverable

Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842, baseline b52eb4c8b694dd35e5acd546be7b85e9e52b7b56. Compared with the Section 1 jet polynomial of the English manuscript at 98f2a08c, LaTeX blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Module `GenericRigidity.Jets.Metric` imports the session's `GenericRigidity.Jets.Taylor`, which imports `Basic`.

For all natural n, q, s and each i, j in Fin n, the metric differentiation multi-index α ranges over order at most s. For each component a, sum over every β+γ=α the weight ∏ₖ choose(βₖ+γₖ, βₖ) times the product of the ordinary derivative coordinates at β+eᵢ and γ+eⱼ. `metricSplit_order_le` proves both indices have order at most s+1. Thus the extension by zero in the implementation always reads an existing input coordinate on the actual summation set.

* `metricJetPoly`, `metricJet` and `eval_metricJetPoly` construct this polynomial over real coordinate variables and prove its evaluation formula.
* `metricJetPoly_comm` and `metricJet_comm` prove symmetry for the polynomial and numerical versions. One may index output by i≤j.
* `metricJetPoly_isHomogeneous` proves homogeneity in degree two, allowing zero polynomials, and `metricJetPoly_totalDegree_le` proves the degree bound for all q including q=0.
* `polynomialCoordinate_mul` proves the full formal ordinary product-derivative formula for arbitrary polynomial inputs using coefficient convolution and the proved factorial identity.
* `metricJet_polynomialMap` identifies the numerical formula on polynomial inputs with the ordinary derivative coordinate at zero of ∑ₐ (∂ᵢfₐ)(∂ⱼfₐ), using formal partial derivatives. `metricJet_taylorPolynomial` identifies the same output for every prescribed input jet using the constructed polynomial realization. Taylor's `partials_at_zero` independently identifies its coefficient accessor with ordered formal differentiation and evaluation.

Ran `lake build GenericRigidity.Jets.Metric`, successful (3457 jobs including cached dependencies). The project produced advisory legacy module-format warnings. Ran `lake env lean` on a scratch audit importing the actual compiled module. All nine principal proof declarations listed above (including both symmetry and degree results) reported exactly propext, Classical.choice, Quot.sound. Initial probe caught an omitted explicit parameter of `isHomogeneous_zero`; the corrected proof compiled. No placeholders, extra axioms or external packages introduced.

## Scope and next bridge

These are fixed-coordinate polynomial identities, valid for any n,q with any codimension and at the origin in the local polynomial model. No source manifold, immersion hypothesis, mapping topology, genericity, quotient, comparison map, or proximity assumption enters. This task does not establish a smooth chain from arbitrary chart maps and their actual Fréchet derivatives to the algebraic model. The next analytic input is an identification of finite smooth coordinate jets with a Taylor model respecting products and first partials through the chosen order. The finite-dimensional polynomial dependence relation, minimal-order symbol and later geometric uses require separate arguments. No independent statement review or Danus fact admission claimed.

## Final symmetric-index checkpoint

`MetricVariable n s := Sym2 (Fin n) × JetIndex n s` represents unordered pairs with repetitions, so no antisymmetric formal relation can occur from duplicating a mixed metric coefficient. `metricJetFamily` descends the polynomial family by `Sym2.lift` using the proved commutativity. `metricJetFamily_mk` evaluates this quotient construction on representatives. `card_metricVariable` proves its cardinality is choose(n+1,2)·choose(n+s,n). Built the final module with `lake build GenericRigidity.Jets.Metric` (4555 jobs, success). Both new theorems passed the same three-axiom audit.

## Module migration and cross-review

The coordinator's integration build exposed a legacy/module-mode import incompatibility. Migrated Metric.lean to module syntax with public imports and exposed public declarations; no mathematical changes. Rebuilt against the migrated Basic/Taylor successfully (4555 jobs, no module-format warnings). Module-mode Metric.lean Git blob: 1791c2a56c410770b4356f6760c0483c4acd5dc3. Taylor now proves actual coordinate partials agree with formal differentiation of polynomial evaluations, and smooth realization; the remaining analytic metric bridge concerns arbitrary smooth inputs.

Cross-reviewed the root-authored PolynomialRelation.lean, initial specialization blob a4a713f6f46ce347d988ca59578dbd5d5a827042, against manuscript Section 1. The ring of variables contains one slot per unordered pair with diagonal, and per multi-index through order s. The source contains N·choose(n+s+1,n) independent coordinate variables, the target has (N+1)·choose(n+s,n) for N=choose(n+1,2)−1. The dimension comparison is exactly s+1>nN, satisfied at s=nN. The transcendence-degree argument yields a nonzero polynomial with zero substitution in the source polynomial ring, strong enough to imply vanishing on every actual evaluation of the formal map. This checks the relation-existence argument. The least-order, positive-order, and nonvanishing-principal-part assertions are outside these declarations. Independent compilation found a simplifier order error in the specialization proof and reported it to the coordinator.

Reviewed corrected root relation blob c257294b80a96039997cf21d8699987f0d2eacbe. The fix rewrites the target cardinality before simplifying product indices. Recompiled an exact copy of this file with four appended axiom audits in module mode: success. Each of exists_polynomial_relation, eval_polynomial_relation, exists_metricJet_relation_of_dimension, and exists_metricJet_relation uses exactly propext, Classical.choice, Quot.sound. All four statements and proofs correspond to the algebraic claims above. This is a cross-worker review of the relation module, not independent review of my Metric module, a review of the full paper, or Danus fact admission.
