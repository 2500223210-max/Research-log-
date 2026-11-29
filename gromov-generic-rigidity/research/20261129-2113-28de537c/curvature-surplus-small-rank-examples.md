# Rank at most two for a symmetric one-surplus flat form with nondegenerate regular image

Let \(\beta\) be a symmetric flat form, \(A=\beta_{x_0}\) injective with image a nondegenerate hyperplane I of W. Over the complex numbers some nonzero e has \(\operatorname{rank}\beta_e\le2\). The claim uses symmetry of the two source slots and a genuine regular index \(x_0\); the arbitrary-index extension lemma alone only gives three in its worst branch.

Identify V with I by A, normalize a unit normal, and write
$$
 \beta(y,z)=A_y z+\langle By,z\rangle\nu
$$
for self-adjoint \(A_y\), a self-adjoint B, and the pulled-back nondegenerate metric. Thus \(A_y z=A_z y\), \(A_{x_0}=1\), and \(Bx_0=0\). The high-rank Cartan branch \(\operatorname{rank} B\ge3\) and low branch \(\operatorname{rank} B\le1\) already give two by curvature-review-hyperplane-flat.md. Suppose \(\operatorname{rank}B=2\), let \(L=\ker B\) and \(U=\operatorname{im}B=L^\perp\). Then \(U\) has dimension two. The hyperplane Jacobi calculation in curvature-nine-five-hyperplane.md shows that \(A_k|_U=c(k)\,1\) for every \(k\in L\), with \(c(x_0)=1\). Each \(A_k\) therefore preserves L as well. The top-left commutator identity from flatness says \([A_k,A_y]=0\) for every \(k\in L,y\in V\), since \(Bk=0\).

Define \(k*l=A_kl\) on L. This is commutative, unital and associative. Indeed for \(k,l\in L\) and arbitrary \(y\in V\),
$$
 A_k A_l y=A_k A_y l=A_y A_k l=A_{k*l} y .
$$
Thus V is an L-module and c is a multiplicative character, by restriction to U. If \(\dim L\ge2\), its kernel is a nonzero ideal. Within it the commuting multiplications have a common eigenline \(\mathbb Ce\). Then \(A_e L\subset\mathbb Ce\) by symmetry, while \(A_e U=0\) since \(c(e)=0\). For \(\dim(L\cap U)\le1\), \(L+U\) has codimension at most one, so \(A_e V\) has dimension at most two. The normal contribution is zero since \(e\in L\).

If \(U\subset L\), choose a linear lifting of \(V/L=U^*\). For \(e\in U\), let \(v(e)\) be the lift of the covector \(\det_U(e,\cdot)\), using any nonzero volume form on U. Thus \(v(e)\) depends linearly on e, has \(\langle v(e),e\rangle=0\) and is outside L when \(e\ne0\). For \(k\in L\),
$$
 \langle A_e v(e),k\rangle=\langle v(e),A_e k\rangle
 =c(k)\langle v(e),e\rangle=0.
$$
It follows that \(A_e v(e)\in U\). The binary cubic \(\det_U(e,A_e v(e))\) has a nonzero complex zero (including when it vanishes identically). At this e, \(A_e v(e)\in\mathbb Ce\), as is \(A_e L\). These arguments account for all but one dimension of V, so again the total rank is at most two.

If \(\dim L=1\) then n=3. For completeness a linear pencil of \(4\times3\) matrices indexed by \(\mathbb C^3\) cannot have all its nonzero values of rank three: noninjective index-to-matrix map already yields a null matrix, and otherwise the projective pencil plane meets the rank-at-most-two locus of codimension two by projective dimension. Smaller n need no argument. This completes the nondegenerate-image result.

**What remains in the degenerate case.** If all regular images are degenerate, the previous one-surplus proof gives a rank-at-most-three direction. In the residual case its normal-line map \(x\mapsto[\nu(x)]\), \(\nu(x)\in I_x^\perp\), has differential of rank two at regular points: differentiating \(\langle\nu(x),\beta_x v\rangle=0\) identifies that differential modulo \(\nu\) with the negative of \(y\mapsto[M_y\nu]\). For a fixed general \(\nu\), the corresponding regular x range over an open of the kernel of the scalar form \(\langle\nu,\beta(\cdot,\cdot)\rangle\), a codimension-two subspace L. For these x take \(u(x)\) with \(\beta_x u(x)\in\mathbb C^\times\nu\). The values \(\beta(u(x),V)\) are in the fixed affine tangent three-space to the cone of the normal-line image at \(\nu\), while \(\beta(u(x),L)\subset\mathbb C\nu\); use a general smooth point of that image. These inclusions are linear in \(u(x)\). Hence if the \(u(x)\) for this general normal line span at least two dimensions, the desired rank-two direction exists: the determinant of the induced two-by-two map \(V/L\to T_\nu/\langle\nu\rangle\) is a homogeneous quadratic on that span. A nonzero root gives total rank at most two. This reduction leaves the possibility of a single direction \(u(\nu)\) for each general \(\nu\), varying across the normal-line surface. It does not resolve that case or the general two-surplus threshold.

**Sharp elementary baseline.** For every \(n\ge c+1\), choose \(n+c\) real covectors \(\ell_i\) on V with every n independent (a Vandermonde list suffices). In Euclidean \(W=\mathbb R^{n+c}\), take \(\beta(x,y)_i=\ell_i(x)\ell_i(y)\). Its fourth tensor is the fully symmetric sum of fourth powers. A nonzero complex e kills at most \(n-1\) of the covectors, so at least \(c+1\) rows remain and the contraction has rank at least \(c+1\). Killing any specified \(n-1\) rows attains equality. Regular real images are nondegenerate. Thus rank two in the nondegenerate one-surplus theorem is sharp, and the same elementary family attains three for two surplus dimensions without showing that larger minimum rank is possible.
