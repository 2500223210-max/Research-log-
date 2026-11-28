# A codimension bound for phase-irregular n-tuples of symmetric matrices

**Lemma.** For n≥3 the complex algebraic set of n quadrics in n variables whose Jacobian determinant vanishes identically has codimension at least n+1 in the space of ordered n-tuples of quadrics. The same bound applies in the Grassmannian of n-planes of quadrics after restricting to independent quadrics. Real points obey the corresponding real codimension bound.

## Incidence proof

Let K(α)=Σα_i K_i denote the linear pencil of symmetric matrices. In P^{n−1}_α×P^{n−1}_ξ consider the incidence K(α)ξ=0. For a bad tuple its projection to P_ξ is onto. If Y_k⊂P_α denotes the locus of parameters with rank deficit exactly k, the incidence over Y_k has fibers P^{k−1}, so some k obeys dim Y_k≥n−k.

If k=1, this implies that the entire pencil consists of singular matrices. Such tuples lie in the product of the n irreducible symmetric determinantal hypersurfaces det(K_i)=0. The additional equation det(ΣK_i)=0 is nontrivial on their product, since singular diagonal matrices with distinct kernel coordinate lines can have invertible sum. This gives codimension at least n+1.

If k≥2 put t=n−k+1. The indicated Y_k has dimension ≥t−1 and therefore contains t projectively independent points. The locus of such independent ordered points in its t-th power has dimension at least t(n−k): restrict to a component of maximal dimension and note that its linear span has projective dimension at least t−1. For each fixed independent tuple of parameters the evaluations K(α_j) can be specified independently, and corank ≥k in symmetric matrices costs c=k(k+1)/2 conditions apiece. Let the marked parameters range over (P^{n−1})^t, and then subtract the lower fiber dimension t(n−k) when projecting to the bad tuples with dim Y_k≥n−k. The resulting codimension lower bound is

    t(c−(n−1)+(n−k))=(n−k+1)(1+k(k−1)/2).

For k=2 this is 2(n−1)≥n+1. For k≥3, the second factor is at least k+1, and (n−k+1)(k+1)≥n+1. A finite union over k preserves this bound. Pass to independent tuples modulo GL(n) for the Grassmannian statement.

## Independent proof by initial monomials

Write w_ij=w_ji∈Cⁿ for the column vector of all i,j coefficients of the ordered symmetric matrices. The Jacobian at x has columns Σ_j x_j w_ij, ignoring a factor 2. At x=e_i its determinant is p_i=det(w_i1,…,w_in). On the open set U where the n−1 off-diagonal columns at each vertex i are independent, imposing all p_i=0 produces an irreducible locus of codimension n: projecting to the jointly open off-diagonal tuples exhibits it as a vector bundle of diagonal hyperplanes. The determinant at x=(1,…,1) is not identically zero on this locus. Indeed set all w_ii=0 and pick generic w_ij off-diagonal. The columns of the Jacobian at x are their incident sums. These may be prescribed arbitrarily because the unsigned vertex–edge incidence matrix of the complete graph K_n has full row rank over C, for n≥3 (a row dependence alternates signs across every edge and vanishes on a triangle). Each off-diagonal star is generically independent as well. Thus on U the bad set has codimension at least n+1.

Consider next the exceptional star of rank <n−1, say at i=n, and let m=n−1. Every bad tuple in this stratum annihilates p_1,…,p_m and two m×m minors of the star matrix (w_1n,…,w_mn), with row sets {1,…,m} and {2,…,n}. We give a common monomial order in which the leading monomials of these n+1 polynomials are pairwise coprime.

Let a denote the scalar coordinate in Cⁿ. On star variables w_jn,a with j≤m use weight ja so that the two minors have unique increasing leading diagonals, using coordinates a=j and a=j+1 respectively (rearrangement inequality). On each nonstar off-diagonal w_jk with j<k≤m put a large weight H on its two preferred coordinates j,k, zero elsewhere. At the special pair (1,m) the preferred coordinates are m,n instead, with weights H+b,H. On diagonal w_jj for j≤m the unique high coordinate is j, of weight H. Here b exceeds any possible difference of star weights, and H is much larger than b and all star weight differences. Refine this nonnegative weight by any monomial order.

For j<m, p_j selects coordinate k in column k. Indeed its diagonal forces row j, and other nonstar columns force their column labels, except that for p_1 the special column m prefers m over n by the weight b. Then the star column takes row n. In p_m the same rule exchanges rows 1 and n: its diagonal m forces m, the special column 1 must use n, other nonstar columns use their labels, and the star column therefore uses 1. These are the unique maximal weight terms. For ordinary nonstar pairs the two determinants use distinct coordinates j,k, and for (1,m) they use m,n. In star column j the two minors use j,j+1, while p_j uses n if j<m and 1 if j=m; all three are distinct because m≥2. Every leading monomial is therefore disjoint from the other n. The initial ideal contains n+1 monomials on disjoint variable sets, hence has height at least n+1. This controls the exceptional locus, and symmetry deals with every exceptional star.

Finally the map taking an independent ordered tuple to its span is a principal GL(n)-bundle, and the bad condition is invariant under changing the basis. Formation of the real locus cannot increase dimension over the complex dimension bound. All changes of tangent frame preserve this condition.
