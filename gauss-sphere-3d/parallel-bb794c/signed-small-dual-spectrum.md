# Positive small dual determinants and the signed spectral range through two-fifths

This extends [the three-eighths argument](short-spectral-window.md) for **smooth dyadic decompositions in the Bianchi spectral parameter with the signs retained**. The determinant endpoint \(d\le J\le4t\) remains sharp. For each \(K\asymp r=\rho/2\), insert a fixed smooth cutoff supported on \([K/2,3K]\), with its derivatives on the scale \(K\). The total real cuspidal contribution of each such block is \(O_\epsilon(t^{1+\epsilon})\) for \(K\ll t^{2/5}\). This statement permits the usual smooth partition of unity on the original trace formula. It does not bound the positive sum obtained by taking absolute values at every spectral parameter.

## The zero component at the other cusp

For the full original lattice \(L=\mathbb Z^{1,3}\) with bilinear form twice its diagonal Lorentz matrix, \(L^*=L/2\) as subsets of the real quadratic space (here \(L/2=\{X/2:X\in L\}\)). All entries of the zero row of the finite Weil \(S\) matrix are equal. Since the ambient signature is \(-2\) and the discriminant group has order sixteen, the unitary weight \(-1\) scalar transform satisfies, at every hyperbolic point,
\[
   (\Theta_0|S)(z,P)=\frac{i}{4}y\sum_{X\in L/2}
       e(Q(X)x)e^{-2\pi y Q_P(X)}
         =i\Theta_0(z/4,P),\qquad \Theta_0|W_4=i\Theta_0.
\]
The phase can independently be fixed at \(P=I,z=i\) by the positive Gaussian and the weight \(-1\) slash factor \(i\). Thus all dual indices \(n/4\) in this one combined row come from the *same original packets* at integral \(n\); no estimate on a separately transformed coset is necessary. This also shows that the full scalar lift always lies on the \(+i\) Fricke eigenspace. In the conventions of [the two-seed identity](two-seed-hecke-packets.md), if \(f,Cf\) have \(A_1=1\) and signs respectively \(B=A,B=-A\), and \(z_2=e^{i\theta}\) is the \(U_2\) eigenvalue of \(f\), the coefficients of the two lines in the lift obey \(e=-z_2^{-2}c\). Indeed the unitary Fricke factors at frequency one are \(-iz_2^{-2}\) and \(-iz_2^2\). Consequently
\[
       (A_1,B_1)=2c z_2^{-1}(i\sin\theta,\cos\theta).
\]
No division by a potentially small real trigonometric factor has been used.

## High imaginary Mellin frequency removes the plane channel

Use the notation of [the two-sign functional equation](two-sign-packet-functional-equation.md). The positive determinant coefficient \(A_d=\sqrt\pi\overline{P_d(u)}/(2ir\sqrt d)\) is exactly the one left after the original spherical \(1/r\) factor. When applying its functional equation at \(s=-A+iv\), the two dual rows are proportional to \(\Phi_++\Phi_-\) for the point coefficient and \(\Phi_+-\Phi_-\) for the plane coefficient. The discriminant scaling \(4^{1-s}/2\) only changes a fixed scalar and the coefficient of \(v\) in the phase. Exactly,
\[
 \left|\frac{\Phi_+-\Phi_-}{\Phi_++\Phi_-}\right|
   =\left|\frac{\sinh\pi r}{\sin\pi s}\right|.
\]
For \(|v|\gg Kt^\eta\) this is exponentially small. On this range the surviving point sum may in turn be replaced by twice either one of its two gamma ratios at the same negligible cost. In the low-\(v\) part \(|v|\ll Kt^\eta\) both original gamma ratios are negligible after using \(D>K^2t^{10\eta}\) and shifting the determinant transform left, exactly as in the large-determinant argument. These eliminations are legitimate on summing cuspidal projections: at each active classical Hecke pair, both rows after summing against the basepoint have polynomial size in \((1+r)n\), by the adjoint identity for both signs and the bound for \(G_f(I)\). One can equivalently bound individual cusp projections by their polynomial packet large-sieve bounds after a finite smooth dyadic truncation.

