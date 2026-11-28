# Finite numerator reciprocity for the three-square cosine block

Write $e(t)=\exp(2\pi it)$, $g(h,q)=\sum_{x\bmod q}e(hx^2/q)$, and $b(m)=r_3(m)/(2\pi\sqrt m)$ for positive integers $m$. Fix a real $W\in C_c^\infty((1,2))$. Let $H\ge1$, $T=\sqrt M/H\ge1$. Define
\[
 B_a(M,H)=\frac1a\sum_{\substack{q\ge1\\(a,q)=1}}
 \frac{W(2Ha/q)}{\sqrt q}\,
 \Im\!\left[\left(\frac{g(a,q)}{\sqrt q}\right)^3 e(-aM/q)\right]
 \qquad(a=1,2,\ldots).
\]
The support is $aH<q<2aH$. This is the contribution of the paired numerators $\pm a$ to the odd bandpass filter with Fourier transform $W(\xi)/(2i\xi)$ for positive $\xi$.

## Proposition. A finite pointwise reduction

For every real $A\ge1$,
\[
 \sum_{m\ge1}\frac{b(m)}{\sqrt m}W(\sqrt m/T)\cos(2\pi\sqrt{Mm})
 =\sum_{a\le A}B_a(M,H)+
 O_{\epsilon,W}\!\left(T^{3/2+\epsilon}A^{-1/2+\epsilon}
               +M^{-1/2}\log^2(2A)\right).
\]
Taking $A=\lceil T^3\rceil$ bounds the error by $O_{\epsilon,W}(M^\epsilon)$. The left side is the normalized dyadic sphere wave sum divided by $2\pi$. The reduction applies at each real $M$ including half-integers. The bound on the remaining finite signed double sum required for the sphere conjecture is open.

### 1. Exact transform

Put
\[
 P_a(m)=\sum_{\substack{j\bmod 4a\\(j,a)=1}}
       \left(\frac{g(-j,4a)}{4a}\right)^3e(jm/(4a)).
\]
It is real by conjugation. Finite quadratic Gauss reciprocity (Landsberg–Schaar) states
\[
 \frac{g(a,q)}{\sqrt q}=
 \frac{e(1/8)}{\sqrt{2a}}\sum_{x\bmod 2a}e(-qx^2/(4a)).
\]
Consequently $\eta_a(q)=1_{(q,a)=1}(g(a,q)/\sqrt q)^3$ extends from the positive integers to a $4a$-periodic function. Its coefficient of $e(-mq/(4a))$ is
\[
 (4a)^{-1}\sum_{q\bmod 4a}\eta_a(q)e(mq/(4a))
     =e(3/8)\sqrt{a/2}\,P_a(m).
\]
Indeed each quadratic sum mod $2a$ on cubing the reciprocity identity equals half its lift to modulus $4a$. Thus the product of the three finite sums is $g(-q,4a)^3/8$.

Expand $\eta_a$ and apply one-dimensional Poisson summation in $q$, extending the smooth weight by zero on nonpositive arguments. The substitution $q=aHv$ gives the exact identity
\[
 B_a=\sqrt{H/2}\sum_{m\in\mathbb Z}P_a(m)\Im[e(3/8)J_m],\qquad
 J_m=\int_0^\infty v^{-1/2}W(2/v)
      e\left(-\frac{M}{Hv}-\frac{Hmv}4\right)dv .
\]
The series is absolutely convergent for each $a$. All numerators now share the same kernel.

Write $\Lambda=M/H=HT^2$. For $m>0$ the stationary point $v_0=2T/\sqrt m$ has phase $-\sqrt{Mm}$ and second derivative $-2\Lambda/v_0^3$. Uniform stationary phase, for $1/2\le m/T^2\le8$, gives
\[
 \sqrt{H/2}\Im[e(3/8)J_m]=
 \frac{W(\sqrt m/T)}{\sqrt m}\cos(2\pi\sqrt{Mm})+
 O_W(\sqrt H\,\Lambda^{-3/2}).
\]
The zero extension of the compactly supported amplitude handles a stationary point outside its support. Off this enlarged range, including $m\le0$, the leading term is zero, and integration by parts gives $O_{B,W}(\sqrt H\,\Lambda^{-B}(1+|m|/T^2)^{-B})$ for all $B\ge1$. Thus the sum of all absolute kernel errors is $O_W(\sqrt H\,T^2\Lambda^{-3/2})=O_W(M^{-1/2})$.

### 2. The denominator packets

Use
\[
 S_d(m)=\sum_{\substack{h\bmod d\\(h,d)=1}}(g(-h,d)/d)^3e(hm/d),
 \qquad S_1(m)=1 .
\]
On reducing $j/(4a)$ and using the vanishing of primitive quadratic Gauss sums for modulus $2\bmod4$, one finds
\[
 P_a(m)=S_{4a}(m)+1_{a\ {\rm odd}}S_a(m).
\]
Every nonzero denominator component belongs to exactly one packet.

