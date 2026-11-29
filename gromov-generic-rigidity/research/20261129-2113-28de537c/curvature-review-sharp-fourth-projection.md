# Sharp leading threshold for the complete order-four scalar projection

Write $p=\binom{n+1}{2}$, $H\subset S^2V^*$ of dimension $r$, $I=H^\perp$ of dimension $m=p-r$. For fixed $\epsilon>0$ and large $n$, a general graph three-jet with $m\ge(1/\sqrt3+\epsilon)n^{3/2}$ has only affine coordinate three-jets in the projection of its order-four scalar solutions. Conversely for $m\le(1/\sqrt3-\epsilon)n^{3/2}$, a general $I$ admits a nonzero cubic in the normalized order-four projection for **every** choice of normal cubic coefficients. Thus the leading constant is sharp for this finite projection, independently of neighborhood solutions. All ranks can be taken after complexification and are realized generically over the reals.

## Upper bound

Use graph gauge and subtract the affine combination matching the two-jet. The remaining scalar cubic $U$ has slices $B_i h$ for a unique linear map $B:V\to W^*$, where $h:S^2V\to W$ is onto. Its rank $e$ is the number of essential variables of $U$: the kernels of contraction with $U$ and of $B$ agree. For a basis $Q_i$ of $I$ put $D_i=B Q_i$, viewing the quadric as a map $V^*\to V$, and put $C_i=C(Q_i,\cdot)$ for the normal cubic $C$. The necessary degree-four compatibility from curvature-review-auxiliary-codazzi.md is
$$
                \langle D_j,C_i\rangle-\langle D_i,C_j\rangle=0 .
$$
Take $m$ near the proposed upper cutoff, so $m<(n+1)(n+2)/6$. Ordinary generic cubic injectivity $I\otimes V\hookrightarrow S^3V$ makes the $C_i$ freely prescribable in $W\otimes V^*$, by duality separately in each normal component. For an elementary proof of cubic injectivity see curvature-symbol-degree-thresholds.md. If the $D_i$ span dimension $s$, choose a basis of the $m$ indices in which the first $s$ are independent and all others zero. The first $s$ give $\binom{s}{2}$ independent skew entries, and the last $m-s$ give $s(m-s)$ independent rectangular entries. Thus the cost at this fixed projective cubic is $sm-s(s+1)/2$.

On a general $I$, all ranks of quadrics of corank $e$ or more are avoided if $e(e+1)/2\ge m$, by projective incidence with the determinantal stratum. If a nonzero $Q\in I$ gave $BQ=0$, its image would be in the $(n-e)$-plane $\ker B$. Thus in this range $s=m$ and the cost $\binom m2$ exceeds the entire dimension $\binom{n+2}{3}-1$ of projective cubics for large $n$.

For the other $e$, one has $e=O(n^{3/4})$. For general $I$, every nonzero covector $\lambda$ has $I\lambda=V$: failure would put a complex rank-at-most-two form $\lambda\odot\mu$ into $H$, while these forms are parametrized by two projective covectors and $m>2n-2$. Apply a linear functional on the output of $B$ giving a nonzero row $\lambda$. Its evaluations on $D_i$ span an $n$-space, so $s\ge n$. The cost, increasing with $s$, is at least $nm-n(n+1)/2$, of order $n^{5/2}$. Projective cubics with $e$ essential variables have dimension at most $e(n-e)+\binom{e+2}{3}-1=O(n^{9/4})$. The incidence is again too small. There are only finitely many strata at each $n$. This proves absence of a nonzero normalized cubic on a general graph three-jet; rank of the fixed-dimensional linear system in $B$ is itself an open condition. To increase $m$ beyond the cubic-injectivity range, delete normal rows and cubic components from a successful witness. A solution on the reduced tuple would give a solution on the old tuple by zero extension of its normal coefficient rows, since every old annihilator still annihilates the retained rows.

## Lower bound for all fourth-order constraints

A nonzero cubic at the normalized two-jet lies in $g_3=(IV)^\perp$, of dimension at least $\binom{n+2}{3}-mn$. For every such $U$ its $B$ is determined. Let $P$ be the prospective scalar fourth derivative. Projecting the degree-two Taylor equations of $D^2u=b\cdot D^2F$ onto $I$ gives the inhomogeneous linear system
$$
 P(Q,v,w)=B_v C(Q,w)+B_w C(Q,v),\quad Q\in I .
$$
Solvability is sufficient: after these projected equations are satisfied the remaining Hessian lies in $H$ for each pair $v,w$, and the symmetric coefficient $D^2 b(v,w)$ may be chosen freely to match it. The homogeneous fourth map is the transpose of multiplication $I\otimes S^2V\to S^4V$. Thus **all** the fourth-order restrictions on cubic $U$ together can impose at most its kernel dimension $N_4$, including syzygies beyond the skew Koszul ones. A bound on only the number of known Koszul constraints would not suffice.

For $m=O(n^{3/2})$ a block witness gives $N_4\le\binom m2+O(n^{5/2})$ generically. Partition the variables into block sizes $b_i$ between $b$ and $2b$, with $b$ a sufficiently large constant times $\sqrt n$. Choose independent spaces $I_i$ of pure block quadrics with $m_i=\dim I_i\le(b_i+1)(b_i+2)/6$, summing to $m$. This is possible because total capacity is at least $bn/6$. Choose each block's cubic multiplication injectively, and set $I=\bigoplus I_i$. In multidegree $(3,1)$ only the triple block can supply a generator, so its cubic injectivity leaves no relation. In $(2,1,1)$ the double block is uniquely determined and multiplication injects. Four distinct blocks have no input. In degree pattern $(2,2)$ the two images $I_i\otimes S^2V_j$ and $S^2V_i\otimes I_j$ meet precisely in $I_i\otimes I_j$, by choosing vector space complements. This gives $\sum_{i<j}m_i m_j\le\binom m2$ relations. Each remaining pure block contributes at most its whole input dimension $m_i\binom{b_i+1}{2}$; their sum is $O(nb^3)=O(n^{5/2})$. Kernel dimension is upper semicontinuous, so the bound holds for general $I$.

Consequently the normalized third-order projection from the fourth-order kernel has dimension at least
$$
          \binom{n+2}{3}-mn-\binom m2-O(n^{5/2}).
$$
Below the stated cutoff its leading cubic coefficient is positive. This yields genuinely liftable nonzero **finite scalar jets** for general first ends. It does not construct actual non-affine solutions on a neighborhood or noncongruent equal-metric immersions.
