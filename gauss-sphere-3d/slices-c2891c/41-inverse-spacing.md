# Exact near-pair bound for the final double difference

Let $H,C\ge1$, with $t,C\ll H$, and use any fixed dyadic annuli for $h\asymp H$, $c\asymp C$. Put $X_t(h)=((h+t)^{1/3}-h^{1/3})^{3/4}$ and $z=2h+t+c$. Multiplying by 2 removes the half-integer coordinates. Normalize the absolute value of $X_t(h+c)-X_t(h)$ by its dyadic size $t^{3/4}CH^{-3/2}$. The number of ordered pairs of points whose normalized coordinates are within $\Delta$ satisfies
\[
 N(\Delta)\ll_\epsilon R^\epsilon
 \bigl[HC+(HC)^2\Delta+C^2(t+C)\bigr].
 \tag{1}
\]
The parameters, including $1/\Delta$, may lie between fixed powers of the ambient $R$. Consequently if $C(t+C)\ll H$, the two-variable spacing is optimal up to $R^\epsilon$. This uses neither a hypothesis on zeta functions nor a partition into short intervals.

The exact local form in these coordinates, with a constant independent of $c,t$, is
\[
 |X_t(h+c)-X_t(h)|=c_0 t^{3/4} c\, z^{-3/2}(1+\eta_c(z)),
 \qquad |\partial_z^j\eta_c(z)|\ll_j
 H^{-j}(t^2+C^2)/H^2 .
 \tag{2}
\]
Here fixed constants absorb the factor of two in $z$. One centered Taylor expansion in $t$ on the interval $h+t/2$, then one centered finite difference in $c$ about $h+(t+c)/2$, proves (2), including each fixed number of scaled derivatives, uniformly on enlarged compact annuli. The function in (2) is strictly decreasing in $z$, with derivative comparable in absolute value to its dyadic size divided by $H$ when $(t+C)/H$ is a sufficiently small fixed constant. For ratios bounded below away from zero but not small in $(t+C)/H$, this same monotonicity follows directly: $u(h)=(h+t)^{1/3}-h^{1/3}$ is a positive integral of $(h+y)^{-2/3}/3$, hence $u$ is logarithmically convex. Its $3/4$ power is logarithmically convex and strictly decreasing, with logarithmic first derivative of magnitude $\asymp 1/H$ on bounded annuli. Its second derivative is at least its size times the square of that logarithmic derivative. Thus the first derivative of the finite difference has magnitude comparable to its size divided by $H$. In the latter range $C^2(t+C)\gg HC^2$ already covers a trivial $O(HC^2)$ inhomogeneous spacing term; it suffices below to consider small ratios.

Fix a pair $c_1,c_2$. The graph equating their two exact values in (2) can be written
\[
 z_1=\alpha z_2+g(z_2),\qquad
 \alpha=(c_1/c_2)^{2/3},\qquad
 |g^{(j)}(z)|\ll_j D H^{-j},\quad D=(t^2+C^2)/H .
 \tag{3}
\]
Indeed use normalized inputs $z_i/H$ in (2). The two functions to be inverted differ from the common power function by $O_{C^j}(D/H)$ on compact annuli. The derivative of the power function is bounded away from zero there, hence the implicit solution differs in all the same norms from $(c_1/c_2)^{2/3}z_2/H$ by $O(D/H)$. Choose a fixed larger annulus containing all the prospective graph coordinates; pairs lying outside the original support only increase an upper bound. If two values are within normalized tolerance $\xi$, then
\[
 |z_1-\alpha z_2-g(z_2)|\ll H\xi
 \tag{4}
\]
by the same derivative lower bound. Ignore parity and support restrictions on $z_1$ whenever doing so only increases the count.

