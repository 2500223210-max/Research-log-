# Exact spatial projection of one reciprocal time alias

The integer \(\ell=A+jc\) in [the broad-anchor modulus reciprocity](broad-anchor-modulus-reciprocity.md) labels a proper arithmetic subseries before summing moduli. The three cusp contributions at a single fixed \(\ell\) can be evaluated without a grazing stationary-point approximation. Let \(S>\!R\) be an independent time scale, with \(W\) supported in \((\alpha,\beta)\), \(2<\alpha<\beta\), and write \(Z_S=S^{-1}\sum_{t\in\mathbb Z}W(t/S)\). At a fixed \(Q=gc\), normalized individual top phases give \(i/(2\pi Q)\) times the sum on the determinant grid. Poisson in \(d\) on this grid isolates the time frequency \(g\ell\).

Put \(q=c/2\) and translate \(u=s-gq\). The factor \(e(-g\ell s)\) becomes \(e(-g\ell u)\), since \(g^2\ell q\) is an integer. For odd \(\ell\), infinity supplies the even \(q\) with \((q,\ell)=1\), and the half cusp supplies odd \(q\) with \((q,\ell)=1\). For even \(\ell\) the zero cusp supplies odd \(q\) with \((q,\ell/2)=1\). These conditions together are exactly \((q,\ell)=1\). At \(\ell=0\) this means \(q=1\). Thus for the geometric rows including the original Gaussian origins, with the earlier \(J_0\) normalization,
\[
 {\cal E}_\ell=\frac{i}{2\pi}\sum_{g\ge1}\sum_{j\in\mathbb Z^2}
 \int_{\mathbb R}P_Y(|j|^2+u^2)e(-g\ell u)
 \frac1{S Z_S}\sum_{(q,\ell)=1}W((gq+u)/S)\,du .                \tag{1}
\]
Only \(q>0\) contributes because \(|u|\le R+O(1/R)\) and \(gq+u>\alpha S\). Thus the inner sum may be over all integers. Unlike the full sum over \(\ell\), each individual (1) gives a concrete proper arithmetic projection. It includes the original planar origins; one subtracts those separately to refer to the original positive Gaussian indices alone.

For \(\ell\ne0\), \(v=g\ell\), Poisson over residue classes modulo \(|\ell|\) gives the exact bracket
\[
 \frac1{|v| Z_S}\sum_{a\in\mathbb Z} C_{|\ell|}(a)
       \widehat W(a S/|v|)\,e(a u/|v|),                           \tag{2}
\]
where \(C_b(a)\) is the Ramanujan sum. Thus its spatial axial frequencies are \(v-a/|v|\). The ordinary term \(a=0\) has coefficient \(\phi(|\ell|)/(|v|Z_S)\). A second planar Poisson transform would give the ball's usual radial transform at \(\sqrt{|j'|^2+(v-a/|v|)^2}\), with these same coefficients. Formula (2) keeps the genuine non-square shifts at scale \(S\asymp R\) without requiring asymptotic Bessel expansions.

A longer permissible anchor makes this even more explicit. Fix \(\delta>0,\ S=R^{1+\delta}\). For \(|v|\le R^{1+\delta/2}\) every \(a\ne0\) is negligible, with arbitrary power savings after summing all such \(v,a,\ell\), because \(\widehat W\) is Schwartz and \(|C_{|\ell|}(a)|\le|\ell|\). Larger \(|v|\) give negligible total after the unit-width smooth cutoff in squared radius. To verify this uniformly, set
\[
 D_j(\xi)=\int P_Y(|j|^2+u^2)e(-\xi u)\,du .
\]
There are \(O(R^2)\) allowed \(j\), and ordinary integration by parts gives \(|D_j(\xi)|\ll_M R(1+|\xi|/R)^{-M}\) for every \(M\). For \(|a|\le |v|^2/2\) we have \(|v-a/|v||\ge|v|/2\), while the total absolute coefficient is at most \(O(1+|v|/S)\) per divisor \(\ell\). For larger \(|a|\), rapid decay of \(\widehat W(a S/|v|)\) gives \(O_M((1+|v|/S)(1+|v|S)^{-M})\). The divisor count is subpower, proving arbitrary total tail savings. In particular throughout all effective spatial frequencies the following approximation holds, with the errors summably small over \(\ell\):
\[
 {\cal E}_\ell=\frac{i}{2\pi Z_S}
 \sum_{v=g\ell,\,g\ge1}\frac{\phi(|\ell|)}{|v|}
 \sum_{j\in\mathbb Z^2}D_j(v)+O_A(R^{-A}),\qquad \ell\ne0.     \tag{3}
\]
For \(\ell=0\) the bracket in (1) instead sums \(W((g+u)/S)/(S Z_S)\) over \(g\), giving the \(v=0\) axial transform up to rapid decay by Poisson in unit steps. Formula (3) handles the grazing boundary and all square events simultaneously.

