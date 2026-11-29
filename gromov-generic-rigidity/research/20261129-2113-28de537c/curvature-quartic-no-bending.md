# A cubic block removes all quartic Gram ambiguity

Write $S^jA$ for the degree-$j$ polynomial space on $a$ generators. The nested real-pair argument of curvature-real-pair-closure.md needs $I_2 S^2V=S^4V$, with $I_2=H^\perp$. This is ordinary degree-four generation by a quadratic ideal. The earlier symmetric-square multiplication tests for unrestricted Gauss competitors (compare globalalt-gauss-stress-induction.md) instead require two factors from the chosen space and additional stress information. The present statement presupposes row containment.

## A cubic block in any number of variables

For $a\ge1$ let $m=\lceil(a+1)(a+2)/6\rceil$. General $m$ quadrics $Q_i$ in $a$ variables satisfy
$$
                       \sum_i Q_i A=S^3 A .
$$
Here the number of generators is the smallest permitted by the dimension count. A nonzero annihilating dual cubic $F$ has some essential number of variables $e$. These are the variables remaining after quotienting out the kernel of the directional derivative map $v\mapsto \partial_v F$; choose a basis adapted to that kernel. The dimension of its derivative space is exactly $e$. The projective parameter space for such cubics has dimension at most $e(a-e)+\binom{e+2}{3}-1$, by choosing the essential subspace and the cubic on it. For fixed $F$ all $m$ quadrics must annihilate its derivative space under the symmetric tensor pairing. These are exactly $me$ independent linear conditions on their ordered coefficients. Therefore a general tuple works if
$$
          m\ge a-e+(e+1)(e+2)/6 \qquad(1\le e\le a).
$$
The right side is convex, with endpoint values $a$ and $(a+1)(a+2)/6$. The latter is at least the former for every positive integer $a$. This proves the claim by incidence dimension, also over the reals since the rank condition is a nonzero polynomial minor with rational coefficients.

If an explicitly prescribed integer example is wanted, set $D=\binom{a+2}{3}$. Index all the coefficients of the ordered quadrics starting at $j=0$. Give coefficient $j$ the value $T^{(D+1)^j}$ with $T=D!+2$, using usual monomial bases. Any nonzero full-size minor has degree $D$; the base-$D+1$ encoding gives distinct exponents to its distinct monomials. The sum of absolute coefficient values is at most $D!$ by determinant expansion, because each multiplication entry is zero or one coefficient variable. At this positive integer $T$ the leading term dominates all lower ones. Thus this particular tuple works without testing any minors numerically.

## Quartic conclusion and range

Split $V=A\oplus B$, $b=n-a$. For $I_2$ take the above $m$ quadrics on $A$ together with all $p_b=b(b+1)/2$ pure quadrics on $B$. Every quartic monomial either has $A$-degree at least three or $B$-degree at least two. It therefore belongs to the ideal. The generators are independent for a general choice (and for the explicit choice, by the same determinant encoding). The resulting rank witness and enlargement give a generic nested Gram uniqueness test for
$$
           r\le p_n-\min_{1\le a\le n}
                 \left(\left\lceil(a+1)(a+2)/6\right\rceil+p_{n-a}\right).
$$
In particular $n=4l$, $a=3l$, gives $r=6l^2-1$, strictly above $\lfloor n^2/3\rfloor$ for $l\ge2$. Taking $a$ near $3n/4$ gives $r\ge3n^2/8-O(n)$. Balancing the dimension lower bound $m\ge(a+1)(a+2)/6$ against $p_b$ shows that $3/8$ is the best asymptotic leading coefficient for this particular independent cubic-block/quadratic-block construction. This bound does not limit quadrics with coupled blocks or a direct general quartic test.
