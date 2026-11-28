# The integer discriminant after boundary inversion at a moving endpoint

Let \(R^2=X\in\mathbb Z\), \(t\in\mathbb Z\), \(0<|\beta|=|R-t|\ll1\), and put \(m=X-t^2,\ \gamma=(R+t)/2,\ B=|\beta|T,\ L=tU/T,\ C=B/U\). Take smooth common determinant and radial envelopes on \(d\asymp U,\sqrt j\asymp T\). The midpoint modification in the [two-sign real wave](two-sign-real-wave.md) still has normalized error \(O_\epsilon(t^\epsilon U^2/T^2)\) without any integrality of \(R\). The following is a boundary-distribution calculation for the theta lift of one fixed spherical **cuspidal** eigenfunction. It places the actual integer \(m\) in the transformed frequency and records the two sign issues that prevent a single determinant identity for the entire original sphere wave.

### Boundary rows

Use \(\rho=2r_u>0\) and the \(A_d,B_d\) of the [functional equations](../team_spectral/two-sign-packet-functional-equation.md). For the weight \(-1\) unitary lift take the two boundary distributions multiplying \(y^{1/2\pm ir_u}\), in the distributional small-\(y\) expansion with their common nonzero gamma constants removed. Their Fourier coefficients give
\[
 \tau_+(c)=\sum_{d>0}d^{+ir_u}[-A_d e(dc)+B_d e(-dc)],\quad
 \tau_-(c)=\sum_{d>0}d^{-ir_u}[+A_d e(dc)+B_d e(-dc)] .
\]
Indeed the \(y^{1/2+\nu}\) coefficient of \(W_{\kappa,\nu}\) is \(\Gamma(-2\nu)/\Gamma(1/2-\nu-\kappa)\), with \(\nu=ir_u,\ \kappa=-\operatorname{sgn}(d)/2\). Use \(\Gamma(1-\nu)=-\nu\Gamma(-\nu)\) at the positive index. The other row uses \(\Gamma(1+\nu)=\nu\Gamma(\nu)\). All finite Weil components transform together, and nonzero components use their actual bounded-denominator index lattices. These boundary limits may be read distributionally by pairing with compact smooth tests, since the fixed cusp form's determined coefficients are of polynomial growth and the two Whittaker power series hold at every fixed nonzero Fourier frequency. On a compact interval away from zero the \(S\) modular identity consequently gives
\[
 \tau_\pm(c)=\mathcal U\,\operatorname{sgn}(c)|c|^{-1\mp i\rho}\,
                    \tau_\pm(-1/c)
\]
for the fixed finite unitary matrix and phase \(\mathcal U\) in the chosen convention. This follows by comparing both leading powers of \(y\); the \(O(y)\) unitary weight error and \(O(y^2)\) real-coordinate error do not affect them. One may separate the two boundary powers, for \(\rho\ne0\), by applying \(y\partial_y\) as well.

### Exact additive variable and the sign multiplier

With \(v=e^r/\sqrt d\), \(s_0=dv/2\), we have exactly
\[
 R x-t n=\beta s_0\pm\gamma/v=dc\pm m/(4c),\qquad c=\beta v/2.
\]
The variable \(c\) has fixed sign and \(|c|\asymp C\). Expanding the real cosine and spherical exponentials in the two-sign formula gives, for the \(e^{+i\rho r}\) row, the two combinations
\[
 e(+m/(4c))[A_d e(-dc)+B_d e(dc)],\qquad
 e(-m/(4c))[A_d e(dc)+B_d e(-dc)]
\]
besides the factors \(d^{+ir_u}|2c/\beta|^{+i\rho}\), common scalar factors, and smooth envelopes. The \(e^{-i\rho r}\) row is conjugate with the corresponding sign of \(A_d\) for a real cusp form. The actual row differs from \(\tau_\pm\) by a Fourier sign multiplier (up to an overall sign); it can therefore be paired using the Hilbert transform or the two one-sided frequency projections of its test, with reflection \(c\mapsto-c\) for one arrangement. The sign cannot simply be dropped over all frequencies.

