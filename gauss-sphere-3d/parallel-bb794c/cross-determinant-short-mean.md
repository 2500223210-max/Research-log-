# Cross-determinant wave estimate and the shorter integer-radius first moment

With the notation and the exact closed-ball conventions of [the single-determinant argument](short-integer-radius-mean.md), the same unconditional formula holds in the stronger range
\[
 \frac1H\sum_{k\in\mathbb Z}W((k-T)/H)\frac{D(k)}k
   =-\frac{\pi}{2L(2,\chi_{-4})}\log T+O_{\epsilon,W}(1),
 \qquad T^{3/5+\epsilon}\le H\le T.                              \tag{1}
\]
Only the spectral error in the one-sided boundary-layer correction changes. Put \(K=T/H\), and use \(D\le d\le2D\ll K\). Denote by \(P_d\) the stabilizer-weighted hyperbolic packet.

## A packet estimate with the determinant phase retained

For any coefficients \(|b_d|\le1\), \(U\ge1\), either sign, and \(B=\max(D,U,1)\), we have
\[
 \int_{0\le\rho\le2U}
  \left|\sum_{d\asymp D}\frac{b_d}{\sqrt d}
               d^{\pm i\rho/2}P_d(u_\rho)\right|^2d\mu_{\mathrm{spec}}
   \ll_\eta D^{1+\eta} B^3.                                     \tag{2}
\]
The integral denotes the full real spectral resolution, including the discrete terms with their multiplicities. The choice of sign is immaterial. Here and below the bounds for a dyadic interval of small fixed length are understood with an added constant when required.

Choose a real even nonnegative Schwartz function \(\gamma(x)\) exceeding 1 on \([-2,2]\), whose ordinary Fourier transform has support in \([-c,c]\) for a sufficiently small absolute \(c>0\). For instance take the square of the Fourier transform of an even smooth nonnegative bump concentrated near zero and rescale its amplitude. Extend the spectral integral to all real parameters with weight \(\gamma(\rho/B)\), and add the same nonnegative integral for the opposite sign. On expansion the spectral test of a pair \(d,d'\) is then \(2\gamma(\rho/B)\cos(\rho\tau)\), \(\tau=\tfrac12\log(d/d')\). The inverse spherical transform on hyperbolic three-space is proportional to
\[
 k_{B,\tau}(r)=\frac1{\sinh r}\int_0^\infty
      \rho\sin(\rho r)\gamma(\rho/B)\cos(\rho\tau)\,d\rho .
\]
Thus \(k_{B,\tau}\) vanishes unless \(|r-|\tau||\le c/B\), after adjusting \(c\) for Fourier conventions. Its absolute value is \(O(B^2/\sinh r)\) for \(r>0\) and \(O(B^3)\) everywhere. The latter follows directly from \(|\sin(\rho r)|\le|\rho r|\) on the real line.

