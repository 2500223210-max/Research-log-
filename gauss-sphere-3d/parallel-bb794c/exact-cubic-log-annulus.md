# Reconstruction in a real spectral annulus from log² R to a constant times log³ R

Fix a desired \(E>0\). There is \(C_E>0\) and a family of smooth chordal tests, depending on \(R\), such that the combined real cuspidal and continuous spectrum on
\[
             (\log R)^2<|\rho|\le C_E(\log R)^3
\]
recovers \(r_3(h)\) with error \(O_E(R^{-E})\), uniformly for every integer \(R^2\le h\le(R+1)^2\). The constant spectrum vanishes exactly. Nonconstant exceptional and threshold modes are negligible. This is a representation of the entire arithmetic count, with height \(a\asymp R^M\) for a fixed \(M=M(E)\). It supplies no bound on the discrepancy of the retained signed spectrum from its main term after summing \(h\).

## Smooth seeds with bounds through a prescribed differentiation order

Let \(m=\lceil\log R\rceil\). To each fixed positive \(C_c^\infty\) bump \(g\) convolve \(3m+3\) copies of a probability interval centered at zero of length \(c/(3m+3)\), where \(c>0\) is fixed and small. Denote the result by \(g_m\). The total possible increase of the support is at most \(c\). The function is smooth because of \(g\). For \(0\le j\le 3m+3\), transfer one derivative to each of \(j\) different interval measures. Each derivative is a signed measure of total variation \(2(3m+3)/c\). Thus
\[
                  \|g_m^{(j)}\|_\infty\le \|g\|_\infty(Cm)^j .
\]
Construct an outer trace weight \(W_m\) this way, initially with integral one, making its final support a fixed compact subset of \((1,2)\). Its discretely normalized mass \(Z_A=A^{-1}\sum_a W_m(a/A)\) stays bounded above and below: bounded variation \(O(m)\) gives \(Z_A=1+O(m/A)\). Construct a fixed-support annular seed \(f_m\) in the same way and normalize its Mellin integral \(\int f_m(x)\,dx/x=1\); this positive integral is bounded away from zero uniformly since the support is fixed in \((0,\infty)\) and its original Lebesgue mass was positive.

Apply the finite dilation mask from [the annular construction](polylogarithmic-spectral-annulus.md), now of order \(D=\lfloor d\log R\rfloor\) with \(d>0\) fixed and small. It makes the Mellin moments at \(3,5,\ldots,2D+1\) zero and preserves the Mellin value at zero. Every mask summand is \(f_m(e^{-\ell/D}x)\), \(0\le\ell\le D\), on a common compact annulus independent of \(D,m\), and the sum of the absolute coefficients is at most \(C_0^D\). Let \(P\) be the odd harmonic dilation of the resulting seed. All estimates for a fixed summand are first proved with constants independent of \(\ell,D\), then summed. In particular this expansion incurs **one** factor \(C_0^D\). This also applies to spatial amplitudes multiplied by \(W_m\), because \(W_m\) contains no mask and the radial profile occurs linearly in the trace.

## Geometric error and spatial tail

The [chordal calculation](chordal-zero-volume-audit.md) applies without any change to its algebraic identities. Its estimates at any fixed finite differentiation or Mellin order acquire a factor bounded by \(C_0^D m^{O_E(1)}\). The radius independence of the supports and the finite-order derivative estimate give this also for the fixed negative Mellin contour, for the flat central-slice errors, and for the positive-displacement bounded-variation estimate. The exact zero volume uses the first vanishing moment. Choose \(M\) and the fixed contour/flatness orders with at least two powers of \(R\) to spare in all the polynomial errors at \(A=R^M\), \(T=K_1m\), where \(K_1>0\) is any fixed constant. Such constants in \(T\) change no polynomial exponents. Choose \(d\) sufficiently small that \(d\log C_0<1/2\). The geometric margin absorbs \(C_0^D m^{O_E(1)}\).

To bound the nonzero spatial Poisson modes quantitatively, write the normalized spatial variable as \(y\), \(a/A=(|y|^2-h/(Aj)-j/A)/2\). On the fixed compact annulus of \(y\) cut out by \(W_m\), the relative analytic continuation bounds for \(Tb(y)\) hold on a neighborhood of fixed size independent of \(a,j,h,T\), as in [the upper-tail calculation](polylogarithmic-trace-spectrum.md). In each summand of the odd dilation only terms \(nTb(y)\) within a fixed annulus can contribute nonzero derivatives at the given point. The sum of their weights \(1/n\) is bounded. Each of their analytic inner functions is thus uniformly bounded on the fixed complex neighborhood, after a mask dilation if needed. Composition of such an analytic inner function with \(g_m\), for derivatives \(k\le m\) in one coordinate, costs \((Cm)^k\): the usual composition formula is bounded by
\[
       k!\,C^k\sum_{i=1}^k {k-1\choose i-1}(Cm)^i/i!
                 \ \le\ (C_1m)^k .
\]
Here \(k!/i!\le m^{k-i}\). Products of two such symbols obey the same budget with a larger absolute constant; polynomial geometric factors may be taken outside the bound. Integrating by parts \(m\) times in the coordinate of maximal dual frequency costs at most \(C_0^D (C_2m/(T|\nu|))^m\) times a fixed polynomial in \(A,R\). This holds because \(\sqrt{A/j}\gg T\). The sum over \(\nu\ne0\) is bounded uniformly for large \(m\). With \(T=K_1m\), enlarging the fixed \(K_1\) absorbs the polynomial prefactor and gives \(O_E(R^{-E})\). Fixed scale constants in the normalized analytic functions do not depend on \(K_1\): the support enforces \(T\sqrt{j/A}\ll1\).

