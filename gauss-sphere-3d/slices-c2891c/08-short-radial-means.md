# Signed logarithmic means in shorter intervals of radii

Let $D(r)=\#(\mathbb Z^3\cap B_r)-4\pi r^3/3$, $e(u)=\exp(2\pi i u)$, and $C=\pi/(2L(2,\chi_{-4}))$. Take $w\ge0$ smooth, compactly supported in $(0,1)$, with integral one. The following argument uses the classical Weil bound for prime-modulus Kloosterman sums. It requires no GRH. It concerns a signed average over parallel sequences of radii. Priority has not been checked.

For integer $T\ge2$, $T^{3/4+\eta}\le H\le T$ with fixed $0<\eta<1/4$, put
\[
M_\tau=H^{-1}\sum_j w((j-T)/H)\,D(j+\tau)/(j+\tau).
\]
Then
\[
M_0=-C\log T+O_{w,\eta}(1),\qquad
M_{1/2}=\tfrac12 C\log T+O_{w,\eta}(1).
\]
In particular there are discrepancies of both signs with magnitude $\gg T\log T$ in each such interval of radii (enlarging the numerical endpoints by one if necessary). The estimate is consistent with the pointwise target. The step from long to shorter intervals is the nonzero-frequency estimate (5) below.

## Averaging in the radius

Use the smooth upper and lower balls of [the discrete mean calculation](04-integer-radius-bias.md), with fixed spatial smoothing width $1/T$. After division by $j+\tau\asymp T$ the change in volume is $O(1)$. The sine term and the correction from the factor $(j+\tau\pm1/T)/(j+\tau)$ are $o(1)$, uniformly, since $r_3(n)\ll\sqrt n\log^2(2n)$. The square frequencies give the asserted main terms with $O(1)$ error, exactly as in that calculation with spatial scale $1/T$. Here the normalized sum of $w$ is $1+O_B(H^{-B})$.

For nonsquare $n$, let $a$ be the nearest integer to $\sqrt n$, put $d=n-a^2\ne0$, and $s(a)=\sqrt{a^2+d}-a$. Temporal Poisson summation gives
\[
H^{-1}\sum_j w((j-T)/H)e(j\sqrt n)=e(Ts(a))\widehat w(-Hs(a))+O_B(H^{-B}).
\tag{1}
\]
The error times the full absolute sum of mollified cosine coefficients is $O_B(T\log^2(2T)H^{-B})$. Use a smooth partition $a\asymp A$ into powers of two. We can impose $|d|\le cA$ by a smooth cutoff equal to 1 for $|d|\le cA/2$, with $c>0$ a sufficiently small absolute constant. The deleted terms have $|s(a)|\gg1$ and the same negligible bound. On the support of this cutoff $a$ is automatically the nearest integer. Bounded $a$ can be discarded directly when $H$ grows.

The remaining oscillation is $e((T+\tau)s(a))e(\tau a)$. The ordinary boundary shift $e(\pm\sqrt{a^2+d}/T)$ is included with the Schwartz amplitude. All fixed-order derivatives in $a/A$ of the amplitude after extracting $(a^2+d)^{-1}$ are bounded by
\[
V_B=(1+A/T)^{-B}(1+H|d|/A)^{-B}
\tag{2}
\]
for every $B$ (using higher seminorms before differentiation). The size of each fixed-order derivative of the main phase in this variable is $O(F)$, where $F=1+T|d|/A$. Its first derivative in absolute value is $\asymp T|d|/A$.

## Counting each shifted square by transverse congruences

In $r_3(a^2+d)$ choose the third coordinate $z$ using a smooth partition over the three coordinate permutations. For example take the three quotients
\[
\frac{\phi(z/\sqrt{a^2+d})}
 {\phi(x/\sqrt{a^2+d})+\phi(y/\sqrt{a^2+d})+\phi(z/\sqrt{a^2+d})}
\]
and their permutations, where $\phi$ equals 1 on $[-0.6,0.6]$ and is supported in $(-0.85,0.85)$. The denominator is at least one on the sphere. This ensures $|z|<0.85\sqrt{a^2+d}$, so $h=a+z\asymp A$ and $\sqrt{x^2+y^2}\asymp A$.

Fix the parity $b$ of $a$ so that $e(\tau a)$ is constant for either allowed $\tau$. Given $h$, the remaining variables determine
\[
a=(h^2+x^2+y^2-d)/(2h),\qquad z=h-a.
\]
The parity and integrality of $a$ are exactly $x^2+y^2\equiv B_h=d-h^2+2hb\pmod {m}$ with $m=4h$. In particular $\gcd(B_h,h)=\gcd(d,h)$. After substituting these formulas into the weight, Poisson summation in $(x,y)$ modulo $m$ gives
\[
m^{-2}\sum_{k\in\mathbb Z^2} K_m(k;B_h)\,\widehat f_h(Ak/m),\qquad
K_m(k;B)=\sum_{u^2+v^2=B\bmod m} e((k_1u+k_2v)/m).
\tag{3}
\]
Here $f_h$ denotes $A^2$ times the weight at $(x,y)=A(u,v)$. The factor $A^2$ cancels $(a^2+d)^{-1}\asymp A^{-2}$ and accounts for the change of integration variable. Its support is contained in a fixed annulus $|(u,v)|\asymp1$. Bounds (2), with derivatives in $(u,v)$, hold for the amplitude. The full weight satisfies $\|\partial^l f_h\|_2\ll_{l,B} V_B F^{|l|}$.

