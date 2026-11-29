# Audit of the linear Gauss window and the necessary bound

Team 20261129-2050-6f8bf0bb. Author-side attack on gauss-linear-window.md, blob d4518dc9e61727978daf8ad0ff03bc3b0b8a6e65. This is not an independent external review.

**Sector coupling.** The star repair spaces are chosen once on the original pair spaces. When passing to each sector, the proof varies only the additional triangle spaces L on those edges. A fixed L is not assumed to have independently specifiable projections to all three quotient triangles: only each single-sector projection is dominant. Its inverse image of the corresponding full-rank open is dense; the three inverse images meet. No projected triangle repair is prescribed after their intersection. Overlaps with the reserved directions simply lead to a smaller initial pair space, which can be enlarged to its budget. In each sector the repair reconstructs the entire deleted S_i⊗W_i when tensored with both untouched slots, since the repair map surjects separately to each of the e copies of the adjacent slot. This checks the coupling most susceptible to a false interchange of quantifiers.

**Rounding and the lowest levels.** Each length to be approximated is a constant rational-polynomial expression in P=1−√(2/3) times the appropriate *original* Pell slot, even when the distinguished triangle edge meets the compressed slot. The set of all such constants is finite; there is no requirement to approximate a ratio of two unrelated slot sizes. Area errors are O(1) since the two Pell types at fixed level have uniformly comparable sizes. The large-level allowance must be fixed before omitting small exceptions; the text then uses a larger final allowance only by monotonicity and caps it at the full pair. The repair lemma can have e=0; for positive bounded e its denominator d is positive at all sufficiently large levels. Each affected integer-space rank is raw dimension, not fraction of dimension.

**Forest.** Every distinct pair of groups at a common cut belongs to exactly one original cross pair at or above the cut, so the specialized subspaces on different child pairs are independent parameters. A smallest-level active root B that remains present in a four-distinct cut pattern contributes exactly one slot; one of the others must arise in a different root. The dedicated cross-root excess covers such a pair even when the larger root had to be cut many levels. At each originally fixed multidegree a different witnessing specialization is allowed; afterward the desired original generic rank conditions have a common point by finite intersection. Extra coordinates wholly charged to the ideal have bounded total number. I found no change necessary in the main file on these points.

**The true linear coefficient is zero in the necessary bound.** Solving the dimension inequality before the floor gives

    (√(1+(2/3)n²(n²−1))−1)/2
      = n²/√6 − 1/2 − 1/(2√6) + 5/(8√6 n²) + O(n⁻⁴).

The integer upper bound is the floor, carrying an additional bounded oscillation.

**A limitation of the present construction.** Suppose all quadrics on every leaf of dimension h_i are included, and each independent cross-group summand at its first common ancestor receives at least the signed-polynomial threshold density P. This holds for the linear-window tree, because the extra allowance exceeds the unit floor loss. Treat fully charged residual coordinates as additional singleton leaves. The only available normal-Hessian dimensions are then at most

    (1−P) Σ_{i<j}h_i h_j
       = (n²−Σ_i h_i²)/√6 ≤ n²/√6−n/√6.

Thus this architecture cannot cover all r within εn of the necessary bound for ε<1/√6, even before the bounded repairs are counted. This is an obstruction for this witness construction, not a universal lower bound on the gap for general quadratic spaces.

At a fixed J-dimension g=n(n+1)/2−r, the quartic coefficient predicted by the usual generic-quadrics Hilbert-series formula before truncation is binom(n+3,4)−g binom(n+1,2)+binom(g,2)=r(r+1)/2−n²(n²−1)/12. The preceding cubic coefficient is asymptotically positive in the Gauss transition, since g/n²→1/2−1/√6<1/6. Consequently a universal εn obstruction strictly below the necessary bound would produce a degree-four counterexample to the usual Fröberg prediction for generic quadrics, not merely a failure of the present tree. The d+2 result of Boij–Dannetun–Lundqvist explicitly assumes generator degree d>2 and does not settle this case. [Primary paper](https://arxiv.org/abs/2605.03872)
