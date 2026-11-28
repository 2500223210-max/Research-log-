# A broad integral time coordinate puts the whole sphere in one large-determinant range

Write $Y=\lfloor X\rfloor+1/2$ and $R=\sqrt Y$. This convention represents the original closed ball exactly, including lattice points on an integer bounding sphere. Choose $W\in C_c^\infty((2,3))$ nonnegative of integral one and set $Z_R=R^{-1}\sum_{a\in\mathbb Z}W(a/R)=1+O_A(R^{-A})$. Give every counted lattice vector $v$ the additional integral coordinate $a$, weighted by $W(a/R)/(RZ_R)$. The determinant $d=a^2-|v|^2$ always lies between $3R^2$ and $9R^2$. Therefore the exact count of the sphere is the sum over positive Hermitian packets $P_d$ of the point-pair kernel at $o=I$ with radial test
$$
 k_{d,R}(w)=\frac{1}{R Z_R}W\left(\frac{\sqrt d\cosh w}{R}\right)
                    1_{\sqrt d\sinh w\le R}.                            \tag{1}
$$
Indeed $\sqrt d\cosh w=a$ at each actual packet vector. The indicator is $|v|^2\le Y$. This identity uses the [orbit-stabilizer convention](thin-determinant-criterion.md). There is no boundary trace to average separately. One can approximate the radius by a smooth positive mass inside the unit gap between successive possible $|v|^2$. This justifies full pretrace with an ordinary smooth test or, undoing the approximation, by the corresponding distribution limit. The fixed smooth spectral cutoffs below are unambiguous also for the indicator in (1).

For any $\delta>0$ and fixed $A>0$, the real **cuspidal** contribution of any subset of the spectral parameters $|\rho|\le R^{1-\delta}$ is $O_{\delta,A,W}(R^{-A})$. For the **combined** constant, exceptional and continuous spectrum with all real $|\rho|\le R^{1-\delta}$ included, the contribution is $4\pi R^3/3+O_{\delta,A,W}(R^{-A})$, with the normalization described below. Thus for this representation the conjecture reduces to the remaining high spectral parameters. The initial trace test differs materially from the separate fixed-trace reduction: its physical boundary is sharp, and smoothing across one unit in squared radius leaves possible spectral frequencies as high as order $R^2$.

## Uniform smoothness in the determinant and a functional-equation estimate

Put $q=d/R^2$. For real $\rho\ne0$, the radial multiplier of (1) is
$$
 h_{d,R}(\rho)=\frac{4\pi}{Z_R\rho\sqrt d}\,
  H(q,\rho),\qquad
 H(q,\rho)=\int_{\sqrt q}^{\sqrt{q+1}}W(x)
                \sin(\rho\operatorname{arcosh}(x/\sqrt q))\,dx .          \tag{2}
$$
The removable value at zero is used when needed. The substitution $y=\sqrt{x^2-q}$ gives fixed limits $0\le y\le1$, measure $y\,dy/\sqrt{q+y^2}$ and phase $\rho\operatorname{arsinh}(y/\sqrt q)$. Hence $H$ is smooth in $q$ and compactly supported away from zero, with each $j$th scaled derivative bounded by $O_{j,W}((1+|\rho|)^j)$, uniformly for $3\le q\le9$. The same holds for $H/\rho$ near zero. The discontinuity in physical space has incurred no sharp cutoff in $d$.

For a fixed tempered form, the coefficients of $P_d/\sqrt d$ are the positive row of its scalar weight $-1$ theta lift. Equivalently [adjunction at the point](basepoint-theta-unfolding.md) expresses the mixed discrete spectral sum using classical normalized Hecke coefficients $\lambda_f(d)$ at level four, with the polynomially bounded, $d$-independent [point weight](theta-projection-and-half-cusp.md). Mellin-invert the $d$-test on $d\asymp R^2$, whose effective Mellin frequencies have $|\Im s|\le (1+|\rho|)R^{\delta/4}$ up to arbitrary power savings, by the derivative bounds. For $|\rho|\le R^{1-\delta}$ the archimedean conductor of the degree-two Dirichlet series $L(s,f)$ is $\ll (1+|\Im s|+|\rho|)^2\ll R^{2-\delta}$. Shift the entire cuspidal series to any fixed negative real part $-B$ and use its functional equation: the ratio of conductor to the summation length $R^2$ contributes $O(R^{-B\delta})$ times a fixed polynomial. Outside the effective range, integrate by parts to sufficiently high order after choosing $B$. Weyl-law multiplicities and the point weights grow polynomially and are absorbed by taking $B$ large. For an arbitrary subset of a Bianchi eigenspace one may instead apply the same estimate to the original scalar lift of each normalized Bianchi form: the finite-dimensional theta coefficients are polynomially bounded in this normalization by the point and plane periods and the normalized Hecke recurrences. Equivalently the vector functional equation on the two signed rows gives the same estimate directly with polynomial bounds for normalized periods on both rows. The exceptional Bianchi cuspidal parameters have zero scalar lift by the weight-one lower spectral bound, and the finitely many threshold forms with nonzero lift can be handled by the fixed-parameter cuspidal Mellin argument.