Set $\xi=\max(\Delta,(t+C)/H^2)$, $W=H\xi$. If $W$ is larger than a fixed positive constant, (4) allows $O(W)$ choices of $z_1$ per $z_2,c_1,c_2$. Assume otherwise. For each $z_2$ the possible $z_1$ are bounded in number by a smooth periodic majorant for $\|\alpha z_2+g(z_2)\|\ll W$. Use a periodized smooth nonnegative bump of width a fixed multiple of $W$; its $k$th Fourier coefficient is $O_A(W(1+|k|W)^{-A})$. Smoothly majorize the $z_2$ interval on a slightly enlarged compact annulus. The $k=0$ contribution is $O(HWC^2)$. The tail $|k|>R^\epsilon/W$ is negligible by sufficient smoothness. For $|k|\asymp K$ Poisson in $z_2$ gives integrals
\[
 \int w(z/H)e((k\alpha-m)z+k g(z))\,dz .
\]
From (3) integration by parts makes the whole nonstationary tail negligible outside
\[
 |\alpha-m/k|\ll R^\epsilon[(KH)^{-1}+D/H]=:E .
\]
This follows after scaling by $H$, since each fixed derivative of the perturbation is $O_j(KD)$, and the linear part of the derivative exceeds it by a factor $R^\epsilon$. Each retained integral is $O(H)$ even if it has a degenerate stationary point.

The needed count of $(c_1,c_2,|k|,|m|)$ in dyads $C,C,K,K$ is at most
\[
 R^\epsilon(CK+C^2K^2 E).
\]
For $E$ bounded below by a fixed constant the trivial count suffices (with the harmless $R^\epsilon$ enlargement of the $m$-range). Otherwise the ratios are positive and bounded away from zero and infinity. In reduced denominator ranges $J\le O(C), V\le O(K)$, the two sets of rationals are $(\gg J^{-2})$- and $(\gg V^{-2})$-spaced, and taking the $2/3$ power preserves spacing up to fixed factors. Counting in both orders gives at most $O(\min(J^2,V^2)+EJ^2V^2)$ pairs of distinct ratios. Their multiplicities are $O(CK/(JV))$. Sum the dyads. Possible $m=0$ is absent for bounded-small $E$, and in the large tolerance case its contribution obeys the same total bound.

Multiply this bound by $WH$ per frequency dyad and use $K\le R^\epsilon/W$. Along with the constant mode one obtains
\[
 N(\Delta)\ll R^{O(\epsilon)}
 [H^2C^2\xi+HC+C^2+C^2(t^2+C^2)/(H^2\xi)] .
\]
The chosen $\xi$ makes the first term at most $H^2 C^2\Delta+C^2(t+C)$ and bounds the final term by $C^2(t+C)$. This proves (1), upon reducing the auxiliary epsilon.

At the $57/92$ candidate contact in the neighboring post-Poisson spacing note, $\log_R H=5/23$, $\log_R t=2/23$, and $\log_R C=3/46$. Thus the full finite differences have both errors below the ordinary spacing bound, with a positive margin. For the whole branch one may retain the ordinary optimal spacing rule under $2p+2g\le s$ and $4p\le s$ in that note's notation, or use the two extra terms $C^2t$ and $C^3$ in (1) without any added hypotheses.

## Keeping both finite shifts and using the retained curvature

Let now $t\asymp T$ vary as well, and $L=T+C$. The first set has $N_0=HTC$ points up to constants. Assume RH for zeta. The stronger estimate is
\[
 \frac{N(\Delta)}{N_0^2}\ll_\epsilon R^\epsilon
 \left[ N_0^{-1}+\Delta+\frac{L^{2/3}}{H^2}+\frac{L^2}{H^3}\right].
 \tag{5}
\]
This statement in the perturbative range $L/H$ bounded by a sufficiently small absolute constant is enough in the critical open regions. In the complementary range the earlier unconditional argument with one shift fixed, or the trivial count of nearest integers, remains available.

