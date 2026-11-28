# Discrete radius mean squares by square sampling of the singular series

Write $D(s)=\#\{v\in\mathbb Z^3:|v|\le s\}-4\pi s^3/3$. Assume GRH for Dirichlet $L$-functions. Uniformly for $0\le\tau\le1$ and $R\ge2$,
\[
 \left(\frac1R\sum_{R\le j\le2R}\left|\frac{D(j+\tau)}{j+\tau}\right|^2\right)^{1/2}
 \ll_\epsilon R^{1/10+\epsilon}.
\]
Constants are uniform in the shift even if it depends on $R$ (the shift is shared by all $j$). The exponent concerns a discrete mean, not the individual-radius conjecture.

### Smoothed singular series under GRH

Put $a(n)=r_3(n)/\sqrt n$, $g(h;q)=\sum_{z\bmod q}e(hz^2/q)$, $\gamma_{h/q}=2\pi g(-h;q)^3/q^3$ for a reduced fraction modulo one including $0/1$. Let $A_q(n)=(2\pi)^{-1}\sum_h^*\gamma_{h/q}e(hn/q)$. The exact three-squares singular-series formula (equivalently, the genus-one Siegel formula) gives $a(n)=2\pi\prod_p E_{p,n}(0)$, where $E_{p,n}(z)=\sum_{v\ge0}A_{p^v}(n)p^{-vz}$. Here the real density is $2\pi\sqrt n$; each finite local density equals its Gauss expansion by congruence orthogonality. This normalization also gives $a(1)=6$.

For $p\nmid2n$, $A_p(n)=(-n/p)/p$ and $A_{p^v}(n)=0$ for $v>1$. For all $p$ the bound $|A_{p^v}(n)|\ll p^{-v}\sqrt{(p^v,n)}$ holds and the terms vanish if $v>v_p(n)+3$ (see the prime-power calculation in shell-high-moments.md). Thus the coefficient Dirichlet series has the continuation
\[
 Z_n(z)=\sum_{q\ge1}A_q(n)q^{-z}
 =\frac{L(1+z,\chi_{-4n})}{\zeta(2+2z)}
 \prod_{p\mid2n}\frac{E_{p,n}(z)}{1-p^{-2-2z}}.
\]
The character is nonprincipal, including at square $n$. For $\Re z\ge-1/2+\eta$, the finite product is $O_\eta(n^\eta)$ after adjusting an internal divisor-bound exponent: each local sum is $O(1+v_p(n))$ for odd $p$, and the remaining product of inverse factors is bounded for fixed $\eta>0$. GRH and its standard Lindelöf consequence on this half-plane imply $Z_n(z)\ll_\eta (n(2+|\Im z|))^{O(\eta)}$. If $W$ is smooth, compactly supported on $[0,2]$, and one near zero, then Mellin inversion and a shift to $\Re z=-1/2+\eta$ give
\[
 a(n)=\sum_{q\ge1}W(q/Q)\sum_h^*\gamma_{h/q}e(hn/q)
 +O_{\epsilon,W}((nQ)^\epsilon Q^{-1/2}),\qquad n,Q\ge1.
 \tag{1}
\]
The only crossed pole comes from the cutoff Mellin transform at zero.

### Dyadic Poisson expansion and direct spacing

Sandwich the sharp ball between smooth indicator convolutions at radii $s=j+\tau\pm R^{-1}$, using a fixed nonnegative compactly supported radial unit-mass mollifier of width $R^{-1}$. After normalization by $j+\tau$ the volume adjustments are $O(1)$. The radial Fourier formula gives a cosine term proportional to $\sum_{v\ne0}\widehat\psi(v/R)|v|^{-2} e(s|v|)$ and a sine term $O(R^{-1+\epsilon})$ by $r_3(n)\ll_\epsilon n^{1/2+\epsilon}$. Replacing $s/(j+\tau)$ by one has error $O(R^{-1+\epsilon})$ by absolute summation. Dyadically partition the remaining sum into
\[
 F_M(s)=\sum_{v\ne0}W_M(|v|/M)|v|^{-2}e(s|v|),
 \qquad M=1,2,4,\ldots,
\]
where $W_M$ is smooth on a fixed compact subinterval of $(0,\infty)$, with all fixed derivative norms $O_{A,B}((1+M/R)^{-B})$. The initial cutoff can be chosen smooth at the first represented norm. The following estimates apply with any fixed smooth positive weight on $j/R$ supported away from zero, chosen to dominate the unweighted interval. Write $\|\cdot\|_R$ for the normalized weighted RMS.

The number of $n,m\asymp M^2$ with $\|\sqrt n-\sqrt m\|_{\mathbb R/\mathbb Z}\le\Delta$, $0<\Delta\le1/2$, is
\[
 \ll_\epsilon M^\epsilon(M^2+M^4\Delta).
\]
For nearest integer difference $k=0$ this follows by fixing $m$. After interchanging the variables assume $1\le k\ll M$. Write $d=n-m-k^2$, $l=d^2-4k^2m$. We have $|d|\ll kM$ and $|l|\ll kM^2\Delta$. The case $l=0$ forces $2k\mid d$ and gives $O(M)$ pairs per $k$. Otherwise $d^2=l\pmod{4k^2}$ admits $O_\epsilon(k^\epsilon\sqrt{(l,4k^2)})$ roots per period, by prime-power lifting. The sum of these gcd square roots over nonzero $|l|\le L$ is $O_\epsilon(Lk^\epsilon)$ by grouping multiples of divisors of $4k^2$. Each residue contributes $O(1+M/k)$ possible $d$. Summing over $k$ proves the claim. Smooth averaging in $j$ and dyadically summing the distance to an integer now give
\[
 \|F_M\|_R\ll_\epsilon R^\epsilon(1+M/\sqrt R),\qquad M\le R.
 \tag{2}
\]
Indeed each coefficient after grouping by squared length is $O_\epsilon(M^{-1+\epsilon})$. The fixed shift of $s$ affects only the phase.

