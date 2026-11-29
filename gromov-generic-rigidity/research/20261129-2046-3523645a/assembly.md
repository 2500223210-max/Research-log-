# Recovering orthogonality from the scalar equation itself

Session 20261129-2046-3523645a. Author derivation, pending independent review. The baseline is `../20261129-2000-f4ae3762/proof.md`, Git blob `8fc55a4f78a060f16de973c231084ec632401a3c`. Its `affine.md` had already reduced nested normal spans to a scalar Hessian equation, and used a further generic metric-jet test to recover orthogonality after affine rigidity. The elementary implication below removes the further test. The companion `nested.md` supplies the scalar rigidity hypothesis by a different, finite linear calculation.

## Scalar rigidity implies orthogonality on the same graph

Work on a connected coordinate neighborhood in which the immersion is the graph
\(f(x)=(x,F^1(x),\ldots,F^r(x))\) in orthonormal ambient coordinates. Suppose its component Hessians \(H_a=\operatorname{Hess}F^a\) are independent everywhere and have the following property on germs throughout the neighborhood. Every smooth scalar solution to
\[
  \operatorname{Hess}u\in\operatorname{span}\{H_1,\ldots,H_r\}
\]
is locally a constant plus a constant linear functional of \(f\). This is a condition on the given immersion alone.

First suppose that \(g=Af+b\) there with constant coefficients and with the same first fundamental form as \(f\). Set \(B=A^\top A-I\). The metric equation gives \(\langle B f_i,f_j\rangle=0\) for every pair of first derivatives. The scalar function
\[
 u=\tfrac12\langle Bf,f\rangle
\]
satisfies \(u_{ij}=\langle Bf,f_{ij}\rangle\), and hence satisfies the scalar equation because \(f_{ij}=(0,F_{ij})\). By the hypothesis, locally \(u=c+\langle \ell,f\rangle\) with constant \(c,\ell\). Differentiating this identity once and twice yields
\[
 \langle Bf-\ell,f_i\rangle=0,\qquad
 \langle Bf-\ell,f_{ij}\rangle=0 .
\]
Independence of the Hessians is exactly surjectivity of the map with columns \(F_{ij}\) to the vertical space. Thus \(f_i,f_{ij}\) span the whole ambient space at every point. We obtain \(Bf=\ell\) throughout a neighborhood. Differentiate once and twice again to see that \(B\) kills the same spanning columns, hence \(B=0\). The square matrix \(A\) is orthogonal. This argument uses the same scalar rigidity condition twice and requires no second generic set, curvature identity, or numerical order estimate.

## Connecting the modules

Let \(n\ge2\), \(p=n(n+1)/2\), and first consider \(q=n+r<p\) with \(r>0\). Start at a regular finite jet with the sufficient properties of the indicated modules. The following are dependencies of the replacement, including the step still taken from the first proof.

1. The finite sample test of `symbol.md` supplies rational rank at least \(q+1\) whenever a partner contributes a form outside the first span. Apply the unchanged weighted metric-jet incidence and projection of the fixed proof §3. Its dimension estimate takes account of all partner jets in the normalized first-derivative slice. The outcome is an open dense finite-jet condition on the first endpoint such that every equal-metric partner has its normal quadratic forms in the first span. On its open inverse image in the source the inclusion holds throughout a neighborhood of each point.
2. Take common source coordinates using any nonsingular coordinate projection of \(f\), writing it as \(f=(x,F)\). Vertical projection onto the orthogonal normal space (orthogonal projection restricted to vertical vectors) is an isomorphism, since the graph tangent intersects the vertical space trivially. The span of scalar components of the normal second fundamental form of \(f\) is therefore exactly the span of the Hessians of \(F\). The tangential coefficients \(\Gamma^k_{ij}\) in the Gauss formula also lie, as symmetric forms in \(i,j\), in this span: take the tangential projection of \(f_{ij}=(0,F_{ij})\) and resolve in the tangent frame. The connection of \(g\) agrees with the one of \(f\) by metric equality. From \(g_{ij}=\sum_k\Gamma^k_{ij}g_k+h^g_{ij}\) and the containment already obtained, each scalar component of \(g\) satisfies the scalar equation above.
3. Intersect the finite-jet open from step 1 with the separate nonempty maximal-rank open from `nested.md`. In a fixed projection chart, changing to graph coordinates is finite-jet inversion of the nonsingular projection; the graph coefficients are free, along with the independent projection jet. Thus the two conditions are simultaneous on a dense open. Shrink the source patch so the conditions persist. The scalar conclusion applied to every component of \(g\) gives a constant \(A,b\) locally. Applying the quadratic function argument yields a local Euclidean motion. This treatment allows any rank of the second fundamental form of \(g\); no closeness of \(g\) to \(f\) occurs.
4. For \(q\le n\) retain the original regular-submersion argument. In all dimensions apply `global.md` to the resulting finite-jet good set and to the second-order spanning condition. For a connected second-countable smooth manifold without boundary one gets a single Euclidean motion on the whole source for every equal-metric partner, including across singular points. The mapping-space open dense assertion uses the smooth topology on a compact source and the strong Whitney smooth topology on a noncompact source.

The graph, symbol, and avoidance conditions serve different implications and may have different explicit witnesses. Nonempty Zariski opens in the unrestricted real graph-jet charts are dense; the first incidence gives a Euclidean open dense semialgebraic locus there. Their intersection needs no single graph satisfying all the witness computations. No upgrade of the archived local theorem or admission to the shared fact graph is asserted here.