For the convention \(Hf(x)=\pi^{-1}\operatorname{PV}\int f(s)/(x-s)\,ds\), substitution \(y=-1/s\) gives the exact local kernel identity
\[
 H(\pi_\rho(S)f)(x)=x^{-1}H\big(|\cdot|^{i\rho}f\big)(-1/x),
 \qquad \pi_\rho(S)f(x)=x^{-1}|x|^{-i\rho}f(-1/x).
\]
Thus the discrepancy from commuting \(H\) through the true principal-series action is precisely the commutator with the imaginary power, whose kernel has numerator \(|y|^{i\rho}-|y_0|^{i\rho}\). This statement on smooth compact tests away from zero extends by duality where appropriate. The logarithmic phase has to be retained when deciding the sign.

### Two microlocal ranges

At a fixed spectral parameter the test before inversion has phase \(\pm\rho\log|c|\pm2\pi m/(4c)\), with the appropriate signs for its row. Its instantaneous frequency is
\[
 k(c)=\pm\frac{\rho}{2\pi c}\mp\frac{m}{4c^2}.
\]
The dyadic determinant filter selects \(|k(c)|\asymp U\). Smooth weights depending on \(dv/T\), as well as a smooth fixed dyadic weight in \(d/U\), are order-zero symbols in \(c/C\) and the input frequency divided by \(U\). One can move these to the test by Fourier inversion. In a patch where the test has one nonzero frequency sign, repeated nonstationary integration in its Fourier transform makes its pairing with the opposite sign negligible. More precisely:

* For \(B\gg L\) with a sufficiently large fixed constant and \(\rho\asymp B\) on the true stationary range, the logarithmic derivative dominates the reciprocal derivative throughout the enlarged support. In \(c/C\), the first derivative has magnitude \(\asymp B\) and fixed sign, and the higher scaled derivatives are \(O_k(B)\). The opposite frequency projection and the parts outside the enlarged filter have arbitrary power decay in \(B\) in the usual stationary-symbol expansion. The remaining amplitude and its fixed derivatives in \(c/C\) are bounded to each finite order. This may be seen by writing the frequency filter as a smooth convolution at scale \(1/U\): in the scaled coordinate its width is \(1/B\), so Taylor expansion about the local derivative has remainder \(O_N(B^{-N})\) after sufficient terms, with Schwartz tails. A nonseparable symbol can first be expanded in the input frequency or the compact space variable on a fixed box.
* For \(\sqrt L\,t^\delta\ll B\ll L\), the relevant spectral range is \(\rho\asymp L\). In \(z=c/C\), the derivative modulus selected by the filter is \(\asymp B\). It occurs only within \(O(B/L)\) of the zero of that derivative; there are at most two signed subintervals, separated from the zero for a dyad bounded away from \(d=0\). Indeed the derivative is of the form \(a\rho/z+bL/z^2\), whose derivative near a zero has magnitude \(\asymp L\). In the coordinate on either such patch, of width \(B/L\), the phase gradient has modulus \(\asymp B^2/L\) and fixed sign, and all fixed higher derivatives are \(O_k(B^2/L)\). The filter's convolution width relative to that patch is \(L/B^2\). The same smooth-symbol expansion and nonstationary tail estimates apply with parameter \(B^2/L\); portions away from the enlarged signed patches have negligible pairing with the specified dyadic frequencies. This statement does not treat the transition \(B\lesssim\sqrt L\).

In either description, to obtain a power of \(t\) from the expansion the local parameter must be at least \(t^\delta\) for some fixed \(\delta>0\). Only finitely many orders are needed for each desired power. Each effective symbolic term is a genuine boundary pairing with the formerly problematic sign now fixed on that patch.

