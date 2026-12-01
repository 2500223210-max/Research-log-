# Smooth parameter inversion with a moving center

Source SHA256 `3ab479e6f4544d1dae0bc7e3454b87c68a49adfbb49b7134bdbd51a38052982f`. JetEvaluation supplies the affine jet equation. On jets of a fixed polynomial, smoothness in the center follows by iterating the coordinate derivatives of a smooth map. Expanding the varying jet in a finite basis combines these smooth columns with its continuous linear basis coordinates. The inverse translation is the forward translation at the negative center. Subtracting the smooth background jet before inverse translation gives the unique coefficient vector with the prescribed jet. Both inverse identities hold on the whole parameter space for every n, q and s.

Pinned Lean 4.36.0 commands from lean/:

    lake build GenericRigidity.Jets.PolynomialTrivialization
    lake env lean -j1 ../research/20261201-1945-36fe445b/polynomial-trivialization/Audit.lean

Build passed with 5079 jobs. Each of seven public declarations has only the standard three axioms, as recorded in Audit.txt. No placeholders. During development, type inference for the two composition proofs hit the heartbeat limit. Writing their inner maps explicitly and reducing only Function.comp_def resolved the issue without raising the limit.

The coordinator published analogous TaylorTranslation and TaylorPerturbation at 33b5523dc4709e2c9c72c82eea97a9a23e98461c after interface freeze and is developing TaylorIncidence. This adapter stays on our existing polynomial coefficient API. It supplies the smooth inverse map; the dimension of exceptional sets and strong-topology perturbations are outside the result.
