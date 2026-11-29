# Exact number of fixed slices of the smallest dimension

Let $V$ be a real $n$-space, $p_j=j(j+1)/2$, $p=p_n$, and $0\le r<p$. Choose the smallest $k$ with $p_k\ge r+1$, and put $m=p-r$, $t=p_k-r$. The smallest number of predetermined $k$-planes that detect every $b\notin H$ for a general $r$-plane $H\subset S^2V^*$ is
$$
                         L=\lceil m/t\rceil.
$$
Detection means that $H+\mathbb Rb$ restricts injectively to at least one of the planes. In particular exactly $m$ planes are necessary when $p_k=r+1$. If $k=n$, the single plane $V$ suffices.

Set $K=H^\perp$. A slice $U$ on which $H$ restricts injectively gives a test space $K_U=K\cap S^2U$ of dimension $t$. Indeed its annihilator in $S^2U^*$ is the restriction of $H$. An extra $b$ is detected there precisely when it does not annihilate $K_U$. A slice failing injectivity on $H$ detects nothing. Thus detection of every extra $b$ is equivalent to the useful test spaces spanning $K$, proving the lower bound for every $H$.

For the converse, minimality of $k$ gives $r\ge p_{k-1}$, hence $t\le k$. Partition $m$ indices into $L$ nonempty groups of sizes $s_i\le t$. Choose vectors $v_j$ and for each group choose a plane $U_i$ containing all its vectors. The following open conditions can hold simultaneously:

* The $m$ squares $v_j^2$ are linearly independent.
* For each group $i$, the squares outside it span $S^2V/S^2U_i$ after projection.

Here is an elementary real parameter argument. Use an independent invertible matrix for each group and take its first $s_i$ columns as that group's vectors and its first $k$ columns as its plane. Arbitrary independent ordered $s_i$-tuples extend to these matrices. General $m$ squares are independent since squares span $S^2V$; within-group vector independence is a further nonempty polynomial open condition. For a single fixed $i$, freeze its matrix. There are $m-s_i\ge p-p_k$ outside vectors; arbitrary outside squares can span the quotient since all squares span it. This nonempty polynomial open condition on outside vectors intersects the nonempty open of within-group independent vectors, and these tuples extend to matrices. Thus for each individual requirement some minor is a nonzero polynomial in the matrix entries (for quotient minors one may use the basis of $S^2U_i$ supplied by the first $k$ columns). The product of one such witness minor per requirement and all matrix determinants is a nonzero real polynomial. A single real parameter point meets them all.

Let $K$ be the span of these $m$ squares. Its map to every slice quotient is onto, so each $K_{U_i}$ has dimension $t$ and contains all squares of its assigned group. Together these test spaces span $K$. Now freeze the planes. For variable $K$ the quotient rank conditions are open, and on their full-rank charts ordinary elimination gives rational bases of the intersections. The rank-$m$ span condition is therefore open as well, and holds at the constructed witness. This gives a nonempty Zariski-open set of $H$, dense in the real Grassmannian. Smaller dimensional slices cannot detect an $(r+1)$-space at all.
