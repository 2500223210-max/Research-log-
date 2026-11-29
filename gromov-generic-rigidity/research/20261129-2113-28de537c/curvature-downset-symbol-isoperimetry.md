# A weighted rank inequality for downsets

Let $A$ be a nonempty finite downset in the nonnegative integer lattice in dimension $n$, with maximum total degree $s$. Write $B=(\bigcup_j(A+e_j))\setminus A$. For the ordinary symmetric gradient, let $D_A$ map the terminal vector coefficients indexed by $(i,\beta)$, $\beta\in B$, to the metric coefficients indexed by $(i,j,\alpha)$, $i\le j$, $\alpha\in A$. Then
$$
                       (s+2)\operatorname{rank}D_A > n^2|A|.
$$
In particular at $s=n^2-2$ every such downset gives strictly negative surplus $|A|-\operatorname{rank}D_A$.

Use derivative-normalized coefficients. The row is the sum of the columns $(i,\alpha+e_j)$ and $(j,\alpha+e_i)$, retaining only terminal indices; repeated columns have coefficient two. Split by $\gamma=\alpha+e_i+e_j$. A vertex $i$ in this block represents $\beta=\gamma-e_i\in B$. Give the vertex weight
$$
                  w_i=\sum_{j:\,\beta-e_j\in A}\beta_j .
$$
An ordinary edge links two retained columns; a single retained summand anchors its vertex, and a repeated summand gives a loop. The sum of all weights over all blocks is $n^2|A|$. Indeed each terminal $\beta$ appears once for every component $i$, and for each fixed $j$ each nonempty $j$-parallel lattice fiber of $A$ is an interval starting at zero. Its exit edge has weight $\beta_j$ equal to the number of points in the fiber.

In a connected block component with an anchor, loop, or odd cycle, the row equations force every kernel entry to vanish. Its rank equals its vertex count, and each weight is at most $|\beta|\le s+1$. In an unanchored loopless bipartite component with sides $I,J$ of sizes $a,b>0$, the rank is $a+b-1$ since the kernel has one alternating parameter. Every term of the weight at $i\in I$ comes from an edge to $j\in J$ and equals $\gamma_j$. The component weight is consequently at most
$$
 a\sum_{j\in J}\gamma_j+b\sum_{i\in I}\gamma_i
 \le \max(a,b)|\gamma|\le (a+b-1)(s+2).
$$
An isolated unanchored vertex has zero weight. Thus every component has weight at most $s+2$ times its rank. At least one component gives strict inequality: take the end $he_1$ of the first coordinate axis in $A$, so $(h+1)e_1\in B$. Its component with $i=1$ has a loop from the row $(1,1,he_1)$. Summing proves the strict bound.

The threshold for nonnegative surplus is exact: at $s=n^2-1$ the complete total-degree downset has $|A|=n|B|$, and $D_A$ is injective. Its kernel is a homogeneous vector polynomial of degree $s+1\ge2$ with zero symmetric gradient. The identity expressing every second derivative as a linear combination of first derivatives of the symmetric gradient makes that polynomial affine, hence zero.

The zero-surplus threshold concerns only the displayed combinatorial difference. The based incidence count has a further additive target dimension $q$, and a projection-fiber orbit bound may increase it further. Strict negativity by itself does not exclude an avoidance codimension greater than $n$. Without an orbit correction that exclusion at a specified $q$ would require $\operatorname{rank}D_A-|A|\ge q-n$.

## The additive bound at the penultimate degree

For $M=n^2$ and $s\le M-2$ one in fact has
$$
                 \operatorname{rank}D_A-|A|\ \ge\ \binom n2 .
$$
Call $M$ times a component's rank minus its weight its slack. All slacks are nonnegative. Every component has weight at most $|\gamma|$ times its rank, as follows from the bipartite estimate and the vertex bound $w_i\le|\gamma|-1$ in a component of full rank. A component containing a loop has slack at least one.

Fix $i<j$. Let $t$ be the largest integer with $te_i\in A$. For every $1\le l\le t$, take the largest $h_l$ such that $\alpha_l=le_i+h_le_j\in A$. The row $(j,j,\alpha_l)$ has a terminal loop. These $t$ distinct blocks contribute slack at least $t$. An additional block comes from the row $(i,j,te_i)$, with $\gamma_*=(t+1)e_i+e_j$. The column with boundary index $(t+1)e_i$ is present, so this component has positive rank and contributes at least $M-(t+2)$ slack. Its $j$-coordinate is one, whereas the loop blocks have $j$-coordinates at least two. The pair contributes at least $M-2$ altogether, also when $t=0$. Every counted block has support exactly $\{i,j\}$, so costs for distinct pairs add. Moreover each pure-axis endpoint gives a loop with singleton support. Consequently, writing $c=\binom n2$,
$$
 M(\operatorname{rank}D_A-|A|)\ge c(M-2)+n > (c-1)M ,
$$
because $M-2c+n=2n$. Integrality proves the assertion. The projected incidence dimension estimate using only the based-domain correction $+q$ can therefore certify at most $q-c\le n-1$ for $q\le n(n+1)/2-1$. This bounds that specific count. A separate lower bound on the dimensions of rotation orbits in the partner fibers changes the estimate and is outside this exclusion.
