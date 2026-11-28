# Linearizing the quadratic samples improves the discrete RMS exponent to 1/14

Assume GRH for Dirichlet $L$-functions. For integer radii,
\[
 \left(R^{-1}\sum_{R\le j\le2R}|D(j)/j|^2\right)^{1/2}\ll_\epsilon R^{1/14+\epsilon}.
\]
The same estimate holds for $j+\tau$ in place of $j$ for each fixed rational $\tau$, with a constant depending on its denominator. The following argument replaces the quadratic-sampling step in [the base calculation](12-integer-radius-rms.md). All notation for the ball, GRH truncation, smoothing, and the reverse Poisson formula is as there. The two bracketing radius changes $\pm R^{-1}$ are absorbed into the dyadic symbol by multiplication by $e(\pm Mv/R)$ **before** reverse Poisson, so the sampled time here is exactly $j+\tau$. The modified symbol has the same derivative bounds (adjusting Schwartz exponents when $M>R$) and remains supported away from zero.

### A finite linearization lemma

Let $q\asymp N$ be one dyadic denominator block, $N\le C R$, and $a$ one signed numerator interval of length $O(B)$ with $B\ge1$. Numerators are units modulo their own $q$ and distinct modulo $q$ (the same proof permits bounded multiplicity). For coefficients $z_{a,q}$ bounded by one, the short inverse sum that results below retains this support for each $q$; its coefficients may have arbitrary phases. For $j$ in a dyadic interval of length comparable to $R$, consider
\[
 L(j)=\sum_{q\asymp N}\sum_a z_{a,q}\,q^{-3/2}e(aj^2/q).
\]
Then
\[
 \|L\|_R^2\ll_\epsilon R^\epsilon
 \max_{1\le D\ll N}\left(1+D^2/R\right)
 \left(B/N^2+B^2/(N^2D)\right).
 \tag{1}
\]
The harmless logarithm for the dyadic maximum is absorbed in $R^\epsilon$. Boundedly many distinct numerator intervals per $q$ may be treated separately. The interval can start anywhere.

For each $q$, take the finite Fourier expansion of $e(aj^2/q)$ into $e(bj/q)$ using coefficients $q^{-1}G(a,-b;q)$, where $G(a,-b;q)=\sum_{x(q)}e((ax^2-bx)/q)$. If $q$ is odd, this equals $g(a;q)e_q(-\overline{4a}b^2)$. If $4\mid q$, only even $b$ survive and the expression is $g(a;q)e_q(-\bar a(b/2)^2)$. If $q=2m$ with $m$ odd, only odd $b$ survive and CRT gives $2g(2a;m)e_m(-\overline{8a}b^2)$ (use $x=mu+2v$). In each case the factor preceding the exponential has magnitude $O(\sqrt q)$ and depends on $a,q$ alone on the allowed parity. Absorb it after division by $\sqrt q$ into $z_{a,q}$. Thus each coefficient at $b/q$ before combining equal frequencies is a short inverse sum times $O(q^{-2})$, with arbitrary bounded weights independent of $b$.

Write the reduced frequency as $u/d$ with $d\asymp D$, $q=kd$, $b=ku$, $k\asymp K=N/D$; include $u=0,d=1$ with the usual coprimality convention. Consider first odd $q$. With $v=d/(d,k)$ the exponential is $e_v(cu^2\bar a)$ for a unit $c$ modulo $v$. For $v=1$ interpret it as one. For $4\mid q$, a surviving $b$ implies that $k$ is even: if $k$ were odd then $d$ would be even and $u$ odd. In this case $v=q/(q,(k/2)^2)$ lies between $d/(d,k)$ and $4d/(d,k)$. For $q=2m$, $k,u$ are odd and $d$ is even; the effective modulus is $v=m/(m,k^2)$, which lies between $d/[2(d,k)]$ and $d/(d,k)$. In all cases the remaining coefficient of $u^2\bar a$ is a unit, $v\asymp d/(d,k)$, and all odd prime divisors of $v$ divide $d$. In the $4\mid q$ case $v_2(v)\le v_2(d)+2$, so those $u$ not coprime to $v$ have common factor with $v$ bounded by four (and only when $d$ is odd).

