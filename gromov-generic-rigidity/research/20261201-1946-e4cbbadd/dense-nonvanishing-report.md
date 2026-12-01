# Good points for one map avoiding exceptional fibers

Source: “Making the good points dense” in paper commit `98f2a08cd9771f65dffec2af562e912dc3ec6385`, blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`. Branch base `b52eb4c8b694dd35e5acd546be7b85e9e52b7b56`. Lean 4.36.0 and mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The module imports the separately reviewed `GenericRigidity.Gluing.DenseDerivative`.

For each x in the open chart U and each open neighborhood W of x, suppose that r₀ vanishes on W ∩ U. At every point of W ∩ U, the zero germ of r₀ has zero manifold derivative. The step assumption forces r₁ to vanish on W ∩ U. Induction gives the same for r_m, contradicting the terminal assumption at x. This proves U ⊆ closure (U ∩ {r₀ ≠ 0}). With U the whole source, the locus is dense; continuity of r₀ gives openness as well. The proof works for m = 0, empty sources or charts, disconnected and noncompact sources. Local constancy of a zero germ suffices to compute its actual derivative. No blanket differentiability assumption is needed. This is a statement for scalar functions on one fixed boundaryless charted source independent of n, q, immersion, metric comparison, or topologies on spaces of maps.

The fiber formulation takes an arbitrary topological fiber J. If the step would fail, the value σ(x) would belong to the critical locus in J by the derivative-compatibility hypothesis. Membership implies membership in its closure in J, contradicting avoidance. This preserves the manuscript's direction of implication and its closure ambient space. The hypotheses require derivative compatibility of the displayed D-coordinates but do not require continuity of σ independently. For application, choose J the order-(s+1) jet fiber; lift the order-s polynomials by forgetting the last derivatives; take σ the actual jet section in the chart. One must still prove the derivative-evaluation identity D_iR_j(j^(s+1)f) = ∂_i(R_j(j^s f)), choose the polynomial descent chain ending at a nonzero constant, and establish avoidance on charts for generic maps. Neither semialgebraic codimension nor density in a mapping space is part of these conclusions.

The global assembly permits a different chain and terminal index on each member of an arbitrary open cover. For x in any covering U_i, the local theorem places x in the closure of that chart's good locus. Monotonicity places it in the closure of their union. Continuity of the initial function on each U_i separately makes each local good locus open in the source, so their union is open. No compatibility, countability or local finiteness is needed for fixed-map density or openness in the source. Local finiteness in the manuscript concerns a later openness assertion about a mapping space.

Final source has Git blob `f524c7bf7da37357c31ab7bc350a46eb7cc4317c` and SHA-256 `e556919462c81e7887b17149d6468ea9a25e6853b99a79aff846c12f70c56034`. The pinned command `lake build GenericRigidity.Exceptional.DenseNonvanishing` succeeded (5091 jobs). A separate import and `#print axioms` for all six theorems returned precisely propext, Classical.choice and Quot.sound for each:

- `subset_closure_nonzero_of_critical_chain`
- `dense_nonzero_of_critical_chain`
- `open_dense_nonzero_of_critical_chain`
- `subset_closure_nonzero_of_fiber_avoidance`
- `dense_iUnion_nonzero_of_critical_chains`
- `isOpen_iUnion_nonzero_on`

The fiber wrapper's first elaboration failed because its conclusion mentions only topology, so typeclass resolution could not infer the chart model when applying the chain theorem. Explicitly passing the same E as in its actual derivative premise resolved this without changing the hypotheses. Author-checked, pending independent statement review.
