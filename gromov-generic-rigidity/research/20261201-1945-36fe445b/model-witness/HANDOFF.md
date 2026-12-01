# Maximal Euclidean witness

Input EuclideanSourceModel SHA256 cb141b3088d2df590bb28b534f18a8998c8f70b8804f2b8afcbca776fe7dd1ed. The arithmetical hypothesis 2 ≤ n supplies k := n−2 and n=k+2 before constructing the bundled graph. Its target bound is n(n+1)/2−1 and lies in the admissible interval. The publicly stated row family contains all n ordinary first directions and all n² ordered second derivative directions. Sending each packed model Hessian row to its actual ordered pair includes the earlier spanning family in the public one. This avoids any symmetry or equality-of-mixed-derivatives assumption. The center is the explicit all-ones Euclidean point, including at n=2. This is a single witness at the maximal target dimension.

Targeted checks from lean:

    lake build GenericRigidity.Algebra.ModelWitness
    lake env lean ../research/20261201-1945-36fe445b/model-witness/Audit.lean
Frozen source SHA256 25074a4d20ccf8a9d0a75c865d6fb7138d952897059bd539bd4af7c941c496ca. Both verification commands exited 0; the targeted build completed 5937 jobs and the focused check includes an explicitly typed two-dimensional witness.
