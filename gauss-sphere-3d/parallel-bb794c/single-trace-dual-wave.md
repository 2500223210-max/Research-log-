# The signed functional equation at one integral trace

Let \(t\) be a positive integer, \(1\le W\le D\ll t\), and \(w(d)=g((d-D)/W)\) where \(g\) is fixed smooth and compactly supported, with support of \(w\) in positive determinants \(d\asymp D\). Write \(e(x)=e^{2\pi i x}\). An exact unconditional single-trace estimate is
\[
 \sum_d w(d)r_3(t^2-d)=2\pi\int w(d)\sqrt{t^2-d}\,dd
        +O_g(t^2/W).
                                                                    \tag{1}
\]
For \(W\asymp D\asymp t\) this gives error \(O(t)\). One may alternatively center (1) by \(2\pi t\sum_d w(d)\mathfrak S(d)\), at the extra cost \(O_g(t\log(2t))\). Indeed the explicit singular series in the short-mean notes has \(\sum_{d\le x}\mathfrak S(d)=x+O(\log(2x))\) by opening its two divisor convolutions and using bounded partial sums of \(\chi_{-4}\). Partial summation and \(\sqrt{t^2-d}=t+O(D/t)\) complete this comparison.

### The exact physical transform

Take the Schwartz time function \(f\) satisfying \(f(k)=1_{k=0}\) for integers \(k\), with Fourier support in \((-1,1)\). It can be chosen real and even, with \(\widehat f=1\) near zero: take a nonnegative even \(b\) supported in \((-1+\delta,1-\delta)\) and positive on \([-1/2,1/2]\), and put \(\widehat f(\xi)=b(\xi)/\sum_m b(\xi+m)\), for any fixed small \(\delta>0\). Define
\[
 I_m(s)=\int_{\mathbb R^3}w(s^2-|x|^2)e(-m\cdot x)\,dx.
\]
The four-dimensional lattice Fourier sum with real-space weight \(f(s-t)w(s^2-|x|^2)\) is absolutely convergent as a Schwartz sum. Summing its time modes at fixed spatial frequency gives exactly
\[
 \sum_{l\in\mathbb Z}\int f(s-t)I_m(s)e(-ls)\,ds=I_m(t).
\]
For \(m=0\) this is the integral in (1); for each nonzero \(m\in\mathbb Z^3\) the radial Fourier transform gives, with no expansion in \(D/W\),
\[
 I_m(t)=\frac1{|m|}\int w(d)\sin(2\pi |m|\sqrt{t^2-d})\,dd,qquad
 |I_m(t)|\ll_{N,g}\frac W{|m|}(1+W|m|/t)^{-N}.                    \tag{2}
\]
Indeed \(4\pi r^2\sin(2\pi |m|r)/(2\pi|m|r)\,dr\) changes to the displayed measure when \(d=t^2-r^2\). Integration by parts in the scaled determinant variable proves the bound. Summing over length dyads \(M\) costs \(WM^2(1+WM/t)^{-N}\); this proves (1). In particular the exact signed remainder which still needs cancellation at a narrow edge is
\[
 \sum_{j\ge1}\frac{r_3(j)}{\sqrt j}\int w(d)
            \sin(2\pi\sqrt j\sqrt{t^2-d})\,dd.                    \tag{3}
\]
This determines all normalizations of the physical frequencies, independently of how the spectral components are grouped.

### Local calculation on the tempered timelike channel