### The zero frequency

Radial integration in $(u,v)$ is nonstationary when $T|d|/A\ge1$. In fact $a/A=(h^2+A^2|(u,v)|^2-d)/(2hA)$ has radial derivative bounded away from zero on the annulus. Repeated integration by parts therefore gives $|\widehat f_h(0)|\ll_{K,B}V_B F^{-K}$ for every $K$.

Writing $\rho_m(B)=K_m(0;B)$, we use
\[
\sum_{h\asymp A}\frac{\rho_{4h}(B_h)}{(4h)^2}\ll (1+|d|)^{C_0}.
\tag{4}
\]
For $p\nmid 2d$ the normalized local density at $p^e\Vert h$ is $1-\chi_{-4}(p)/p$, by the finite-field conic count and nonsingular lifting. For $p\mid 2d$, separate solutions by the common power $p^t$ dividing both coordinates. Each stratum with $2t<e$ gives at most $8p^e$ pairs; for primitive pairs fix the second coordinate and use at most four unit square roots, also allowing the two choices of which coordinate is a unit. Strata require $2t\le v_p(B_h)$; the last stratum $2t\ge e$ gives at most $p^e$ pairs. For odd $p|h$, $\min(v_p(B_h),v_p(h))=\min(v_p(d),v_p(h))$. At $p=2$, $\min(v_2(B_h),v_2(4h))\le v_2(d)+2$ since $B_h\equiv d\pmod h$. The product of all bad factors is bounded polynomially in $1+|d|$. The remaining product is at most $\prod_{p|h}(1+1/p)\le\sum_{g|h}1/g$, whose average is bounded. This proves (4). The elementary conic count for nonzero target follows by summing the quadratic character over $u^2-c$.

Consequently the zero modes from all $d\ne0$ and all $A$ total $O(1)$: for $A\le T$ use $F^{-K}\le (A/(T|d|))^K$; for $A>T$ the sum over $d$ costs at most a fixed power of $1+A/T$, absorbed in (2). Sum geometrically in $A$.

### The nonzero frequencies

For each $d,A$ their total satisfies
\[
\ll_{\epsilon,B} A^{-1/2+\epsilon}(1+|d|)^\epsilon
 (1+T|d|/A)(1+A/T)^{-B}(1+H|d|/A)^{-B}.
\tag{5}
\]
Write $m=l v$, with $l$ the product of all odd primes occurring to exponent one and $v$ squarefull or twice a squarefull integer, $(l,v)=1$. At each $p|l$ where $k$ is nonzero mod $p$, orthogonality for the norm equation and two quadratic Gauss sums reduce its transform to an ordinary Kloosterman sum in the parameters $-B_h$ and a unit multiple of $k_1^2+k_2^2$. Its modulus is at most $2\sqrt p$ unless both parameters vanish; in that case $p|d$. At $k=0\bmod p$ use $\rho_p\le2p$. For $v$ the trivial norm-density bound $\rho_v(B_h)\ll_\epsilon v^{1+\epsilon}$ holds even at target zero, by the same valuation strata. CRT now gives
\[
 |K_m(k;B_h)|\ll_\epsilon A^{1/2+\epsilon}\sqrt v\,
  (l,d)^{1/2}\,(l,k_1,k_2)^{1/2}.
\]
CRT rescales the components by units, preserving these bounds.

For $L\ge1$ and $k\ne0$, the sum of $(l,k_1,k_2)$ over $|k|\le L$ is $O(L^2\tau(l))$: for a common divisor $g|l$, only $g\le L$ occurs and the number of nonzero multiples in the disk is $O((L/g)^2)$. Periodize $f_h$ on the square of side $m/A\asymp1$. Bounded overlap, Parseval, and its derivative bounds imply for each fixed integer $s$ that
\[
\sum_k(1+|k|/F)^{2s}|\widehat f_h(Ak/m)|^2\ll_{s,B}V_B^2 .
\]
Apply Cauchy–Schwarz, first up to $F$ and then in doubling annuli, to bound the sum of $(l,k_1,k_2)^{1/2}|\widehat f_h(Ak/m)|$ over nonzero $k$ by $O_\epsilon(A^\epsilon F V_B)$. Finally
\[
\sum_{h\asymp A}\sqrt v\,(l,d)^{1/2}
\ll A\sum_{v\ll A\,\text{as above}}v^{-1/2}\sum_{g|d}g^{-1/2}
\ll_\epsilon A^{1+\epsilon}(1+|d|)^\epsilon.
\]
Indeed $g|l$ implies $vg|4h$, giving $O(A/(vg))$ multiples whenever $vg\ll A$. Writing a squarefull number as $u^2s^3$ bounds its inverse-square-root sum by $O(\log(2A))$. Combining with $m^{-2}$ proves (5).

Summing (5) over $d$ costs $O_\epsilon((A/H)^{1+\epsilon}(1+T/H))$ for $A\ge H$, before the factor $A^{-1/2+\epsilon}$. When $A<H$ one may use the same upper bound with adjusted exponents by the rapid decay. The dyadic sum over $A$ is $O_\epsilon(T^{3/2+\epsilon}/H^2)$. This is bounded in the stated range. Both sides of the initial smoothing inequality now give the claimed signed means.

## What remains

For individual radii the time averaging in (1) no longer localizes $d$ to size $A/H$. When this localization weakens, the sum over nonzero transverse frequencies in (5) is too large. Bounding it before taking absolute values in $d$ and $h$ would address a specific term in this approach to the pointwise question.
