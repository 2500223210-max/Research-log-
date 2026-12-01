# Primary pullback adapter

Source SHA-256 `b9c8b6460eb06fda67b15a052e42808796bc68d4d93877bae0db0fe95866632f`. All three frozen statements were implemented, including comparison across Euclidean targets of unequal dimension. The proof computes the genuine primary coordinate derivatives of each pullback row at each marked point. The metric entries arise from order s+1 map jets. General manifold charts remain the coordinator's separate work.

Pinned Lean 4.36.0 commands, run from lean/:

    lake build GenericRigidity.Jets.PrimaryPullback
    lake env lean -j1 ../research/20261201-1945-36fe445b/primary-pullback/Audit.lean

Target build passed first attempt with 5357 jobs. All three declarations depend only on propext, Classical.choice and Quot.sound. No proof placeholders. See build.log and Audit.txt. Independent source review of the model kernel is in REVIEW_PRIMARY_MODEL_KERNEL.md.
