# Four-jet closure has a sharp power law in the dimension of the annihilator

Write $r=\dim W$ for the normal dimension and $m=\binom{n+1}2-r$ for the dimension of the Hessian annihilator. In a graph chart write the normal graph as $f$, its Hessian as $h$, and its cubic as $C$. A scalar $u$ with zero two-jet and vanishing prolonged row residual through order two has $\mathrm{Hess}\,u=b h$ through that order, with $b(0)=0$. This follows by selecting horizontal graph coordinates and solving for the normal row coefficients using a full normal minor. At first order write $B=db(0)$, so $U_{ijk}=B_i h_{jk}$ is its symmetric cubic. At second order the fourth derivative is
$$
u_{ijkl}=b_{ij} h_{kl}+B_i C_{jkl}+B_j C_{ikl}
$$
where the equality is at the marked point. Pair with $Q^{ij}Q'^{kl}$ for $Q,Q'\in\operatorname{ann}(h)$ and exchange them. The Hessian of $b$ disappears on both sides. Consequently $Q^{ij}Q'^{kl} B_i C_{jkl}$ is invariant under interchanging $Q,Q'$. This is necessary at every ordinary jet, including when the multiplication of its principal quadrics has additional syzygies. Killing $B$ in these universal equations is therefore an open minor condition.

## A sufficiency constant from the cubic incidence

Write $V=X\oplus Y$, $\dim X=d\ge3$, $\dim Y=t$, and take $h$ supported on $X$, of full normal rank $r\le\binom{d+1}{2}$. Symmetry of $U$ forces $B(Y)=0$ by spanning. The rectangular matrix $B$ of size $d\times r$ and the symmetric cubic $U$ determine each other for fixed $h$ since the columns of $h$ span $W$. The rank $k$ of $B$ is precisely the number of essential variables of $U$: the kernel of contraction of $U$ by a source vector equals the left kernel of $B$. Hence the projective variety of possible rank-$k$ matrices $B$ has dimension at most
$$
k(d-k)+\binom{k+2}{3}-1 .
$$
Choose $Q=y_i\odot x_j,Q'=y_l\odot x_s$ from the mixed annihilator. The resulting equations say $BA_{il}$ is symmetric, where $A_{il}:X\to W$ collects $C(y_i,y_l,-)$ on $X$. These $a=t(t+1)/2$ matrices are arbitrary and independent. For fixed $B$ of rank $k$, $BA$ ranges over all matrices with columns in its $k$-dimensional image. Skew projection has rank $\binom d2-\binom{d-k}2=k(2d-k-1)/2$. The incidence over possible projective $B$ has dimension strictly less than the space of all lists $A$ provided
$$
a\,k(2d-k-1)/2\ \ge\ k(d-k)+\binom{k+2}{3}
\quad(1\le k\le d).
$$
It suffices that $a\ge(d+1)(d+2)/(3(d-1))$. Indeed after dividing by $k$, the surplus is concave quadratic in $k$; at $k=d$ it is nonnegative by hypothesis, and at $k=1$ it equals $a(d-1)-d\ge0$. Working over the complex numbers gives a proper closed incidence closure and hence also a real nonempty good open. The witness gives full rank on $B$ in universally necessary equations. Computing an annihilator basis rationally on a fixed minor chart transfers this rank to general full normal Hessians and cubic jets. This avoids any inference from projected minimality at exceptional nuisance rank. Choosing $t=(\sqrt{2/3}+o(1))\sqrt n$ with the inequality rounded upward and $d=n-t$ allows every $r\le\binom{d+1}2$. Thus a sufficient annihilator size is $(\sqrt{2/3}+o(1))n^{3/2}$ and all larger dimensions in the graph range. For the alternative direct rectangular proof, two matrices on each group of size $s\le d-1$ suffice: use $[I_s,0]$ then an $s$ by $d$ matrix with distinct diagonal in the first $s$ columns and all ones in column $s+1$. Symmetry of the first product makes the upper block of $B$ symmetric and its other rows zero. The second makes the upper block diagonal and forces its diagonal entries to vanish.

## A necessary constant without a generic Hilbert series conjecture

Assume $m\le A n^{3/2}$ for fixed $A$. A generic $m$-dimensional quadratic space has at most
$$
m^2/2+O_A(n^{5/2})
$$
degree-four syzygies, meaning the kernel of $I\otimes S^2V\to S^4V$. To see this, partition the source into balanced blocks of sizes $b_j$ comparable to $C_A\sqrt n$, with $C_A$ a sufficiently large constant. Distribute the $m$ generators in counts $m_j$ differing by at most one among the blocks. Each count is below $b_j^2/7$ for sufficiently large $n$. In each block take quadrics with no degree-three syzygies. Here is an elementary existence argument. For a fixed nonzero list of $m_j$ linear relation coefficients spanning $k$ variables, the equations on the independent quadrics have rank
$$
\binom{b_j+2}{3}-\binom{b_j-k+2}{3}
\ \ge\ k(b_j+1)(b_j+2)/6 .
$$
Indeed the relevant products generate exactly the degree-three monomials involving at least one of the $k$ directions, and the average of the first $k$ descending binomial summands is at least the average over all $b_j$. The projective rank-$k$ lists have dimension $k(m_j+b_j-k)-1$, strictly below this equation count for large $b_j$. Thus generic block quadrics work. In particular they are independent.

For the direct sum of these spaces, multidegrees $(3,1)$ have no syzygies by the block degree-three result. Types $(2,1,1)$ see a single possible generator block and have no kernel either. For $(2,2)$ the two column images intersect precisely in $I_i\otimes I_j$ inside $S^2V_i\otimes S^2V_j$; the kernel therefore has dimension $m_i m_j$. Pure degree four contributes at most $\sum_j m_j\binom{b_j+1}2=O_A(n^{5/2})$. The remaining types have no columns. Summing proves the asserted bound on the witness and hence on a generic symbol by a rank minor.

On any such ordinary symbol, the space of cubic derivatives of four-jet solutions with zero two-jet has dimension at least
$$
\binom{n+2}{3}-mn-\dim\ker(I\otimes S^2V\to S^4V).
$$
Indeed the homogeneous first prolongation has at most $mn$ constraints, and the second prolongation can obstruct a surviving cubic only in the cokernel of the dual quartic multiplication. Thus if $m/n^{3/2}\le 1/\sqrt3-\epsilon$ there is positive cubic freedom for all sufficiently large $n$, irrespective of higher coefficients of the first end. Combined with the constructive upper bound the exponent $3/2$ is sharp for the generic scalar four-jet test. The leading constant remains between $1/\sqrt3$ and $\sqrt{2/3}$. The necessity calculation concerns truncated scalar solutions only.
