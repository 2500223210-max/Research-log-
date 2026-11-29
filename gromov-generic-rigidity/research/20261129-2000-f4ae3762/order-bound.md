# An explicit finite order in every subcritical dimension

Supplement to proof.md, blob 8fc55a4f78a060f16de973c231084ec632401a3c. This is a new proposed analytic bound and remains unverified. Set n≥3, r=q−n>0, p=n(n+1)/2 and q<p. The marked good condition for arbitrary smooth partners in that manuscript can be imposed on a jet of order at most
[
 K=2n^2+2.
]
It is a sufficient order; no optimality or effective defining equations are claimed. For globalization, second-order derivatives already suffice for spanning at all points.

Write d_m=binom(n+m−1,n−1) for degree m and b_m=binom(n+m,n)=Σ_{j=0}^m d_j. Work at M=2n².

## The first incidence

The excess in proof.md §3 simplifies, using (M+1)d_{M+1}=n b_M, to
[
 q p+b_2-\Big(1-\frac{n^2}{M+1}\Big)b_M.
]
At the chosen M the last coefficient exceeds 1/2. Since n≥3 and n≤(n+M)/2, b_M≥binom(n+M,3)>(2n²)^3/6. Also qp<p²≤n⁴ and b₂≤2n². Thus the excess is strictly negative. This part uses an ordinary jet of order M+1. Free partner normal derivatives of order M+1 play no role: project them out first. Only the free base layer of that order has to be restored when passing back to full base jets.

## A uniform start for the matrix system

Use the notation of proof.md §4. There exist real H with the generic highest-state rank property already at m₀=n−1: choose H spanned by r different off-diagonal quadratic monomials in the tangent variables. This is possible because r<n(n−1)/2. Its annihilator H^⊥ contains every pure coordinate square X_i² in the dual polynomial ring. Every monomial of degree n+1 has a square factor. Hence P_{n−1} H^⊥=P_{n+1}. Maximal rank gives a nonempty Zariski-open condition on H, and multiplication propagates it to every m≥n−1. This open meets the other nonempty opens of the real Grassmannian; one does not assert that the coordinate model itself witnesses all of them. In particular the large-order invocation of the Nullstellensatz can be replaced entirely for this calculation.

## The fresh rank equals at least one full polynomial layer

Fix any admissible lower history with B=TᵗT−I nonzero, Bf_i=0, and with the f_i and f_{ij} spanning R^q. The top T tensor is fixed, if it exists, by (1) without derivatives of f of order m+2. Choose a normal w and tangent u so d(u,u)≠0, for d(a,b)=⟨B f_{ab},w⟩. Choose v independent of u. In the (u,v,u,v) sectional combination of (2), vary the homogeneous Taylor term of degree m+2 for f by w·P, for arbitrary homogeneous P of that degree. The entire degree-m output in the source variables equals
[
 d(u,u)\partial_v^2 P+d(v,v)\partial_u^2 P
           -2d(u,v)\partial_u\partial_v P.
]
This follows by differentiating the two copies of f'' in (2) separately; all terms involving derivatives of B have already been fixed or use lower f coefficients. The indicated constant-coefficient operator has nonzero symbol (evaluate at ℓ vanishing on u and taking v to one). Its transpose under the factorial pairing multiplies by the nonzero quadratic symbol. The polynomial ring is an integral domain, hence the transpose is injective and the degree-m output map P_{m+2}→P_m is onto. This proves at least d_m independent affine constraints on the fresh f layer for each lower history, uniformly even for singular T. No choices of w,u,v need vary continuously with the history for the dimension bound.

Before m₀=n−1 the freely counted matrices T and their derivatives have at most q² b_{n−2} parameters. Each stage loses at least d_m parameters relative to the free f space. After stage M the excess is thus at most
[
 (q^2+1)b_{n-2}-b_M.
]
To see negativity, compare the n factors in the two binomial coefficients. Each ratio (n+M−i)/(2n−2−i) for i=0,…,n−1 is at least (n+M)/(2n−2)>n. Therefore b_M/b_{n−2}>n^n. At n=3, q≤5 gives q²+1≤26<27. For n≥4, q<p≤n² and q²+1≤n⁴≤n^n. Hence the projection is lower dimensional. This step uses f through order M+2, as asserted.

## Fixed domain

In proof.md §5 the matrix of all first and second derivatives has n+p columns. The nonspanning determinantal locus has least codimension n+p−q+1>n for every q<p. Thus generic maps on the stated fixed domains have such a frame near every point, even when df loses rank. The high order K above is used to exclude remote branches on a dense open subset of the source; the derivatives of order one and two suffice to propagate a rigid motion through the remainder. For q≤n, generic submersions at dense regular points give the local statement by order one, and the same global spanning estimate applies.
