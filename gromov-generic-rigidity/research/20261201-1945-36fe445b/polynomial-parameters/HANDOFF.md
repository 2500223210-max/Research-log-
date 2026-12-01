# Common polynomial parameter family

The same unshifted polynomial family works simultaneously for every marked point. Recentring translates polynomial variables by c and reads normalized Taylor coordinates. Inversion translates by -c. Bounded total degree ensures agreement of every coefficient, including those outside the parameter array. Joint smoothness follows from the finite primary Taylor expansion. The derivative in the parameter at any fixed center is exactly the resulting continuous linear equivalence. There are no positivity hypotheses on n, q or s.

Frozen source SHA256 `3e071285739d37b695a797a979584a8c4ae46d3772198dea2138fcb63bc4a848`. In addition to the five frozen interface declarations, parameterRecenter and parameterRecenter_cancel expose the inverse formula. During development we corrected the coefficient projection syntax and supplied the finite-dimensional continuous-equivalence import. The exposed equivalence needed a public named recenter map.

Verification with pinned Lean 4.36.0 from lean/:

    lake build GenericRigidity.Jets.PolynomialParameters
    lake env lean -j1 ../research/20261201-1945-36fe445b/polynomial-parameters/Audit.lean

Target passed (5075 jobs); all seven public declarations use only propext, Classical.choice, Quot.sound; no proof placeholders. build.log and Audit.txt record the checks. The affine smooth-background extension was assigned separately to dense_gluing. Compact perturbations and parametric avoidance remain separate project steps.
