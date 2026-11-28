# A stronger one-sided square-offset window from hyperbolic packets

Let \(t\) be a positive integer, \(1\le T\le t\), \(H=t/T\), and \(W\) fixed smooth with compact support in \((1,2)\). Let \(R\asymp t\), and assume that \(R\) lies within \(O(T^{-1})\) of a rational of fixed reduced denominator \(b\). The integer part and the numerator of that rational may vary. Let \(1\le U\le cT\) and \(L=HU\). Provided \(HU^2/T^2\le1\), one has, unconditionally,
\[
 \sum_{U\le d\le2U}
  \left|\sum_{n\ge1}\frac{r_3(n^2-d)}{2\pi(n^2-d)}
       W(\sqrt{n^2-d}/T)e(R\sqrt{n^2-d})\right|
 \ll_{\epsilon,b} t^\epsilon\left(1+\frac{\sqrt U\,L^{3/2}}{T}\right).
\]
Arguments of \(r_3\) are positive. Thus the complete negative-offset band of width \(U\le T^{1/2}H^{-3/4}\) has conjectural normalized size. This advances the unconditional two-sided near-square width on this particular side for \(H<T^{6/19}\), and even the earlier two-sided Dirichlet-GRH width for \(H<T^{2/11}\). The earlier results on both signs permit arbitrary \(R\) in the sharp endpoint range. This proof uses the weight of a timelike determinant \(d=n^2-|x|^2>0\).

### Input and exact multiplier

Use the project spectral notes on the [single determinant](../team_spectral/short-integer-radius-mean.md) and the [cross-determinant wave inequality](../team_spectral/cross-determinant-short-mean.md). Write \(P_d\) for the stabilizer-weighted packet of positive integral Hermitian matrices with determinant \(d\) in the even-trace Lorentz lattice, and \(o\) for the base point corresponding to the identity. For \(|a_d|\le1\), either sign, and \(J\ge1\), the full real spectrum satisfies
\[
 \int_{|\rho|\le2J}
   \left|\sum_{d\asymp U}a_d\,d^{-1/2\pm i\rho/2}P_d(u_\rho)\right|^2 d\mu
 \ll_\epsilon U^{1+\epsilon}\max(U,J)^3 .
\]
This includes the Eisenstein integral. At the basepoint the mass up to \(2J\) is \(O(J^3)\). For one packet the mass up to \(2J\) is \(O_\epsilon(U^{1+\epsilon}(J+\sqrt U)^3)\), also controlling the finitely many imaginary spectral parameters when \(J\ge1\).

First take \(R\in\mathbb Z\), so that \(e(Rn)=1\). In general write \(R=p/b+\eta,\ |\eta|T=O(1)\) and replace \(e(Rn)\) by the product of the trace weight \(e(pn/b)\) and the smooth factor \(e(\eta n)\). To incorporate the trace weight take the principal subgroup acting as the identity modulo \(2b\) on Gaussian columns, intersected with the fixed subgroup preserving the even-trace lattice. The trace \(2n\bmod2b\) is constant in a lifted orbit. Use the bounded orbit weights \(e(pn/b)\) in its packet rather than changing the continuous radial test by their rapidly oscillating extension. The single-packet and cross-determinant pretrace estimates have the same proof with constants depending on \(b\): on the kernel side apply the same absolute orbit bounds, the joint mass increases at most by the fixed index, and both the distance identity and the rank-one counting are unchanged. In the positive single-packet majorant the inner product of bounded orbit weights is bounded in absolute value after the physical kernel is inserted. For the cross-determinant inequality evenization sums the two signs of the spectral twist using the same arbitrary fixed complex orbit weights. These observations permit both the stated trace weight and arbitrary coefficients \(|a_d|\le1\). The basepoint spacing on a subgroup is at least the original orbit spacing.

With \(s=\sqrt d\cosh r\), the radial test for each \(d\) is
\[
 f_d(s)=\frac{W(\sqrt{s^2-d}/T)e(\eta s)}
                    {2\pi(s^2-d)}
             e(R(\sqrt{s^2-d}-s)).
\]
Its spherical multiplier is exactly
\[
 h_d(\rho)=\frac{4\pi}{\rho\sqrt d}
      \int f_d(s)\sin(\rho\operatorname{arcosh}(s/\sqrt d))\,ds.
\]
The kernel at \(o\) against the packet recovers the integer trace sum. The bounded multiplier \(a_d\) can therefore be chosen by duality to give the asserted sum of the absolute individual trace sums.

