# Direct pointwise control of a near-square packet, using only elementary finite Fourier bounds and Dirichlet GRH

Let \(R\ge2\) be any real ball radius, \(1\ll A\ll R\) a dual square-root dyad and \(d\) a nonzero integer with \(1\le |d|\ll A,\ m=a^2+d\asymp A^2\). A typical piece of the *normalized* dual sphere wave, restricted to this \(d\), is
\[
 P_d(R,A)=A^{-1}\sum_{a\asymp A} w_d(a/A)
             \frac{r_3(a^2+d)}{2\pi\sqrt{a^2+d}}\,
              e(R\sqrt{a^2+d}) .
\]
The smooth weights have fixed compact support away from zero and bounded rescaled derivatives uniformly in \(d\); they may absorb the extra factor \(A/\sqrt{a^2+d}\) from the sharp sphere's cosine coefficient. With \(F=R|d|/A\ge1\), the following simple argument gives, under Dirichlet GRH,
\[
 |P_d|\ll_\epsilon R^\epsilon
 \begin{cases}
    (\sqrt F/A)^{1/2}, & A\le F\le A^2,\\
    F^{-1/4}, & 1\le F<A.
 \end{cases}                                                       \tag{1}
\]
The first range includes the balanced packet \(A\asymp\sqrt R\) after harmless constants. Summing over \(1\le |d|\le D\) there yields
\[
 \sum_{1\le |d|\le D}|P_d|\ll_\epsilon R^\epsilon\quad
 (A\asymp \sqrt R,\quad D\ll R^{1/10}).
\]
This is a sharp-radius pointwise result on a subfamily of the dual lattice vectors. The restriction to small distances in **squared norm** from a square is essential to this estimate.

**A short modulus approximation.** Use the [exact rational shell expansion](../working/circle-method.md), decomposed between odd \(q\) and \(4\mid q\). For \(1\le K\le A\) retain smoothly \(q\le O(K)\), including the exact multiplier \(V_g(q/\sqrt m)\). The omitted normalized coefficient is \(O_\epsilon(R^\epsilon K^{-1/2})\), uniformly in \(m\asymp A^2\). This follows on each smooth \(q\) dyad as in the cited GRH transition estimate: the Dirichlet series for \(A_q(m)\) is \(L(1+s,\chi_D)/\zeta(2+2s)\) times local polynomials and fixed-prime corrections, bounded by \(R^\epsilon(1+|t|)^{O(\epsilon)}\) on \(\Re s=-1/2+\epsilon\). The extra \(V\) has uniform rescaled Mellin norms on each dyad and arbitrary decay above \(A\). The coefficient estimate is pointwise and costs the same amount in the normalized \(a\) sum. At retained \(q\), the dependence of \(V_g(q/\sqrt{a^2+d})\) on \(a/A\) is smooth with uniform scaled derivatives.

**An elementary Wiener norm estimate.** For odd \(p\), \(|A_p(m)|\le p^{-1}\) even when \(p\mid m\), by the local formula \(A_p(m)=p^{-1}(\frac{-m}{p})\). For \(v\ge2\), the root-count or Gauss formula gives \(|A_{p^v}(m)|\ll p^{-v/2}\), with an absolute constant including \(p=2\); \(A_2=0\). Multiplicativity follows from the CRT in the original cubic Gauss expression. Write \(q=q_1q_2\) with \(q_1\) the product of the prime factors occurring once, \(q_2\) powerful. For an integer \(q\) in the two surviving classes its factor \(q_1\) is odd. If \(C_q(a)=A_q(a^2+d)\), then
\[
 \|\widehat C_q\|_{\ell^1(\mathbb Z/q\mathbb Z)}
 \le\sqrt q\,\|C_q\|_{\infty}
 \ll_\epsilon q^\epsilon q_1^{-1/2}
\]
by ordinary Plancherel on the finite cyclic group with normalized Fourier coefficients. Every powerful integer is \(u^2 v^3\) with \(v\) squarefree, so \(\sum_{q_2\le2K,\ {\rm powerful}}q_2^{-1/2}\ll\log(2K)\). Summing the displayed estimate over \(q\le2K\) therefore gives \(O_\epsilon(K^{1/2+\epsilon})\), uniformly even when \(d\) has large square divisors. No cancellation estimate for a polynomial character sum is used here.

**Archimedean cancellation.** For every additive term \(e(ja/q)\) the second derivative of the complete phase is exactly \(R d/(a^2+d)^{3/2}\); its absolute size is comparable to \(F/A^2\) on the fixed support. Hence the elementary second derivative test, including partial summation for the smooth weights, gives the same normalized bound \(O(\sqrt F/A+F^{-1/2})\) for every \(j\). The integer part of \(R\) never needs to be removed. Together the two errors give
\[
 |P_d|\ll_\epsilon R^\epsilon\{K^{1/2}(\sqrt F/A+F^{-1/2})+K^{-1/2}\}.
\]
For \(F\ge A\) choose \(K=A/\sqrt F\), and for \(F\le A\) choose \(K=\sqrt F\). If a parameter is at a transition, fixed constants or the elementary bound absorb it. This proves (1). Finally in the balanced packet the first line summed to \(D\) is \(O_\epsilon(R^{-1/8+\epsilon}D^{5/4})\), as claimed. The two signs of \(d\) and arbitrary real \(R\) are both covered.