For represented positive definite Hermitian points \(A/\sqrt d,A'/\sqrt {d'}\) in the universal space, write \(r\) for their distance. Precisely,
\[
 \det(A'-A)=d+d'-\operatorname{tr}(\operatorname{adj}(A)A')
            =2\sqrt{dd'}(\cosh\tau-\cosh r).
\]
As the determinants are in the same dyadic interval, \(|\tau|\) is absolutely bounded. On the wave support the absolute value of the displayed integer is at most \(C cD/B<1\) with \(c\) sufficiently small. Hence \(\det(A'-A)=0\) exactly.

To apply pretrace, sum over orbits with both stabilizer weights. Unfold the inner orbit with its stabilizer weight, so each actual integral \(A'\) occurs once for a given outer orbit. Terms with \(A'=A\) cost \(O_\eta(DB^3D^\eta)\), since the product determinant weight is \(1/d\) and \(\sum_{d\asymp D}\mathcal M(d)\ll D^{2+\eta}\). For all other terms the integral rank-one matrix can be written \(A'-A=\pm l w w^*\), with \(l\) a positive integer and \(w\in\mathbb Z[i]^2\) primitive modulo common units. To see integrality of \(l\), choose the primitive integral generator of the rational Gaussian image line. Hermitian symmetry gives a real scalar, and a Gaussian Bezout linear form taking value one on \(w\) evaluates the original matrix to that scalar, hence an integer. Put \(m=w^*\operatorname{adj}(A)w\). Then \(|d'-d|=lm\le CD\) and \(r=|\tau|\asymp lm/D\). Including both determinant weights, the wave-kernel bound is \(O(B^2/(lm))\).

Uniformly for every integral positive binary Hermitian \(A\) of determinant \(d\asymp D\),
\[
 \sum_{w\in\mathbb Z[i]^2,\ 0<m\le CD}\frac1m\ll\log(2D).
\]
Indeed Gaussian reduction of \(\operatorname{adj}(A)\), which preserves the whole Gaussian integer lattice, gives a shortest first coefficient \(1\le a\ll\sqrt D\), the upper bound following from Minkowski in four real dimensions. With the completed-square description of that form the number of all \(w\) of value at most \(M\) is \(O((1+M/a)(1+Ma/D))\). On \(1\le M\le CD\), division by \(M\) leaves a bounded expression, including the cusp range \(a=1\). Dyadic summation proves the claim. Summing \(1/l\) contributes one more logarithm. Therefore all nondiagonal terms cost \(O_\eta(D^{2+\eta} B^2)\), which is enough since \(B\ge D\).

When the even pretrace kernel is evaluated there can be extra imaginary spectral parameters, including the constant. Their sum in absolute value may be removed at the stated cost, even though the artificially evenized weights there need not be positive definite. On this fixed dyad \(\cosh(\sigma\tau)\) and \(\gamma(i\sigma/B)\) are bounded for \(0\le\sigma\le1\). The square root of the single packet's spectral mass on the fixed low interval is \(O_\eta(D^{5/4+\eta})\), by the positive pretrace packing argument in the companion note, which also majorizes imaginary parameters. Triangle and Cauchy after the two determinant weights thus cost \(O_\eta(D^{7/2+\eta})\). This is within \(D^{1+\eta} B^3\), proving (2).

## Spherical transform and the trace window

Discard \(U> KT^\eta\) at arbitrarily small total cost by the single-determinant multiplier estimates and their arbitrary order of decay. For \(U\le KT^\eta\), \(d\ll K\), \(s\asymp T\), one may replace
\[
 \operatorname{arcosh}(s/\sqrt d)
       =\log(2s)-\tfrac12\log d+O(d/T^2)
\]
inside the sine transform. For a dyad \(U\ge1\) the multiplier error is \(O((U\sqrt d T)^{-1}(Ud/T^2))\) times fixed normalization constants, since \(\int |f_d(s)|\,ds\ll1/T\). Summing absolute single-packet spectral products as in the companion note costs \(O(T^{-3+O(\eta)}(1+K)^5)\) on the full range, bounded when \(K\le T^{2/5}\). The unaltered direct low-parameter bound \(O(T^{-1+\eta}K^{7/4})\) is already admissible for \(|\rho|\le1\).

For the remaining transform, hold \(s\) fixed under its normalized length-\(H\) integral. Its dependence on \(d\) beyond \(d^{-1/2\mp i\rho/2}\) is a bounded coefficient from the smooth boundary weight, independent of \(\rho\); the factor \(e^{\pm i\rho\log(2s)}\) has absolute value one and is common to all the packets. Spectral Cauchy, (2), the basepoint mass \(O(U^3)\), and the remaining multiplier factor \(1/(TU)\) give
\[
 O_\eta\big(T^{-1}D^{1/2+\eta}U^{1/2}\max(D,U)^{3/2}\big).
\]
For \(D\ll K, U\ll KT^\eta\) this totals \(O_\eta(T^{-1+O(\eta)}(1+K)^{5/2})\). Choose \(\eta\) sufficiently small relative to the slack in (1).

Every exceptional cuspidal eigenfunction on this fixed quotient is bounded, since it is smooth in the compact part and has rapidly decreasing nonconstant Fourier series in each cusp. Thus its packet is \(O_{u,\eta}(d^{1+\eta})\). By the Vignéras congruence three-orbifold gap its parameter \(i\sigma\) satisfies \(0<\sigma\le1/2\). Summing its exact multiplier \(O(T^{-1+\sigma}d^{-(1+\sigma)/2}\log(2T))\) over \(d\ll K\) contributes \(O_\eta(T^{-1+\sigma+\eta}K^{3/2-\sigma/2})\). This increases with \(\sigma\) at the scales used here, so its largest size is \(O_\eta(T^{-1/2+\eta}K^{5/4})\). There are finitely many such modes. All nonconstant residual modes vanish at \(o\) by the explicit Eisenstein holomorphy established in the continuous-spectrum note. The constant term and the one-sided mollification are unchanged from the companion proof, establishing (1).
