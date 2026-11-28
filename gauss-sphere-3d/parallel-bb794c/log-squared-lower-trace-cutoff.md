# A square-logarithmic lower cutoff in the cubic logarithmic trace band

In the radius-dependent [cube-logarithmic reconstruction](log-cubed-trace-cutoff.md), one may retain only real spherical parameters in
\[
               (\log R)^2<|\rho|\le C_B(\log R)^3.
\]
The entire per-\(h\) approximation to \(r_3(h)\) still has error \(O_B(R^{-B})\), including the omission of complementary or threshold terms. This combines the finite-convolution upper cutoff and the [moment correction](polylogarithmic-spectral-annulus.md) with a Taylor circle chosen for its *order*. The interval quoted is not a bound on the sphere discrepancy.

Let \(N=\lceil C_B'\log R\rceil\) denote the derivative budget in the upper-tail proof. Start with its annular box-smoothed seed \(f_N\) of integral one against \(du/u\). Take a separate integer \(D=\lceil d_0\log R\rceil\) and apply
\[
 f_{N,D}(x)=\prod_{j=0}^{D-1}\frac{1-e^{-(2j+3)/D}S}{1-e^{-(2j+3)/D}}f_N(x),
 \qquad Sg(x)=g(e^{-1/D}x).
\]
It suffices to normalize \(f_N\) at Mellin zero before this product. The product preserves this value and sets to zero every Mellin moment \(3,5,\ldots,2D+1\). Every dilation is at a scale between 1 and \(e\), so all supports remain in a common annulus. Its expanded coefficients satisfy \(\sum|c_l|\le C_0^D\), with a fixed constant, since \(\prod_{j<D}(2j+3)\ge D!\).

All estimates in the original construction carry at most a *single* \(C_0^D\). In fact \(P_{N,D}(x)=\sum c_l P_N(e^{-l/D}x)\), and differentiation and integration of the spatial or radial test, the Euler/Mellin linear functional, the central approximation after subtracting one, and the spherical transform are all linear in this sum. In estimating endpoint total variation apply the triangle inequality to this linear expression. The outer \(W_N\) is separate and does not depend on \(D\). The factors \(e^{-l/D}\) and the range of transformed supports are uniform at all derivative orders. Lower-frequency estimates for a spectral measure depend only on packet size and use no norm of this seed. The density error terms require a fixed number of bounded seminorms; all of these are \(O(C_0^D)\). In particular differentiation *does not* cause \(C_0^{Dm}\). The elementary \(\ell^1\) bound over dilations may also be used for the high-frequency tails *after* the Fourier transform.

For the lower tail write \(G_\rho(z)=\sin(2\rho\operatorname{arsinh}(z/2))/(\rho\sqrt{1+z^2/4})\), extended analytically at \(\rho=0\). The exact sine integral divided by \(\rho\), up to its already retained polynomial prefactors, is \(\int xP_{N,D}(x)G_\rho(x/T)\,dx\). Use the complex circle
\[
 r_* = c\min(1,D/(1+|\rho|))
\]
with a fixed sufficiently small \(c>0\). On its disk,
\(\sup|G_\rho(z)|\le C\exp(CD)\), since the analytic inverse hyperbolic sine is \(O(|z|)\) there and \(|\sin v/v|\le e^{|v|}\). This applies unchanged to bounded imaginary parameters. For \(|x/T|\le r_*/2\) the odd Taylor series after degree \(2D-1\) has remainder \(O(e^{CD}(|x|/(Tr_*))^{2D+1})\); oddness skips degree \(2D\). The \(D\) lower powers have zero integral by the exact moments and \(\|P_{N,D}\|_\infty\ll C_0^D\). The resulting uniform estimate is
\[
       \left|\int xP_{N,D}(x)G_\rho(x/T)\,dx\right|
          \ll C_1^{D+1}
          \left[\frac {C_2}{T}
                   \max\{1,(1+|\rho|)/D\}\right]^{2D+1}.          \tag{1}
\]
The factor \(1/D\) inside the maximum is necessary to reach the quadratic logarithm.

Fix \(M\) first with a fixed positive power of \(R\) to spare in the algebraic errors, then \(d_0>0\) small enough that \(C_0^D\) fits that margin. Let \(R^{C_3}\) bound the relevant cross-spectral masses and remaining polynomial prefactors before applying the low-frequency transform. Choose \(C_B'\) large enough for both upper tails even after multiplication by \(C_0^D\). Take \(T=K_1\log R\) with \(K_1\) a sufficiently large constant to dominate the spatial finite-convolution derivative bound and also to make
\[
       2d_0\log(d_0 K_1/(2C_2))> C_3+B+2+d_0\log C_1.
\]
The bracket in (1) is then at most \(2C_2/(d_0 K_1)\) through \(|\rho|\le(\log R)^2\), for all sufficiently large \(R\). All low real, imaginary and threshold contributions together are \(O_B(R^{-B})\). The upper cutoff remains \(U=c_3 T N^2=C_B(\log R)^3\). Constants including \(K_1\) may depend strongly on the requested precision, but the tests and estimates are uniform over the spatial integers on each shell.
