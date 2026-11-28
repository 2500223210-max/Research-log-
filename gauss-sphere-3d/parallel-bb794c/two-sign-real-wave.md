# Exact alignment of the real sphere wave with the two theta-lift rows

Take integer radius \(R\asymp t\), a smooth real \(W\) supported inside \((1,2)\), and a common real offset weight \(a_d\), \(|a_d|\le1,\ d\asymp U\ll T\), used for both signs. The normalized dyadic real wave is a sum of terms \(r_3(x^2)W(x/T)\cos(2\pi R x)/(2\pi x^2)\) for \(x=\sqrt{n^2-d}\) and \(x=\sqrt{n^2+d}\). Denote the timelike and spacelike signs by \(x_-,x_+\), respectively. Squared frequencies should be assigned to their nearest center when partitioning a whole wave. A common fixed \(d\)-window of small enough fixed width \(U<cT\) guarantees uniqueness for all \(n\) selected by the radial cutoff. At larger fixed multiples of \(T\), preserve the actual partition or apply smooth subdivisions, as the pointwise assertion here is about the stated pair sum.

Use the midpoint \(s_0=(n+x)/2\). On **both** signs replace the physical weight by exactly the same function
\[
 \frac{W(x/T)}{x^2}\quad\longmapsto\quad
 \frac{W(s_0/T)}{x s_0}.
\]
This costs \(O_\epsilon(t^\epsilon U^2/T^2)\) in total, even before taking the real oscillation: on the common enlarged support \(|s_0-x|\ll d/T\), the pointwise weight difference is \(O(d/T^4)\), and \(r_3(n^2\pm d)\ll_\epsilon T^{1+\epsilon}\) with \(O(T)\) possible \(n\) per \(d\). The shared constant \(1/(2\pi)\) may be restored throughout.

In the timelike radial parameter \(r>0\), \(n=\sqrt d\cosh r,\ x=\sqrt d\sinh r\). In the spacelike parameter \(r>0\), \(n=\sqrt d\sinh r,\ x=\sqrt d\cosh r\). In both cases
\[
 s_0=\sqrt d\,e^r/2,\qquad |n-x|=\sqrt d\,e^{-r}=d/(2s_0),\qquad dn=x\,dr .
\]
As \(Rn\) is an integer, both cosine phases are exactly \(\cos(2\pi R\sqrt d\,e^{-r})\), with no Taylor remainder at any width. The common amplitude left after the change \(dn=x\,dr\) is \(W(s_0/T)/s_0\). The same exact coordinate removes the small-quadratic-error hypothesis from the stationary multiplier bounds for the two separate packet estimates: keeping the original amplitude makes only smooth \(O(U/T^2)\) relative perturbations in its scaled derivatives. On the single spacelike sign the finite-cutoff method still includes the Eisenstein component, while the functional equation below is stated only where its theta coefficient identification is justified.

Fix a real spherical Bianchi cusp eigenfunction \(u\), spectral parameter \(\rho=2r_u>0\). Use the arithmetic normalizations in the spectral group's [two-sign theta-lift calculation](../team_spectral/two-sign-packet-functional-equation.md). In that notation
\[
 A_d=\frac{\sqrt\pi\,P_d(u)}{i\rho\sqrt d},\qquad
 B_d=\frac{\Pi_d^-(u)}{4\sqrt\pi\sqrt d}.
\]
Here \(P_d\) is the timelike stabilizer-weighted point packet; \(\Pi_d^-\) sums oriented plane area periods of all integral spacelike normals. For the positive \(n\) sum one uses one-half the even plane test on signed \(n\); the two directions of the normal coordinate then supply a factor two, giving precisely the one-sided multiplier \(d^{-1/2}\int_{n>0} F(n)\cos(\rho\operatorname{asinh}(n/\sqrt d))dn\), with no second orientation factor. Bianchi cusp forms and their fixed normal derivatives decay in every ambient cusp, so this ordinary (untruncated) plane period is well defined for \(u\), including on a noncompact plane. Equivalently first take the finite cutoff in the companion note and then let it tend to infinity for this fixed cusp form. The timelike multiplier is \(4\pi/(\rho\sqrt d)\int F(n)\sin(\rho\operatorname{arcosh}(n/\sqrt d))dn\).

