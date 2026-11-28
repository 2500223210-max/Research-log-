# Uniform sharp determinant intervals for the full height-one family

Let \(\mathcal C_1(t,J)\) be the contribution of reduced height \(H=1\) to the [positive marked formula](gaussian-direction-partition.md), with **all** \(1\le d\le J\), \(g,M\ge1\). For sufficiently large positive integers \(t\) and \(1\le J\le4t\) the constants of the [smooth main term](height-one-main-term.md) give the unconditional sharp formula
\[
 \mathcal C_1(t,J)=2\pi\int_0^J\sqrt d
 \left[A_1\log\sqrt d+A_0-
 A_1\sum_{M=1}^{2}\frac{\mathbf1_{d>2tM-M^2}}{M}\right]\,dd
 +O_\epsilon\!\left(t^\epsilon(J+t^{1/3}J^{5/6})\right). \tag{1}
\]
In particular this entire family reaches the required absolute error \(O_\epsilon(t^{1+\epsilon})\) in every sharp interval \(J\le t^{4/5}\). Over all \(J\le4t\) the error is \(O_\epsilon(t^{7/6+\epsilon})\). At macroscopic \(J\) the contribution itself is of order \(t^{3/2}\log t\).

We use an elementary estimate for a nonnegative periodic weight on planar lattice points. For odd \(l\), write \(L_l(y)\) for the lift count at \(H=1\), with linear constraint of any fixed integer right hand side. Its mean is \(\eta(l)\). These coefficients and their Fourier bounds are proved in the [smooth calculation](height-one-main-term.md). For every \(r\ge0\),
\[
 \left|\sum_{|y|\le r}L_l(y)-\pi r^2\eta(l)\right|
 \ll_\epsilon l^\epsilon\big((rl)^{2/3}+l\big). \tag{2}
\]
The same bound holds for an open disk. To prove (2), let a smooth nonnegative approximate identity have spatial support in the disk of radius \(h\). Sandwich the indicator of radius \(r\) between the smoothed disks of radii \(r+h,\ \max(r-h,0)\), using the zero function if \(r\le h\). The cost of the zero spatial frequency is \(O(\eta(l)(rh+h^2))\), with \(\eta(l)\ll_\epsilon l^\epsilon\). For \(u>0\) the magnitude of the Fourier transform of a planar disk of radius \(s\) is \(s|J_1(2\pi su)|/u\ll \sqrt{s}\,u^{-3/2}\); the bound holds also for \(su<1\). At \(u=|k|/l\), the nonzero Fourier coefficient of the periodic weight has absolute value at most \(O_\epsilon(l^{-1+\epsilon}(k_1,k_2,l))\). Therefore the sum of the nonzero terms is
\[
 \ll_{N,\epsilon} l^{1/2+\epsilon}\sqrt{r+h}
 \sum_{k\ne0}|k|^{-3/2}(k_1,k_2,l)(1+h|k|/l)^{-N}
 \ll_\epsilon l^{1+\epsilon}\sqrt{(r+h)/h}.
\]
For the last estimate expand the gcd by an upper bound over its divisors \(b\), set \(k=bj\), and use
\(\sum_{j\ne0}|j|^{-3/2}(1+|j|/Z)^{-N}\ll_N Z^{1/2}\) for \(Z>0,\ N>3\). The remaining divisor sum is \(\sum_{b\mid l}1/b\ll_\epsilon l^\epsilon\). Take \(h=(l^2/r)^{1/3}\) when \(r\ge\sqrt l\), and \(h=\sqrt l\) otherwise. This proves (2). For \(g=2l\) the weight is twice \(L_l(y)\); all multiples of 4 are absent.

For fixed \(g,M\), set \(d=2tM-M^2-|y|^2\). The sharp radial weight \(\mathbf1_{0<d\le J}W(gM/\sqrt d)\) has total variation at most \(2W(gM/\sqrt J)\) and is supported at radii \(\le\sqrt{2tM}\). This follows from monotonicity of the positive theta weight. Abel integration of (2) bounds the deviation from the mean by
\[
 \ll_\epsilon g^\epsilon W(gM/\sqrt J)
       \left(t^{1/3}M^{1/3}g^{2/3}+g\right).
\]
Using rapid decay of \(W(u)\) for large \(u\), for \(e\ge0\) one has \(\sum_{g\ge1}g^e W(g/G)\ll_e G^{e+1}\), also for \(G<1\). Summing with \(G=\sqrt J/M\), the two terms contribute \(O_\epsilon(t^\epsilon(t^{1/3}J^{5/6}\sum M^{-4/3}+J\sum M^{-2}))\). The large \(g,M\) tails allow all arbitrarily small exponent losses to be absorbed into \(t^\epsilon\).

The remaining mean is \(2\pi\int_0^J\sum_{g,M:\,2tM-M^2\ge d}\eta(g)W(gM/\sqrt d)\,dd\). The two Mellin computations from the smooth note hold pointwise in real \(d\ge1\), with \(O_\epsilon(t^\epsilon)\) error. On \(0<d<1\) the original series is absolutely bounded, as is the integral of its proposed main term. This proves (1). The estimate uses neither GRH nor a bound for an individual cusp form.