The sharp edge is smoothed at width one as before, at a cost \(O_\epsilon(t^\epsilon K\sqrt{K^2+D})\). Fix the endpoint integration variable \(u\asymp D\) of the single Mellin integration by parts, and the trace-test variable \(s'\asymp t\) with \(|s'-t|=O(1)\). Their measures have uniformly bounded total variation. Here the endpoint density comes from the actual smooth radial amplitude and its determinant derivative. After division by a positive dominating measure independent of the spectral parameter, its fixed \((K\partial_r)^j\)-derivatives are bounded as well, since \(KD/t^2\ll1\). In particular the geometric step does not permit arbitrary extra form-dependent weights.

On \(n\asymp N\), put \(V=\sqrt{ND}\). Retain the genuine high-\(v\) stationary phases of the previous note, writing \(v_\pm=\pm\sqrt{r^2+c_*nu}\), \(\Psi_\pm=g(v_\pm,r)+v_\pm\log(nu)\), with a fixed \(c_*>0\). Their geometry in the spectral parameter is explicit:
\[
 \partial_r\Psi_\pm=-\log\left|\frac{v_\pm+r}{v_\pm-r}\right|,
       \qquad \partial_r^2\Psi_\pm=-2/v_\pm .                       \tag{1}
\]
Indeed \(\partial_r v_\pm=r/v_\pm\). Higher derivatives have the corresponding smooth symbol bounds. Keeping the stationary expansion to sufficiently high fixed order gives amplitude \(D^{1/4}N^{-3/4}\) times a symbol of bounded fixed \((K\partial_r)^j\) derivatives. To verify the latter, the stationary change \(v=v_\pm z\) produces smooth parameters \(r/v_\pm\) and \(v_\pm/(Dt^\eta)\) in the scaled phase and amplitude. The normalized phase after removal of its critical value has a fixed critical point and uniformly nondegenerate Hessian; differentiating the full expansion to any fixed order, increasing expansion length if necessary, proves the assertion. The remaining rapidly small expansion errors are harmless by individual polynomial real spectral mass bounds.

The common source carrier is \(\exp(\pm2ir w_0)\) with \(w_0=\log(2s'/\sqrt u)\); the signs of \(u^{\pm ir}\) and the original \((2s')^{\mp2ir}\) are opposite, giving exactly this distance. Apart from a constant and a bounded smooth symbol the resulting point spectral multiplier of \(\overline{P_n(u)}\) is therefore
\[
 \frac{D^{1/4}N^{-5/4}}{r}\,
           e^{i(\pm2r w_0+\Psi_\pm)}b(r) .
\]
The \(1/(r\sqrt n)\) comes from \(A_n\), independently of the classical scalar projection constants. All other factors excluded from the display are integrated over a bounded-total-variation measure or have bounded symbol seminorms.

## Compact physical pretrace at a logarithmic distance

It suffices to use this geometric argument when \(Q_0=K^2/V\ge1\). At any nonzero geometric distance \(w\), inverse hyperbolic spherical transformation contributes \(r\sin(2rw)/\sinh w\) inside the real spectral integral, eliminating \(1/r\). The second derivative estimate (1) gives
\[
 |k_n(w)|\ll \frac{D^{1/4}N^{-5/4}}{\sinh w}\frac K{\sqrt{Q_0}} .
\]
Only \(|w-w_0|\ll t^\eta K/V\) contributes up to arbitrary polynomial savings. Indeed \(\Psi_r\ll K/V\), and outside a sufficiently enlarged interval the scaled first derivative is \(\gg K|w-w_0|\), at least \(t^\eta Q_0\). Repeated integration by parts gives arbitrary decay in both this last parameter and the distance for distant orbits. The exponential with spatial sign increasing \(w+w_0\) is nonstationary everywhere. At \(w=0\) the limiting spherical kernel is also negligible, by the same nonstationarity in the remaining phase.