The combined original even test, at this eigenfunction and before multiplying by its basepoint evaluation and \(1/(2\pi)\), therefore equals **exactly**
\[
 2\sqrt\pi\sum_d a_d\int_0^\infty \frac{W(s_0/T)}{s_0}
  \cos(2\pi R\sqrt d\,e^{-r})
  \left[(A_d+B_d)e^{i\rho r}+(B_d-A_d)e^{-i\rho r}\right]\,dr .  \tag{1}
\]
In particular both stationary terms are present. The first row is stationary with \(e^{+2\pi iR\sqrt d e^{-r}}\) and the second with \(e^{-2\pi iR\sqrt d e^{-r}}\); the other two products have nonzero first derivative of size \(\asymp \rho+RU/T\), so their integrals admit arbitrary power decay. For real eigenfunctions and real offset weights the two stationary rows are conjugates. Keeping only one of them requires taking twice its real part.

Put \(v=e^r/\sqrt d\). The nonlinear phase in (1) is now \(2\pi R/v\) and is entirely independent of \(d\), while \(s_0=d v/2\). The rows carry \(d^{+i\rho/2}\) and \(d^{-i\rho/2}\). Thus, for a common smooth determinant envelope, the \(A+B\) row is transformed by the \(M_+\) Mellin functional equation at the lower edge and becomes the \(B-A\) row; the \(B-A\) row is transformed by \(M_-\) at the upper edge and becomes \(A+B\). All finite Weil components participate. This gives a signed single-channel functional equation separately on each stationary term for the combined real wave. Separate signs or independent weights on the two physical signs would reintroduce the two-channel matrix.

At the spherical stationary region \(\rho\asymp HU\), the Mellin conductor at either edge is \(\asymp \rho\) for bounded Mellin shift. The dual determinant length is \(\asymp \rho/U\asymp H\). A direct second use of the same conductor law sends \(H\) back to \(\rho/H\asymp U\). Moreover standard normalization of a length-\(U\) polynomial under this functional equation gives the scale factor \(U/\sqrt\rho\); applying only the square-root packet estimate at the dual length produces \((U/\sqrt\rho)\sqrt{\rho/U}=\sqrt U\), the same determinant-size factor as before. These identities alone give no strict iterative frequency contraction. They remain compatible with a further bound that uses arithmetic correlations between the dual components, the exact gamma weights, or the basepoint spectral coefficients. Such a bound, as well as any corresponding functional equation across the full continuous spectrum at the sharp endpoint, is not established here.

At the upper edge \(s=w+ir_u\), the return multiplier for \(B-A\) has small-parameter factor
\[
 \frac{\Gamma(1-w/2)}{\Gamma((1+w)/2)}
   =\frac{2^w}{\sqrt\pi}\int_0^\infty \sin x\,x^{-w}\,dx
 \qquad (0<\Re w<2),
\]
with continuation elsewhere. This follows from the reflection and duplication formulas or the Mellin transform of \(J_{1/2}\). The opposite edge has its conjugate version. Thus this factor is an ordinary sine transform of the smooth determinant envelope and supplies first-order vanishing at zero dual frequency. The hard part is at dual determinant comparable with \(\rho/U\), where no such small-argument factor is available. As verified by the spectral group, the archimedean saddle action times the large-parameter gamma ratio leaves the nondispersive factor \(R^{\mp i\rho}\). Together with the opposite determinant twist this localizes the returned geodesic parameter at \(\log(R/\sqrt{d'})\); the corresponding trace is approximately \(R/2\) with width \(R/\rho\asymp T/U\). A second application of the same ordinary return transform does not by itself shrink this region.
