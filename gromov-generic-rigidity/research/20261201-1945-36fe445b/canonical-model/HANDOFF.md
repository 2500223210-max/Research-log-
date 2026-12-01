# Fin-indexed Euclidean graph

The target coordinate enumeration is the finite equivalence supplied by card_component. Relabeling uses the L² linear isometric equivalence piLpCongrLeft. The coordinate jet at all ones is exactly the primary Finsupp generator indexed by the inverse target label, at order k+4. The derivative transports by the chain rule. Differentiating the first-row identity gives the corresponding transport of the second row. Mapping the full span by this surjective linear isometry proves spanning at every point where all coordinates are nonzero, in particular at ones. Injectivity of the manifold derivative holds at every point.

Inputs are EuclideanModel SHA256 1e8b8c24708b359f7e6b5df2795daccaf603d875141db0f1d2c7c0dbc01a4208 and PrimaryModelSpan SHA256 4935d028af7de1d5e253255e1bdc47ec98388ab376396fbc213be352b7a16ac3. The target indexing uses classical choice. The source retains ordinary Pi coordinates. During verification, mvfderiv_eq_fderiv left an explicit identity tangent conversion; unfolding it by definitional equality allowed rewriting with the Fréchet chain rule.

Check from the pinned Lean project:

    lake build GenericRigidity.Algebra.CanonicalModel
    lake env lean ../research/20261201-1945-36fe445b/canonical-model/Audit.lean
Frozen source SHA256 778ea2687b02f8a1c43a88a82a929fe59d9b4688e5ac29fe1f442b08d3265f24. The targeted build and focused audit both exited 0, including the k=0 boundary examples.