For clarity the inverse kernel initially defined from a real compact spectral test need not have absolutely convergent orbit sum. Extend the positive-(r) test evenly and multiply the inverse kernel in physical space by a smooth even factor which is one for \(|w|\le C\log t\) and zero for \(|w|\ge2C\log t\), with fixed \(C\) larger than the coefficient of \(\log t\) in \(w_0\). On the omitted tail, \(\sinh(w)k_n(w)\) and all its fixed derivatives are \(O_{A,B}(t^{-A}(1+|w|)^{-B})\), by the aforementioned integrations by parts, for \(K\ge t^{c\eta}\). Fourier sine inversion and integrations in \(w\) therefore give an error in the *real spectral multiplier* of \(O_{A,B}(t^{-A}(1+|r|)^{-B})\); the sine quotient at real zero is estimated by its derivative. This error tolerates the polynomial spectral growth of packets and point evaluations. The imaginary spectral multipliers of the compactly supported kernel are themselves negligible, including the constant. Their calculation amounts to pairing the original band \(r\asymp K\) with the sine transform of \(\chi_C(w)\sinh(2\sigma w)/\sigma\), where \(\chi_C\) is the physical cutoff, and the quotient is read continuously at zero. Extend this test oddly in \(w\). Its derivatives are bounded by \(t^{O(C)}\) uniformly in \(0\le2\sigma\le1\), so its transform at \(r\asymp K\) is \(O_B(t^{O(C)}K^{-B})\). This also works for the finitely many complementary modes. Thus the compact physical kernel admits the usual pretrace expansion with errors fully controlled. In its nonstationary region below \(2C\log t\) there are only polynomially many geometric points: the doubled trace there is polynomially bounded, and \(r_3\) bounds their multiplicities. If \(K<t^{c\eta}\), the previous three-eighths bounds or the trivial \(K^2D\) already give the stated \(t^{1+O(\eta)}\) target.

On the full spherical expansion one must remove the real Eisenstein integral to recover the original cusp block. In the original signed-lattice normalization its point coefficient and basepoint value have the direct bounds
\[
 |E(I,1+2ir)|\ll_\epsilon K^{1/2+\epsilon},\qquad
 |P_n(E)|\ll_\epsilon\sqrt n\,K^{1/2}t^\epsilon ,
\]
from [the explicit continuous-packet calculation](continuous-spectrum.md), the zeta functional equation and the fixed-character one-line bounds. Both cusps are included there. Removing the integral at fixed \(n\) costs \(O_\epsilon(t^\epsilon K D^{1/4}N^{-3/4})\), and over every \(N\ll Dt^{O(\eta)}\) this is within \(O(t^{O(\eta)+\epsilon}K\sqrt D)\). No unregularized plane Eisenstein coefficient appears in this argument.

The compact spatial orbital sum has a simple count. At fixed integral positive dual determinant \(n\asymp N\), the time coordinate is \(k=\sqrt n\cosh w\). On the contributing region \(k\asymp t\sqrt{N/D}\), and its allowed interval has length \(O(t^\eta tK/D)\). This follows by multiplying the radial width by \(\sqrt n\sinh w_0\asymp t\sqrt{N/D}\); for the range here \(K/V\ll t^{-5\eta}\). At any integer \(k\) the actual number of dual vectors is \(r_3(k^2-n)\ll_\epsilon t^\epsilon k\), by two-square slicing. Orbital stabilizer weights recover this count exactly when unfolded. Since \(D\ll t\), the integer interval bound \(1+t^\eta tK/D\) costs the same order up to a fixed factor. On this range \(1/\sinh w\ll\sqrt D/t\). Multiplication of these factors, using \(K/\sqrt{Q_0}\asymp(ND)^{1/4}\), gives after summing the \(N\) determinant indices
\[
       O_\epsilon\left(t^{1+O(\eta)+\epsilon}K\sqrt{N/D}\right).    \tag{2}
\]

## Balancing with the spectral large sieve

For \(N\le K^2\) the absolute spectral bound from the previous note is \(O(t^{O(\eta)+\epsilon}K^2D^{1/4}N^{-1/4})\). When \(Q_0<1\) it is at most \(O(t^{O(\eta)+\epsilon}K\sqrt D)\) because \(N>K^4/D\). When \(Q_0\ge1\), take its minimum with (2). The two monotone expressions meet at \(N=D(K/t)^{4/3}\) and the common value is \(O(t^{1/3+O(\eta)+\epsilon}K^{5/3})\); if the meeting point is below one the decreasing bound already suffices. Above \(N>K^2\) keep the earlier \(O(t^{O(\eta)+\epsilon}K\sqrt D)\). Together with the small-determinant \(O(t^{O(\eta)+\epsilon}K^{5/2})\) and the unit-edge estimate this gives
\[
 t^{O(\eta)+\epsilon}(K^{5/2}+t^{1/3}K^{5/3}+K\sqrt D).
\]
Every term is at most \(t^{1+O(\eta)+\epsilon}\) for \(K\ll t^{2/5}\), as claimed.
