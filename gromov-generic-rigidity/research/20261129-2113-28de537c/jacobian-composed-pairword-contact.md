# Iterating true third-order commutators gives sublogarithmic scalar contact

For $m=n+1$, a general first graph jet excludes every nonzero normalized scalar cubic in the projection of the order-$D$ Hessian row solution space for
$$
D\le(15+o(1))\frac{\log n}{\log\log n}.
$$
This is a sufficient raw scalar truncation after row containment. The argument uses a single high graph layer and a fixed deep pair for each candidate. No lower bound on the essential variable rank of that cubic is needed.

## Actual top variation, including the second-order coefficient

In horizontal graph coordinates set $h=F''$, $P_i=Q_i(x)\partial^2$ for a smooth row chart of the annihilator of $h$, and $C_{ij}=[P_i,P_j]$. Use the same Hessian frame minor to normalize all $Q_i$, fixing their complementary entries. The coefficient of order three in $C_{ij}$ has symbol $T_{ij}=\{Q_i,Q_j\}$, up to Poisson sign convention. It is linear in derivatives of the rows and so uses graph derivatives through order three. The order-two coefficient is $Q_i^{ab}\partial_{ab}Q_j-Q_j^{ab}\partial_{ab}Q_i$. Its apparent dependence on graph order four cancels exactly: differentiating $Q_jh=0$ twice gives, on the free columns,
$$
(\partial_{ab}Q_j)h=-Q_j\partial_{ab}h
-(\partial_aQ_j)(\partial_bh)-(\partial_bQ_j)(\partial_ah).
$$
The first terms cancel after contraction against $Q_i$ and antisymmetrization because $F^{(4)}$ is symmetric. The fixed chart inverse is common to every row. Thus **both** coefficient arrays of $C$ are functions of graph derivatives only through order three. This holds throughout the chart.

