# Which source weights can couple to the quarter resonance?

The [quarter-resonance calculation](metaplectic-quarter-resonance.md) identifies its lowest-weight projection as a basepoint period. In the [log-squared to log-cubed band](exact-cubic-log-annulus.md), the compact Kirillov test used to realize the shifted Hecke sum has an extremely small projection onto that lowest source weight. The same estimate localizes all significant source rotation weights to the turning-point range below.

Write $x$ for the positive Whittaker argument (absorbing the fixed factor $4\pi$ into $x$) and $z=\log x$. The source test lies in $c\le x\le C$ with $0<c<C$ fixed. Before the Mellin expansion in $h/A^2$ it is a rescaling of
$$
     \sqrt{x}\,V\big(\sqrt{x+h/A^2}\big)\exp(2\pi(x+h/A^2)),
        \qquad V(t)=tW_m(t),
$$
with the rescalings by fixed constants understood. Here $W_m$ is the convolution of an integral-one smooth bump with $3m+3$ narrow boxes, $m=\lceil\log R\rceil$. All its transformed tests and the smooth measure factors have $z$-derivatives of order $k\le 2m$ bounded by $C_1(C_2m)^k$: compose with fixed-neighborhood analytic functions as in the spatial bound in the annular construction. These bounds are uniform for $h/A^2=o(1)$. The central dilation mask of that construction occurs in the radial multiplier, not in $W_m$.

For real source parameter $r=\rho/2$ and classical source weight $k$, put $p=k/2$ for the positive Kirillov row. In isometric Kirillov normalization $F(z)=x^{-1/2}\widetilde W_{p,ir}(x)$ satisfies
$$
     F''(z)+Q(z)F(z)=0,\qquad Q(z)=r^2+p e^z-e^{2z}/4 .
$$
The mode projection has the form $\int F(z)g(z)\,dz$, up to the smooth fixed measure factors already included in $g$. The $L^2$ norm of $F$ on the fixed compact support is uniformly bounded because the unitary Kirillov vector has norm one on both signs combined and $x$ is bounded away from zero. Absolute constants in the normalization cancel on pairing unit vectors.

Fix any constant margin for which $|Q(z)|\ge c_0(r^2+|p|)$ throughout the support of $g$. Then $q=(r^2+|p|)/Q$ has bounded holomorphic extension to a complex neighborhood of that real support of uniform positive width. This follows from the analytic formula for $Q$ and derivative bounds $O_j(r^2+|p|)$ on the fixed compact interval. Integrating by parts twice replaces $g$ by $-(qg)''/(r^2+|p|)$. Repeating $m$ times gives
$$
 \left|\int Fg\,dz\right|
       \le C_3\left(\frac{C_4m^2}{r^2+|p|}\right)^m .
$$
For the derivative budget, if derivatives through order $2m-2j$ of the current unscaled test obey $C_5^j(Lm)^{k+2j}$, multiplication by $q$ costs a fixed factor: Cauchy bounds are $C^{s+1}s!$ and the Leibniz series is dominated by a geometric series since $\binom{k}{s}s!\le(2m)^s$ and $L>4C$. Two derivatives give the next test with two fewer available orders. Boundary terms vanish by compact support. This proves the estimate also for a fixed finite union of support windows.

Here $|r|\gg(\log R)^2$. For every fixed $B$ the bound is $O_B(R^{-B})$; the power saving survives summation over any polynomial range of weights and against any polynomial remaining losses. In particular it applies to $k=-1$ and every nonnegative $k$. For negative $p$, outside a fixed enlarged interval $-p\asymp r^2$ the required margin holds, since $x$ stays between two fixed positive constants. More precisely only weights for which the positive turning point of $r^2+px-x^2/4$ comes within a fixed neighborhood of the test support escape this argument. The possible surviving range $-k\asymp r^2$ grows with the source parameter. Although the exact lowest-weight basepoint pairing is present, its Kirillov coefficient in this particular annulus is negligible. No estimate on the total quarter-resonance contribution follows until the negative growing weights and both cusp rows are combined.
