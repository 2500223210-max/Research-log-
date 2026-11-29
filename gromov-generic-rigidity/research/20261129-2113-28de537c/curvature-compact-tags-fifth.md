# Sparse directional tags and the fifth-order plateau

For each fixed $c<\sqrt2/9$, all sufficiently large $n$, and $n+1\le m\le c n^{3/2}$, the complete projected scalar three-jet kernel at order five equals its counterpart at order four for a general first graph three-jet and any fourth graph layer. The comparand is the set of cubic components that can be extended; the fourth coefficient of the extension is adjustable. The symmetric two-tags-per-directed-pair construction already proves $c<1/9$. Keeping only one orientation of each pair of groups improves the coefficient to $\sqrt2/9$.

## Choice of quadrics and data

Use symbol variables in four disjoint groups: $b$ variables $x_s$ spanning $P$, $y$ variables spanning $Y$, a set $Z$ of $k=4(\lceil\sqrt{2m}\rceil+1)$ variables, and $2G$ axes $u_a,v_a$, where $G=\lceil m/b\rceil$. Partition generator indices into groups $a$ of size $b_a\le b$, all of size $b$ except possibly the last. Write $i=(a,s)$, $1\le s\le b_a$. Choose $m$ independent quadrics $g_i$ in $Z$ with no degree-three syzygies and just the expected Koszul relations through degree five. The four-coordinate-block edge witness of curvature-fifth-projected-symbol.md applies since $\binom{\lfloor k/4\rfloor}{2}\ge m$. Adjoining the other polynomial variables preserves the minimal syzygies. With distinct real $c_s$ put
$$
                 Q_{a,s}=g_{a,s}+(u_a+c_s v_a)x_s .
$$
Writing a scalar $t$ in front of the mixed term, the special fiber $t=0$ has maximal multiplication ranks through five. For $t\ne0$ all these systems are linearly equivalent by scaling $u_a,v_a$. Thus $t=1$ still has maximal ranks; Koszul pairs and their linear multiples are independent because cubic multiplication is injective. Let $I$ be the span of these $Q_i$. Projection onto the pure $Z$ quadratic slots is injective on $I$.

As in the preceding note, on $A=S(V)/(I)$ it suffices to make the classes $L T_{ij}$ jointly independent for all linear $L$, where
$$
        T_{ij}=\sum_d (\partial_d Q_i)E_{jd}-(\partial_d Q_j)E_{id}\quad\bmod I.
$$
The classes $E_{jd}\in A_2$ encode the freely specifiable data $C(Q_j,d)$. Duality of injective $I\otimes V\to S^3 V$ ensures these are the slices of one symmetric normal third derivative. Set all slices to zero except those in the differentiation directions $u_a,v_a$ described next.

For a target generator index $j$ in group $h$ retain tags $E_{j,u_a},E_{j,v_a}$ precisely when $a\le h$. Thus all within-group tags are retained, but across two groups only the orientation from the earlier group to the later one is used. Choose all retained tags as quadrics in $Y$ whose products with all $Y$ coordinates are jointly independent. For $q_{\mathrm{tag}}=2\sum_{h=1}^G h b_h$ this is possible if $q_{\mathrm{tag}}\le(y+1)(y+2)/6$ by the elementary sparse cubic multiplication lemma. In particular the tags themselves are independent.

## Injectivity and transfer

Write a relation with skew matrix of linear entries $L_{ij}=-L_{ji}$ and sum using the lifted representatives above. Split each entry into its $Y$ part and its part on the complementary space. The generators contain no $Y$ variable, so these parts may be tested separately in bidegrees $(1,3)$ and $(2,2)$ respectively, with the second degree counting $Y$ factors.

In $(1,3)$, independence of the tags times $Y$ forces, for every retained group $a$ and target index $j$ and every $Y$ coordinate, the corresponding scalar coefficients in $\sum_s L_{(a,s),j}x_s$ to vanish. Independence of the $x_s$ kills those $Y$ components. In $(2,2)$, independence of the tags gives the two quadratic relations
$$
            \sum_s L_{(a,s),j}x_s\in I,\qquad
            \sum_s c_s L_{(a,s),j}x_s\in I
$$
for the non-$Y$ components. Both left sides have zero pure $Z$ projection, hence they vanish as actual polynomials. In the first equation the coefficient of $x_s$ times any variable outside the set of that group's $x$ variables kills the corresponding coefficient of $L_{(a,s),j}$; $x_s^2$ kills its diagonal coefficient. For every unordered pair of distinct indices $s,t$ the two equations yield two scalar conditions on the coefficients in $x_s x_t$, with determinant $c_t-c_s\ne0$. Thus $L_{(a,s),j}=0$ for every retained $(a,j)$. This covers all within-group entries and one triangle of the intergroup entries; skewness kills the other triangle. This last observation is why the unused tags can be set to zero.

At this special point the quartic product rank of $I$ has already reached its generic value, so the independent columns modulo $I S^2V$ transfer by the joint full rank minor. The degree-five presentation also already has all expected ranks, and these are ordinary open conditions. The fifth compatibility formula in curvature-fifth-projected-symbol.md now lets pure fourth variations cancel every fifth-layer residual, regardless of the prescribed fourth first-end coefficients.

## Budget and scope

If $b_G=b-r_0$ with $0\le r_0<b$, the exact count is $q_{\mathrm{tag}}=bG(G+1)-2Gr_0\le m^2/b+bG$. Thus its leading term is $m^2/b$ whenever $m/b$ grows, and the possible linear error is $O(m+b)$. Take $b=\lfloor n/3\rfloor$ and $y=n-b-k-2G$. For $m=O(n^{3/2})$, both $k=O(n^{3/4})$ and $G=O(n^{1/2})$ are $o(n)$, so $y=(2/3+o(1))n$ uniformly. The tag inequality follows with strict margin from $m^2 < b y^2/6$ to leading order, exactly $c<\sqrt2/9$. The ratio $b/n=1/3$ maximizes $b(n-b)^2$. These are bounds for this construction; no sharp five-order threshold is asserted. Throughout the displayed range the fourth projected dimension is positive and, by the known fourth-order calculation, equals $\binom{n+2}{3}-nm-\binom m2$. The same is now true at order five. No nonlinear isometric realization or infinite scalar solution is obtained from an isolated finite extension.