Normalize the scalar candidate by $j^2u=0$. For a candidate satisfying the once-differentiated row equations one has $u'''(v,-,-)=B(v)h$ and $u'''\ne0$ implies $B\ne0$. Identify each $Q_i$ with its quadratic symbol and $BQ_i$ with the vector-valued linear polynomial formed by contracting one of its two slots with $B$. Define
$$
K_{ij}(B)=Q_j(BQ_i)-Q_i(BQ_j)
$$
with either consistent common sign. Variation of the order-three coefficient of $C_{ij}$ with respect to $F^{(3)}$, contracted against $u'''$, pairs the varied symmetric graph tensor against $K_{ij}(B)$, with a common nonzero factor. Indeed the two terms are $2Q_i^{ab}\delta(\partial_a Q_j)^{cd}u_{bcd}$ and its exchange. Substituting $u_{bcd}=B(b)h_{cd}$ differentiates the common chart relation once and gives the asserted contraction. This ordinary symmetric-tensor identity fixes the polynomial convention, regardless of repeated Hessian indices.

Let $\alpha,\beta$ denote two pair labels. Start with $[C_\alpha,C_\beta]$ and add $d=\ell-2$ further outer brackets on the left, with arbitrary pair labels $\gamma_1,\ldots,\gamma_d$. This is a genuine consequence of raw cost $D=3\ell+1$: in each associative summand the rightmost $C$ has cost four, and every outer $C$ is used as an actual differential operator of order at most three. Its actual Lie order is at most $2\ell+1$. Fix lower graph jets and the scalar candidate through that order. In the variation $G=\delta F^{(3\ell)}$, only a rightmost order-three coefficient can contribute. Reaching graph order $3\ell$ requires all $3\ell-3$ available outer derivatives to hit that same coefficient. A nonterminal coefficient has fewer derivatives available. The rightmost order-two coefficient, even after all derivatives, multiplies $u''=0$; letting any derivative strike $u$ instead would require its pre-differentiation graph order to be four, which was ruled out above. Thus each outer letter contributes its principal cubic $T_\gamma$. The variation of the entire bracket is pairing of $G$ with the vector polynomial
$$
\Big(\prod_{a=1}^d T_{\gamma_a}\Big)
\big(T_\alpha K_\beta(B)-T_\beta K_\alpha(B)\big)
$$
up to a common nonzero factor. Right bracketing with each extra outer letter multiplies by its symbol: the subtracted summands ending with the new letter cancel because the inner bracket's associative coefficients sum to zero. This remains valid for repeated labels or when an outer label also occurs in the deep pair. The graph tensor $G$ is fully symmetric but otherwise free, so the conditions count the dimension of this span in $W^*\otimes S^{3\ell}V$. No independence of different nonsymmetric slices of $G$ has been assumed.

## A nonzero deep pair for every nonzero scalar cubic

Ordinary polynomials satisfy $Q_i K_{jk}-Q_j K_{ik}+Q_k K_{ij}=0$. Generically the corresponding alternating polynomial $Q_i T_{jk}-Q_j T_{ik}+Q_k T_{ij}$ is nonzero for some three indices, as also seen at the explicit product witness below by turning on a single $T_{jk}$ and using a third nonzero $Q_i$. This condition can be imposed simultaneously with the other open tests. If all $T_\alpha K_\beta-T_\beta K_\alpha$ vanish, over the rational function field one has $K_\alpha=vT_\alpha$ with a single vector $v$ for every label. The alternating identity forces $v=0$. For a coprime pair $Q_i,Q_j$, the identity $K_{ij}=0$ then makes the degree-one $BQ_i$ divisible by $Q_i$, hence zero. A generic pair is coprime and $Q_i$ can simultaneously be chosen nondegenerate. Therefore $B=0$, a contradiction. Multiplication by a nonzero deep vector polynomial is injective on scalar polynomials over this integral domain. The deep pair may depend on the candidate without incurring a parameter cost.

## An elementary product witness retaining the factorial gain

Take disjoint sets $L,R$ of labels with sizes both $\lfloor n/10\rfloor$. Reserve independent principal-symbol variables $x_i,v_i$ for $i\in L$, a set $Z$ of $O(\sqrt n)$ variables and a set $Y$ of linearly many remaining variables. On $Z$ choose independent $g_i$ for all $m$ labels with injective $I\otimes V\to S^3V$ multiplication there, for instance one bilinear generator per distinct pair of three-coordinate blocks. In each multidegree supported on at most three such blocks the induced edges can be made disjoint monomials by separate variables at an endpoint; the resulting injection is an open condition and the finitely many local opens intersect. Adjoin the outside variables freely. Use
$$
Q_i=g_i+v_ix_i\quad(i\in L),\qquad Q_i=g_i\quad(i\notin L).
$$
The injectivity persists: replace the mixed terms by $t\,v_ix_i$, use openness at $t=0$ and scale all $v_i$ for $t\ne0$. Charts can retain an invertible row minor on the $Z$ quadratic slots.

Prescribe the first coefficient derivative of $Q_j$ in the $v_i$ direction to be a pure $Y$ quadratic $R_{ij}$ for $i\in L,\ j\in R$, with all other prescribed derivatives zero. The free slots include the $Y$ quadrics, and the already verified cubic multiplication injection gives exactly this freedom in a single symmetric normal graph third derivative, separately for all normal components. Thus $T_{ij}$ is, up to a fixed normalization factor, $x_iR_{ij}(Y)$ for each active pair. For each subset $J\subset L$ of size $d$, the products $\prod_{i\in J}R_{i,j_i}$ for the $|R|^d$ choices of $j_i$ are linearly independent for a generic list: partition $Y$ temporarily into $d$ independent sets of variables, and on the set for each $i$ choose $|R|$ independent quadrics. This is possible if $\binom{\lfloor |Y|/d\rfloor+1}{2}\ge|R|$. The products have tensor-product independence. Intersect these finitely many nonempty open conditions for all $J$. Distinct $J$ have distinct squarefree monomials in the independent markers $x_i$. Hence for ordinary generic graph jets the dimension of the span of $d$-fold products of available cubic symbols is at least
$$
\binom{|L|}{d}|R|^d .
$$
This is an ordinary absolute rank bound on scalar polynomials; neither the ideal of the principal quadrics nor normalization of slices in a quotient is needed here. All polynomial-open requirements can coexist in one irreducible chart of ordinary graph jets.

## Incidence and factorial scale

For fixed nonzero candidate and lower graph jet in the indicated open, the graph layer $F^{(3\ell)}$ must obey affine linear equations of rank at least the preceding product count. A candidate lies in the scalar jet space through degree $2\ell+1=2d+5$, of dimension at most $\binom{n+2d+5}{2d+5}$. Finite-dimensional algebraic incidence excludes such candidates at a general graph jet whenever the cost is larger. Indeed one may take the finite union over deep pairs on their nonvanishing charts; ordinary rational coefficients and nonzero minors suffice.

For $d=O(\log n)$ the logarithm of the ratio of cost to candidate budget is at least
$$
-5\log n+\log((2d+5)!)-\log(d!)-O(d)-O(d^2/n)
=-5\log n+d\log d+O(d+\log d).
$$
Thus any fixed $\epsilon>0$ and $d=\lceil(5+\epsilon)\log n/\log\log n\rceil$ suffice eventually. A diagonal choice of $\epsilon\to0$ gives $D=3d+7\le(15+o(1))\log n/\log\log n$. The lower-order candidate count is an evaluation bound only: deduction of the test from truncated row containment still requires the raw order $3\ell+1$. This establishes an upper bound and leaves optimal constants and a general matching lower bound undecided.

## Using an asymmetric seed, the leading constant improves from 15 to 3

Use the order-four seed $[P_c,C_{ij}]$ instead. Its raw cost is six and its normalized top graph layer is $F^{(5)}$. In $P_c C_{ij}$ both derivatives must hit the third-order coefficient of $C_{ij}$, giving precisely $Q_c K_{ij}(B)$. In $C_{ij}P_c$ all three derivatives hitting the right coefficient would give graph order five only times the zero scalar Hessian; sending any derivative to the scalar instead gives at most four. The pure second-order coefficient of the seed itself has no graph dependence above order five (the order-six potential of the commutator of three quadratic leaves cancels by the common inverse and zero-sum terminal marginal). The more general bookkeeping below shows that $L$ further third-order pair brackets multiply this seed symbol, at raw cost $3L+6$, scalar evaluation order $2L+4$, and top graph layer $F^{(3L+5)}$.

For each nonzero $B$ choose a scalar normal row projection giving a nonzero $\lambda\in V^*$ on its argument. The scalar $K_{ij}$ are $Q_j(Q_i\lambda)-Q_i(Q_j\lambda)$. Before multiplication their span in $I\otimes V$ has dimension $\binom m2-\binom{m-h}2$ where $h=\dim\langle Q_i\lambda\rangle$: the kernel on $\Lambda^2 I$ is precisely the alternating square of $\ker(Q\mapsto Q\lambda)$. The assumed cubic multiplication is injective. For a general $I$ one has $h\ge n-\lceil\sqrt n\rceil$ simultaneously for all nonzero $\lambda$ by the determinantal incidence in cube-root-scalar-closure.md. Thus these ordinary cubics span $\gg n^2$ dimensions for every candidate. The product of homogeneous polynomial spaces of degrees $a,b$ has dimension at least the product of their dimensions divided by $\binom{a+b}{a}$: row-reduce each space by a monomial order, multiply leading monomials, and count factorizations of a given degree-$(a+b)$ monomial by its possible choices of $a$ out of its $a+b$ factors. Multiplying first by the whole $I$ gives seed rank $\gg n^3$. Multiplying by the $L$-fold cubic-symbol product span incurs only the further denominator $\binom{3L+5}{5}$. Projection onto a normal coordinate is used only for a lower bound on the full graph-layer rank. Against the new candidate jet dimension $\binom{n+2L+4}{2L+4}$ this improves the logarithm of the ratio to $-\log n+L\log L+O(L+\log L)$, hence $D\le(3+o(1))\log n/\log\log n$.

## Repeated longer true-order multipliers and the possible Hessian-slot leak

Fix $d\ge3$. Take a nested seed on $d$ quadratic leaves of actual order at most $d+1$ and raw cost $2d$, and outer nested letters on $d-1$ leaves of actual order at most $d$ and stand-alone raw cost $2d-2$. The following bookkeeping applies without any bound on the polynomial multiplication ranks. After $L$ outer brackets, the true order is at most $d+1+(d-1)L$, raw cost at most $R=2d+dL$, and the top graph variation $F^{(R-1)}$ on the normalized scalar candidate is the original seed variation times the product of the outer principal symbols.

Here are details needed because differentiation of a lower coefficient can transfer a derivative onto the scalar. Keep the invariant that the order-two and order-three coefficient arrays use graph orders at most $R-1$, and all arrays of orders at least four use at most $R-2$. There are no order-zero or order-one terms. At the seed, its coefficient of scalar order $a$ uses graph order at most $2d-a+2$ by counting spent derivatives on a terminal quadratic coefficient. This gives all three bounds except the pure Hessian coefficient. Its apparent graph layer $F^{(2d)}$ cancels even as a coefficient, before contraction against the scalar: all $2d-2$ upstream derivatives would have to land on the terminal $Q_i$. In the common fixed chart inverse the resulting coefficient variation is the contraction of $F^{(2d)}$ against the product of all $d$ quadrics, independent of the terminal label. Every genuine Lie word of length at least two has associative coefficient sum zero. This establishes the missing Hessian bound. The normalized top seed variation is the signed sum of product-of-$d-2$-quadrics times $K_{ij}$ computed by terminal-label accounting (choose the two deepest letters and fix all others).

For a new step let $O$ be the outer letter, $H$ the previous bracket of true order $p\le2+(d-1)L$, where $L\ge1$ counts the new step. In the forward term $OH$, only the order-$d$ part of $O$ with all its derivatives hitting the old cubic coefficient can contribute the new top variation on $u'''$. If the old order-two coefficient produces a cubic scalar slot, one of those derivatives must hit the scalar; the old coefficient already has the one-order saving proved above. Scalar slots at least four arising from old orders two or three similarly lose at least one derivative, and old orders at least four already have the one-order saving. The new Hessian coefficient stays bounded by $R-1$ and makes no contribution on the normalized candidate. Terms in the undifferentiated coefficients of the left factor cannot reach the new high graph layer.

