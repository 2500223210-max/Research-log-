# Scalar manifold germ

Frozen source SHA256 3d5891cf248453d6a568e039d1c3d5160fdcdd0804e6b9091716f7cd64c2f9cd. Both frozen signatures passed. The differential of an inverse compatible chart is surjective, so vanishing of the scalar chart differential would contradict the original nonzero manifold differential. The actual metric equality provides all scalar chart derivative products via the coordinator theorem. Continuity at the chart point transports the resulting open ball to a neighborhood of the original point. No assumptions about g beyond smoothness and common pullback are added. This establishes a local regular-point result for the real scalar target; global patching, general q and genericity are separate.

Verification with pinned Lean 4.36.0 from lean/:

    lake build GenericRigidity.Local.ScalarManifold
    lake env lean -j1 ../research/20261201-1945-36fe445b/scalar-manifold/Audit.lean

Target passed with 5269 jobs, without warnings. Both declarations use only propext, Classical.choice and Quot.sound. No proof placeholders. The initial comparison of function composition with lambda notation required an explicit Function.comp_def rewrite under fderiv. build.log and Audit.txt record the completed checks. Independent review of RegularZeroCover appears alongside this handoff.
