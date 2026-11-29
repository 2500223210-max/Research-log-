# Seventh-order cubic projection: a new five-symbol bracket and a sparse-witness obstruction

Let $a_j=\dim S^jV$, $m=n+1$, $c_j=\binom mj$, and $e=mc_2-c_3$. Write $P_i$ for the order-two Hessian row operators, $C_a=[P_i,P_j]$ for an oriented pair label $a=(i,j)$, and $D_b$ for the iterated three-brackets indexed by a basis modulo Jacobi. Write $Q_i,T_a,Z_b$ for their symbols of orders two, three and four and $A=S(V)/(I)$ for $I=(Q_i)$. Assume the ordinary symbol Koszul presentation through degree seven. This holds on a generic symbol for $n\ge12$: for the coordinate squares and the square of the sum, Boolean multiplication from degree five to seven is injective by the $(k+2)$-set-sum induction in jacobian-fifth-projection-data.md. The relation reduction for that last generator and the Koszul complex on the squares give the stated presentation; equivalently the Euler ledger for the degree-seven quotient follows directly by subtracting the degree-five Boolean dimension from the degree-seven one.

## What the seventh layer buys

Relative to the sixth test there are $ma_5$ additional original scalar equations, from evaluating five derivatives of each $P_i u$. Their degree-seven principal rank is $ma_5-a_3c_2+nc_3$. In the degree-six remainder one can use cubic polynomial multiples of the order-three commutator symbols $T$. Their multipliers are in $A_3$ of dimension $a_3-nm$. Even when the $T$'s are independent, their products commute. Thus there are at least $\binom{c_2}2$ independent relations between these multiples, given by exchanging two distinct $T$'s; independence follows from $\Lambda^2\langle T\rangle\subset \langle T\rangle^{\otimes2}$. The upper limit for their additional rank at this degree is
$$
(a_3-nm)c_2-\binom{c_2}2.
$$
At differential degree five there are two kinds of additional rows, with expected ranks $ne$ and $\binom{c_2}2$:

* Evaluate first derivatives of $D_b$, whose new symbols are $\xi Z_b$.
* Form $E_{aa'}=[C_a,C_{a'}]$ for each unordered pair of distinct pair labels. These operators have order at most five and **cost seven** in the original truncated equations. In each product the outer $C$ is used in its order-three form as a smooth-coefficient differential multiplier on the inner order-four consequence. Expanding the outer $C$ as two composites of $P$'s would give a redundant apparent cost of eight. At principal order the symbol of $E$ is the Poisson bracket of the moving cubic symbols. Its actual coefficients use the graph four-jet for this principal part.

The ranks in these three layers add to $ma_5$ exactly. Degrees five and six here refer to actual differential order, distinct from the raw cost seven. In particular $T_aT_{a'}$ accounts for an unavoidable extra bracket before any eighth original equations are imposed.

## A finite sufficient test for equality of the seventh and fourth cubic projections

On a graph jet already satisfying the three sixth-order rank conditions in jacobian-sixth-projection-obstruction.md, check the following maps:

1. In $A_6$ the multiplication $A_3\otimes\langle T_a\rangle\to A_6$ has kernel exactly the elementary skew tensors with coefficients $T_{a'}$.
2. In $A_5$ the existing $A_2 T_a$ columns, all the $\xi Z_b$, and all the symbols of $E_{aa'}$ are jointly independent, using only the already prescribed Jacobi quotient in the $Z$ labels.

If these hold, select independent rows of descending actual degree as in the sixth-order criterion. At degree six select principal rows of degree six and independent new multiples modulo them. At degree five retain the older rows and append the two new lists. All other sixth-order independent rows persist, and the new rows just exhaust the additional raw count. Thus the cubic projection remains exactly the fourth-order one, uniformly in all unused higher graph coefficients. This is sufficient, not necessary: extra relations might descend to fourth order still leaving every previously compatible cubic extensible. Without the rank assumptions the exact finite test is again $a_3-\operatorname{rank}\mathcal R_{\ge3}+\operatorname{rank}\mathcal R_{\ge4}$ with all original ordinary equations through seventh order. Numerically a rank difference requires a separate nuisance-rank bound for Zariski generic transfer.

At $m=n+1$ both indicated tests fit their ambient dimensions with a strict asymptotic margin: at degree six the additional rank has order $n^5$ in an ambient space of order $n^6$, and at degree five the combined three upper lists have order $n^4$ in an ambient space of order $n^5$. This arithmetic does not by itself prove positive cubic dimension.

## An explicit non-Koszul cubic multiplier in the three-moment sixth-order witness

In the notation of jacobian-sixth-sparse-plateau.md, fix five positions of the same group. Let $l_i=x_{s_i}+\lambda_a x_0$, let $V_{hi}=c_{s_i}^h$ for $h=0,1,2$, and take independent vectors $\alpha,\beta\in\ker V$. Put $A_{ij}=\alpha_i\beta_j-\beta_i\alpha_j$. For these labels set
$$
L_{ij}=A_{ij}\prod_{v\ne i,j}l_v,
$$
where the product runs over the five chosen positions only; use zero on all other pairs. These are genuine cubic polynomial multipliers. For each $h,j$, $\sum_i c_{s_i}^h l_i L_{ij}$ equals $(\prod_{v\ne j}l_v)\sum_i c_{s_i}^h A_{ij}=0$. Hence $\sum_{i<j}L_{ij}T_{ij}=0$ identically in the ordinary polynomial ring. This is not an elementary pair-exchange relation, even after quotient by the model quadrics: setting the graph-symbol variables $u,Z,Y$ to zero annihilates both $(Q)$ and all $T$ coefficients while leaving at least one nonzero $L_{ij}$.

More generally $t$ moments on $t+2$ positions give such a degree-$t$ multiplier using the same two-dimensional nullspace. Thus four moments are necessary to avoid this mechanism in a seventh-order sparse-pencilled proof. With four moments, components whose multiplier has zero or one old $Y$ slot do separate by four-point Vandermonde, since the product $l_iL_{ij}$ has degree at most four. The remaining mixed component whose multiplier is linear in markers and linear in the old quadratic tags contains the required Koszul pair exchanges. I have not proved that these exhaust it. Nor does the sparse counterexample decide whether the generic seventh-order cubic projection shrinks. These are two different unsettled points.