## Constant spectrum through its secondary term

Let $\chi=\chi_{-4}$. The [packet mass formula](short-integer-radius-mean.md) is $\mathcal M(d)/\operatorname{vol}= d\mathfrak S(d)/2$, with Dirichlet series
$$
 L(2,\chi)\sum_{d\ge1}\mathfrak S(d)d^{-z}
   =\zeta(z)L(z+1,\chi)-\tfrac12L(z,\chi)\zeta(z+1).
$$
At $\rho=i$, continuing (2) gives the constant-spectrum contribution
$$
 \frac{2\pi R}{Z_R}\sum_{d\ge1}\mathfrak S(d)F(d/R^2),\qquad
 F(q)=\frac12\int_0^1 y^{1/2}\frac{W(\sqrt{q+y})}{\sqrt{q+y}}\,dy .
$$
The two poles of the series are at 1 and 0 with residues $1$ and $-1/(4L(2,\chi))$. Since $F$ is smooth of compact support away from zero, moving the Mellin contour to any fixed negative line gives the contribution
$$
 \frac{4\pi R^3}{3Z_R}-
 \frac{\pi R}{2Z_R L(2,\chi)}\int_0^\infty F(q)\frac{dq}{q}
 +O_A(R^{-A}),                                                        \tag{3}
$$
using $\int F=2/3$. The term of size $R$ has a matching term of the opposite sign in the continuous spectrum.

## Continuous spectrum and the matching secondary term

Use the two unscaled cusp series and their positive packets from [the Eisenstein calculation](continuous-spectrum.md). For $w=1+i\rho$, $P_d(E_1)=2^{-i\rho}P_d(E_\infty)$ and likewise at $o$. Consequently on the real axis the two products $P_d(E_\mathfrak a)\overline{E_\mathfrak a(o)}$ are identical. The unscaled translation lattice areas divided by the order of the residual rotation group are $1$ at infinity and $1/2$ at the cusp $1$. The spectral coefficients in the unnormalized-height convention are $1/(4\pi\,\mathrm{area})$; this follows by normalizing the constant function on each cusp cross section to unit norm in the usual Eisenstein Plancherel formula. Thus their total measure is $3d\rho/(4\pi)$ for this common product.

Outside the explicit factors in the positive packet and (2), the determinant series is exactly
$$
 F_\rho(z)=\zeta(z-i\rho/2)L(z+i\rho/2,\chi)
    -2^{-i\rho}\zeta(z+i\rho/2)L(z-i\rho/2,\chi).
$$
This follows from splitting $d=2^v u$, $u$ odd, in the stated packet formula, including the local factor at two. Shifting the $d$ Mellin integral as in the cuspidal estimate on $|\rho|\le R^{1-\delta}$ leaves the residues at $z=1\pm i\rho/2$ and an arbitrarily small remainder. Handle $\rho=0$ by continuity. Define $J(\rho)=\int_0^\infty H(q,\rho)q^{i\rho/2}dq$. Substituting $q=x^2-y^2$ yields
$$
 J(\rho)=\int W(x)\int_0^1\frac y i
             \big[(x+y)^{i\rho}-(x-y)^{i\rho}\big]dy\,dx .
$$
This is rapidly decreasing in $\Re\rho$ on every fixed horizontal strip, by integration in $x$, which stays inside $(2,3)$. The two residues yield the same integral after replacing $\rho$ by $-\rho$ in the second one. Each is
$$
 \frac{3R^2}{Z_R}\int_{\mathbb R} R^{i\rho}
 \frac{\zeta(i\rho)\zeta(-i\rho)(1-2^{i\rho})}{L(1-i\rho,\chi)}
 \frac{J(\rho)}{\rho}\,d\rho +O_A(R^{-A}).                           \tag{4}
$$
We extended the residue integral from the low real spectrum by rapid decay of $J$, retaining the full low interval around zero. The denominator stays in the absolutely convergent half-plane to the upper side of the line. At zero the apparent pole is removable. Moving the integral upward to an arbitrarily high fixed horizontal line crosses only $\rho=i$. Here $\operatorname{Res}\zeta(-i\rho)=i$, $\zeta(i\rho)=-1/12$, $1-2^{i\rho}=1/2$, and $J(i)/i=\int F(q)dq/q$. Each of the two copies of (4) contributes $+\pi R\int F(q)dq/q\, /[4 Z_R L(2,\chi)]$. Their sum cancels the second term of (3). Finally $Z_R=1+O_A(R^{-A})$ to every order, giving the displayed Euclidean main term. Possible nonconstant residual eigenfunctions must be absent or accounted for by the scattering poles; in the positive packet at $o$ the explicit Eisenstein formula is holomorphic for real $1<w<2$ because $L(w,\chi)\ne0$, so residual terms in that interval give zero contribution. A pole of an Eisenstein series with identically zero point residue at $o$ also has zero point-packet weight.

This calculation does not apply the one-trace cutoff $\rho\lesssim t$ to (1). The short remaining task in variable count is a long one in frequency: the new representation requires signed control in the range from order $R$ through the resolution of the physical boundary. The exact closed-ball count is used throughout.
