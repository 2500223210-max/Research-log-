# Logarithmic scalar three-jet readout via nested commutators

Write the scalar graph equations as $P_i u=Q_i(x):D^2 u=0$, choosing a rational smooth frame of the kernel of the normal Hessian $h(x)$ by a fixed nonzero minor. Subtract an affine graph function to normalize $j^2u=0$. The surviving cubics satisfy $D^3u=B h$, with $B=db(0)$. Write $a_j=\binom{n+j-1}j$, and set $a_{-1}=0$.

**Word calculation.** On a set $S$ of $k\ge2$ distinct labels take a nested commutator with innermost pair $a,b$, and apply a constant homogeneous derivative $P$ of degree $s=D-2k\ge0$. Its ordinary differential order on $u$ is at most $s+k+1=D-k+1$, by cancellation of scalar principal symbols at each commutation. An order-$D$ scalar solution satisfies this row: every expanded word is a differential consequence of one graph equation with at most $D-2$ further derivatives. If the graph is fixed through order $D-2$, its only new relevant layer is $G=F^{(D-1)}$. Terms with a derivative of order $D-2$ on a frame coefficient multiply the zero Hessian. Terms involving $G$ require at least $D-3$ derivatives on a frame coefficient, which must be rightmost since every other coefficient receives at most $D-4$. The single remaining derivative must fall on the scalar Hessian. Differentiating the kernel identity $hQ_t=0$ at top order gives $h\,\delta(\partial^{D-3}Q_t)=-G(Q_t,\cdot)$; the change of basis inside the kernel drops out against $Bh$.

Let $w_t$ sum the signed coefficients of words ending in label $t$. The initial pair has weights $+1,-1$. Each further outer commutation preserves the inner weights and puts weight zero on the new label, because the inner commutator has coefficient sum zero. For any outer quadratic $Q_j$ donating one of its two derivatives to the scalar Hessian, all words ending in $t\ne j$ yield the same contraction
$$
    2\langle G_{S\setminus j},(BQ_j)P\rangle,
    \qquad G_A=G\big(\prod_{i\in A} Q_i,\cdot\big).
$$
Their signed sum has coefficient $-w_j$ before the common frame sign. The terms donating a derivative from $P$ likewise have identical contraction independent of the ending label and cancel. Hence only the two deepest labels occur, with opposite coefficients. For $k=3$, the words $cab-cba-abc+bac$ have weights on $b,a,c$ equal to $1,-1,0$. For $k=4$, prefixing these four by $d$ and subtracting their suffix-$d$ copies gives the same two weights. All lower terms depend only on the fixed graph and on the scalar candidate through $D-k+1$.

**Rank budget.** The block-monomial proof of curvature-triple-bracket-budget.md applies to arbitrary powers $I^{k-1}$ in degree $D-1$: selections of $k-1$ labels from a multiset with capacities are connected by single-label replacements. Thus the tensor slots indexed by degree-$(k-1)$ label multisets can independently take values in $W_0\otimes(IS^{s-1})^\perp$. This requires $m\le\binom{\lfloor n/(D-2)\rfloor}2$. Use the earlier independent rank tests on the second and third graph jets to select $W_0$ of dimension $h_0=\lfloor2\sqrt m\rfloor$ and probes of dimension $l=\lceil2\sqrt m\rceil$ for each nonzero surviving cubic. The projected $BQ_i$ are independent on these probes.

Compare each of the $k-1$ labels $b\ne\min S$ with $a=\min S$. The slot $S\setminus b$ contains the least index and the other slot has strictly larger least index. This gives triangular blocks sorted by their least index. Within each diagonal block, indices $b$ label independent first-degree probe components, also after multiplying by all degree-$s$ monomials in the probe annihilator. The loss from reduction modulo $IS^{s-1}$ in one block is at most $h_0m a_{s-1}$. The row rank therefore exceeds the scalar candidate dimension whenever
$$
 (k-1)\binom mk\binom{n-l+s-1}s
  -\binom m{k-1}h_0m a_{s-1}
  >\binom{n+D-k+1}{D-k+1}.
$$
Affine incidence over the candidate jets then excludes all nonzero cubics for general highest graph data. The parameter counts and open tests are finite for each fixed source dimension, even when $k$ grows. For $D=O(\log n),m=n+1$, relative losses from probe restriction and ideal reduction are $O((l+h_0)D/n)=o(1)$, while binomial replacements introduce $O(D^2/n)$. The resulting ratio is asymptotic to
$$
 \frac{k-1}{k!n}\frac{(D-k+1)!}{(D-2k)!}
 =\frac{(k-1)(D-2k+1)}n\binom{D-k+1}{k}.
$$
At $k\sim D/(2+\varphi)$ the entropy of this binomial is $D\log\varphi+O(\log D)$ for nearest-integer $k$, by Stirling and $\varphi^2=\varphi+1$. In particular taking $D=\lceil\log_\varphi n+10\log_\varphi\log n\rceil$ suffices for large $n$. The conclusion is three-jet readout for the scalar system after second-frame inclusion. It uses first graph derivatives through $D-1$ after the scalar normalization.

In fact the maximizing integer choice gives the binomial of order $\varphi^D/\sqrt D$ by the two-sided Stirling estimate, since rounding the stationary point changes the log by a bounded amount. The prefactor is of order $D^2/n$. Thus already $D=\lceil\log_\varphi n\rceil$ suffices asymptotically. Alternatively, $\sum_k\binom{D-k+1}{k}=F_{D+2}$ by the Pascal recurrence, so a maximizing summand is at least a fixed multiple of $\varphi^D/D$. The ratio of consecutive summands is $(D-2k+1)(D-2k)/[(k+1)(D-k+1)]$, which places a maximizer at $k/D\to1/(2+\varphi)$ and gives the same sufficient cutoff without Stirling.
