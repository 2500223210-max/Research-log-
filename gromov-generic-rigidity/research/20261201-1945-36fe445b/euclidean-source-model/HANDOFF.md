# Euclidean source and target witness

Precomposing CanonicalModel.canonicalGraph with the standard coordinate homeomorphism produces a bundled smooth map from EuclideanSpace ℝ (Fin (k+2)) into EuclideanSpace ℝ (Fin (CanonicalModel.dimension k)). sourceCoordinates is a continuous linear equivalence. The first and second rows differentiate the actual map along EuclideanSpace.single on the source. Under the coordinate equivalence each such vector becomes Pi.single with the same label and coefficient. Thus the all-point tangent injectivity and full span wherever all coordinates are nonzero transfer directly. The scalar primary jet is evaluated after expressing the new map in its ordinary coordinate chart; the exact generator label is the inverse target reindexing. This verifies the standard Euclidean witness only.

The fixed input CanonicalModel has SHA256 778ea2687b02f8a1c43a88a82a929fe59d9b4688e5ac29fe1f442b08d3265f24. Build and audit from lean:

    lake build GenericRigidity.Algebra.EuclideanSourceModel
    lake env lean ../research/20261201-1945-36fe445b/euclidean-source-model/Audit.lean

The proof compiled on the first targeted build. The audit includes a k=0 specialization with all derivative rows at the Euclidean all-ones point.
cb141b3088d2df590bb28b534f18a8998c8f70b8804f2b8afcbca776fe7dd1ed  lean/GenericRigidity/Algebra/EuclideanSourceModel.lean
