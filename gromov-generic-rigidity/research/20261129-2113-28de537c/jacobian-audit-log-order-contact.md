# Audit of logarithmic scalar contact from multilinear commutator words

Write $m=n+1$ for the maximal-target case, with $Q_i(x)$ a normalized annihilator row in an ordinary full-normal-rank graph, and $P_i=Q_i(x)\partial^2$. Fix $j^2u=0$ and put $U_3=B h$, where $h$ is the normal Hessian. Take a set $J$ of $k\ge2$ distinct labels and $s=D-2k\ge0$. Operators are scalar, act on the rightmost function first, and all evaluations below are at the marked point.

## Tracking the top graph layer in the Lie expansion

For a linear combination of associative words using each label once let $w_i$ be the sum of the coefficients of words ending in $i$. In a Lie word their total is zero. An iterated commutator starting with $[P_a,P_b]$ and bracketing each new letter on the left retains $w=e_b-e_a$: the old augmentation is zero, so the subtracted terms ending in the new letter have total zero. These choices span the entire $(k-1)$-dimensional zero-sum space separately for each $J$.

Multiply by an external constant operator $P(\partial)$ with homogeneous symbol of degree $s$. Vary only the graph layer $F^{(D-1)}$ with lower graph jets and the candidate scalar jets fixed. To see this layer, $D-3$ derivatives must reach one coefficient $Q_i$, since the latter is a function of the graph Hessian. The coefficient must be the innermost one: any nonterminal coefficient has at most $s+2(k-2)=D-4$ derivatives to its left. At the innermost coefficient there are $D-2$ available external derivatives. Terms with all of them landing there multiply $j^2u=0$. Terms with one derivative instead on a different coefficient also multiply the zero Hessian. Thus exactly one derivative lands on the Hessian of $u$. The leading coefficient variation of $\partial^{D-3}Q_i$ follows from differentiating $Q_i h=0$, with the non-pivot entries of that row fixed. Contracting it with $\partial_v\mathrm{Hess}\,u=B(v)h$ gives $-B(v)$ evaluated on $\delta F^{(D-1)}(Q_i,\cdots)$; there is no choice of gauge left in this pairing.

If the exceptional derivative on $\mathrm{Hess}\,u$ comes from an external $P$ slot, all product quadrics in $J$ remain intact, and the expression is identical regardless of the terminal letter, hence cancels. If it comes from one slot of the quadratic letter $j\ne i$, the two slots give identical contributions with a common nonzero factor. The graph tensor now contains $\prod_{a\in J\setminus j}Q_a$, and the missing slot contracts with $BQ_j$. The sum of all possible terminal-letter weights is $-w_j$. Up to a common sign and factor two the final variation is consequently
$$
\sum_{j\in J} w_j\,\left\langle
  \delta F^{(D-1)}\!\left(\prod_{a\in J\setminus j}Q_a,\,\cdot\right),
  (BQ_j)P
\right\rangle .
$$
This calculation requires no independent nonlinear variations of the normalized operators.

A scalar commutator of operators of orders $a,b$ has order at most $a+b-1$. Thus the full Lie word with external derivatives has actual differential order at most $D-k+1$. Candidate scalar data through this order suffice to **evaluate** the test, whereas the formal implication from the original equations uses $j^{D-2}(P_i u)=0$: each associative term ends with an original $P_i$. A truncated scalar jet through order $D-k+1$ satisfying only its own available row equations need not satisfy the test. For a genuine neighborhood solution this distinction causes no loss. For finite jets it is a necessary condition on the projection of the order-$D$ solution set. Smooth representative jets can be used to compute the consequences, whose normalized coefficients involve graph layers only through $D-1$.

## Independent product slices of the symmetric graph tensor

Let $A=S(V)/(I)$, $I=\langle Q_i\rangle$ also denoting its homogeneous ideal. In degree $d=D-1$, prescribe functionals on the different products of $k-1$ distinct quadrics times $A_{s+1}$, setting all products with an additional $I$ factor to zero. This is realizable by a single symmetric tensor if the expected map
$$
\operatorname{Sym}^{k-1}(\mathbb R^m)\otimes A_{s+1}
 \longrightarrow (I^{k-1}/I^k)_d
