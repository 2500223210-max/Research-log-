# Coordinator Taylor adapter

Source SHA-256 `3f50978aa86460d9dbd982306ed3ec493976f4c6cd4a8ce09944b686d99826fd`. The six declarations in INTERFACE.md are implemented. The Taylor value equality is definitional. The two moving-center maps agree by their already-established equalities to the primary jet of the common polynomial. The negative-translation solve formula needs no smoothness hypothesis on the background. There is no separate TaylorRecovery declaration at the fixed coordinator source.

For the compact cutoff family, the chart inverse and the source linear equivalence transport the neighborhood of cutoff agreement to the moving center. The target inverse removes its coordinate change. Jet locality and additivity on the open chart target then identify the true jet with the background jet plus the translated parameter. Both coordinate changes are arbitrary real continuous linear equivalences. Composition with the chart only uses its inverse on the open target.

Fixed coordinator version `33b5523dc4709e2c9c72c82eea97a9a23e98461c`. Review of stage-4 authored claims against the original paper is recorded in STAGE4_PAPER_REVIEW.md. Initial elaboration with dimension notations in section-variable binders produced incomplete declarations; spelling out n and q in the section binders and supplying the explicit Tendsto conversion resolved this. The frozen target compiled without warnings.

Pinned verification commands, run from lean/:

    lake build GenericRigidity.Jets.CoordinatorTaylorAdapter
    lake env lean -j1 ../research/20261201-1945-36fe445b/coordinator-taylor-adapter/Audit.lean

Target passed with 5879 jobs. See build.log and Audit.txt.