For the notation \(A,B,r,\mathcal S,\Phi_\pm\) use the two-sign functional-equation note. In the positive exponential of the original spherical sine let \(s=w_0+ir\) in the Dirichlet functional equation, so the source index carries \(d^{-ir}\). For \(r\asymp V\) large and \(w_0\) in a fixed compact vertical segment on a line \(0<\Re w_0<1\), put
\[
 E(r)=\pi^{-1}r^{1/2}\exp[-2ir\log(r/(e\pi))].
\]
Stirling's formula, followed by duplication and reflection on the bounded argument, gives
\[
 \begin{split}
 \frac{\Phi_++\Phi_-}{E(r)}
 &=r^{-w_0}\frac{(2\pi^2)^{w_0}}{\sqrt\pi}
      \Gamma(1-w_0)e^{i\pi/4-i\pi w_0/2}+O_{w_0}(r^{-1-\Re w_0}),\\
 \frac{\Phi_+-\Phi_-}{E(r)}
 &=-r^{-w_0}\frac{(2\pi^2)^{w_0}}{\sqrt\pi}
      \Gamma(1-w_0)e^{i\pi/4+i\pi w_0/2}+O_{w_0}(r^{-1-\Re w_0}).
 \end{split}                                                        \tag{4}
\]
For example the bounded gamma factors before combination are \(\Gamma((1-w_0)/2)/\Gamma(w_0/2)\) and \(\Gamma(1-w_0/2)/\Gamma((1+w_0)/2)\), and their large-argument phases are respectively \(e^{-i\pi/4}\), \(e^{i\pi/4}\). Higher Stirling terms have polynomial coefficients in the shift. For a fixed smooth full-width scaled determinant weight the resulting expansion is valid under its Mellin integral to every fixed order. To justify this, cut the shift at \(|\Im w_0|\le r^\eta\) with small fixed \(\eta\), expand Stirling with polynomial remainders there, and use rapid Mellin decay on the complement. On the whole vertical line the original gamma ratios have polynomial bounds in \(r+|\Im w_0|\): the exponential factors in each numerator and denominator cancel in absolute value. This full-width assertion applies when \(Vr^{-1}\asymp1\), \(V\ll t\) and \(D\ll t\) also if the smooth weight includes the true arcosh correction of size \(O(VD/t^2)\). For \(W/D\) very small its Mellin bandwidth becomes \(D/W\) and (4) by itself is not uniform throughout that band; (2) is uniform there.

