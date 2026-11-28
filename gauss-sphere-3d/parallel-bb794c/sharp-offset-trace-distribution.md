# A sharp inward offset and the distribution of its individual determinant shells

Let $D_3(r)=N(r^2)-4\pi r^3/3$, $W$ be smooth of compact support in $(0,1)$ and of integral one, and $K=T/H$ for $1\le H\le T$. For $1\le d\le D\le \sqrt T$ put
$$
 A_d=\frac1H\sum_{k\in\mathbb Z}W((k-T)/H)\frac{r_3(k^2-d)}k .
$$
The [cross-determinant packet bound](cross-determinant-short-mean.md), including the full real spectrum, yields the **sum of absolute errors**
$$
 \sum_{1\le d\le D}|A_d-2\pi\mathfrak S(d)|
 \ll_{\epsilon,W} T^\epsilon\left[
 \frac{\sqrt{D K}\max(D,K)^{3/2}}{T}
 +\frac{D^{5/4}}{\sqrt T}+\frac{D^2}{T^2}\right].                 \tag{1}
$$
Here $\mathfrak S(d)$ is the positive-determinant density in the [single-determinant calculation](short-integer-radius-mean.md). In particular, for any fixed $\delta>0$, $D\le T^{2/5-\delta}$ and $H\ge T^{1/2+\delta}D^{1/4}$ imply a power-saving error in (1). For $K\ge D$ the first term is $D^{1/2}K^2/T$; for $K\le D$ it is at most $D^{5/2}/T$. This applies to sharp initial intervals, arbitrary subsets and bounded signed weights simultaneously.

## Spectral proof

Choose $|b_d|\le1$ and estimate the weighted sum of errors, uniformly. The height test on the positive hyperboloid is $f(s)=W((s-T)/H)/(Hs)$, common to every determinant, with spherical multiplier
$$
 \frac{4\pi}{\rho\sqrt d}\int f(s)\sin(\rho\operatorname{arcosh}(s/\sqrt d))\,ds .
$$
The invariant-volume contribution is $2\pi\mathfrak S(d)\int f(s)\sqrt{s^2-d}\,ds$. Its difference from $2\pi\mathfrak S(d)$ costs $O_W(\mathfrak S(d)d/T^2)$; the sum is $O(D^2/T^2)$ since $\sum_{d\le D}\mathfrak S(d)\ll D$. These normalizations are those of the integral even-trace lattice in the cited calculations.

Repeated integration by parts in $s$ at real spectral scale $V\gg KT^{\eta}$ removes that tail to arbitrary power, by the individual positive pretrace polynomial bounds, choosing the number of integrations in terms of the small fixed $\eta$. On $1\le V\le KT^\eta$, fix $s\asymp T$ under the integral and write, on $d\asymp D_0$,
$$
 \operatorname{arcosh}(s/\sqrt d)=\log(2s)-\tfrac12\log d
 +g(d/s^2),\qquad g(x)=\log((1+\sqrt{1-x})/2).
$$
All derivatives of fixed order of $\exp(\pm i\rho g(d/s^2))$ in $d/D_0$ are bounded, since $V D_0/T^2\ll1$ on $D\le\sqrt T$. A smooth extension and Fourier series in $d/D_0$ yield coefficients, possibly depending on $s,\rho$, bounded by $C_N(1+|j|)^{-N}$ uniformly. For each Fourier mode the packet weight is $b_d e(jd/(cD_0))$ with a fixed period constant $c$ and is independent of $\rho$. Use the supremum of the scalar Fourier coefficient in spectral Cauchy. This keeps the exact spherical phase without summing individual Taylor errors.

The fixed point has squared spectral mass $O(V^3)$; the squared packet mass of $\sum b_d e(jd/(cD_0))d^{-1/2\mp i\rho/2}P_d$ is $O_\eta(D_0^{1+\eta}\max(D_0,V)^3)$. The factor $(TV)^{-1}$ gives per dyad $O_\eta(T^{-1}D_0^{1/2+\eta}V^{1/2}\max(D_0,V)^{3/2})$. On $0\le\rho\le1$, first multiply $\sin(\rho\operatorname{arcosh}(s/\sqrt d))/\rho$ by $d^{\mp i\rho/2}$ and then expand in the rescaled determinant after removing the scalar $D_0^{\mp i\rho/2}$. Its derivatives are $O_N(\log T)$, including at zero by continuity. Applying the same packet estimate with $V=1$ and opposite determinant twist bounds this low interval as well. Choose $\eta$ small enough for the claimed $T^\epsilon$.

Nonconstant residual eigenfunctions vanish at the fixed basepoint. For the finitely many exceptional cusp forms use boundedness of each cusp form, packet mass $\ll_\eta d^{1+\eta}$ and the congruence gap $0<\sigma\le1/2$. The integral multiplier has size $O(T^{-1+\sigma}d^{-(1+\sigma)/2}\log T)$, giving $O_\eta(T^{-1+\sigma+\eta}D^{3/2-\sigma/2})$. The maximum is at $\sigma=1/2$ since $D\le\sqrt T$. Taking the dual supremum proves (1).

## Difference of two genuine closed-ball counts

For an integer $1\le m\le D$ put $r_k=\sqrt{k^2-m}$. Define $g_0(a)=\sum_{b\mid a}\mu(b)\chi_{-4}(b)$ and $L_2=L(2,\chi_{-4})$. The [square representation identity](uniform-radius-profile.md) gives
$$
 \frac1H\sum_k W((k-T)/H)\frac{r_3(k^2)}k
 =3\frac{\zeta(2)}{L_2}+O_{\epsilon,W}(H^{-1}\log^2(2T)+T^{-1+\epsilon}).
$$
Indeed $r_3(k^2)/k=6\sum_{a\mid k,\,k/a\text{ odd}}g_0(a)/a$. The odd-multiple sum of the smooth weight divided by $H$ differs from $1/(2a)$ by $O_W(1/H)$ for every $a\le 2T$. Complete the absolutely convergent $a$ series using $0\le g_0(a)\le\tau(a)$.

Using the normalization $1/k$ in both terms, exact inclusion of the boundary now gives
$$
 \frac1H\sum_k W((k-T)/H)\frac{D_3(r_k)-D_3(k)}k
 =2\pi m-3\frac{\zeta(2)}{L_2}
   -2\pi\sum_{1\le d<m}\mathfrak S(d)+O_{\delta,W}(T^{-c_\delta}) .       \tag{2}
$$
This is uniform in the power-saving range stated after (1), with some $c_\delta>0$. Exactly the determinants $0,1,\ldots,m-1$ are removed; $d=m$ stays in the new closed ball. The normalized volume difference is $2\pi m+O(m^2/T^2)$; Poisson sampling of its constant main term costs $O_A(mH^{-A})$ there. The arithmetic sum in (2) is intentionally left sharp and explicit. Applying the older integer-radius mean when its $H$ range holds also computes the shifted count up to its original $O(1)$ error. Formula (1) estimates shells after averaging over integer traces; a bound for one fixed trace is still required by the sphere criterion.