In the reverse term $HO$, an order-$a$ coefficient of $O$ uses graph orders at most $2d-a$. To produce a scalar slot of order $j$, at least $\max(0,j-a)$ of the at most $p$ differentiations are assigned to the scalar. Thus the graph order from the right factor is at most $p+2d-j$ for $j\ge2$. In the cubic slot this is at least $L$ orders below $R-1$, in the Hessian slot it is at most $R-1$, and for $j\ge4$ it is at most $R-2$. The left factor's coefficients remain undifferentiated and are controlled by the old budget. This closes the three-tier induction; in particular fixing the scalar jet through its true order and lower graph jets is legitimate. Raw cost follows because $OH$ costs at most $d$ more than $H$, while $HO$ costs at most $p+2d-2\le R$. At each step dependence on the indicated highest graph layer is affine by the ordinary chain rule. Constancy of all the required identities holds for neighborhood solutions or for projections of raw order-$R$ truncated solutions; it is not an assertion about raw equations paid for only to the scalar evaluation order.

## A marker construction for every fixed outer length

The longer-order product ranks can in fact be obtained by the same local-specialization device. For fixed $d\ge3$ split active labels into $d-2$ disjoint left pools and one right pool, each of size $t=\lfloor c_d n\rfloor$ with $c_d>0$ sufficiently small. Give every left label its own two distinct variables $x_i,v_i$. Retain $Y$ of dimension $\gg_d n$, and use $Z$ to form $m$ independent $g_i$ with ordinary Koszul relations through degree $d$ (the local edge construction with $d$-coordinate blocks costs $O_d(\sqrt n)$ variables). As before take $Q_i=g_i+v_ix_i$ on the left and $Q_i=g_i$ elsewhere. Introducing a parameter on all mixed terms gives the same generic Koszul ranks by openness and scaling. Prescribe flat graph layers of orders $3,\ldots,d-1$. In the varying order-$d$ graph layer, prescribe that the $(d-2)$-fold spatial coefficient derivative of row $j$ on the distinct axes $v_{i_1},\ldots,v_{i_{d-2}}$ is the pure $Y$ quadratic $R_{i_1,\ldots,i_{d-2},j}$, where $j$ is on the right and $i_a$ is in left pool $a$. Prescribe symmetric permutations accordingly and set the other slices to zero. Their extension to a symmetric graph array is permitted because all relations in $I\otimes S^{d-2}V\to S^dV$ are Koszul exchanges and these specified functionals vanish on all $Q S^{d-4}V$: the multiplier slots use only the $v$ axes and no $Q$ has any pure $v$ term. The rank chart on the $Z$ slots permits arbitrary pure $Y$ output quadrics for the designated free coefficient rows.

