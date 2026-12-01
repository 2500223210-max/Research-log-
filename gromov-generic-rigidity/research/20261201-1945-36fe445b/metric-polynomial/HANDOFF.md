# Algebraic metric jet expressions — checked stage 1

Source: lean/GenericRigidity/Jets/MetricPolynomial.lean, SHA256 3f8d71afd102ce4dc46037ffaccd468fd02c02d0e3cd648a22f5b69ba0a1f6c7.
Input paper blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1; complete first section and total-derivative use in the global section read.

Implemented the free ordinary-coordinate real polynomial algebra, its actual algebra derivation shifting alpha to alpha+e_i, commuting total derivatives, permutation independence, the symmetric sum defining each metric coefficient, evaluation and one-derivative formulas, the order-raising bound and a polynomial on coordinates of order at most k+1 for each order-k formal metric derivative. Exact renaming recovers the original expression. No factorial is inserted in the ordinary variable shift.

`lake build GenericRigidity.Jets.MetricPolynomial` passed (2881 jobs). It also passed together with the latest foundation modules and all three collaborators in `lake build GenericRigidity GenericRigidity.Complementary` (5894 jobs). Twenty-three named declaration audits are included in the aggregate 88-declaration allowlist audit. Review by the different dense_gluing author is in dense-gluing/REVIEW_METRIC.md.

The complete source remains algebraic: no theorem identifies these expressions with the derivatives of an arbitrary smooth map, proves the quadratic total-degree bound, proves a polynomial relation/minimality, or establishes jet-space genericity. The bounded coordinate subtype has not yet been explicitly identified with OrdinaryJet's coordinates or equipped with Fintype here. The rings of polynomials are not claimed finite-dimensional.

Actual failed compilation paths: a general commutative simplification inside the commutation proof exhausted 200000 heartbeats; an explicit Finsupp addition interchange plus ac_rfl passed. A dependent bounded-order goal was not inferred from a hand-written function application; simplifying the standard coordinatesThrough predicate avoided the inference failure. No axioms or proof placeholders were added. These are compilation repairs, not failed mathematical counterexamples.

Next: identify bounded coordinates with Fin q × MultiIndex n s, prove quadratic degree of each iterated metric coefficient, then establish the analytic evaluation chain rule with the chosen partial-word convention. Ordinary.partialWord puts its head derivative innermost; this module puts it outermost. Formal commutation is proved, but the analytic bridge must justify its own convention.
