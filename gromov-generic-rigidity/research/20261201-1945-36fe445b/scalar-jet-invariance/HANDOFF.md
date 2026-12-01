# Source chart invariance for primary scalar two-jets

For a source point in two compatible chart domains, their Euclidean-coordinate scalar functions represent the same germ after composing with the transition from the second chart to the first. The proof first identifies the selected jet kernel with simultaneous vanishing of the Fréchet differential and its Fréchet derivative. Coordinate basis extensionality detects both multilinear maps. Smooth germ extension and permutation of primary derivative words cover both orders of a mixed partial.

For a composition f∘t the first derivative near the point equals (Df∘t)∘Dt. Differentiation of this product of operators gives two summands. The first contains Df and the other contains D²f; hence both vanish if the initial scalar two-jet is critical, even when D²t is nonzero. Equality of derivatives of germs transfers the conclusion back to the second coordinate expression. Swapping charts proves the reverse implication. Choosing a covering chart independently at each point then transfers its avoidance to the chart centered at that point. No atlas-wide uniformity, compactness or density is used.

Fixed source SHA256 86c61f4e7deac7be45b1d668a5670aba7f978175e23438301a31667766de2794. The pinned module build completed cleanly (5935 jobs). The source chart criticality equivalence only assumes membership of both charts in the maximal atlas. The cover corollary uses IsManifold for the centered chart. This handoff is an author's self-check.

The independent pinned lake env lean Audit.lean invocation exited successfully. Both public statements use only propext, Classical.choice and Quot.sound. The n=2 arbitrary-chart/centered-chart example and the empty-source, empty-cover example both compiled.
