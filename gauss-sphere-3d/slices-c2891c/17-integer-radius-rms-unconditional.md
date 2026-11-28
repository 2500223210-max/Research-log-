# Removing GRH from the integer-radius discrete mean square

Let $D(s)=\#\{v\in\mathbb Z^3:|v|\le s\}-4\pi s^3/3$. Unconditionally, for each fixed rational $\tau$ and each $\epsilon>0$,
\[
 R^{-1}\sum_{R\le j\le2R}|D(j+\tau)/(j+\tau)|^2\ll_{\epsilon,\tau}R^\epsilon .
\]
The exponent convention absorbs any fixed multiple of $\epsilon$. We replace the pointwise truncation in [the stationary-phase reduction](16-integer-radius-rms-target.md) by a mean-square truncation and an estimate for crowded frequency bins. All other steps (including the finite Gauss linearization, scalar Poisson transform, and bracketing the sharp ball) are unconditional.

### A scalar exponential-sum mean at all scales

Fix a smooth $g$ on a compact subset of $(0,\infty)$ and set
\[
 S_M(h)=\sum_{n\ge1}g(n/M^2)e(h\sqrt n).
\]
For all $M,T\ge1$,
\[
 \sum_{T\le h\le2T,\ h\in\mathbb Z}|S_M(h)|^2
       \ll_{g,\eta}(2MT)^\eta T M^2. \tag{1}
\]
For $M\le\sqrt T$ the direct pair-spacing proof bounds the squared RMS of $S_M/M$ by $O_\eta((2MT)^\eta(1+M^2/T))$. For $\sqrt T\le M\ll_g T$, use the exact scalar Poisson transform in the target note with only the constant rational $t=0$, symbol $W(v)=v g(v^2)$ and time scale $T$. The stationary frequencies are $1/(4k)$ with $k\asymp H_0=T/M$, coefficients $O(H_0^{-1/2})$ with smooth temporal amplitudes. Here $H_0$ may be bounded below by a positive constant instead of one, which gives the same estimates with constants depending on $g$. The finite linearization lemma applies with $N\asymp H_0$, $B=1$ and envelope $O(H_0)$. Its squared bound is $O_\eta((2MT)^\eta(1+H_0^2/T))=O_\eta((2MT)^\eta)$, as $T\le M^2$. For $M>C_g T$ with $C_g$ sufficiently large there is no stationary integer $k$: on the support of $W$, the scaled derivative $hM-2kM^2v$ is $\gg_g TM+|k|M^2$ in absolute value. The scalar Poisson formula and repeated integration by parts thus give arbitrary-power decay in $TM$. These ranges cover every Fourier scale, including $T>M^2$. The same bounds hold for negative $h$ by conjugating the weight.