### Retaining both saddle cancellation and the determinant phase

Put \(v=d/U\), and make the change \(s=Tvy\) **before** combining spectra. The variables \(v,y\) lie in fixed compact subintervals of \((0,\infty)\). On these intervals
\[
 \begin{split}
 R(\sqrt{s^2-d}-s)&=-\frac{RU}{2Ty}+O(HU^2/T^2),\\
 \operatorname{arcosh}(s/\sqrt d)&=\log(2Ty/U)+\tfrac12\log d+O(U/T^2).
 \end{split}
\]
The bounds also hold after every fixed number of scaled \(v,y\) derivatives. They follow by Taylor expansion in \(d/s^2=U/(T^2vy^2)\), with the bounded \(T\) cases handled trivially. The change of measure and the denominator supply \(T^{-1}\) times a uniformly smooth amplitude. On the spectral interval \(\rho\asymp L\) the two phase errors and all their \(v,y\) derivatives are \(O(1)\). The same holds for the factor \(e(\eta Tvy)\).

Write the sine as two exponentials and expand just the resulting smooth amplitude in a Fourier series in \(v\), using a fixed compact exterior cutoff and a period exceeding its support. Its coefficients and their fixed \(y\)-derivatives are \(O_N((1+|k|)^{-N})\), uniformly in \(\rho\asymp L\); no derivative in \(\rho\) is needed. After extracting \(d^{\pm i\rho/2}\), the \(y\)-integral for each Fourier term is independent of \(d\), and it is
\[
 O_N((1+|k|)^{-N}L^{-1/2}).
\]
Indeed in the variable \(x=\log y\) its phase is \(-\pi(RU/T)e^{-x}\pm\rho x\) up to a constant. Its second derivative has magnitude comparable with \(L\) everywhere. Consequently spectral Cauchy, the cross-determinant bound, and the basepoint mass give
\[
 \frac{1}{T L\sqrt L}\ L^{3/2}\ U^{1/2+\epsilon}
       \max(U,L)^{3/2}
 \ll_\epsilon t^\epsilon \frac{\sqrt U L^{3/2}}T ,
\]
as \(L\ge U\). The Fourier weights are summed absolutely. Resolving \(y\) at fixed \(s/T\) instead would leave the leading oscillation dependent on \(d\); the variable \(s/(Td/U)\) makes the leading archimedean phase common before Cauchy.

### The other spectral parameters

Outside a sufficiently enlarged fixed multiple range \(|\rho|\asymp L\), on real dyads \(J\asymp|\rho|\ge1\) both phases in the exact multiplier are nonstationary, with integrated decay of arbitrary order in \(L+J\). To check this in \(\log s\), the derivative of \(2\pi R(\sqrt{s^2-d}-s)\) is positive, of magnitude \(\asymp L\), while the derivative of \(\operatorname{arcosh}(s/\sqrt d)\) is \(1+O(U/T^2)\). All higher derivatives of the respective phases are \(O_k(L)\) and \(O_k(J)\). The single-packet mass bound and spectral Cauchy give after summing all such dyads and all \(d\asymp U\)
\[
 \ll_{N,\epsilon,b} \frac{U^{1+\epsilon}}T
  \sum_{J\ {\rm dyadic}} J^{1/2}(J+\sqrt U)^{3/2}(1+J+L)^{-N}
 \ll_{\epsilon,b}t^\epsilon .
\]
For \(|\rho|\le1\) and for imaginary \(\rho=i\sigma,\ 0\le\sigma\le1\), keep the sine quotient intact. It and its fixed \(\log s\) derivatives are bounded by \(O_k(\log(2T)T/\sqrt U)\), including the constant eigenfunction. Integration by parts in the sole nonlinear phase gains \((1+L)^{-N}\). The basepoint low spectral mass is bounded, and the square root of the individual packet mass is \(O_\epsilon(U^{5/4+\epsilon})\). Thus after summing the \(d\)'s the total is \(O_{\epsilon,b}(t^\epsilon U^{5/4+\epsilon}(1+L)^{-N})\), admissible as \(L\ge U\). In particular no zero-free hypothesis or exceptional spectral gap beyond \(0\le\sigma\le1\) is needed for this application. The bounded \(L\) case also follows from the original trivial count \(O_\epsilon(Ut^\epsilon)\).