For the original short broad anchor \(S\asymp R\), individual nonzero sidebands in (2) can persist at \(|v|\asymp R\). On recombining all divisors \(|\ell|\mid |v|\) of the same sign as \(v\), their coefficients sum exactly to \(\mathbf1_{|v|\mid a}\widehat W(aS/|v|)/Z_S\). All nonintegral axial frequencies cancel here by the elementary identity \(\sum_{d\mid v} C_d(a)=v\mathbf1_{v\mid a}\). This explains both the new single-modulus cancellation and the ordinary three-dimensional Poisson transform after summing every modulus.

## Absolute control of all fractional sidebands at the original time scale

Take \(S\asymp R\), or a longer time scale. The entire contribution of \(a\ne0\) in (2) is \(O_\varepsilon(R^{1+\varepsilon})\) even if one takes absolute values separately for all aliases, multiples and sidebands after the planar Poisson transform. This remains true for any chosen subset of these modes. In fact the axial test is the three-dimensional radial transform of the smooth ball after planar Poisson, summed on the two-dimensional frequency lattice.

Write \(K_Y(w)=P_Y(|w|^2)\). For \(\omega\ne0\) its Fourier transform is the \(\eta(z)\) average of
\[
 \frac{\sin(2\pi R_z|\omega|)-2\pi R_z|\omega|\cos(2\pi R_z|\omega|)}
 {2\pi^2|\omega|^3}.
\]
For \(|\omega|\ge1/2\) the result is \(O_M(R|\omega|^{-2}(1+|\omega|/R)^{-M})\), by repeated integration by parts in \(z\) in its two boundary oscillations. Therefore \(\sum_{j'\in\mathbb Z^2}|\widehat K_Y(j',\xi)|\ll R\log(2R)\) uniformly for \(|\xi|\ge1/2\); it is also \(O_M(R\log(2R)(1+|\xi|/R)^{-M})\) on increasing the decay order. The crude bound for arbitrary \(\xi\) is \(O(R^3)\).

If \(0<|a|\le |v|^2/2\), take \(\xi=v-a/|v|\) and use \(|\xi|\ge|v|/2\). For each \(v\) the sum of the absolute Ramanujan coefficients over the admissible aliases is at most \(\tau(|v|)|a|\), since \(|C_d(a)|\le(d,a)\). Thus the normalized coefficients cost at most
\[
 \frac{\tau(|v|)}{|v|}\sum_{a\ne0}|a|\,|\widehat W(aS/|v|)|
 \ll_M \frac{\tau(|v|)}{|v|}(1+|v|/S)^2 .
\]
Summing \(v\) against the preceding ball-transform bound proves the asserted \(O_\varepsilon(R^{1+\varepsilon})\). If \(|a|>|v|^2/2\), the rapid \(\widehat W\) decay at argument \(\gg |v|S\) disposes even of the \(O(R^3)\) bound, with arbitrary powers to spare. For \(a=0\), every fixed nonzero \(\ell\) contributes at most \(O(R\log^2(2R))\), uniformly by \(\phi(|\ell|)/|v|\le 1/g\), the same ball-transform estimates and summation of \(g\). This includes all moduli and all original planar frequencies at this one reciprocal alias.

## Removing the original planar Gaussian origins

Only the infinity and zero cusps have an original \(n=0\) term. For each such numerator, take Poisson in \(d\) before transforming \(g\) and let \(Q=gc\). At fixed \(\ell\ne0\), direct integration in the physical variable \(x=s^2-d\) shows that the contribution is the \(\eta(z)\)-average of
\[
 \frac{\zeta}{2\pi i\ell S Z_S}\int_{|s-Q/2|\le R_z} W(s/S)
 \left[e\big(\ell(R_z^2-s^2)/c\big)
       -e\big(-g\ell s+\ell g^2c/4\big)\right]\,ds .
\]
Both phases have derivatives of magnitude \(\gg g|\ell|\) throughout the time support, because \(s\asymp S\) and \(Q\asymp S\). The reciprocal derivative of the first is monotone and the second is constant. Each integral is consequently \(O_W(1/(g|\ell|))\), also with sharp endpoints, by the first derivative bound. There are \(O(S/g)\) possible \(c\) for each \(g\ll S\). Hence all original origins for nonzero \(\ell\) cost \(O_W(1)\) in total, even after taking absolute values for \((g,c,\ell)\).

For \(\ell=0\) only the zero cusp at \(c=2\) occurs; its multiplier is \(i\). The origin contributes the \(\eta(z)\)-average of
\[
 \frac{i}{2}\int (R_z^2-u^2)_+\,
  \frac{\sum_{g\in\mathbb Z}W((u+g)/S)}{SZ_S}\,du
   =\frac{2i}{3}\int\eta(z)R_z^3\,dz+O_A(R^{-A}),
\]
where the expression on the right already includes the stated \(z\)-average. Multiplication by \(2\pi/i\) gives the smooth Euclidean volume. The \(v=0\) axial transform has error \(O(R\log(2R))\) against that volume by absolute planar Poisson summation over \(j'\ne0\). Thus all single-alias and fractional-sideband bounds above also apply to the actual positive Gaussian indices, and the one omitted origin with \(\ell=0\) accounts for the entire smooth volume at the indicated precision.