After applying \(S\), the factor \(|c|^{\pm i\rho}\) from \(e^{\pm i\rho r}\) cancels the automorphy multiplier \(|c|^{\mp i\rho}\) **exactly**. The remaining phase is \(e(\mp m c'/4)\), \(c'=-1/c\), and the dual boundary expansion contributes \(e(k'c')|k'|^{\pm ir_u}\) with its actual index sign. Hence the dual Fourier indices are within the real bandwidth of \(\pm m/4\). For the first range \(|c'|\asymp 1/C\) and the width is \(O(t^\epsilon C)\). In the second range the \(c'\)-patch has length \(\asymp (1/C)(B/L)=U/L\), and the width is \(O(t^\epsilon L/U)\). Derivatives at the respective local scales verify these tails by integration by parts. Thus the natural common upper window in these two separated ranges is
\[
 k'=\pm (X-t^2)/4+
 O\!\left(t^\epsilon\max\{|R-t|T/U,\ t/T\}\right).
\]
This is a centered interval of determinant indices. It does not generally consist of one index, and the class \(\pm m/4\) might be absent in a particular Weil component. No spectral basepoint coefficient has been replaced by a Hecke eigenvalue in this calculation.

A further invariant appears in the remaining spectral power. At \(|k'|=|m|/4\) the constant \((2/|\beta|)^{\pm i\rho}|k'|^{\pm i\rho/2}\) equals \(e^{\pm i\rho r_0}\) with \(r_0=\log(\sqrt{|m|}/|\beta|)\), and exactly
\[
 \frac{\sqrt{|m|}}2\,(\cosh r_0,\sinh r_0)
       =\tfrac12(\max(R,t),\min(R,t)).
\]
In particular the transformed symmetry returns to the original pair of radii at half scale while the basepoint evaluation remains \(u(o)\). Obtaining new cancellation from the whole centered interval or across its full continuous-spectrum analogue is a separate problem.

### A full-spectrum geometric verification without the boundary sign projection

For a smooth determinant envelope of width comparable with \(U\), the preceding integer center also follows directly and unconditionally on the physical lattice, for **all** sizes of \(\beta\) (including zero), with no spectral components omitted. The relevant input is the two ordinary Poisson summations in the spectral group's [hard-offset wave note](../team_spectral/hard-offset-dual-wave.md). At a temporal Fourier frequency \(l\in\mathbb Z\) and a spatial Fourier vector \(y\in\mathbb Z^3\), the remaining phase is \((R-|y|)r-l\sqrt{r^2-d}\), \(r\asymp T,\ |d|\asymp U\). Outside arbitrarily rapidly decaying tails,
\[
 |l|\ll t^\epsilon T/U,\qquad
 \big||y|-(R-l)\big|\ll t^\epsilon(1+|l|U/T)/T,\qquad |y|\asymp R .
\]
These statements follow by integration by parts first in the smoothly scaled determinant and then in \(r/T\), on the range \(HU\ge t^{c\epsilon}\); if \(HU\) is subpower the original band already has subpower cost. Keep the actual integral weights in the surviving box.

Define
\[
 \Delta=(t-l)^2-|y|^2\in\mathbb Z .
\]
The integer \(m=X-t^2\) gives the exact relation
\[
 \Delta +m -2\beta l=(R-l)^2-|y|^2 .
\]
Doubling the radial window by \(R+|y|-l\asymp t\) gives
\[
 |\Delta+m-2\beta l|\ll t^\epsilon H(1+|l|U/T),\qquad
 |\Delta+m|\ll t^{O(\epsilon)}(H+B/U).
\]
The time coordinate \(t-l\) is within \(t^\epsilon T/U\) of \(t\). Passing to the conventional half-lattice \(((t-l)/2,y/2)\) divides the determinant by four. This proves the same centered discriminant window as the cusp microlocal calculation without claiming an automorphic coefficient identity or replacing the basepoint by a Hecke orbit. If a hard offset edge is treated by Whitney scales \(w\ll U\), the temporal cutoff becomes \(t^\epsilon T/w\) and the union bound for the determinant width becomes \(t^{O(\epsilon)}(H+(B+HU)/w)\); the sharper per-\(l\) estimate remains valid.

In particular every **individual** returned integral determinant \(\Delta\) is at target on any one offset window before signs in \(l\) are used. On a translated smooth input of width \(w\le U\), each fixed \(\Delta\) determines the spatial squared length \(j=(t-l)^2-\Delta\) at each \(l\). Bounds \(r_3(j)/\sqrt j\ll_\epsilon t^\epsilon\), the measure factor \(w/T\), the retained range \(|l|\ll t^\epsilon T/w\), and the radial second derivative gain \((1+|l|U/T)^{-1/2}\) together give
\[
 \ll_\epsilon t^\epsilon (w/U)^{1/2}
\]
per determinant (for the displayed propagating branch with \(j\asymp t^2\)). Indeed the sum of these decreasing weights up to \(t^\epsilon T/w\) is \(O(t^{O(\epsilon)}(T/w)\sqrt{w/U})\). Thus on a narrow Whitney edge any set of \(O(\sqrt{U/w})\) returned determinants contributes \(O_\epsilon(t^\epsilon)\) even with absolute values at each \(l,\Delta\), and the single exact integer center \(-m\) does so at every width. This bound uses the integral over the radial variable before taking the absolute value.