In $z=2h+t+c$ coordinates, expand (2) to its next term. On writing $y=h+t/2$ one has
\[
 X_t(h)=(t/3)^{3/4} y^{-1/2}[1+5t^2/(144y^2)+O_{C^j}(t^4/H^4)].
\]
Taking the centered $c$ difference about $z/2$ gives
\[
 |X_t(h+c)-X_t(h)| = c_0t^{3/4}c\, z^{-3/2}
 [1+B(t,c)/z^2+O_{C^j}(L^4/H^4)],\qquad
 B(t,c)=25t^2/36+5c^2/8 .
\]
Here $C^j$ denotes scaled derivatives as in (2); derivatives of the original expansion may be taken first so that differencing the remainder gains $c/H$. For two exact point values, define
\[
 \alpha=(t_1/t_2)^{1/2}(c_1/c_2)^{2/3},\quad
 A=\frac{2\alpha}{3}(B(t_1,c_1)/\alpha^2-B(t_2,c_2)).
\]
The implicit graph has $g(z)=A/z+O_{C^j}(D_4)$ with $D_4=L^4/H^3$, and $|A|/H\ll D=L^2/H$. This follows by inserting $z_1=\alpha z_2+A/z_2$ into the two-term expression, canceling the $z_2^{-2}$ term, then applying the derivative lower bound in the implicit inverse. In particular the error in the second ordinary derivative of $g$ is $O(D_4/H^2)$.

A pure ratio count now replaces the elementary two-ratio estimate. For $|k|,|m|\asymp K$ and $t_i,c_i$ in their dyads,
\[
 \#\{|\alpha-m/k|\le E\}\ll R^\epsilon[TC K+(TC K)^2 E].
 \tag{6}
\]
With smooth positive majorants and frequency cutoff $O(1/E)$, Mellin Fourier inversion on the logarithmic ratio bounds this count by
\[
 E\int_{|u|\ll1/E}
 \left|\sum_{t\asymp T} w_1(t/T)t^{iu/2}\right|^2
 \left|\sum_{c\asymp C} w_2(c/C)c^{2iu/3}\right|^2
 \left|\sum_{k\asymp K} w_3(k/K)k^{-iu}\right|^2du .
\]
Smooth dyadic weights are chosen to majorize the original counts. On RH each Dirichlet polynomial of length $V$ has size $O(R^\epsilon\sqrt V+V(1+|u|)^{-A})$, by the Mellin integral for zeta shifted to $1/2+\epsilon$, including the pole. The product bound immediately gives (6). Unequal dyadic constants in the numerator and denominator weights are covered by one common smooth majorant for their supports. For $E$ bounded below use trivial counting, allowing $R^\epsilon$ in the upper range of $m$. If either $t$ or $c$ is fixed, (6) follows from the two-ratio argument above, and the corresponding two-variable version of (5) is unconditional.

Take $W=H\xi$ with $\xi=\max(\Delta,L^{2/3}/H^2,L^2/H^3)$, and majorize the integer distances as before. In a fixed $|k|\asymp K$ dyad perform the following subdivision of the fixed pair of shifts. If $|A|/H\le c_* D_4$ for a sufficiently large fixed constant $c_*$, use the earlier integration-by-parts cutoff with $D_4$ replacing $D$, integral size $O(H)$. If $|A|/H>c_*D_4$, split $|A|/H\asymp D'$ dyadically. Then on the enlarged annulus $|g''|\asymp D'/H^2$, and the archimedean second derivative estimate gives integral size $O(H(1+KD')^{-1/2})$. The first derivative gives retained tolerance $E=R^\epsilon(1+KD')/(KH)$ in (6). One can discard the extra pair restrictions when applying that positive counting estimate. Consequently the regular stratum in this $K$ dyad contributes
\[
 \ll R^{O(\epsilon)}\left[
 WH(TC)K + W(TC)^2 K\sqrt{1+KD'}\right].
\]
For $K\le R^\epsilon/W$, summation over dyads and strata bounds this by $R^{O(\epsilon)}[HTC+(TC)^2(1+\sqrt{D/W})]$. The small-$A$ stratum costs $R^{O(\epsilon)}[HTC+(TC)^2(1+D_4/W)]$. If $W\ge$ a small fixed constant count directly as before. Otherwise add the zero mode $H W(TC)^2$. By construction $\sqrt{D/W}\le HW$, $D_4/W\le HW$, and $HW\ge1$. Dividing by $N_0^2$ proves (5). There is no arithmetic genericity assumption on $A$, and identical shift pairs are included in the small-$A$ stratum.