Mellin inversion of the first leading kernel \(\Gamma(1-w_0)e^{-i\pi w_0/2}\) at \(X=2\pi^2nd/r\) is \(-iXe^{iX}\), and that of the other sign is \(+iXe^{-iX}\). These equalities are distributional against the smooth determinant test, or follow by inserting a positive damping factor and then taking its limit. The dual index is denoted by \(n>0\); its Dirichlet weight is \(n^{-1+ir}\). Multiplying by the source phase \((2s')^{2ir}\), \(s'=t+O(1)\), gives the large phase
\[
 \phi(r)=2r\{1+\log(2\pi s'\sqrt n/r)\}.
\]
The true arcosh contributes the additional small phase \(-rd/(2s'^2)+O(rd^2/s'^4)\). The timelike small gamma phase is \(+2\pi^2nd/r\). The residual expressions vary on bounded scaled intervals in the case \(V\asymp D\asymp t\), \(n\asymp1\).

For a timelike dual point of positive time coordinate \(k'\), spatial part \(m'\) and determinant \(n\), let \(R\) be its hyperbolic distance to the basepoint, so
\(k'=\sqrt n\cosh R\), \(|m'|=\sqrt n\sinh R\). The inverse spherical transform contributes \(r\sin(2rR)/\sinh R\). This is the physical part of the *full* pretrace inversion; a cusp-only spectral sum still has its complementary continuous and residual projectors to subtract. For each nonzero distance and either sign, stationary phase in \(r\) for \(\phi(r)\pm2rR\) has
\[
 r_0=2\pi s'\sqrt n e^{\pm R}=2\pi s'(k'\pm|m'|),\quad
 \phi''(r_0)=-2/r_0,\quad
 (\phi\pm2rR)(r_0)=4\pi s'(k'\pm|m'|).
\]
The two determinant phases at the stationary point add to \(\mp 2\pi d |m'|/s'\). The scale before the stationary integral is
\[
 \underbrace{\sqrt r/n}_{\rm FE}\,
 \underbrace{n/r}_{\rm Mellin\ kernel}\,
 \underbrace{1/(r\sqrt n)}_{A_n/P_n}\,
 \underbrace{r/\sinh R}_{\rm inverse\ sphere}\,W
 \asymp W/(\sqrt{rn}\sinh R).
\]
The second-derivative gain on an interval of length \(V\) costs \(O(\sqrt V)\), giving \(O(W/|m'|)\) at the saddle. Nonstationary dyads give rapid decay by integration by parts away from enlarged critical supports. For bounded \(n\), \(V\asymp t\) and this saddle, \(R\) is bounded, hence only finitely many dual points in these half-integral coordinates arise. At \(R=0\) the inverse transform has a further factor of order \(r\), but the time integration has the factor \(\widehat f(2\sqrt n)\). Here \(n\in\frac14\mathbb Z_{>0}\), so this and all its derivatives vanish in a neighborhood of the saddle. This last argument removes the local saddle to all orders for fixed positive \(n\), and does not assert a uniform spectral estimate by ignoring the complementary projectors.

For the surviving branch, integration in \(s'-t\) has the corresponding factor \(\widehat f(2(k'-|m'|))\) at leading order. In the dual lattice \(2k'\) and \(2m'\) are integral, so at integral \(t\) the first term in the phase \(4\pi t(k'\pm|m'|)\) contributes unity and the spatial frequency is exactly \(|2m'|\). In the spacelike channel the same radial-kernel inversion uses a cosine divided by \(\cosh R\), without the factor \(r\); the period coefficient is proportional to \(1/\sqrt n\), and \(|m'|=\sqrt n\cosh R\). This gives the same amplitude scale. These comparisons identify the physical carrier and scale under local inversion; no absolutely summable plane-period expansion of the continuous spectrum is needed or claimed. The exact full trace with both signs is always available in (2)–(3). Thus the short Dirichlet conductor \(V\) gives finitely many dual determinants for \(D\asymp V\asymp t\), while the surviving spatial radii when only the width \(W\) is resolved extend to \(t/W\).

### Reverse direction for a pair of true cosine waves

Take integer \(R\asymp t\), spatial frequency radius \(m\asymp T\le t\), \(H=R/T\), determinant \(d\asymp U\ll T\), and both signs of \(m^2-k^2\). In the timelike range put \(k=\sqrt d\cosh x,m=\sqrt d\sinh x\), and in the spacelike range switch cosh and sinh. Since \(Rk\) is integral, both physical cosines are exactly \(\cos\alpha\) for \(\alpha=2\pi R\sqrt d e^{-x}\). Let \(F_-(x)\) be the timelike test amplitude evaluated at these coordinates, of size \(O(T^{-2})\) from the spatial weight. Replace the spacelike amplitude by \(F_+(x)=\tanh x\,F_-(x)\). The change costs \(O_\epsilon(t^\epsilon U^2/T^2)\) over both dyads by the elementary bound on \(r_3\): each of the \(O(TU)\) pairs has original absolute weight \(O_\epsilon(t^\epsilon/T)\) and the change is smaller by \(O(U/T^2)\), with additive derivatives at the compact support endpoints handled by smoothness.

For a cusp eigenfunction and the signed period conventions in the companion functional-equation note, the two radial transforms now combine to
\[
 4\sqrt{\pi d}\int_0^\infty F_-(x)\sinh x\cos\alpha
       [i A_d\sin(2rx)+B_d\cos(2rx)]\,dx.
\]
Thus \(e^{+2irx}\) carries \(2\sqrt{\pi d}(A_d+B_d)\), and \(e^{-2irx}\) carries \(2\sqrt{\pi d}(B_d-A_d)\). For \(r>0\) the first term is stationary with \(e^{+i\alpha}\) and the second with \(e^{-i\alpha}\); the other pairings are nonstationary. Both stationary terms must be kept. In particular with \(x=\log(T/U)+\tfrac12\log d+\log y\) the first term is on the edge \(w_0-ir\) of the \(M_+\) functional equation, and the second is on the edge \(w_0+ir\) of the \(M_-\) functional equation. The common Weil matrix acts on every component. A uniform bound for the separated signs derived by this route requires estimates for each of these finitely many rational lattice translates.

For the second term the stationary point is \(y_0=\pi RU/(Tr)\). Removing the twist \(d^{-ir}\), its stationary phase is precisely \(\exp(-2ir[1+\log(\pi R/r)])\). The large-parameter factor of the associated \(\Phi_-\) is \(\exp(-2ir\log(r/(e\pi)))\). Multiplication, including the dual index twist, leaves
\[
                  \exp[-2ir\log(R/\sqrt n)] .
\]
Thus at \(V\asymp HU\) the short determinant conductor \(n\ll V/U\asymp H\) is paired with a wave propagation distance \(\log(R/\sqrt n)\) and a width \(1/V\). In coordinates with integral doubled dual vectors this corresponds to time \(2k'\) within \(O(R/V+n/R)\) of \(R\): indeed \(2\sqrt n\cosh\log(R/\sqrt n)=R+n/R\), and the spacelike sinh formula changes the sign of \(n/R\). There is no additional second-derivative cancellation in the transformed spectral integral at that distance. The first stationary term gives the conjugate carrier for real input.

The amplitudes also balance. On the dyad \(n\asymp H\), the source stationary factor has size \(1/(T\sqrt V)\) and the functional equation gives \(\sqrt V/n\), leaving \(1/(Tn)\). A hypothetical application of the same translated period large-sieve bounds to these dual cuspidal sums costs \(V^2/(T\sqrt H)=\sqrt U\,V^{3/2}/T\), exactly the scale of the corresponding direct bounds. This comparison does not require a formal FE of divergent Eisenstein plane periods. Direct Fourier inversion on the ambient lattice gives a strictly elementary realization of this return, and also a uniform bound for hard subintervals of the offsets; see [the two-Poisson estimate](hard-offset-dual-wave.md).
