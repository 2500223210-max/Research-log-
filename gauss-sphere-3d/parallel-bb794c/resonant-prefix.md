# The signed shape of a growing numerator prefix near a common period

Take the real reciprocal packets $B_a$ and Fourier coefficients $P_a$ from the companion note. Let $W\ge0$ be nonzero. For $H\ge2$, $1\le A\le H^C$ put $\mathcal L=\operatorname{lcm}(1,\ldots,\lceil 2AH\rceil)$. For all $|\beta|\le H^2/8$ and all $K>0$ one has
\[
 \sum_{a\le A} B_a(\mathcal L+\beta,H)=
 \sqrt{H/2}\left(\sum_{a\le A}P_a(0)\right)
 \Im\!\left[e(3/8)\int v^{-1/2}W(2/v)e(-\beta/(Hv))\,dv\right]
 +O_{K,C,W}(H^{-K}).
\]
Indeed all participating denominators divide $\mathcal L$ so it drops from every phase. Expand each $4a$-periodic Gauss factor as in the exact transform, but use its individual Fourier coefficients bounded by $2\sqrt2$. After $q=aHv$, the phase is $-\beta/(Hv)-mHv/4$. Every $m\ne0$ is nonstationary on $1<v<2$: the first derivative has modulus $\gg H|m|$. Higher derivatives from the reciprocal phase are $O_j(H)$ there. Integration by parts yields $O_B((H|m|)^{-B})$. The factor preceding an individual Fourier integral is $\sqrt{H/a}$. Summing over all $m\ne0$, $a\le A$ gives the stated error. The zero Fourier coefficient is exactly $e(3/8)\sqrt{a/2}\,P_a(0)$. The profile in $\beta/H$ decreases faster than every negative power, since $1/v$ has nonvanishing derivative on the fixed compact support.

For odd primes $S_{p^{2l}}(0)=(1-p^{-1})p^{-l}$ for $l\ge1$ and $S_{p^{2l+1}}(0)=0$. At $2$ the primitive quadratic Gauss values give
$S_{2^{2l}}(0)=-2^{-l}$ for $l\ge1$ and $S_{2^{2l+1}}(0)=0$. Thus $P_a(0)=0$ unless $a$ is a square. More precisely, for odd $u$,
\[
 P_{u^2}(0)=\frac{\varphi(u)}{2u^2},\qquad
 P_{(2^j u)^2}(0)=-2^{-j-1}\frac{\varphi(u)}{u^2}\quad(j\ge1).
\]
If $F(Y)=\sum_{u\le Y,\ u\ {\rm odd}}\varphi(u)/u^2$ for $Y\ge0$, the complete prefix at zero equals
\[
 \tfrac12 F(\sqrt A)-\sum_{j\ge1}2^{-j-1}F(\sqrt A/2^j)
 \longrightarrow \frac{4\log 2}{\pi^2}.
\]
Möbius inversion in $\varphi(u)/u$ and the odd harmonic series give $F(Y)=\frac4{\pi^2}\log Y+c+O(\log(2Y)/Y)$ for $Y\ge1$. The coefficient is $\frac12\sum_{d\ {\rm odd}}\mu(d)/d^2=4/\pi^2$. In the difference the constant and leading logarithm cancel and $\sum_{j\ge1}j2^{-j-1}=1$. The combined errors and truncated geometric tails are $O((\log(2A))^2/\sqrt A)$. The nonzero limit illustrates why one cannot multiply the zero 2-adic factor by the divergent odd product at $m=0$.

Choose $A=\lfloor\log H\rfloor$ with $H\to\infty$ and take half-integer $\beta$ nearest zero or $3H/4$. The profile is strictly positive in the first case and strictly negative in the second. In the second case the phase angle $2\pi(3/8-3/(4v))$ lies strictly between $-3\pi/4$ and zero for $1<v<2$. Thus the paired prefix of growing size has excursions of both signs of order $\sqrt H$, in particular of order at least $\sqrt{\log M/\log\log M}$ at $M=\mathcal L+\beta$, using the Chebyshev estimates for $\log\mathcal L$. All nonsquare numerators in this prefix, even taken together, contribute $O_{K,C,W}(H^{-K})$. Larger numerators in the full sphere sum have not been bounded in this construction.

## Deep individual phase alignments at arbitrary half-integer endpoints

There is a complementary global estimate for one rational phase $\theta=j/s$ with $s\ge1$. Assume $M=N+1/2$, $T=\sqrt M/H\ge1$, and $0<\eta\le1/8$. For $a\le 2A$ and $aH<q<2aH$, the absolute packet weight with $\|aM/q-\theta\|\le\eta$ satisfies
\[
 \sum_{\rm aligned}\frac{1}{a\sqrt q}
 \ll_\epsilon (2MsA)^\epsilon\left(H^{-1/2}+s\eta\sqrt{AH}\right).
\]
For every such term an integer $h=2saM-(2s\ell+2j)q$ satisfies $|h|\le 2s\eta q\ll s\eta aH$, and $q$ divides $2saM-h$. This last integer cannot vanish for $M\ge2$, because $|h|<saH\le sa\sqrt M$. Its divisor count is $O_\epsilon((2MsA)^\epsilon)$. Count the $O(1+s\eta aH)$ possible $h$ separately for each $a$ and sum the weights $O(a^{-3/2}H^{-1/2})$. For fixed $s$ the neighborhoods $\eta\le1/\sqrt{AH}$ are negligible at the conjectured scale, uniformly over the endpoint. This controls very tight phase clustering even when the coefficients are replaced by absolute values.

In the cotangent model at the special endpoints $M=p/2$ with $p\equiv3\bmod4$ prime and $k=1$, the complete congruence root statistic has an exact signed cancellation. Put $h=l^2-2pd$ and $\rho_q(h)=\#\{l\bmod q:l^2\equiv h\bmod q\}$. The peak sign is $(-1)^l=(-1)^h$, while $\rho_{2p}(h)=1+(h/p)$ implies $\rho_{2p}(h)+\rho_{2p}(-h)=2$ even when $p\mid h$. Consequently $\sum_{0<|h|\le Y}(-1)^h\rho_{2p}(h)=2\sum_{1\le h\le Y}(-1)^h=O(1)$. An incomplete root interval, the squarefree condition, and the class-number weights are extra features of the original $d$-sum.