For fixed $d,k$, as $u$ runs through reduced representatives modulo $d$, the values of $u^2\bmod v$ have multiplicity $O_\epsilon(R^\epsilon(1+d/v))$. This follows from the usual bound on square roots of a unit modulo $v$ by the Chinese remainder theorem, including the just-noted bounded possible 2-power loss. Parseval over all residues modulo $v$ and the fact that each class of $a$ occurs at most $O(1+B/v)$ times give
\[
 \sum_{u(d)}^*\left|\sum_a z_{a,q}'e_v(cu^2\bar a)\right|^2
 \ll_\epsilon R^\epsilon d B(1+B(d,k)/d).
\]
For $d=1$ this follows directly as well. Apply Cauchy to the $O(K)$ terms with $q=kd$ at the same reduced frequency. Their total squared energy over reduced $u/d$ with $d\asymp D$ is
\[
 E_D\ll_\epsilon R^\epsilon K N^{-4}
 \sum_{d\asymp D,\,k\asymp K}(d B+B^2(d,k))
 \ll_\epsilon R^\epsilon\big(B/N^2+B^2/(N^2D)\big).
\]
Here $\sum_{d\asymp D,k\asymp K}(d,k)\ll DK\log(2N)$ follows by summing common divisors up to a constant times $\min(D,K)$. All reduced frequencies with $d\asymp D$ are separated modulo one by $\gg D^{-2}$, so the ordinary large sieve bounds the dyadic sample energy by $O((1+D^2/R)E_D)$. Summing the square roots of these bounds over dyadic $D$ proves (1).

### Application to a shell centered at a square

Write $H=R/M\ge1$. After the GRH approximation with cutoff $Q$, the exact Fourier aliases for a rational $t=a/q$ have form $e((t-l)j^2)B_{t-l}(j)$ at integer radii, with
\[
 |\partial_j^mB_{t-l}(j)|\ll_{m,T} R^{-m}H(1+H|t-l|)^{-T}.
\]
Thus $e((t-l)j^2)=e(tj^2)$ and the aliases can be summed. After multiplying by a smooth cutoff in $j/R$ equal to one on the interval of interest, Fourier inversion in $j/R$ separates these amplitudes from the sampling: their Fourier coefficients at real $\xi$ are bounded by $O_{m,T}(H(1+H|t|)^{-T}(1+|\xi|)^{-m})$ for centered $|t|\le1/2$. The common factor $e(\xi j/R)$ has unit magnitude. Minkowski in $\xi$ therefore permits (1) with arbitrary bounded coefficients after dividing out each dyadic envelope. The zero denominator-one main integral and its remaining aliases have already been bounded by $O(1)$ in the preceding note.

In a dyadic $q\asymp N\le2Q$ and $|a|\asymp B$ block the coefficient bound is $H(1+HB/N)^{-T}$ times $O(q^{-3/2})$. Applying (1), multiplying by this envelope squared, and using $1\le D\ll N\ll R$ gives
\[
 \|\text{block}\|_R^2\ll_\epsilon R^\epsilon(1+NH/R).
\]
Indeed the four terms before the envelope are $B/N^2$, $B^2/(N^2D)$, $BD^2/(RN^2)$, $B^2D/(RN^2)$. With $x=HB/N$, the first two after multiplication are $x^2/B$ and $x^2/D$, and the last two are $\ll x HN/R$ and $\ll x^2 N/R$, respectively, all times $(1+x)^{-2T}$. Summing dyadic blocks yields the high-band estimate
\[
 \|F_M\|_R\ll_\epsilon R^\epsilon(1+\sqrt{QH/R}+H/\sqrt Q).
\]
Choose $Q=\sqrt{HR}$, obtaining $\|F_M\|_R\ll R^\epsilon(1+R^{1/2}M^{-3/4})$. The direct low-frequency bound is $R^\epsilon(1+M/\sqrt R)$. These powers cross at $M=R^{4/7}$ with exponent $1/14$. The larger bands and the sharp-ball smoothing errors are as in the base proof.

### Fixed rational shift

Write $\tau=b_0/c$ in lowest terms. On putting $s'=cj+b_0$ the alias phase becomes $e((a-lq)s'^2/(c^2q))$. Work with its unrepeated alias $l$ for now. Omitting the congruence restriction on the **nonnegative squared magnitude of the entire polynomial** bounds its normalized RMS by at most $O_c(1)$ times the unrestricted integer-sample RMS at scale $cR$. The smooth temporal amplitude extends to all those integers by evaluating the original smooth function at $j=(s'-b_0)/c$, retaining the same bounds on the corresponding scaled variable. For each fixed $l$ separate $g=(a-lq,c^2q)=(a-lq,c^2)\mid c^2$. The reduced rational has denominator $q'=c^2q/g\asymp_c N$, and numerator $a'=(a-lq)/g$ in an interval of length $O(B)$ for each fixed $q,l,g$. It is a unit modulo $q'$. For fixed $g$, each $q'$ comes from at most one $q$; shift of the numerator interval causes no change in (1). The original Gauss coefficient is $O_c((q')^{-3/2})$, so no identity of phases is required to apply the lemma. The weights for $l=0$ have the previous envelope. For $l\ne0$, the bound $H(1+H|a/q-l|)^{-T}$ is at most $O_T(H(1+HB/N)^{-T/2}(1+|l|)^{-T/2})$ up to constants, using $|a/q|\le1/2$ and $H\ge1$. Thus these terms obey the same dyadic sums and the alias sum converges. Constants may depend on the fixed denominator $c$.
