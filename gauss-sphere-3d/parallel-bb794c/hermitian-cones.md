# A finite unimodular-cone formula on the Gaussian Hermitian trace slice

Write \(R=\sqrt X=t+s\), \(t=\lfloor R\rfloor\), \(0\le s<1\). Identify an integer vector \((x,y,z)\) with
\[
 A=\begin{pmatrix}R+z&x+iy\\x-iy&R-z\end{pmatrix}.
\]
Then \(\det A=R^2-|v|^2\), and the ball becomes the positive semidefinite trace-\(2R\) slice of the translate \(sI+\mathcal H\) of the full integral Gaussian Hermitian lattice. At this trace the two diagonals after subtracting \(sI\) have equal parity automatically. In trace coordinates \((\operatorname{tr}A,A_{11},\Re A_{12},\Im A_{12})\) the Lebesgue measure has unit Jacobian. Slice volume agrees exactly with Euclidean volume in the ball.

## Unimodular generators

The Voronoi fan of binary Gaussian Hermitian forms has one orbit of ideal octahedra under \(G=\mathrm{GL}_2(\mathbb Z[i])\). Each cone is spanned by six rank-one matrices \(w_i w_i^*\), with \(w_i\) primitive Gaussian columns. See Dan Yasaki, [Hyperbolic tessellations associated to Bianchi groups, §§3.2–4.2 and Table 3](https://math-sites.uncg.edu/sites/yasaki/publications/bianchipolytope.pdf).

One representative comes from the Hermitian form with unit diagonal and upper entry \((-1+i)/2\). In coordinates \((A_{11},A_{22},\Re A_{12},\Im A_{12})\) its six minimum rays are the columns below (listed as rows for convenience):
\[
 (0,1,0,0),\ (1,0,0,0),\ (1,1,0,-1),\ (1,1,1,0),\ (1,2,1,-1),\ (2,1,1,-1).
\]
Completing the square in either order bounds each component norm of a minimum vector by 2 and makes the list a finite check. The list spans the four-dimensional space, so the form is perfect. Of the 15 four-by-four minors, every nonzero minor has absolute value 1. This is invariant under Gaussian integral changes of basis. Triangulate each octahedron along any one of its three diagonals. The boundary triangles are untouched, so independent choices of the diagonal in different cells yield a face-compatible fan. Every resulting four-ray cone is unimodular.

## A cutoff valid even for an irrational time shift

Write \(h_i=\|w_i\|^2\), \(h_- =\min_i h_i\), \(h_+=\max_i h_i\) for a tetrahedral cone. There is an absolute constant \(B\) bounding all \(|\det(w_i,w_j)|^2\) for ray pairs in a single cone, since Gaussian determinant units preserve these numbers and the list of representatives is finite. In fact the displayed representative gives \(B=2\).

For \(A=\sum_i \lambda_i w_iw_i^*\), \(\lambda_i\ge0\), \(\operatorname{tr} A=T\), choose a column \(w_j\) of height \(h_+\) and an orthogonal column of the same length \(u_j=(-\bar w_{j,2},\bar w_{j,1})^t\). Then
\[
 h_+\det A/T\ \le\ u_j^*A u_j
 =\sum_i\lambda_i|\det(w_j,w_i)|^2\le B\sum_i\lambda_i\le BT/h_- .
\]
The first inequality uses \(\lambda_{\min}(A)\ge \det A/T\). Thus the whole trace section of a cone with \(h_-h_+>BT^2\) is contained in \(0\le\det A<1\). Across all discarded cones together the lattice loss is \(O_\epsilon(R^{1+\epsilon})\): in a width-one squared-radius interval there are at most two integer norms and \(r_3(n)\ll_\epsilon (1+n)^{1/2+\epsilon}\) by two-square slicing. The volume loss is \(O(R)\). The same estimates allow arbitrary treatment of semidefinite points on the outside sphere.

For completeness the retained fan contains \(O(R^2\log(2R))\) tetrahedral cones. With \(h_-\asymp H\) there are \(O(H^2)\) choices for a primitive Gaussian vector attaining the minimum, by bounding its four integer coordinates in a ball. Select its preimage among the finitely many primitive template columns and extend this to a fixed unimodular template basis. The image of the second basis column, for any fixed determinant unit, ranges over a translate of the Gaussian multiples of the first. It has norm \(O(\sqrt{K})\) if all four ray heights are at most \(K\): the second column is a fixed linear combination of two independent template columns among these four, with bounded complex coefficients. This leaves \(O(1+K/H)\) choices. Taking \(K\ll R^2/H\) gives \(O(R^2)\) per dyadic \(H\ll R\). Stabilizers or multiple choices of minimum only decrease the required upper bound.

## Exact coefficient per cone

Use a generic infinitesimal direction on the positive definite open cone to assign shared walls once. Local finiteness in that open cone justifies the assignment, even though infinitely many cones approach a rank-one boundary ray. For an integer basis \(M_i=w_iw_i^*\) of a retained cone, write \(I=\sum_i c_i M_i\), \(c_i\in\mathbb Z\). Choose \(\eta_i\equiv sc_i\pmod 1\) in \([0,1)\) for a closed coordinate and \((0,1]\) for an open one. The allowed coefficients are precisely \(\eta_i+n_i\), \(n_i\in\mathbb Z_{\ge0}\). Consequently, up to the total shell error, the local count is the elementary restricted partition coefficient
\[
 P_C(R)=[z^{2R-\sum_i h_i\eta_i}]\prod_{i=1}^4(1-z^{h_i})^{-1}.
\]
The exponent is an integer since \(\sum h_i c_i=2\); a negative exponent gives zero. The continuous slice volume is
\[
 V_C(R)=\frac{(2R)^3}{6h_1h_2h_3h_4},
\]
by the unimodular coordinate change and the volume of a weighted simplex. A positive definite generic perturbation may also select some rank-one points into half-open cones. Each such point can be selected in at most one cone by the perturbation definition. Equivalently one may take generic perturbations avoiding the countably many wall spans and define membership by eventual interior inclusion. Whenever that holds, disjointness is automatic. The total possible discrepancy from treatment of rank-one points has the shell bound above. We obtain the uniform finite reduction
\[
 D(R)=\sum_{C:\ h_-h_+\le 4BR^2}\big(P_C(R)-V_C(R)\big)
       +O_\epsilon(R^{1+\epsilon}).
\]
No estimate at the target scale for this signed sum has yet been shown. Summing an individual boundary-volume bound per cone would introduce many artificial interfaces.

## Two exact cancellations of local generating functions

In the order displayed above the three sums of opposite rays satisfy \(M_1+M_6=M_2+M_5=M_3+M_4\). Let \(H\) denote their common trace. For the closed octahedral cone at zero translate, counting all its integral matrices by trace gives
\[
 \sum_{A\in C\cap\mathcal H}z^{\operatorname{tr}A}
   =\frac{(1-z^H)^2}{\prod_{j=1}^6(1-z^{h_j})}.
\]
Indeed all points are nonnegative integral sums of the rays by unimodularity. Transfer a pair of opposite rays in group 2 or 3 to group 1 until at least one multiplicity in each of groups 2 and 3 is zero. The resulting representation is unique since the two pair differences form the complete integer relation lattice (a relation is constant on each opposite pair, and the three constants sum to zero, as may be checked from the displayed columns). Those two zero-minimum conditions supply the numerator.

In any adjacent unimodular tetrahedral cones sharing three rays, let \(h_4,h'_4\) be the two opposite trace heights. The basis exchange gives \(h_4+h'_4=\sum_{i=1}^3 b_i h_i\) for integers \(b_i\). For a nontrivial root of unity \(\zeta\) with order dividing \(h_1,h_2,h_3\), one has \(\zeta^{h'_4}=\zeta^{-h_4}\ne1\); the inequality follows from primitivity of trace on the unimodular basis. In the two closed-cone generating functions minus the shared closed face, the prospective triple pole therefore cancels, using
\[
 (1-\zeta^{h_4})^{-1}+(1-\zeta^{-h_4})^{-1}=1 .
\]
This is a local identity for the integral translate. Controlling roots of smaller multiplicity and the moving outer boundary in the finite sum remains open.