For a right-nested comb with this right label terminal in the deepest pair and one label from each left pool, the principal symbol is, up to a nonzero constant,
$$
x_{i_1}\cdots x_{i_{d-2}}\, R_{i_1,\ldots,i_{d-2},j}.
$$
Indeed the principal symbol is an iterated Poisson bracket. At the marked point it uses $d-2$ spatial derivatives in total and only the order-$d$ graph layer can yield a nonzero term. Thus all spatial differentiations have to fall together on the one right-row coefficient; each left symbol supplies its $v_i$ frequency derivative $x_i$. One can see uniqueness of this term by induction on the nested Poisson bracket: at every exterior bracket a spatial derivative on its left quadratic cannot contribute, since its positive spatial derivatives through this degree vanish at the point for the prescribed coefficient jets.

For $L$-fold products, choose an $L$-subset of markers in each left pool and use each exactly once. Distinct tuples of subsets lead to distinct marker monomials. Given a fixed tuple of such subsets, temporarily partition $Y$ into $L$ independent subspaces, assigning one to each element of the first subset. There need be only $tL^{d-3}$ independent quadrics in the corresponding block: the other left positions range over their fixed $L$-subsets and the right label over its whole pool. This is possible for $L=O(\log n)$ and fixed $d$, since each block has $\gg_d n/L$ variables. The $(L!)^{d-3}t^L$ products corresponding to matchings and right label choices are therefore independent tensor products. Intersect the rank opens over the finitely many subset tuples. The total product rank is at least
$$
\binom tL^{d-2}(L!)^{d-3}t^L
 \ \ge\ \exp(-O_d(L))\,n^{(d-1)L}/L! .
