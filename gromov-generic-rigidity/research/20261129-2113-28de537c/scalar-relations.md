# A universal linear identity forces the Hessian coefficients to be constant

Session 20261129-2113-28de537c. Base 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. This replaces both the repeated incidence argument of 2000/affine.md and the explicit multi-affine graph calculation in 2046/nested.md. The scalar equation and its geometric application were already in those sources. The argument below uses a polynomial left kernel and three variations with monomial coefficients. Author derivation, pending independent fixed-version review.

Let F=(F¹,…,Fʳ) be a smooth germ in n≥2 real variables. Write E=Sym²(Rⁿ)*, p=n(n+1)/2, H_a=Hess Fᵃ at the marked point and H=span(H_a). Suppose r≥1 and n+r≤p, a range which includes all positive subcritical Euclidean codimensions. For a nonempty real Zariski open of graph jets through order M+2 with M=3n, each germ satisfying
\[
 R_F(u,b)=\operatorname{Hess}u-\sum_{a=1}^r b_a\operatorname{Hess}F^a=0
\]
has db=0 at the point. This requires no genericity or a priori bound on u or b. The necessity db(0)=0 already holds if the residual vanishes through M at the point, using jets of u,F through M+2 and b through M. For an actual solution on a neighborhood of a good point, shrink into the good open; integration then gives u=c+linear(x)+constant·F.

**A linear identity valid for varying graph data.** Write B_m=binom(n+m,n). For every set I of r+2 coordinate entries of a symmetric form let π_I select them. Consider the map
\[
 (j^{M+2}u,j^M b)\longmapsto j^M\pi_I R_F(u,b).
\]
It is linear, and its matrix entries are polynomials in j^(M+2)F by Leibniz' rule. Its (r+2)B_M rows outnumber its B_(M+2)+rB_M columns whenever B_(M+2)<2B_M, which holds for M=3n: the ratio is (1+n/(M+1))(1+n/(M+2))<16/9. Work over the rational function field of unrestricted graph-jet variables and choose a nonzero left-kernel row. Clearing denominators yields polynomial coefficients c_{I,j,α}(F) (F denotes its indicated jet in these coefficients), not all identically zero, with
\[
   \sum_{j\in I,\ |\alpha|\le M} c_{I,j,\alpha}(F)
              \partial^\alpha (R_F(u,b))_j(0)=0                     \tag{1}
\]
identically in all F,u,b jets. No division remains at special F. Set s_I equal to the largest |α| for which one coefficient is not identically zero and impose on F that at least one such top coefficient evaluates nonzero, for every I. These are finitely many dense polynomial opens. Define the row
\[
   L_I(F,\xi)_j=\sum_{|\alpha|=s_I}c_{I,j,\alpha}(F)\xi^\alpha .
\]
On the indicated open this row is nonzero over the field of rational functions in ξ for every I.

**Three variations at a solution.** Suppose j^M R=0. Differentiate (1) by varying the data. Terms in which the coefficient c changes vanish because every residual jet is zero. Thus the same row, with F frozen, annihilates the jet of the residual variation. Use coordinates centered at the point and write ℓ(x)=ξ·x. For each test take s=s_I; powers below are divided by the corresponding factorial to use raw jet coordinates.
 
1. Set δu=ℓ^(s+2)/(s+2)!, δb=δF=0. Contraction of the top row with π_I(ξ⊗ξ) vanishes. This follows since the Hessian has order s and its derivative indexed by α of that order is ξ^α times ξ⊗ξ.
2. For each a vary only δb_a=ℓ^s/s!. The residual variation is −δb_a H_a(x); its lower orders vanish and its top coefficient has constant form −H_a(0). Hence L_I annihilates π_I H.
3. For each a take δF^a=ℓ^(s+1)/(s+1)!, δu=b_a(x)δF^a, all δb zero. In δR the Hessian of δF^a multiplied by b_a cancels exactly, leaving
\[
 db_a\otimes d\delta F^a+d\delta F^a\otimes db_a
                   +\delta F^a\operatorname{Hess}b_a .
\]
At order s the last term contributes zero and the first two give the form db_a(0)⊗ξ+ξ⊗db_a(0). Again lower orders vanish. Thus L_I annihilates the projection of this form, identically in ξ. Finite jets suffice: extend the jets by arbitrary smooth polynomials and perform the indicated variation; a higher derivative of b in the product δu never affects the displayed top coefficient. Equality (1) and j^M R=0 were only used at the marked point.

**The contradiction is independent of b.** For generic F the H_a are independent and H∩D(ξ) is zero over the rational function field, where D(ξ)={ξ⊗v+v⊗ξ}. Indeed at any one fixed ξ≠0 the n-dimensional D(ξ) is independent of the arbitrary r Hessians of a general graph since n+r≤p. A nonvanishing minor at that ξ gives the field statement. Intersect this polynomial-open test with the preceding coefficient conditions. If db_a is a nonzero constant covector at the point then ξ⊗ξ and ξ⊗db_a+db_a⊗ξ are independent over that field, because n≥2 and the indeterminate ξ is not proportional to db_a. Together with the r columns H_a they give r+2 independent columns. Choose a coordinate minor I of rank r+2. The corresponding nonzero row L_I annihilates the entire invertible minor by the three variations, a contradiction. This proves db_a=0 for all a.

When the scalar equation is only given as membership Hess u∈H(x), recover the smooth b by an invertible Hessian minor. Openness of the graph-jet tests lets the marked implication hold pointwise on a neighborhood. A smooth b with zero derivative there is constant on a smaller connected neighborhood, and a function with zero Hessian is affine. In the Euclidean rigidity application every component of a contained equal-metric partner satisfies this equation; the quadratic function of 2046/assembly.md recovers orthogonality by applying the same conclusion once more.

The result is a finite test for the derivatives of the coefficients b. It does not assert that the top layers of every truncated u are already determined or that 3n+2 is an optimal jet order. No combinatorial list of monomials, explicit graph with boundary equality, estimate of a bad-pair projection, or field-theoretic existence theorem beyond homogeneous linear algebra is needed for this scalar branch.