The $S_d(m)$ are multiplicative in $d$ by the Chinese remainder theorem. At odd primes $p$ the even-power factor is $S_{p^{2l}}=p^{-3l}c_{p^{2l}}(m)$ for $l\ge1$, with $c_d$ the Ramanujan sum. At $p^{2l+1}$, $l\ge0$, the quadratic Gauss formula leaves an additive Fourier transform of the quadratic character mod $p$, lifted through $p^{2l}$. This vanishes unless $v_p(m)=2l$, and its nonzero magnitude is $p^{-l-1}$. Therefore $|S_{p^j}(m)|\le p^{-\lceil j/2\rceil}$ for odd $p$ and all integers $m$. At 2 the bound $|g(h,2^j)|\le\sqrt{2^{j+1}}$ for odd $h$ gives $|S_{2^j}(m)|\ll 2^{-j/2}$. In particular
\[
 \sum_{a\le A}|P_a(m)|\le\sum_{d\le4A}|S_d(m)|
 \ll\prod_{3\le p\le4A}(1+2/(p-1))\ll\log^2(2A)
\]
uniformly even at $m=0$, with $p$ prime in the product. The kernel estimate now costs $O_W(M^{-1/2}\log^2(2A))$ for all $a\le A$ combined.

### 3. Pointwise tail of the positive-norm singular series

Hardy–Bateman's three-squares identity gives $b(m)=\sum_{d\ge1}S_d(m)$ for $m\ge1$. The normalization may also be read directly from the genus-one Siegel formula. The real density is the derivative $2\pi\sqrt m$ of ball volume with respect to squared radius, and the local Fourier expansion of each $p$-adic density is $1+\sum_{j\ge1}S_{p^j}(m)$.

Write $d=ku$ where all primes of $k$ divide $2m$ and $(u,2m)=1$. The good prime factors satisfy $S_p(m)=\left(\frac{-m}{p}\right)/p$ and $S_{p^j}(m)=0$ for $j\ge2$. Thus the good factor equals $\mu^2(u)\chi_{-4m}(u)/u$, where the character itself enforces coprimality. The discriminant parameter is negative, so the character is nonprincipal. Expand $\mu^2(u)=\sum_{s^2\mid u}\mu(s)$. Pólya–Vinogradov applied to the remaining variable gives, for $Y\ge1$,
\[
 \left|\sum_{u\le Y}\mu^2(u)\chi_{-4m}(u)\right|
 \ll_\epsilon\sum_{s\le\sqrt Y}\min(Y/s^2,m^{1/2+\epsilon})
 \ll_\epsilon Y^{1/2}m^{1/4+\epsilon}.
\]
By partial summation the weighted tail beyond $Y\ge1$ is $O_\epsilon(m^{1/4+\epsilon}Y^{-1/2})$. For $0<Y<1$ the full weighted sum is $O_\epsilon(m^{1/4+\epsilon})$. Both bounds imply $O_\epsilon(m^{1/4+\epsilon}Y^{-\delta})$ when $0<\delta<1/2$.

For the bad prime factors,
\[
 \sum_{k:p\mid k\Rightarrow p\mid2m}|S_k(m)|k^\delta
       \ll_{\delta,\epsilon}m^\epsilon .
\]
Indeed each odd local factor is $1+O_\delta(p^{-1+2\delta})$, the factor at 2 converges, and multiplying over the prime divisors of $m$ costs $O_{\delta,\epsilon}(m^\epsilon)$. Convolve the good tail with $Y=A/k$. One may also select odd $k$ or $4\mid k$ since $u$ is odd. Choosing $\delta$ arbitrarily close to $1/2$ and using denominator cutoffs $A,4A$ for the odd and divisible-by-four pieces gives
\[
 \left|b(m)-\sum_{a\le A}P_a(m)\right|
      \ll_\epsilon m^{1/4+\epsilon}A^{-1/2+\epsilon}.
\]
There are $O(T^2)$ terms with $m\asymp T^2$ carrying weight $O_W(T^{-1})$ in the wave sum. This gives the first error in the proposition.

### 4. A resonance in the first numerator

The values of $P_1(m)$ in the classes $0,1,2,3\bmod4$ are $(1,3,3,1)/2$. They are the conditional means of the normalized shell density in those residue classes, as the distribution of three squares mod 4 shows. This yields the explicit cosine polynomial for $a=1$ even at a single endpoint.

If $W\ge0$ is nonzero, take positive integer $H$ tending to infinity and $M=\operatorname{lcm}(1,\ldots,2H)+1/2$. Then $e(-M/q)=1+O(1/H)$ throughout $H<q<2H$. The cubic Gauss factor $\eta_1(q)$ in classes $0,1,2,3\bmod4$ equals $(-2+2i,1,0,-i)$, with mean imaginary part $1/4$. Summing over these progressions gives
\[
 B_1(M,H)=\frac{\sqrt H}{4}\int_1^2 v^{-1/2}W(2/v)\,dv
            +O_W(H^{-1/2}).
\]
The Chebyshev bound on the logarithm of the least common multiple shows that this is $\gg_W\sqrt{\log M}$. This rules out a uniform constant for the paired first numerator. The other numerators could cancel it in the full block.

### References and numerical check

- Bellotti and Kerr, [On the Gauss sphere problem, Theorems 1.1–1.2](https://arxiv.org/html/2610.29636v1). Their first radius exponent is $55/42$. Their second uses the announced 7/8-quasi-GRH.
- Bateman, [On the representations of a number as the sum of three squares](https://doi.org/10.1090/S0002-9947-1951-0042438-4), Trans. Amer. Math. Soc. 71 (1951), 70–101.
- [Landsberg–Schaar convention](https://planetmath.org/landsbergschaarrelation).
- The accompanying verification computes both sides of the single-numerator formula from direct and independent finite Gauss sums. It covers even, odd, square, and composite numerators. It checks the signs, phases and constants.
