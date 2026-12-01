# Integration contracts

Fixed baseline: b52eb4c8b694dd35e5acd546be7b85e9e52b7b56; paper blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1.

Root owns Globalization/GlobalMotion.lean and Globalization.lean. Namespace GenericRigidity.Globalization.

First independent topological bridge, with arbitrary parameter type P and relation R : X → P → Prop:

```lean
theorem exists_global_of_unique_local [PreconnectedSpace X] [Nonempty P]
    (R : X → P → Prop)
    (hex : ∀ x, ∃ p, ∀ᶠ y in 𝓝 x, R y p)
    (huniq : ∀ x p q, (∀ᶠ y in 𝓝 x, R y p) →
      (∀ᶠ y in 𝓝 x, R y q) → p = q) :
    ∃ p, ∀ x, R x p
```

This expresses the final connectedness/gluing step once actual local motions and their uniqueness are established. It neither asserts genericity nor assumes the existence of one global witness. Empty sources are allowed. A specialization will use affine maps on locally affinely spanning images; derivative spanning must be connected to uniqueness by a separate proved lemma.

The main intended coordinate integration theorem combines frame recovery, derivative transport and dense constancy: C3 f,g on an open set U, everywhere spanning first/second derivative columns of f, and actual local affine-isometry equality near dense good points imply actual local affine-isometry equality near every x∈U. No manifold topology or genericity definitions are modified.