Yixiu Xiao has proved the corresponding sharp-cutoff second moment for $T\ge n^{1/2+\delta}$, with $S(h,n)=\sum_{n/2\le a\le n}e(h\sqrt a)$, and a sharp-cutoff fourth moment for $n^{1/2+\delta}\le T\le n^{2/3}$. The argument above uses a smooth radial weight throughout and supplies the transition needed in (1). See [Xiao, *Moment Estimates and Discrepancy for Sums of Square Roots Modulo One* (2026), Theorem 1.1](https://arxiv.org/abs/2606.28986).

### Crowded bins of square-root frequencies

For integer $J\asymp R$ partition the unit circle into $J$ intervals $I$ of length $1/J$. Let $N_I$ count those $n$ from the fixed dyadic support $n\asymp M^2$ with $\{\sqrt n\}\in I$. Choose a nonnegative smooth $g$ equal to at least one on this support, and a nonnegative compactly supported smooth $\Phi$ equal to at least one on $[-1,1]$. The majorant
\[
 \mathcal N(x)=\sum_n g(n/M^2)\sum_{\ell\in\mathbb Z}
            \Phi(J(\sqrt n-x+\ell))
\]
is at least $N_I$ for every $x\in I$. Its mean is at most $C_g M^2/J$ after fixing $\Phi$. Its nonconstant Fourier coefficients have absolute value $J^{-1}|\widehat\Phi(h/J)S_M(h)|$ (with harmless conjugation or sign). Parseval, (1), rapid decay of $\widehat\Phi$, and dyadic summation over all $h\ne0$ give
\[
 \int_0^1|\mathcal N(x)-\mathbb E\mathcal N|^2 dx
   \ll_\eta (2MJ)^\eta M^2/J.
\]
Integrate the binwise majorization, then sum over bins. For $L=\lceil C_gM^2/J\rceil$ this yields
\[
 \sum_I (N_I-L)_+^2 \ll_\eta (2MJ)^\eta M^2. \tag{2}
\]
Perfect squares have not been excluded. They form a cluster compatible with (2).

### A sampled residual can be controlled in mean square

For arbitrary coefficients $c_n$ on this support, smooth averaging over $j\asymp R$ gives
\[
 \left\|\sum_n c_ne((j+\tau)\sqrt n)\right\|_R^2
 \ll \sum_I\left(\sum_{\{\sqrt n\}\in I}|c_n|\right)^2.
 \tag{3}
\]
Indeed the temporal kernel is bounded by $O_A((1+R\|\sqrt n-\sqrt m\|)^{-A})$ and the induced convolution kernel on bin indices has bounded row sums. The shift only changes unit phases. Split each bin into at most $L$ regular indices and the remaining excess indices. By Cauchy on the regular set and (2) on the excess,
\[
 \left\|\sum_n c_ne((j+\tau)\sqrt n)\right\|_R^2
 \ll L\sum_n |c_n|^2+(2MR)^\eta M^2\max_n|c_n|^2. \tag{4}
\]

### Completing the argument from the mean-square truncation

For $\sqrt R\le M\le R$ put $Y=M^2/R\ge1$. Let $P_Y(n)$ denote the low-denominator polynomial with its smooth coefficients as specified below. We need the two unconditional estimates
\[
 \frac1{M^2}\sum_{n\asymp M^2}|a(n)-P_Y(n)|^2\ll_\eta M^\eta/Y,
 \qquad \sup_{n\asymp M^2}|a(n)-P_Y(n)|\ll_\eta M^\eta. \tag{5}
\]
Take $c_n=(a(n)-P_Y(n))W_M(\sqrt n/M)/\sqrt n$ in (4). The regular term is $O_\eta(R^\eta)$ since $L\ll Y$, and the excess term is $O_\eta(R^{O(\eta)})$ as well. The scalar Poisson and finite linearization analysis of $P_Y$ from the target note is unaffected by any uniformly smooth factor depending on $n/M^2$. In this case put that factor into the smooth symbol for each denominator separately; the only required bounds are uniform smooth seminorms. All main terms are $O_\eta(R^\eta)$, because the transformed denominator block still satisfies $NH/R\ll1$. For $M\le\sqrt R$ use the direct estimate, and for $M>R$ use the rapidly damped thin shell as before. Summing the bands yields the theorem.

### The unconditional estimates (5)

Use the exact smoothed rational Fourier identity proved in the repository's [circle-method note](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/working/circle-method.md), section “Exact rational Fourier approximation”:
\[
 a(n)=\sum_{q\ge1}V_{(q,4)}(q/\sqrt n)
             \sum_{u\bmod q}^*\gamma_{u/q}e(un/q).
\]
Here the Gauss-sign convention is the one used in the target note (replace $u$ by $-u$ in the repository convention). Denominators $2\bmod4$ vanish. The two other weights and their scaled derivatives are bounded at zero and decay to all orders at infinity. Take $P_Y$ to be the terms $q\le Y$ of this exact series, retaining the displayed weight. For a dyadic tail block $P<q\le2P$, $P\ge Y$, multiply $V_{(q,4)}(q/(M\sqrt x))$ by a fixed smooth cutoff in $x=n/M^2$ which is one on the interval. Its Fourier transform in $x$ is
\[
 \ll_{A,B}(1+P/M)^{-B}(1+|\xi|)^{-A},
\]
uniformly in $q$, by the weight properties. Fourier separation and Minkowski reduce the physical norm on $n\asymp M^2$ to ordinary linear additive large sieve with fixed coefficients at the reduced fractions $u/q$. Their squared sums are $O(1/P)$ because $|\gamma_{u/q}|\ll q^{-3/2}$. Thus the normalized RMS of this tail block is
\[
 \ll_B (1+P/M)^{-B}(1+P/M)P^{-1/2}.
\]
Summing the geometrically increasing dyadic $P$ proves the first half of (5), even with right side $O(1/Y)$ for the squared norm. For the supremum estimate use $a(n)\ll_\eta n^\eta$ and the elementary pointwise bound for the individual complete Gauss coefficients from [the local Gauss calculation](10-shell-high-moments.md):
\[
 |A_q(n)|\ll q^{-1}\sqrt{(q,n)},\qquad
 \sum_{q\le Y}|A_q(n)|\ll\tau(n)\log(2Y).
\]
The arithmetic constant in the first inequality is absolute (only the 2-factor needs it). Since $V$ is bounded, this controls $P_Y$ uniformly. On the retained range $q\le Y\le M$ the extra factor $V_{(q,4)}(q/(Mv))$ has all smooth seminorms bounded on the relevant compact interval of $v=\sqrt n/M$. This verifies its compatibility with the exact scalar Poisson transform used above.
