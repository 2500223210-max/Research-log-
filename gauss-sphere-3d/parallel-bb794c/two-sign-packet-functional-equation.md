# The weight-one functional equation of the two signed Lorentz packets

Let \(u\) be a fixed spherical Bianchi cusp form of parameter \(\rho=2r\), with real \(r\ne0\). Use the plus-time Gaussian theta lift and the weight \(-1\) unitary convention of [the discrete packet note](discrete-packet.md). In the zero lattice component the coefficient of a positive index is
\[
 c(+d)=\frac{\sqrt\pi}{2d}P_d(u).
\]
Strictly speaking the Siegel theta lift for signature \((1,3)\) has integral weight \(-1\). The two half-integer subscripts in the Whittaker function are \(\pm1/2\); these do not change the automorphic weight.

### Negative index as an ordinary cuspidal plane period

For each signed integral Hermitian vector \(B\) of determinant \(-d<0\), let \(S_B\) be its polar totally geodesic plane in hyperbolic three-space, with normal specified by \(B\). Write
\[
 \Pi_d^-(u)=\sum_{[B]:\det B=-d}\int_{\Gamma_B\backslash S_B}u(z)\,dA(z).
\]
Here \(\Gamma_B\) fixes the signed vector, so any elements interchanging the two normals do not enter its stabilizer. The indefinite integral Hermitian classes of fixed determinant are finite in number by arithmetic quadratic-form reduction, and their Fuchsian stabilizers have finite hyperbolic covolume. Passing to the fixed even-trace congruence group preserves these properties. See [Parkkonen and Paulin, representation by indefinite binary Hermitian forms](https://www.imo.universite-paris-saclay.fr/~frederic.paulin/preprints/Bianchi.pdf) for the Bianchi stabilizer geometry. In particular these periods converge absolutely for a cusp form, which is bounded on the full quotient.

For a plane orbit define \(A(s)=\int_{\Gamma_B\backslash S_B}u(\exp_z(s n))\,dA(z)\) in signed normal Fermi coordinates. The metric is \(ds^2+\cosh^2s\,ds_{\mathbb H^2}^2\) and the theta majorant is \(d\cosh(2s)\). Integrating the eigenfunction equation in the plane gives \(A''+2\tanh(s) A'+(1+\rho^2)A=0\). The integration by parts is valid at plane cusps: their parabolic fixed points are ambient rational cusps, and a bounded normal displacement preserves comparability of ambient heights, so every fixed derivative of the cusp form tends rapidly to zero there. Thus the even part equals \(A(0)\cos(\rho s)/\cosh s\). Unfolding the negative-index Fourier coefficient of the theta lift now gives
\[
 \frac{Y\Pi_d^-(u)}2\{K_{1/2+ir}(2\pi dY)+K_{1/2-ir}(2\pi dY)\},
 \qquad c(-d)=\frac{\Pi_d^-(u)}{4\sqrt\pi d}.                     \tag{1}
\]
Indeed the integral over the whole normal line of \(e^{-x\cosh(2s)}\cosh s\cos(\rho s)\) is the half-sum of the two displayed \(K\)-Bessel functions. Under an even radial trace test \(f(\sqrt d\sinh s)\), the same calculation without the Gaussian yields the cosine multiplier \(d^{-1/2}\int_{\mathbb R}f(v)\cos(\rho\operatorname{arsinh}(v/\sqrt d))\,dv\) times the oriented plane period.

For a continuous Eisenstein eigenfunction at \(1+i\rho\), integration over a noncompact plane need not converge absolutely. In a common cusp its leading height term times the plane volume element gives a multiple of \(y^{-1+i\rho}dy\). The formulas just proved use the discrete cusp spectrum. An extension to continuous parameters must regularize the corresponding constant terms or use the independent Eisenstein calculation.

### Coupled functional equations for the Fourier coefficients

Use every component of the fixed finite Weil representation when transforming at \(S:z\mapsto-1/z\). Write \(\mathcal S\) for its unitary matrix with the convention \(F(i/y)=-i\mathcal S F(iy)\) at weight \(-1\). Some nonzero lattice components have shifted positive and negative rational indices, with a common bounded denominator; the Dirichlet series below are componentwise over their actual positive index magnitudes. Set
\[
 A_n=\sqrt n\,c(+n)/(ir),\qquad B_n=\sqrt n\,c(-n),\qquad
 G=(ir)^{-1}R_{-1}F.
\]
The weight-raising operator on the positive Whittaker row has factor \(-1\), and on the negative row factor \(r^2\), using \(R_k=iy\partial_x+y\partial_y+k/2\). In addition,
\[
 W_{1/2,ir}(2x)=\frac{x}{\sqrt\pi}(K_{1/2+ir}(x)+K_{1/2-ir}(x)),\quad
 W_{-1/2,ir}(2x)=\frac{x}{ir\sqrt\pi}(K_{1/2+ir}(x)-K_{1/2-ir}(x)).
\]
Consequently \(F-G\) on the imaginary axis contains only the \(K_{1/2+ir}\) kernel with coefficient \(A_n+B_n\), and \(F+G\) contains only \(K_{1/2-ir}\) with coefficient \(B_n-A_n\), with the same common normalization. Since \(G\) has weight \(+1\), applying \(S\) interchanges these two functions with a common factor \(-i\mathcal S\).

Denote by \(L_C(s)=\sum_{n>0}C_n n^{-s}\) the vector of Dirichlet series. Set \(a=(s+ir)/2\), \(b=(s-ir)/2\), and
\[
 M_+(s)=\pi^{-s}\Gamma(1/2+a)\Gamma(b),\qquad
 M_-(s)=\pi^{-s}\Gamma(a)\Gamma(1/2+b).
\]
The Mellin integrals with measure \(y^{s-1/2}dy/y\) of the two functions, together with the cuspidality at both cusps, give
\[
 M_+(s)L_{A+B}(s)=-i\mathcal S M_-(1-s)L_{B-A}(1-s),\qquad
 M_-(s)L_{B-A}(s)=-i\mathcal S M_+(1-s)L_{A+B}(1-s).              \tag{2}
\]
These identities use no Hecke eigenbasis for the theta lift. In particular define \(\Phi_+=M_-(1-s)/M_+(s),\Phi_-=M_+(1-s)/M_-(s)\); then
\[
 L_A(s)=\frac{-i\mathcal S}{2}
    \big((\Phi_+-\Phi_-)L_B(1-s)-(\Phi_++\Phi_-)L_A(1-s)\big).
\]
The signs and relative sizes are verifiable by Euler's reflection formula:
\[
 \frac{\Phi_+}{\Phi_-}=\frac{\tan(\pi b)}{\tan(\pi a)},\qquad
 \frac{\Phi_+-\Phi_-}{\Phi_++\Phi_-}
       =\frac{-i\sinh(\pi r)}{\sin(\pi s)}.                          \tag{3}
\]
The quotient is understood meromorphically. At either edge \(s=\sigma\pm ir+iv\) with \(r\) large and bounded real \(v\), the two channels have comparable magnitudes, uniformly on fixed compact shifts. Stirling on a line avoiding the gamma poles gives analytic conductor \(\asymp 1+|r|\) on this edge, and the formal dual length of a smooth length-\(D\) polynomial is \(\asymp (1+|r|)/D\). Equation (3) supplies no uniform suppression of the opposite-index channel here. Solving the equation for \(L_B(1-s)\) is possible, but its ratios can grow exponentially in the shift \(v\) in one direction, so this algebraic inversion alone does not yield a uniform same-sign estimate for arbitrary smooth determinant weights. Closing the signed estimate beyond the packet bounds still requires control of these weights or both coefficient channels.

The independent timelike radial representation in the geometric group's note is consistent with (2). Indeed changing the trace variable to \(s=M(d/D)y\) in a dyad \(d\asymp D\) factors the leading phase as \(-TD/(2My)\) and changes the spherical logarithm to \(\log(2My/D)+\tfrac12\log d+O(D/M^2)\), reversing its determinant twist. The critical parameter is \(\rho\asymp TD/M\). The nonlinear phase correction has size \(TD^2/M^3\); if this is bounded its fixed scaled derivatives are bounded as well. One-dimensional second-derivative cancellation then gives the claimed \((TD/M)^{-1/2}\). This verifies the archimedean calculation while (3) records the independent opposite-index term of the full functional equation.
