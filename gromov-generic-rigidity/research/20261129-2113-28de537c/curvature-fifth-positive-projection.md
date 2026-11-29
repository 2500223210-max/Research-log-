# Generic fourth graph coefficients remove all cubic scalar components at order five

Fix $c>1/\sqrt{12}$ and suppose $m=\dim I\sim c n^{3/2}$. For sufficiently large $n$ a general **four-jet of the first graph** has only affine coordinate three-jets in the projection of its **order-five scalar solution space**. In particular for $1/\sqrt{12}<c<1/\sqrt3$ the generic order-four projection is nontrivial whereas the order-five projection is trivial after normalization. This proof does not establish necessity of $1/\sqrt{12}$ and does not replace the prior row-containment step for actual equal-metric maps.

Use the notation of curvature-fifth-projected-symbol.md. Fix general quadrics $I$ and normal Hessian $h:S^2V\to W$ with kernel $I$, and fix any cubic graph tensor $C$. A nonzero normalized scalar cubic $U$ in an order-five solution lies in $g_3=(IV)^\perp$, with $U(a,b,d)=B_a h_{bd}$. Thus $\operatorname{rank}B$ is the essential number of variables of $U$. A fourth lift determines symmetric coefficient rows $B_{ab}$ uniquely. The candidates consisting of $U$ and one fourth scalar coefficient (not yet imposed to satisfy order five) form a constructible family of dimension at most
$$
                  \binom{n+2}{3}+\binom{n+3}{4}
                  =n^4/24+O(n^3).
$$
This coarse bound does not require maximal ranks of any intermediate projections.

**Free part of the fourth graph layer.** Let $D\in W\otimes S^4V^*$ denote the varying graph fourth derivative. For fixed $U$ and fixed fourth lift, take the difference of the fifth scalar equations on $Q_i\otimes(vQ_j)$ and $Q_j\otimes(vQ_i)$ for each $v$. The contributions $B_vD(Q_i,Q_j)$ cancel. Up to an irrelevant common factor, what remains linear in the variable $D$ is
$$
         \langle B Q_j,D(Q_i,v,\cdot)\rangle
        -\langle B Q_i,D(Q_j,v,\cdot)\rangle .
$$
Here $BQ_j:V^*\to W^*$ and the pairing contracts the remaining direction and normal slots. All terms involving $C$ and $B_{ab}$ are fixed. We only need this necessary list of fifth conditions. A general $I$ in this sparsity range has no degree-four syzygies except the skew Koszul relations, by the three-variable-block test of curvature-explicit-fourth-threshold-range.md ($m=O(n^{3/2})<\binom{\lfloor n/3\rfloor}2$ eventually). Hence **all** choices of $D(Q_i,\cdot,\cdot)$ in $W\otimes I^\perp$ are independently prescribable: their values at $Q_j$ are all zero, so their extension to a fourth tensor is exactly the dual multiplication problem with its Koszul obstructions satisfied. This is only a subspace of the available variations, sufficient for the lower rank bound.

**Two small sets of test directions.** Set $k=\lfloor2\sqrt m\rfloor$ and $l=\lceil2\sqrt m\rceil$. On a general $I$ each nonzero cubic in $g_3$ has essential dimension at least $k$. Indeed for each $1\le e<k$, the incidence cost $me$ for $I$ to annihilate the gradients of a fixed essential-$e$ cubic beats its projective parameter dimension as soon as $m\ge n+(e-1)(e-2)/6$, which holds throughout this range for large $n$. Independently the largest corank of any nonzero quadric in $I$ is less than $\lceil\sqrt{2m}\rceil$, since the corresponding determinantal codimension is at least $m$. These are open conditions valid simultaneously.

Choose $k$ normal directions $W_0\subset W$ so that the restriction $B_0:V\to W_0^*$ has rank $k$. For every nonzero $Q\in I$, the composed map $D_Q=B_0 Q:V^*\to W_0^*$ has rank at least $k-\lceil\sqrt{2m}\rceil$. Choose $l$ covectors simultaneously so that no nonzero $D_Q$ annihilates all of them. This is possible because at a fixed $[Q]$ the excluded set of ordered covectors has codimension at least $l(k-\lceil\sqrt{2m}\rceil)>m-1$ (the leading factor is $2(2-\sqrt2)>1$ times $m$). Impose also ordinary linear independence and let $Y$ be their span and $X=\operatorname{ann} Y\subset V$. The projected matrices $D_i\bmod X\in W_0^*\otimes(V/X)$ for a basis $Q_i$ are linearly independent. The two test spaces may depend on $U$; the estimates apply separately to every fiber over the candidate family.

**Rank of the alternating fifth equations.** Restrict the independent choices $D(Q_i,\cdot,\cdot)$ to $W_0\otimes I^\perp$. For the variables with first index $i$ and rows $(i,j,v)$ with $j>i$, the transpose sends tuples of linear multipliers $v_j$ to
$$
       \sum_{j>i} D_j v_j\ \pmod{W_0^*\otimes I}
       \quad\text{in }W_0^*\otimes(S^2V/I),
$$
where $D_j=B_0Q_j$ and multiplication acts in the symbol factor. Restrict $v_j\in X$. Before reduction modulo $I$ the displayed sum vanishes only if all $v_j=0$: after choosing a complement of $X$, its mixed component in $W_0^*\otimes(V/X)\otimes X$ is the ordinary tensor sum of the independent projected matrices with the $v_j$. Reduction can lose at most $km$ in rank. Thus one diagonal block has rank at least $(m-i)(n-l)-km$ even if this estimate is negative. The full row blocks, ordered by smaller index $i$, involve only variables from columns $i$ and $j>i$. This block upper triangular pattern gives at least the sum of diagonal ranks (select the corresponding independent square minors in each block). The net cost in the actual graph fourth layer is therefore at least
$$
      (n-l)\binom m2-km^2
         =\tfrac12 c^2 n^4-o(n^4).
$$
This exceeds the entire candidate dimension $n^4/24+O(n^3)$ for $c>1/\sqrt{12}$. At fixed $U$ and fixed compatible fourth lift the conditions are affine linear in $D$, so the incidence of any nonzero candidate cannot dominate the fourth graph layer. One obtains a nonempty Zariski-open four-jet set after generic projection. All incidence dimension arguments may be made over the complex numbers and transferred to general real graph data. Enlarging $m$ beyond a successful sparsity range is also possible by deleting normal components and zero-extending candidate scalar coefficients, as in the order-four proof. This argument settles the fifth-order positive direction above the stated leading constant, not the transition throughout the interval between it and the known fifth plateau.
