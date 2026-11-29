# Weighted Fibonacci bound and what stacking commutator lengths buys

Use the hypotheses and notation of curvature-reviewed-log-order.md. Fix an ambient scalar jet cutoff $D$, a length $k\ge2$, and $s=D-2k\ge0$. The number of independent rows before reducing probe and ideal losses is bounded above by
$$
 L_k^*=(k-1)\binom mk a_s.
$$
For $D=O(\log n)$ and $m/n\to\lambda\in[1,\infty)$ finite, the proven lower bound is $(1-o(1))L_k^*$ uniformly in the interior $k/D$ away from zero and one half. Indeed the relative losses are $O(\sqrt m D/n+k^2/m+D^2/n)$. Use $\lambda_n=m/n$ if the convergence rate is unspecified. Relative to the scalar candidate budget $\binom{n+D-k+1}{D-k+1}$ the resulting ratio is asymptotic to
$$
 \frac{(k-1)(D-2k+1)}n\binom{D-k+1}k\lambda_n^k .
$$
The sum over $k$ of the last binomial times $\lambda_n^k$ satisfies $Z_D=Z_{D-1}+\lambda_n Z_{D-2}$. Its exponential rate is $\rho_n=(1+\sqrt{1+4\lambda_n})/2$. For $\lambda_n$ in a fixed compact subset of $(0,\infty)$, the maximizing integer has $k/D\to(1-1/\sqrt{1+4\lambda})/2$ if $\lambda_n\to\lambda$. This follows directly by taking the ratio of successive summands. Stirling at the stationary fraction gives the maximum summand $\asymp \rho_n^D/\sqrt D$, with uniform two-sided constants on compact parameter intervals. Thus a sufficient cutoff is
$$
 D=\left\lceil\log_{\rho_n} n-\tfrac32\log_{\rho_n}\log n + C\right\rceil
$$
for a sufficiently large compact-interval constant $C$. If only $m\ge\lambda n$ is known one can retain $\lceil\lambda n\rceil$ equations, taking the inherited generic tests on that subspace and applying the corresponding less restrictive scalar system. Equivalently enlarge the space of allowed Hessians and complete the graph by independent auxiliary Hessians, then use generic slicing in the auxiliary graph jets.

**Fixed lengths.** For $m\sim c n^{1+\delta}$, $0<\delta<1$, and fixed $D,k$, the ratio is asymptotic to
$$
 \frac{k-1}{k!}\frac{(D-k+1)!}{(D-2k)!}\,c^k n^{k\delta-1}.
$$
At $D=2k$ there is exactly one multiplier, both losses vanish and the finite strict sufficient condition reads $(k-1)\binom mk>\binom{n+k+1}{k+1}$. In particular if $m\ge n^{1+\delta}$, $D=2\max(2,\lceil1/\delta\rceil)$ suffices eventually. For a general leading constant and reciprocal integer $1/\delta=k$, the endpoint succeeds when $(k^2-1)c^k>1$. If this is less than one, $D=2k+1$ succeeds when $(k^2-1)(k+2)c^k>1$, and $D=2k+2$ always succeeds using length $k+1$. At exact constant equality the finite count and lower order terms control the conclusion. Within this rank-versus-full-candidate budget these alternatives exhaust the fixed cutoffs near threshold. For $D<2\lceil1/\delta\rceil$ every permitted length has negative exponent unless the maximum was forced to be two.

**Stacking at one total order.** Although individual rank bounds can be summed by using the filtration by powers of $I$, candidates have different jet orders. A row of length $k$ depends on the variable $G=F^{(D-1)}$ through its restriction to $I^{k-1} S^{s+1}$. In the subspace of $G$ annihilating $I^k S^{s-1}$, all longer rows vanish identically on variations and the previous independent prescription of the slots for length $k$ applies. Taking successive quotients therefore makes the highest-layer rank triangular, for the *same* fixed candidate. Yet if $k_0$ is the shortest included length, the ordinary unconstrained candidate count extends through $D-k_0+1$. For $m=O(n)$ and $D=O(\log n)$,
$$
 \frac{L_{k+1}^*}{L_k^*}
 =\frac{k(m-k)}{(k-1)(k+1)}
   \frac{s(s-1)}{(n+s-1)(n+s-2)}
 =O(D^2/n)
$$
whenever the next length exists. Consequently even adding all higher lengths gives at most $(1+O(D^2/n))L_{k_0}^*$ rows. Summing the *normalized* single-length ratios against different candidate budgets would give a spurious factor of order $\sqrt D$. A further improvement from these rows would require controlling actual lifts rather than paying the whole candidate space. This obstruction is specific to this rank budget, not a lower bound on the true scalar cutoff.

**Stacking at different graph orders with one fixed candidate budget.** Put $t=D-k_0+1$ for the longest length $k_0$, and take rows for $j\le k_0$ at their own total order $D_j=t+j-1$. Every candidate now extends to precisely $t$. The graph layers $F^{(D_j-1)}$ are distinct, so the simultaneous incidence has triangular rank in these layers. At a fixed candidate every earlier row is independent of the later graph layers. In the weighted-log regime the normalized upper budgets are asymptotic to
$$
 n^{-1}(j-1)(t-j)\binom tj\lambda_n^j .
$$
At the optimum of the single-length bound, $k_0/t\to(\rho-1)/\rho$. The ratio of successive budgets there tends to $\lambda(t-k_0)/k_0=\rho>1$. Below $k_0$ the binomial ratio only increases, and the prefactor changes by bounded amounts near the peak. Thus even this aligned-candidate, distinct-order triangular stack gives at most a constant-factor improvement near the weighted optimum; it cannot recover a further power of $D$. This gives a second obstruction to a direct summed-row argument, with no clash of candidate jet orders.
