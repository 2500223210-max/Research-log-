# Fixed cusp modes on the Gaussian Hermitian cone

Use \(Q=t^2-x^2-y^2-z^2\), \(\Gamma=\Gamma^+\) and the packet \(P_d\) from `thin-determinant-criterion.md`. The eigenvalue of a spherical cusp form \(u\) on hyperbolic three-space is \(1+\rho^2\). The opposite signature convention exchanges the signs of both weight and Fourier index.

## Positive determinant as an exact theta coefficient

For the unitary-normalized Gaussian Siegel theta kernel \(Y\sum_{H} e(Q(H)X)\exp(-2\pi Y Q_z(H))\) on our even-trace lattice, use hyperbolic volume \(d\mu\), no volume normalization, and integrate against \(u(z)\). The result \(F(X+iY)\) has weight \(-1\) for the plus-time sign convention. The lattice is even integral in the convention with bilinear form \(2Q\), so one can work with its full finite Weil representation and take the zero component. For a positive \(d\), the \(d\)-Fourier coefficient of that component equals exactly
\[
 2Y P_d(u)\frac{4\pi}{\rho}\int_0^\infty
 e^{-2\pi dY\cosh(2r)}\sinh r\sin(\rho r)\,dr.
 \tag{1}
\]
Indeed, \(Q_z(H)=d\cosh(2r)\) for a positive form at distance \(r\) from the line of \(H\). Unfold the positive and negative sheets separately. The spherical mean of an eigenfunction about \(H/\sqrt d\) is its value there times \(\sin(\rho r)/(\rho\sinh r)\); this formula also covers imaginary and zero parameters by continuation. Both sheets give the same term for the scalar Gaussian. Equivalently the radial multiplier without \(2Y P_d(u)\) is
\[
 \frac{\pi}{i\rho}\left[
 K_{(1+i\rho)/2}(2\pi dY)-K_{(-1+i\rho)/2}(2\pi dY)
 \right]
\]
by the defining \(K\)-integral. If the Whittaker convention is \(F=\sum c(n) W_{-\operatorname{sgn}(n)/2,i\rho/2}(4\pi|n|Y)e(nX)\), this gives
\[
 c(d)=\frac{\sqrt\pi}{2d}P_d(u).
 \tag{2}
\]
To see the constant directly, as \(Y\to\infty\) the radial integral with its \(4\pi/\rho\) factor is asymptotic to \(e^{-2\pi dY}\pi^{3/2}(4\pi dY)^{-3/2}\) by the Euclidean Gaussian limit at \(r=0\). Compare with \(W_{-1/2,i\rho/2}(4\pi dY)\sim e^{-2\pi dY}(4\pi dY)^{-1/2}\). Formula (2) uses the full theta series, both sheets and the stated measures. This scalar coefficient lemma alone does not assert a Hecke packet multiplicity formula.

There is also a representation-theoretic reason complementary spectrum does not transfer to these packet coefficients: under the weight \(-1\) theta Laplacian intertwining, the target eigenvalue is \((1+\rho^2)/4\). A weight \(-1\) square-integrable cusp form has eigenvalue at least \(1/4\), by the raising-operator norm identity (for weight \(+1\) use lowering). Null-vector terms in the theta lift's constant terms unfold against the horizontal unipotent average of the Bianchi cusp form and vanish, while the zero vector integrates to zero. A reference for the signature (1,3) Siegel theta kernel and its theta correspondences is [Herrero–İmamoğlu–von Pippich–Schwagenscheidt](https://people.math.ethz.ch/~oezlemi/pdf/papers/HIPS-Traces_Greens_function.pdf). An independent nonvanishing-safe estimate for complementary eigenfunctions follows geometrically below.

## Angular cancellation with sharp determinant cutoff

For each fixed hyperbolic cusp eigenfunction \(u\),
\[
 \sum_{1\le d\le D}P_d(u)\ll_{u,\varepsilon}D^{6/5+\varepsilon}.
 \tag{3}
\]
This elementary estimate uses an angular partition and Fourier transform in four Euclidean variables. The nonzero curvature of each positive mass shell is essential to the exponent.

First, on \(R\le\sqrt{Q(H)}\le2R\), truncate the height in the finite cusp charts at \(Y=C\log(2R)\), with a smooth transition of comparable width. A fixed cusp eigenfunction and its derivatives decay exponentially at each cusp (its nonconstant horizontal Fourier expansion has \(K\)-Bessel decay). The mass bound \(\mathcal M(d)\ll_\varepsilon d^{1+\varepsilon}\) from the accompanying note shows that truncation costs \(O(R^{-10})\) if \(C\) is sufficiently large for this fixed form. Lift the resulting function using a smooth partition for the group action. Explicitly take finitely many relatively compact charts in the core and, in each disjoint high cusp, a compactly horizontally supported smooth bump whose sum over the parabolic translations and finite rotations equals one. Such a bump is obtained by dividing any positive covering bump by its group sum. Interpolate in the fixed compact overlap. This gives a smooth compact angular lift \(g_Y\) whose \(\Gamma\)-periodization is the cutoff form and whose support at unit determinant has Euclidean norm \(O(Y)\). On matrices of determinant comparable to one all its fixed-order Euclidean angular derivatives are bounded by powers of \(Y\): in upper half-space coordinates \((z,y)\) the Hermitian point is \(y^{-1}\left(\begin{smallmatrix}|z|^2+y^2&z\\\bar z&1\end{smallmatrix}\right)\), on finitely many fixed transforms of strips with bounded \(z\) and \(y\ll Y\). The rational inverse chart formulas have denominators bounded below by inverse powers of \(Y\). Orbit-stabilizer converts the packet sum to the sum of \(g_Y(H/\sqrt{Q(H)})\) over the full lattice on this shell, including correctly the nonfree orbits. The corresponding Lebesgue integral is negligible: in polar coordinates the invariant density is \(c s^3 ds\,d\mu(z)\) for \(s=\sqrt{Q(H)}\), and the angular integral of \(u\) is zero by cuspidality, with an exponentially small truncation error.

