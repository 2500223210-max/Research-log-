# A four-label finite test which propagates in the number of variables

Research note of session 20261129-2113-28de537c. Dependency for the conormal and arbitrary-comparison argument: block-gauss.md, blob eadaadbbf5cc7864c283154b7889e05bddc4966f. Input 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. This is a reduction and a hand-checkable witness, open to independent review. It concerns curvature at one point; the full subcritical problem is separately handled by the finite-jet argument.

Let the tangent variables have L blocks of b variables each with b≥2. Take all quadrics within each block. For every unordered pair i,j of different blocks choose a dimension-s subspace M_ij of their b² mixed bilinears. The resulting space J has codimension (b²−s) binom(L,2). The Grassmannian parameters for all M_ij form an irreducible product. Surjectivity of the quartic multiplication is the intersection of finitely many open rank tests. To prove it is nonempty, it suffices to solve each test separately: a witness for any one test extends freely to every unused parameter. Different tests therefore need no common special choice of coordinates. The same is valid over the reals by density in the affine Grassmannian charts.

According to the multiplicities of block labels among a quartic's four variables, (4) and (2,2) are supplied by products of pure quadrics. For (3,1) we require S²A·M_AB to cover S³A⊗B. For (2,1,1) require S²A·M_BC+M_AB·M_AC to cover S²A⊗B⊗C. For four distinct blocks A,B,C,D require the sum of M_AB·M_CD, M_AC·M_BD and M_AD·M_BC to cover A⊗B⊗C⊗D. These are the only tests.

Independently of those checks, this J has a nondegenerate stress: in each pure block use the invertible trace relation from block-gauss.md. The square of each basis element of each M_ij is a combination of products of pure quadrics, one from block i and one from j. The sum of all those squares minus their representations is a relation giving an identity matrix on the full mixed space. Add a small nonzero multiple to the sum of pure-block stresses. Consequently multiplication onto already gives the arbitrary-competitor generic Gauss result by the conormal criterion.

## Explicit human-checkable witness, b=8 and s=39

For (3,1) choose M_AB to contain the 36-dimensional symmetric mixed subspace, identifying A with B. In the quotient of the free A-polynomial module on symbols e_i by x_i e_j+x_j e_i, every x_i x_j e_k vanishes: interchange the free slot twice and use commutativity to find that the expression is its own negative. Degree three therefore vanishes too, which is the needed surjectivity.

For (2,1,1), partition the coordinates of B into two groups B_0,B_1 of size four. Include A⊗B_0 in M_AB, include B_1⊗C in M_BC, and put the symmetric mixed subspace in M_AC, identifying C with A. Pure products handle every B_1 term. For B_0 terms, use M_AB·M_AC: once the B_0 coordinate is fixed, one arbitrary A variable times the symmetric generators spans all S²A⊗C, by the degree-two module computation above. These choices have dimension at most 36 and can be extended to 39 freely. This test was independently supplied by the globalalt role in the present session.

For (1,1,1,1) label the four blocks 1,2,3,4. Divide each block's eight coordinate variables into three classes, labeled by the other block they point toward. In increasing order of destinations, the four rows of class sizes are

$$
(3,4,1),\quad(3,1,4),\quad(1,4,3),\quad(4,1,3).
$$
On edge ij include the mixed coordinate products in which the variable in i points to j or the variable in j points to i. Add one type of coordinate products for each of the following four cases. For star center 1 use edge 23; for center 2 use edge 14; for center 3 use edge 24; for center 4 use edge 13. On the specified edge include products for which both coordinates point toward that center. The counts of included products on edges 12,13,14,23,24,34, in that order, are 39,39,39,39,39,39. For example edge 12 contains 8·3+8·3−3·3=39 original cells. Edge 13 contains 8·4+8·1−4·1=36 original cells and gains 1·3 cells from the event that both coordinates point to 4. The same count directly checks the remaining four edges.

A monomial with four distinct labels gives four choices of arrows, one at each vertex of the complete graph. Its undirected graph has no isolated vertex. A simple graph on four vertices without an isolated vertex either has a perfect matching or is the three-leaf star. Indeed if a largest matching has just one edge then all edges meet pairwise, so they share a vertex or constitute a triangle; the latter leaves an isolated vertex. Each perfect matching realizes the monomial as a product of the corresponding prescribed mixed pairs. In a star, all three leaves point to the center. The added pair for that center joins two leaves; the remaining leaf has its original edge to the center. This gives the required perfect matching also in this case. Every monomial is covered by two generators. No Jacobian computation is needed.

Thus for n=8L and every r≤25 binom(L,2), generic marked curvature determines the complete second fundamental form against arbitrary competitors. For n≥8L the same conclusion at fixed r follows by restriction to general 8L-dimensional tangent subspaces, provided 8L≥4. To justify this extension, on a fixed n_0-plane restriction maps normal-form tuples onto all tuples on that plane. For an ambient generic tuple h its good set of planes therefore contains a dense open, by the Grassmannian incidence (or choose a fixed good plane, then vary it on a chart). The Gram difference of h and any comparator k restricts to zero on all these planes. Vanishing is closed on the Grassmannian and extends to every n_0-plane. Every four tangent vectors lie in such a plane, so the entire Gram difference is zero. Smaller r also follow by enlarging J (block-gauss.md). In particular the asymptotic codimension coefficient 25/128 is achieved up to a linear error in n, with a completely manual proof.

## How near the algebraic limit can the same four-block test reach?

For four distinct blocks the necessary count is 3s²≥b⁴. Independently the generic Gauss map can only have finite fibers modulo O(r) if

$$
r p-r(r-1)/2\le p(p+1)/2-\binom{n+3}{4},\qquad p=\binom{n+1}{2}.
$$
This follows by comparing dimension of the normal tuple modulo normal rotations with dimension of algebraic curvature. Its asymptotic upper coefficient for r/n² is (1−1/√3)/2. The four-block test has exactly the same limiting dimension threshold. Modular nonvanishing witnesses can improve the hand bound; only results with the matrices, an exact lifting argument and fixed independent checks should be treated as computational certificates.