$$

The high-layer seed span for each nonzero candidate contains $(d-2)$-fold products of $Q$ times the scalar-projected $K_{ij}$. Repetition of seed letters is allowed by the terminal marginal calculation. Generic $\operatorname{Sym}^{d-2}I$ products in the ordinary polynomial ring span $\gg_d n^{d-2}$ dimensions; for example the $n$ coordinate squares among $n+1$ independent quadrics already have independent such products. This separate ordinary open can be imposed together with the other witness ranks. The initial-monomial product inequality therefore yields seed rank $\gg_d n^d$. Multiplying with all outer products loses at most a polynomial factor in $L$ of degree $2d-1$, the fixed homogeneous degree of the seed variation. The true candidate order is $(d-1)L+d+1$. The logarithm of the cost-to-budget ratio is bounded below by
$$
-\log n+(d-2)L\log L-O_d(L+\log L+L^2/n).
$$
It follows that the generic least sufficient raw scalar order satisfies
$$
\limsup_{n\to\infty}\frac{D(n)\log\log n}{\log n}\le \frac d{d-2}
$$
for every fixed $d\ge3$, hence the limsup is at most one. This last passage first fixes $d$ for the asymptotic construction, then takes the infimum of the constants; no unproved uniformity in growing $d$ is used. The special graph realizing the principal-symbol product need not itself satisfy the eventual general contact theorem.
