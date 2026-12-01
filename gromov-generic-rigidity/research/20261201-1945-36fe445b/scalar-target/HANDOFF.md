# Scalar-target local motion on a regular chart

Frozen source SHA256 a52b6beccfc30dd53249776ac8ed89f76520937949479050ec21ba7fddc934ac. Both theorems in INTERFACE.md are checked. The signed-affine equality holds throughout a positive-radius ball contained in U. Target dimension is exactly one, and df_c≠0 refers only to the reference map. This covers a regular-point local case of the paper's motion conclusion. The paper's general q and extension across critical points require additional arguments.

Pinned Lean 4.36.0 commands from lean/:

    lake build GenericRigidity.Local.ScalarTarget
    lake env lean -j1 ../research/20261201-1945-36fe445b/scalar-target/Audit.lean

Build passed with 5129 jobs, without warnings. Both declarations depend only on propext, Classical.choice and Quot.sound. No proof placeholders. Initial elaboration of literal Set.EqOn on bundled metric sections failed because their type is dependent; pointwise equality on U expresses the intended mathematical condition. The final proof explicitly reduces the manifold derivative to the source's ordinary Fréchet derivative and uses the real inner product.