$$
is injective, or if its indicated squarefree summands are independent. Here the source shifts degree by $2(k-1)$. A bounded-multidegree proof works also when $k,D$ grow. Partition into blocks of $d$ variables and use one bilinear generator on each of $m$ distinct pairs of blocks; enough pairs exist when $\binom{\lfloor n/d\rfloor}{2}\ge m$. In a given total degree at most $d$, only the induced edges on the supported blocks can occur. On each such set the entire list of induced generators is a regular sequence on a nonempty parameter open. To witness this, assign to each incident edge a separate variable at each endpoint (at most $d-1$ labels at any one endpoint), and specialize to the corresponding product. These monomials have disjoint variable supports. Openness of regularity here also follows from projective common-zero dimension semicontinuity, since a homogeneous ideal of the expected height generated by that many elements in a polynomial ring is a complete intersection. Simultaneously impose these finitely many local opens. In each supported ring the associated graded algebra of the ideal of a regular sequence is the polynomial algebra over its quotient in the initial generators. Taking each multidegree proves the displayed independence. It also gives the expected Hilbert functions for all powers of the ideal through the bounded degree: one may use the complete-intersection multigraded Hilbert series on each support. Variables outside the selected blocks extend the calculation by freely adjoining polynomial variables.

For the incidence proof one should transfer both the ability to prescribe the slices and the denominator rank. This can be done without assuming that ranks of quotients are semicontinuous in the desired direction. In degrees through $d$ the above witness has the universal complete-intersection Hilbert values for the relevant powers. Alternatively first impose generic absence of **ordinary** extra syzygies through $d$ by the same support argument; the truncated ordinary Koszul complex is exact in positive homological degrees on this open by ranks of its consecutive matrices. Then the ideal-power assertion in degree $d$ follows by the usual monomial exchange straightening for a regular sequence, which uses Koszul exactness only in degrees at most $d$. A direct rank justification for the power assertion is given below.

For a homogeneous power quotient, the displayed natural map is always surjective. Filter $S_d$ by $I^a_d$. One always has
$$
\dim S_d\ \le\ \sum_{a=0}^{\lfloor d/2\rfloor}
 \binom{m+a-1}{a}\dim A_{d-2a}.
$$
At the block witness every summand is exact, by the local regular-sequence computation above. On an open in unrestricted parameters the $\dim A_j$ for $j\le d$ are at most their witness values, by maximal-rank minors. The left side is fixed, so no summand can drop and no graded-piece surjection can have a kernel there. This proves all required power restrictions and generic transfer in one dimension ledger. It applies to each finite pair $(n,D)$, without requiring one fixed model valid for infinitely many $n$.

## Rank and asymptotic ledger

For a fixed high-rank $B$, choose a $b$-row normal projection and an $\ell$-dimensional test quotient of $V$ as in cube-root-scalar-closure.md, so the projected $BQ_j$ are jointly linearly independent; $b,\ell=O(\sqrt n)$ when $m=n+1$. Set $X$ equal to the kernel of the test quotient. Before reducing modulo $I$, the map from the direct sum over $J$ of the $w$-zero-sum families of $S^sX$ into the product-slice columns is injective. In column $S=J\setminus j$, the component with exactly one factor in $V/X$ is the sum of the independent projected $BQ_j$ multiplied by the distinct tensor coefficients indexed by $j\notin S$. This recovers every input coefficient, even though different $J$ share slices. After reduction modulo $I$, its rank is at least
$$
(k-1)\binom mk\dim S^sX
-\binom m{k-1} b m \dim S^{s-1}V .
$$
The second term is zero if $s=0$. For $k,D=O(\log n)$ it is $O(s/\sqrt n)$ relative to the first term, and replacing $V$ by $X$ loses another $O(s/\sqrt n)$. Independent prescription of the graph tensor slices was verified above. The candidate family only needs scalar data through $D-k+1$, of dimension at most $\binom{n+D-k+1}{D-k+1}$. Taking $m=n+1$, the ratio of the leading cost to the candidate count is asymptotic uniformly in this range to
$$
\frac{(k-1)(D-k+1)}{n}\binom{D-k}{k}.
$$
In particular $\sum_k\binom{D-k}{k}$ is the $(D+1)$st Fibonacci number. A maximizing $k$ has $k/D\longrightarrow(5-\sqrt5)/10$ (from the consecutive-term ratio); independent conditions exceed candidates for any $D\ge(1+\epsilon)\log_\varphi n$ for large $n$, with fixed $\epsilon>0$ and $\varphi=(1+\sqrt5)/2$. The prior four-order low-essential-rank exclusion is needed. Under that established hypothesis the incidence argument excludes the remaining candidates, including real ones on a genuine generic open. This gives a logarithmic upper bound for the scalar projected test, without claiming logarithmic raw metric order or optimality.
