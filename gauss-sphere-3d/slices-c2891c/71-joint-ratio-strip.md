# Combining the ratio strip and the dual-index shift

Under the analytic estimates and GRH hypotheses of the two inputs, the combined squared-radius exponent is 3985/6437. The six local rules of [the earlier curvature certificate](verify-629-1016.py) and the single ratio-strip rule suffice. The two parameterizations agree: Q=R^u, A=R^v, squared radius X=R², s=u−2ρ, k=2+2v−2u, b=v+k+s−u. Both definitions of g agree since (3s+k−2u)/2=(k+s)/2−2ρ. For the ratio strip the endpoint substitutions are d=2g, e=4g, a=2p; the inner dyad monotonicity verified in the source is unchanged. Each rule is an alternative estimate on the same outer block so no matching of incompatible inner decompositions is required.

The neighboring team's sources under parallel-bb794c are [the neighboring ratio-strip argument](../parallel-bb794c/ratio-strip-spacing.md) (Git blob 2ca745eeebf53bb3cf40b91d5d7f9a193f6986ce) and [its exact coverage code](../parallel-bb794c/verify-strip-cover.py) (Git blob 368d8b4152e45a06643ff55e3bb4e71ff16a399f). The local stdlib [certificate](verify-3985-6437.py) includes the upstream common and standing constraints together with its tests and runs independently.

At the old 629/1016 contact the ratio-strip rule's largest left side is −1/127. At the old 257/415 contact the dual-index shift's largest left side is −13/830 (and the unmerged terminal gives −11/415). The combined contact is ρ=1533/6437, (u,v)=(4382/6437,658/6437). The active left sides, required to be nonpositive in three separate rules, are

* I: u/2−v−ρ.
* Dual-index shift with first correction: −10u+21v+28−98ρ.
* Ratio strip: (−741u+1330v+1876)/5−1266ρ.

All other rules at this point already have a strictly positive constraint. Reducing ρ by any sufficiently small positive number while keeping this point fixed makes each of the three tight left sides positive. Exact half-plane clipping verifies coverage at equality. The rule sets are closed and finite in number; a missed point even on the boundary would leave a relatively open piece of the full-dimensional triangle, which has positive area. Thus discarding zero-area pieces cannot affect the coverage conclusion. The same argument applies when a clipping line passes exactly through a vertex or coincides with an edge.

The local six-rule certificate used Git blob acbcef55bd369019ea70dcb1c5c8198222bab198. The common and standing strip constraints were additionally checked against the neighboring [p-adic coverage script](../parallel-bb794c/verify-padic-cover.py), Git blob 9accbf5940151dc4e83907d9327b96f3cc45850a. The two elementary front-end bounds are audited separately in [block I](68-sharp-front-first-block.md) and [block II](70-sharp-front-second-block.md). These checks use the actual closed ball, including its full surface layer.

The simple Bourgain U rule, $v/2\le\rho$ and $[26(1+v)+29u]/194\le\rho$, misses the new contact by $7073/624389$. At the distinct point $(10/17,1/17)$ it covers beyond the [six-rule shift-length obstruction](66-pointwise-route-audit.md). Thus the latter concerns the specified six-rule configuration only. The pointwise bound remains conditional on the analytic inputs of both project drafts.