## Radial upper and lower tails

The normalized odd radial sine integrand in \(t=Tw\) is
\(2T\sinh(t/(2T))P(2T\sinh(t/(2T)))\), of fixed compact support. For each unmasked seed let \(F(x)=\sum_{n\ge1}f_m(nx)/n\). For \(1\le k\le m\),
\[
 x^k F^{(k)}(x)=x\sum_{n\in\mathbb Z}G_k(nx),\qquad
 G_k(u)=u^{k-1}f_m^{(k)}(u),\quad \int G_k=0 .
\]
Using \(k+2\) integrations by parts after Poisson gives \(|F^{(k)}(x)|\le C^{k+1}x^2\|G_k^{(k+2)}\|_1\). The Leibniz formula and the fixed support give \(\|G_k^{(k+2)}\|_1\le C^{k+1}m^{2k+2}\), since \(2k+2\le3m+3\) and each differentiated polynomial coefficient costs at most \(C^k k^j\). The zeroth order is bounded directly by the compact harmonic sum. Hence \(P\) and the full rescaled radial integrand have \(k\)-th derivative bounded by \(C_0^D m^2(C_3m^2)^k\), \(k\le m\). The composition bound above applies with \(m^2\) in place of \(m\). Its fixed analytic inner-function neighborhood and support bounds are uniform in \(T\ge2\).

Integrating by parts \(m\) times now bounds the radial Fourier tail by \(C_0^D m^2(C_3 T m^2/|\rho|)^m\), up to fixed polynomial factors. The polynomial total cross-spectral mass established by the diagonal pretrace bound, including summation in \(a,h\), depends only on the fixed \(M\), not on the derivative order or the mask. For \(|\rho|\ge U=K_2Tm^2\), take \(K_2\) sufficiently large to absorb it along with \(C_0^D\); the tail on each subsequent doubling interval has an additional geometric factor \(2^{-m}\), while the spectral mass grows by only a fixed power. This gives the stated upper cutoff.

For the lower tail use the geometric team's enlarged Taylor circle. In the notation of the [annular construction](polylogarithmic-spectral-annulus.md), set
\[
 r=c\,\min(1,D/(1+|\rho|)),\quad
 G_\rho(z)=\frac{\sin(2\rho\operatorname{arsinh}(z/2))}
                 {\rho\sqrt{1+z^2/4}}
\]
with small fixed \(c>0\). On \(|z|\le r\) one has \(|\rho\operatorname{arsinh}(z/2)|\ll D\), so \(\sup |G_\rho(z)|\le C e^{C D}\) including its removable limit at \(\rho=0\) and all bounded imaginary parameters. The loss is one fixed exponential in \(D\), independent of the order of differentiation. This replaces the earlier order-independent upper bound on the smaller circle. The function is odd. After subtracting its Taylor polynomial of degree \(2D-1\) the residual starts at degree \(2D+1\), and Cauchy's coefficient estimate bounds it by \(2C e^{CD}(|z|/r)^{2D+1}\) for \(|z|\le r/2\). Every subtracted monomial is killed by the exact moment \(\int x^{2j+2}P(x)\,dx=0,\ 0\le j<D\), since the defining integral for \(H_{T,D}/\rho\) has the additional factor \(x\). Integrating the remainder gives
\[
 |H_{T,D}(\rho)/\rho|\le e^{C_4(D+1)}
  \left[\frac{C_6}{T}\max\left(1,\frac{1+|\rho|}{D}\right)\right]^{2D+1}
\]
whenever the bracket is at most \(1/2\). Here \(e^{C_4(D+1)}\) includes the single mask norm \(C_0^D\); \(C_6\) is fixed by the compact profile support and the circle constant. For \(|\rho|\le(\log R)^2\) the bracket is \(\le 2C_6/(dK_1)\) for all sufficiently large \(R\), since \(D=\lfloor d\log R\rfloor,\ T=K_1m\). The combined unweighted low spectral masses, time normalization and determinant factors are bounded by \(R^{C_5(M)}\) before applying this estimate. Keep \(d>0\) and \(M\) fixed as already chosen, and enlarge \(K_1\) so that
\[
 d\{2\log(dK_1/(2C_6))-C_4\}>C_5(M)+E+2.
\]
This also meets the spatial constraint. The same estimate handles bounded imaginary complementary parameters and the threshold. Finally choose \(K_2\) as above. The bounds for the dilation operator on the geometry and upper tail still have only their original overall factor \(C_0^D\); the extra \(e^{CD}\) is paid only on the lower tail, where the large, fixed \(K_1\) absorbs it. This proves the stated upper and lower cutoffs with constants depending on the desired accuracy. The very large trace weights in the retained real annulus remain present.
