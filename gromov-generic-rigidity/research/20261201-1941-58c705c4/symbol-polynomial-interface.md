# Principal symbol polynomial interface v1

Owner: root; file `lean/GenericRigidity/Jets/SymbolPolynomial.lean`.
Inputs are the checked MetricSymbol, MetricZeroOrder and GraphPencil modules at
code commit 6b48a4bf22553b5d2850da9a9f2e81b687981bb1, with unchanged Lean/mathlib pins.
The complete Section 1 proof and Section 2 pencil argument of the fixed manuscript
were read before this interface was chosen.

For a relation P in MetricVariable n K, metric jet values m, and an independent
symmetric entry c, define the degree-K covector polynomial with coefficient
eval m (pderiv (c,α) P) at α of order K. Its linear combination with a form b is
the polynomial version of the existing actual metricPrincipalSymbol P m ξ b.
Prove coefficient extraction, evaluation, and the polynomial linear map in b.

The ordinary-map-jet coefficient is exactly
`aeval (metricJetFamily q K) (pderiv (c,α) P)`; evaluation commutes with the metric
jet substitution. A nonzero value of this polynomial makes the principal symbol
nonzero for a dense set of covectors (tested on the chosen coordinate form).
The least-order relation theorem supplies a nonzero such coefficient polynomial
at maximal target dimension. No model-jet witness is assumed to coincide with
the relation-coefficient witness; a later product argument must combine them.

This file proves only the symbol/nonvanishing bridge. The generic pencil kernel,
closed bad-set codimension, Whitney openness/density and full rigidity remain
separate obligations. No theorem is considered compiled until a pinned build and
axiom audit have actually completed.