Write \(G_R\) for this angular function times the sharp shell indicator \(R\le\sqrt Q\le2R\) on the positive sheet, using half-open boundaries as appropriate. Convolve spatially with a smooth unit-mass ball kernel of radius \(b=R^{-3/5}\). In the shell interior, the change pointwise is \(O_u(bY^C/R)\), supported in a box of size \(O(RY)\). Thus its total absolute lattice error is \(O_u(bR^3Y^C)\). Boundary effects occur only on integer determinants in intervals of length \(O(1+bRY^C)\) about either endpoint, since \(|\nabla Q|\ll RY^C\) in the relevant box. For each fixed such determinant the full number of lattice points in this box is \(O_\eta((RY)^{2+\eta})\), by summing \(r_3(t^2-d)\ll_\eta(1+t)^{1+\eta}\) over positive \(t\ll RY\). Thus all spatial smoothing errors are \(O_{u,\eta}(R^{12/5+\eta})\). The same argument covers any intervals whose normalized endpoints range in \([1,2]\).

For the dual sum, the Euclidean transform satisfies
\[
 |\widehat G_R(\xi)|\ll_u R^4 Y^C(1+R|\xi|)^{-5/2}.
\]
At scale \(R=1\), integrate by parts in the \(\xi\)-direction. On the boundary mass shell the graph is \(t=(s^2+|\mathbf x|^2)^{1/2}\), \(s\in[1,2]\). For a unit frequency direction with time component of magnitude at least \(1/4\), the three Hessian eigenvalue magnitudes of the phase are bounded below by \(cY^{-3}\) on the angular support; the Hessian is definite. Stationary phase gives the surface exponent \(-3/2\) in addition to the divergence-theorem factor \(-1\). For a smaller time component the spatial phase gradient is bounded below by a positive constant, giving arbitrarily many integrations by parts. Constants are polynomial in \(Y\): the graph, phase and amplitude have polynomial derivative bounds, the inverse Hessian has polynomial bounds, and a covering by patches of inverse polynomial radius uses polynomially many patches. Apply this argument also to the boundary terms from finitely many further integrations by parts to control the interior remainder. Scaling proves the displayed Fourier bound.

Poisson summation for the smoothed function costs at most
\[
 \ll R^{3/2}Y^C\sum_{0\ne k\in\mathbb Z^4}
 |k|^{-5/2}(1+b|k|)^{-8}
 \ll R^{3/2}Y^C b^{-3/2}\ll R^{12/5}Y^C.
\]
The lattice in \((t,x,y,z)\) is precisely \(\mathbb Z^4\). Summing geometrically over dyadic radial shells proves (3).

For real fixed \(\rho\), the transform from `continuous-spectrum.md` is \(O_{\rho}(d^{-1/2}\log(2t))\), and its derivative with respect to positive real \(d\le4t\) is \(O_{\rho}(d^{-3/2}\log(2t))\). Partial summation yields
\[
 \sum_{d\le J}h_{t,d}(\rho)P_d(u)
 \ll_{u,\varepsilon} J^{7/10+\varepsilon}\log(2t).
\]
For \(\rho=i\nu\), \(0<\nu<1\), the same argument bounds this by \(O_{u,\varepsilon}(t^\nu J^{7/10-\nu/2+\varepsilon})\): the exponential in hyperbolic distance costs \((t/\sqrt d)^\nu\). Already \(\nu\le3/5\) would give the requested \(O(t^{1+\varepsilon})\) at \(J\le4t\). For congruence Bianchi groups, a cuspidal spherical complementary representation has \(\nu\le 2(7/64)\) by the complex-place bounds of [Blomer–Brumley](https://annals.math.princeton.edu/wp-content/uploads/annals-v174-n1-p18-p.pdf) in the normalized complex absolute-value convention. This handles the finitely many complementary eigenfunctions individually. The fixed-form estimates do not allow summing the real spectral parameters up to size \(t\).

For a fixed transferred cusp form, (2) likewise gives a sharper elementary bound. Choose \(C_\rho\) so large that \(W_{-1/2,i\rho/2}(x)\) has no zeros on \([4\pi C_\rho,8\pi C_\rho]\), using its large positive-argument asymptotic at fixed parameter. At height \(Y=C_\rho/D\), the function \(F(X+iY)\) is uniformly bounded in \(X,Y\), because the full vector-valued cusp form and its unitary multiplier are bounded on a fundamental domain including its cusps. Integrating against the period-one Dirichlet kernel on \(D<n\le E\le2D\) bounds the sum of these Fourier coefficients by \(O_F(\log(2D))\). Invert the fixed smooth nonvanishing Whittaker factor by partial summation to obtain \(\sum_{D<n\le E}P_n(u)/\sqrt n\ll_u \sqrt D\log(2D)\). The radial weights remaining after removal of \(d^{-1/2}\) have total variation \(O_\rho(\log(2t))\) on each dyad. Hence a fixed tempered cusp eigenfunction contributes \(O_u(\sqrt J\log^2(2t))\). This argument uses no Hecke eigenbasis and gives no spectral-uniform constant as \(|\rho|\) grows.
