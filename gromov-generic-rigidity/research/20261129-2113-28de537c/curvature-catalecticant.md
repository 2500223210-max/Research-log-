# An independent Gauss-only bound across the curve-case threshold in high dimension

Session 2113, fixed baseline 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. Author derivation, unreviewed. For n≥100000 and 1≤r≤n, the ordinary marked curvature tensor of a real Zariski-general Euclidean second fundamental form determines its complete O(r)-orbit against every real comparator of the same target dimension. This includes r=n−2, where a Jacobi test using a two-dimensional kernel flag is vacuous, and also r=n−1,n. The deliberately loose constant gives a completely uniform elementary estimate. Nothing here is needed for the all-dimension proof using higher metric jets.

**Reduction to low-rank quartics.** Let E be the p=n(n+1)/2 dimensional space of scalar second forms, with any positive inner product to identify Gram tensors and endomorphisms. Write H,K⊂E for the spans of the first shape and a competitor. Their two positive semidefinite Gram tensors G,G' have images H,K. Equality of ordinary Gauss curvature says D=G−G' is a completely symmetric four-tensor: it already has the minor and major pair symmetries, and the vanishing alternating curvature part gives the transposition between the pairs' slots; these symmetries generate the full symmetric group. Thus D is the middle catalecticant of a homogeneous quartic, that is, its symmetric bilinear pairing on tangent quadrics is the polarization of one quartic. If D=0 the two Gram factorizations differ by O(r), including for deficient rank, by ordinary Euclidean linear algebra.

Write t=rank D≥1 and U=image D, assuming first rank r. If s=dim((H+K)/H), the image of D maps onto (H+K)/H since D modulo H equals −G' modulo H. Hence dim(U∩H)=t−s. On H-perp the negative semidefinite form D has rank s since orthogonal projection of K there has dimension s. Likewise on K-perp its positive part has rank dim H−dim(H∩K)≥s. Sylvester inertia gives 2s≤t, and t≤2r by the rank inequality. For fixed D the space of possible H consequently has Grassmann dimension at most
```
(t−s)s + (r−t+s)(p−r)
= r(p−r) − (t−s)(p−r−s).
```
Choose a (t−s)-plane in U then an r-plane in E through it. Impossible parameters are simply empty. Thus it is enough to bound the real dimension of the rank-t quartic locus strictly below (t/2)(p−2r), uniformly for 1≤t≤2r. All these incidence sets are semialgebraic, so a strict dimension inequality excludes their projections on a real Zariski open dense subset of Gr(r,E). The space of full-rank shape lists maps onto this Grassmannian.

**Tangent space bound independent of which quartic occurs.** For a middle catalecticant of rank t let J be its kernel in the space of tangent quadrics S₂, where S is the graded polynomial ring on tangent variables. A derivative of a path of symmetric matrices staying in rank t pairs to zero on J×J: use a nonsingular t×t principal block and its Schur complement in any adapted basis (or differentiate the zero block on moving kernel vectors). Therefore a tangent direction of any smooth stratum of the rank-t quartic locus lies in the annihilator of J²⊂S₄. Its dimension is at most dim S₄/J². Here J² denotes the span of products of two quadrics of J. Finite smooth semialgebraic stratification or the smooth locus of every algebraic component suffices for the same bound on dimension. This uses only an upper bound for tangent spaces, with no assumption that the quartic rank locus is smooth.

Choose a monomial order and a row echelon basis of J. Its leading quadratic monomials are all quadratic monomials except a set B of t. Identify B with edges of an n-vertex simple graph allowing loops (x_i²). Products of leading quadrics are leading monomials of J², so dim S₄/J² is at most the number of degree-four monomials every partition of whose four slots into two pairs contains a B-pair. For such a monomial choose a B-edge of labeled slots in each of the three opposite-edge partitions of the complete graph on the four slots. The three chosen edges intersect pairwise and therefore form either a star or a triangle on the slots. This remains true if the monomial repeats variables. Thus every possibly surviving monomial consists either of a center i and three (possibly repeated) neighbors, or of a possibly repeated vertex-triple forming a B-triangle and a further arbitrary index.

Let d_i be the number of different neighbors of i, counting a loop once. Then ∑d_i≤2t, and stars contribute at most ∑ binom(d_i+2,3). Distinct-vertex triangles number at most (2t)^(3/2)/6: the adjacency matrix of the graph after deleting loops gives six times this count as tr A³, which is bounded by (tr A²)^(3/2). A two-distinct-vertex repeated triangle is specified by its repeated looped vertex and an incident nonloop edge (at most 2t), and triples with all vertices equal contribute at most t. Thus triangles contribute at most n[(2t)^(3/2)/6+3t] to the quartic bound.

For t≤2n split vertices at degree n/4. At most 16 vertices have larger degree. The sum of their degrees is bounded by t+120 because among their incident edges only the edges between two such vertices are counted twice. If any such vertex exists then t≥n/4, so this sum is ≤t(1+480/n); if none exists the same upper bound trivially holds. The low-vertex sum of degrees is ≤2t. Using binom(d+2,3)≤d(d+2)²/6 yields the uniform bound
```
dim(rank-t quartics)/t
≤ (n+2)²(1+480/n)/6 + (n/4+2)²/3 + n[(2/3)√n+3] .
```
This is < (p−2r)/2 for n≥100000, r≤n. For example, after division by n² the three terms are respectively <0.168, <0.021 and <0.003, whereas (p−2r)/(2n²) ≥1/4−3/(4n)>0.249. This proves strict incidence deficit and hence the claim. The proof uses positivity only for real Gram inertia; the dimension estimate on the quartic locus works over C as well. No similarly strong assertion for arbitrary complex-algebraic competitors is inferred here without a different argument about isotropic Gram kernels.

## Quadratic codimension bound and smaller dimension threshold

A sharper estimate removes the assumption t≤2n in the star count. For each nonloop edge ij in B let c_ij=|N(i)∩N(j)|, allowing loops in the neighbor lists. Then d_i²+d_j²≤n(d_i+d_j)≤n(n+c_ij). Summing over edges and adding each loop's contribution d_i²≤n² yields
```
Σ d_i³ ≤ tn² + n(3T+2t),
```
where T is the number of distinct-vertex triangles: common neighbors different from i,j count three per triangle, while looped endpoints contribute at most two per edge. The sum on the left follows because each vertex's d_i² occurs exactly d_i times with loops counted once. Also Σd_i²≤2tn and Σd_i≤2t. Expanding binom(d_i+2,3) and adding the triangle contribution n(T+3t) gives
```
dim(rank-t quartics)/t
≤ n²/6 + (3/2)n T/t + (13/3)n + 2/3
≤ n²/6 + n sqrt(r) + (13/3)n + 2/3,
```
where T≤(2t)^(3/2)/6 and t≤2r. There is thus a simple explicit sufficient range for generic pointwise Gauss-only uniqueness:
```
n²/6 + n sqrt(r) + (13/3)n + 2/3 < [n(n+1)/2 − 2r]/2 .
```
For n≥1000 and r≤n²/200 the left side divided by n² is less than 0.242 and the right side is at least 0.245. For n≥256 and r≤n, the left side divided by n² is at most 1/6+1/16+13/(3·256)+2/(3·256²)<0.247, whereas the right side is at least 1/4−3/(4·256)>0.247. This establishes all those ranges against arbitrary real comparison forms, including non-immersive-normal Hessians. The quadratic range is asymptotically larger than the curve-case cutoff n−2; the coefficient 1/200 is a convenient strict numerical bound rather than an optimized threshold.
