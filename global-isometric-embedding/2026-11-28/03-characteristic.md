# A forced osculating sphere in infinitely many critical dimensions

Let $d=2^k\ge2$, $M=\mathbb {RP}^{d}\times\mathbb {RP}^{d}\times\mathbb {RP}^{2d}$, $n=4d$, and $N=n(n+1)/2$. For every smooth immersion $F:M\to\mathbb R^N$ with full first normal space at each point, and for **every** smooth symmetric two-tensor $h$ on $M$, there is a point at which $h$ belongs to the span of the shape forms. In particular, for $h=F^*e$, some point admits a nonzero normal vector $\eta$ satisfying $\langle II,\eta\rangle=g$. Equivalently, the sphere centered at $F(x)+\eta$ through $F(x)$ has second-order contact with the immersed manifold at $x$. Without the full-rank hypothesis there is the disjunction of this conclusion with a failure of full first normal rank. This is a global necessary condition, not a metric counterexample.

Write $T=TM$ and $\nu$ for the normal bundle. If $II^*:\nu\to\operatorname{Sym}^2T^*$ is injective, its cokernel $K$ has rank $n$ and stable class $[\operatorname{Sym}^2T]+[T]-N$. A tensor field $h$ defines a section of $K$. Its zeros are precisely the claimed points. It suffices to show $\langle w_n(K),[M]_2\rangle=1$. In particular, a transverse section has odd cardinality of zeros. No transversality is assumed of the specific metric section in the statement.

For $d_1=d_2=d$, $d_3=2d$ and tautological lines $L_i$, there is the actual stable identity $T\oplus3=\bigoplus_i(d_i+1)L_i$. Apply $\operatorname{Sym}^2$ to both sides; the squares of the individual line bundles are trivial. If $x,y,z$ denote $w_1(L_i)$, this gives
$$
w(K)=\frac{\prod_{i<j}(1+x_i+x_j)^{(d_i+1)(d_j+1)}}{\prod_i(1+x_i)^{2(d_i+1)}}.
$$
Computations take place in $\mathbb F_2[x,y,z]/(x^{d+1},y^{d+1},z^{2d+1})$. Since $d$ is a power of two this is
$$
P (1+x^d+z^d)(1+y^d+z^d),\quad
P=\frac{(1+x+y)(1+x+z)(1+y+z)}{(1+x)^2(1+y)^2(1+z)^2}.
$$
Indeed, the two factors $1+z^{2d}$ from the cross terms multiply to one. Each inverse square has only even powers, all with coefficient one. The terms with all three exponents even in the numerator of $P$ are $1+x^2+y^2+z^2$. Thus the coefficient of $x^i y^j z^\ell$ in $P$ at nonnegative even exponents is $1+\mathbf 1_{i>0}+\mathbf 1_{j>0}+\mathbf 1_{\ell>0}$ modulo two. In extracting $x^d y^d z^{2d}$ in the displayed expression, terms paired by $x,y$ cancel. The factors $1,x^dy^d,z^{2d}$ remain, with respective contributions $0,0,1$.

The Gauss equation at a single osculating point does not contradict an arbitrarily prescribed curvature tensor. One may allocate a normal direction to a nonzero multiple of the metric and solve Gauss for the residual curvature whenever a spare normal is available. The new restriction concerns the presence of such points on the same compact immersion, so propagating a pointwise exclusion requires additional information.
