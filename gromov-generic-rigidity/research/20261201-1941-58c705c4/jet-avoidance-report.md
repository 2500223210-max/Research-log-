# Closed critical jet sets and density for an avoiding map

PolynomialAvoidance defines the closed set exactly as the closure of the zero/nonzero/total-derivative conditions in the paper. The underlying topology is the standard finite product topology on the real order-(s+1) jet coordinates. The definition is independent of any mapping-space topology.

For an actual globally smooth map on Euclidean coordinates, a chain ending in a nonzero constant and avoidance of its closed critical sets imply density of the first polynomial's nonzero locus on any open source subset. The actual total derivative compatibility is proved through TotalDerivative, not retained as a premise. Applying the newly proved finite polynomial descent constructs a finite closed family for every nonzero polynomial, with at most its total degree many sets. This result is conditional on avoidance by the given map; it does not establish codimension or generic existence of avoiding maps.

The proof reuses Exceptional.subset_closure_nonzero_of_critical_chain from external session 20261201-1946-e4cbbadd at e643240e522e821929661ec245832ed259c046ac. Its entire proof and DenseDerivative dependency were read. They were preserved unchanged by a history-preserving merge and independently rebuilt here with the pins (5093 jobs). The new actual-jet bridge passed pinned lake build (5357 jobs).

A first attempt applied the external fiber-wrapper theorem. Rewriting truncation under the dependent manifold derivative produced a type mismatch between transported tangent spaces. The successful proof applies the underlying critical-chain theorem directly to the evaluated lower jet functions and explicitly uses NormedSpace.fromTangentSpace on the domain and codomain to turn a zero manifold derivative into zero coordinate derivatives. This preserves the conventional derivative definitions. The final signature leaves no artificial compatibility hypothesis.

Remaining steps are the rank of the critical equations, semialgebraic dimension of their closures, generic avoidance in the specified strong Whitney topology, and the chart-local versions. None is marked complete by this module.