### Reverse Poisson and the archimedean main term

Put $V_M(y)=\int_0^\infty W_M(v)e(yv)\,dv/v$. This Schwartz family has all seminorms $O_B((1+M/R)^{-B})$, and its zeroth and first moments vanish because the transformed function is supported away from zero. Three-dimensional radial Poisson on $F_M$ gives, for $s\asymp R$,
\[
 F_M(s)=-\frac1i\sum_{n\ge1}a(n)V_M(M(s-\sqrt n))+O_A(R^{-A}(1+M/R)^{-2}).
 \tag{3}
\]
The origin term is $4\pi M\int W_M(v)e(Msv)dv$ and the other sign in the radial transform contains $V_M(M(s+\sqrt n))$; both are covered by rapid decay after increasing its order. Equation (3) follows directly from $4\pi\int r^2 f(r)\sin(2\pi |k|r)/(2\pi |k|r)dr$. Restrict $n$ smoothly to $n\asymp R^2$, with a cutoff identically one near all $s^2$ in the temporal support: the cost is again negligible. For $M\ge R$ the effective shell width $H=R/M\le1$, and absolute summation of the Schwartz bounds for the kernel on that shell gives $\ll_B R^\epsilon(1+M/R)^{-B}$. Thus these bands contribute $O(R^\epsilon)$ in total.

For $1\le M\le R$ set $H=R/M\ge1$. The kernel in (3) has $\ell^1$ norm $O(H)$, by $|M(s-\sqrt n)|\asymp |n-s^2|/H$ near $n\asymp R^2$. Inserting (1) therefore costs $O_\epsilon(R^\epsilon H/\sqrt Q)$ for polynomial-sized $Q$. For a frequency $t=h/q$ taken in $[-1/2,1/2)$, apply one-dimensional Poisson summation in $n$. The result is
\[
 \sum_{k\in\mathbb Z}e((t-k)s^2) B_{t-k}(s),\quad
 B_\theta(s)=H\int f_s(u)e(\theta H u)du,
\]
where $f_s(u)=V_M(M(s-\sqrt{s^2+Hu}))$ times the same smooth $n/R^2$ cutoff. Extend by zero where the square root would be undefined. On support the argument is $-uR/(s+\sqrt{s^2+Hu})$, comparable to $u$ in absolute value. Differentiation and integration by parts show that for every $a,B\ge0$,
\[
 |\partial_s^a B_\theta(s)|\ll_{a,B} R^{-a}H(1+H|\theta|)^{-B}.
 \tag{4}
\]
For $t=k=0$ this generic estimate can be sharpened to $O_A(R^{-A})$. Undoing the $u$ substitution, its integral is $\int 2yV_M(M(s-y))dy$ near $y=s$. Extend the $y$ integral over the real line, with negligible error; its value is zero by the two vanishing moments. The other aliases $k\ne0$ at $q=1$ give $O(1)$. This removes an otherwise artificial $H$ contribution from the main local density.

### Quadratic samples and the balanced cutoff

For a primitive rational $a/d$, any real $\beta$, and a smooth weight on $j/R$ with bounded seminorms, completion in residue classes gives
\[
 \left|R^{-1}\sum_j w(j/R)e(aj^2/d+\beta j)\right|
 \ll_w d^{-1/2}(1+d/R).
 \tag{5}
\]
Indeed the twisted complete Gauss sums have magnitude at most $\sqrt{2d}$ even for even $d$, and Poisson on each progression leaves $O(1+d/R)$ rapidly weighted aliases, uniformly in $\beta$. This also applies to the product of the weights in (4), after dividing out their displayed envelopes. For two frequencies $t=h/q$, $t'=h'/r$, the reduced denominator $d$ of $t-t'$ satisfies $qr/(q,r)^2\le d\le qr$; adding integer aliases does not change it. The two phases in (4) yield $(t-t'-k+k')s^2$, whose linear term in $j$ is allowed in (5), for every fixed shift.

For $q>1$, summing the envelopes (4) over the reduced numerators and all aliases, with $|\gamma_{h/q}|\ll q^{-3/2}$, gives $O(q^{-1/2}\log(2q))$. This follows by $H(1+H|h/q-k|)^{-B}\ll |h/q-k|^{-1}(1+|k|)^{-2}$ for $t\in[-1/2,1/2)$ and fixed sufficiently large $B$, $H\ge1$. For $q=r$ and coincident frequencies the same loose denominator estimate remains valid. Taking absolute values in (5), the squared norm of the polynomial part excluding $q=1$ is thus
\[
 \ll (1+Q^2/R)(\log(2Q))^2\sum_{q,r\le2Q}\frac{(q,r)}{qr}
 \ll (1+Q^2/R)(\log(2Q))^5.
\]
The last bound follows by summing common divisors. Combining with the truncation error gives
\[
 \|F_M\|_R\ll_\epsilon R^\epsilon(1+Q/\sqrt R+H/\sqrt Q)
 \ll_\epsilon R^\epsilon(1+R^{1/2} M^{-2/3})
 \tag{6}
\]
upon choosing $Q=R M^{-2/3}$. Taking the smaller of (2) and (6), the worst band is $M=R^{3/5}$ and contributes $O_\epsilon(R^{1/10+\epsilon})$. The dyadic sum costs only a logarithm for $M\le R$, and larger $M$ were controlled after (3). Applying both pointwise smoothing inequalities establishes the claimed sharp-ball RMS bound.
