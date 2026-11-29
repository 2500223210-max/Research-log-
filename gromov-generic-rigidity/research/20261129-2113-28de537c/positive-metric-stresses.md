# A convex obstruction at every finite metric-jet order

Session 20261129-2113-28de537c. This records an attempted simplification of the two-variation step. In finite-dimensional framework rigidity one can sometimes recover every realization by a positive semidefinite supporting functional. The calculation below settles that proposed route for ordinary jets of the smooth pullback metric. It is independent of previously admitted facts.

Fix a source point with coordinates centered at zero and an integer K≥0. For a scalar polynomial jet u of order K+1 (modulo translations) write M(u)=j⁽ᴷ⁾(du⊗du). Its target is the finite-dimensional space of all Taylor jets of symmetric two-tensor fields on the chart. Let λ be a real linear functional on that target with λM(u)≥0 for *all* scalar jets. Then there is a single positive semidefinite tensor A on the tangent space such that
\[
       \lambda(m)=\langle A,m(0)\rangle
\]
on every metric jet, including arbitrary indefinite jets. In particular the dual cone has no nonzero supporting functional through an immersed metric jet: m(0) positive definite and λ(m)=0 give A=0. Allowing indefinite stresses or using the fixed number of ambient components changes the problem.

**Proof.** Polarize Q(u)=λM(u) to a positive semidefinite symmetric bilinear form B on scalar jets. Any vector with Q=0 is in the radical of B by the quadratic discriminant inequality. Assume K≥1. Homogeneous scalar jets of degree K+1 are in that radical because their gradient squares have degree 2K>K. Descend by induction. If all pure powers of degree d+1 are in the radical, take u=(ξ·x)^d with 2≤d≤K. The product of the differentials of (ξ·x)^(d−1) and (ξ·x)^(d+1) is a nonzero scalar multiple of du⊗du: both are ξ⊗ξ times (ξ·x)^(2d−2). The polarized product has zero λ value, since its higher-degree argument is in the radical. Thus Q(u)=0. As real pure powers span all homogeneous polynomials of degree d, the radical contains the entire degree-d space. This proves by descent that B depends only on the two gradients at the center. In degree one it is represented by a positive semidefinite A. For K=0 this conclusion is immediate.

It remains to verify that the scalar-gradient products linearly span the entire metric-jet target, so the characterization on squares determines λ itself. With ⊙ the sum of the two tensor products, the ordinary product rule gives
\[
  2a\,db\odot dc=d(ab)\odot dc+d(ac)\odot db-d(bc)\odot da.
\]
Choose b=x_i, c=x_j and a any polynomial of degree at most K. Gradients of the products have the required truncations (when K=0 the last term vanishes). Polarizing squares now gives the full span. This proves the characterization.

**A consequence about the unrestricted number of components.** Let C be the cone of finite sums of scalar M(u). Its dual, just computed, consists exactly of the positive evaluation functionals at the center. By finite-dimensional separation its closure is the set of all jets whose order-zero value is positive semidefinite. Every jet with positive definite order-zero value is in the interior of that closure and hence in C itself, since a convex set and its closure have the same relative interior and the span is full. Thus every positive metric K-jet is a sum of squares of polynomial gradients with some finite number of functions; conical Carathéodory gives the crude upper bound p·binom(n+K,n) on that number. This is an exact finite-jet representation, not a smooth realization on a common neighborhood and not a dimension bound for Gromov's subcritical target. The rank-q restriction excludes general positive jets even though their ambient convex cone has no differential supporting hyperplane.
