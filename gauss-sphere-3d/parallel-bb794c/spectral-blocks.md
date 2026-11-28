# The real-place saddle and a whole determinant-block Hecke estimate

Use $M=R^2,\ T=R/H$ and the finite matching at modulus $16c$. Take the stationary range $h,m>0$. The other signs have their corresponding archimedean tests. Symbol statements use smooth dyadic cutoffs on the stationary range; $mH=O(1)$ is treated as a bounded-parameter integral.

## A saddle uniform at small $m/T^2$

Set $\delta=h/c$, $y'=y+\delta$, $X=\pi m\delta/4$. The phase after absorbing the exact central character is
\[
 e(-M/y+M/y' -m(y+y')/8).
\]
Changing the $c$ test to Kuznetsov's $dX/X$ leaves, up to absolute constants, the measure $h^{-1}d\delta\,dy/\sqrt{yy'}$; the product cutoff becomes $V(h/(T^4\delta))$. This follows since the modulus coefficient supplies $1/c$ on top of the Kuznetsov factor $1/c$ and $dX/X=d\delta/\delta$. For a fixed bad part the extra $\sqrt b$ remains external.

At positive indices the nonholomorphic half-integral weight transform uses a $t$-dependent linear combination of $J_{2it}(X)$ and $J_{-2it}(X)$. In either case the Hankel integrals give elementary oscillatory kernels $\exp(\pm iX\cosh v)\exp(\pm2itv)$ with scalar factors independent of $X$. This follows by the boundary value of the $K_\nu$ integral and the Hankel connection. The following evaluation keeps these scalar factors separate. See Blomer–Corbett, Section 5.2, and DLMF 10.27.8, 10.32.9.

For the plus sign in $iX\cosh v$, the rational phase in $e(\cdot)$ splits as
\[
 -M/y-(m/4)\cosh^2(v/2)y
 +M/y'+(m/4)\sinh^2(v/2)y'.
\]
For $v>0$ its saddle occurs at $y=2R/(\sqrt m\cosh(v/2))$ and $y'=2R/(\sqrt m\sinh(v/2))$. The action is exactly $-R\sqrt m e^{-v/2}$. The other sign of $iX\cosh v$ has no $(y,\delta)$ saddle for $y'>y>0$.

Write $\mu=m/T^2,\ \Lambda=mH,\ Y=y/H,\ Z=\delta/(H\mu),\ \zeta=\mu e^v$. On the stationary range $Y,Z,\zeta$ are bounded above and below by positive constants, even when $\mu\to0$. The phase divided by $\Lambda$ is
\[
 -\frac{Z}{Y(Y+\mu Z)}-\frac{2Y+\mu Z}{8}+\frac{Z}{16}(\zeta+\mu^2/\zeta).
\]
The Hessian determinant in $(Y,Z)$ is exactly $-4/[Y^3(Y+\mu Z)^3]$. All its derivatives on this range are bounded, and the determinant stays separated from zero. The two-dimensional stationary expansion is uniform in $\mu$, giving a factor $\Lambda^{-1}$ and the action above. Away from the saddle integrate by parts in $(Y,Z)$; for large dyadic $\zeta$ the $Z$ derivative supplies extra decay. When $\zeta$ is small there are $O(\log(2+1/\mu))$ intervals. Near $v=0$ the stationary $y'$ would be outside the support.

For $t>0$ the surviving branch at $v>0$ is
\[
 \exp(-2\pi i R\sqrt m e^{-v/2}-2itv).
\]
Its critical point satisfies $e^{-v/2}=2t/(\pi R\sqrt m)$ and $t\asymp mH$. Its second phase derivative is $-t$ and its value is
\[
 m^{-2it}\exp\!\left(4it\left[\log\!\frac{2t}{\pi R}-1\right]\right).
\]
The $v<0$ version follows on reversing the integration variable. In $v-\log(1/\mu)$ the normalized phase has bounded derivatives and curvature separated from zero, giving the factor $\Lambda^{-1/2}$. The smooth principal amplitude before external Kuznetsov constants has size
\[
 (H\mu/h)\Lambda^{-3/2}=1/(hT^2\sqrt{mH}).
\]
After extracting the phase, each stationary expansion term is a symbol in $m/U,h/K,t/(UH)$ on dyadic blocks. Logarithmic derivatives are bounded at the indicated scale by the nondegenerate critical point formulas above. Cutoffs in $Z$ and $c$, including $V(h/(T^4\delta))$, have the same bounded derivatives. A holomorphic kernel has a different order of Bessel function and is treated separately.

## Entire $h$ blocks in a verified scalar Shimura component

Consider a half-integral weight Hecke–Maaß eigenform in the level-four plus-space with the unramified square-coefficient formula. Write $A(n)=\sqrt{|n|}\rho(n)$ in Whittaker normalization. Fix a compatible sign and write the allowed absolute indices as $|D|s^2$, $D$ fundamental. One may retain just the odd indices if only using the formula at odd places. Let $\lambda$ be the normalized Hecke coefficients of the Shimura lift, of spectral parameter $2t$. Then
\[
 A(|D|s^2)=A(|D|)\sum_{d\mid s}\mu(d)\chi_D(d)d^{-1/2}\lambda(s/d).
\]
The convention for the selected sign is absorbed in $D$. See Blomer–Corbett, equation (3.10), and Andersen–Duke, Section 6. Set
\[
 \mathcal B_f(K)=\sup_{1\le Y\le 2K}Y^{-1}\sum_{|D|\le Y}|A(|D|)|^2.
\]
For smooth $w$ supported in $[1,2]^2$ with bounded derivatives,
\[
 \left|\sum_{h}\frac{A(h)}h
       \sum_m\overline{A(m^2h)}m^{-2it}w(h/K,m/U)\right|
 \ll_{\epsilon,w}\mathcal B_f(K) U^{1/2+\epsilon}
       (\mathfrak q(1+|t|))^{1/4+\epsilon}.
\]
All supported discriminant indices $h$ in this component are included. A restriction to odd good variables may be imposed throughout. The finite conductor $\mathfrak q$ of the integral-weight lift equals 1 in the full-level lift above. A fixed Dirichlet twist in $m$ uses the conductor of the twisted lift. A restriction such as odd $m$ is handled by a fixed Euler factor. At other levels one must check the square formula and Fourier-component normalization.

For the proof put $h=|D|s^2$. The bound $|\lambda(l)|\ll_\epsilon l^{\theta+\epsilon}$ with any admissible $\theta<1/2$ gives $|A(h)|\ll_\epsilon |A(|D|)|s^{\theta+\epsilon}$. In the formula for $A(|D|(sm)^2)$ split the squarefree divisor as $d=d_1d_2$ with $d_1\mid s$, $(d_2,s)=1$, $d_2\mid m$. Write $m=d_2 r$. The inverted Hecke relation is
\[
 \lambda((s/d_1)r)=\sum_{v\mid(s/d_1,r)}\mu(v)\lambda(s/(d_1v))\lambda(r/v).
\]
At $d_2,v$ fixed the surviving $q=r/v$ range has length $P=U/(d_2v)$. Mellin inversion of the smooth weight and convexity give
\[
 \left|\sum_q\lambda(q)q^{-2it}w_1(q/P)\right|
 \ll_{\epsilon,w_1} P^{1/2+\epsilon}
     [\mathfrak q(1+|t|)]^{1/4+\epsilon}.
\]
Indeed the infinite conductor at height $2t+\tau$ of a lift with spectral parameter $2t$ is $\ll (1+|t|)(1+|\tau|)^2$. The smooth Mellin transform decays rapidly in $\tau$. Complex conjugation of the coefficients only replaces the representation by its contragredient. The coefficients $d_2^{-1/2}$ and $P^{1/2}$ leave a harmonic $d_2$ sum. The remaining Hecke coefficient and the divisor sums $d_1,v\mid s$ cost $O_\epsilon(s^{\theta+\epsilon})$. Finally
\[
 K^{-1}\sum_{s\le\sqrt{2K}}s^{2\theta+\epsilon}
   \sum_{|D|\le 2K/s^2}|A(|D|)|^2
 \ll_\epsilon \mathcal B_f(K)
\]
since $2\theta<1$. This proves the full smooth determinant-block estimate. At $|t|\asymp UH$ it saves a factor $(U/H)^{1/4}$ against a size-$U$ benchmark for $U>H$, up to conductor and epsilon powers. The norm $\mathcal B_f(K)$ and the spectral multiplicity must still be controlled in the sum over forms.

## The functional-equation frequency

For the untwisted good $m$ sum, the functional equation at $s+2it$ uses one large archimedean factor $\Gamma_{\mathbb R}(s+4it)$ and one bounded-parameter factor $\Gamma_{\mathbb R}(s)$, up to parity. Stirling in the first ratio supplies, for bounded Mellin ordinate, the phase $\exp(-4it[\log(2t/\pi)-1])$. Multiplication by the saddle phase leaves $R^{-4it}$. At finite conductor one, the dual coefficients carry $n^{2it}$ and their natural length is $(1+|t|)/U\asymp H$. For the subsum $m=d_2v q$, replace $U$ by $U/(d_2v)$ and retain $(d_2v)^{-2it}$. Finite conductor contributes its usual phase and dilation.

The unit-conductor, unit-divisor case would thus encounter $(n/R^2)^{2it}$ in a subsequent spectral average. A Hecke–Selberg hyperbolic term for the lift at parameter $2t$, trace $a$, and determinant $n$ has length $2\operatorname{arccosh}(|a|/(2\sqrt n))$. Equating it to $\log(R^2/n)$ gives the center $|a|=R+n/R$. With spectral bandwidth $UH$, the trace window there is $O(R/(UH))=O(T/U)$ for $n\asymp H\ll R^2$. This is the geometry of a proposed second trace formula. Replacing the determinant block by a scalar Hecke trace requires uniform Rankin–Selberg estimates. The geometric phases alone cannot bound an individual discrete spectral sum.

Sources: [Blomer–Corbett](https://doi.org/10.1007/s00208-021-02268-6), [Andersen–Duke](https://msp.org/ant/2020/14-6/ant-v14-n6-p06-s.pdf), [DLMF 10.27](https://dlmf.nist.gov/10.27), [DLMF 10.32](https://dlmf.nist.gov/10.32).

## Absence of a holomorphic stationary point

For a holomorphic weight $\ell>1$, write $\nu=\ell-1$ and use Schläfli's real-integral formula for $J_\nu(X)$. Oscillatory components of this formula are $\exp(\pm iX\sin\theta)$, times $\exp(\pm i\nu\theta)$. At fixed $y$ the derivative in $\delta$ of the full $e(\cdot)$ phase is
\[
 -\frac{M}{(y+\delta)^2}-\frac m8\pm\frac m8\sin\theta
 \ \le\ -\frac{M}{(y+\delta)^2}.
\]
Hence in $Z=\delta/(H\mu)$ the phase derivative has magnitude $\gg mH$. All higher normalized phase derivatives are bounded. Repeated integration by parts gives $O_A((1+mH)^{-A})$ in the archimedean integral after removing its volume factor $H\mu/h$, uniformly in $\theta$ and $\nu$. The remaining Schläfli term is a Laplace integral with weight $\exp(-\nu u-X\sinh u)$. On a fixed dyadic $Z$ interval all scaled derivatives of this weight are bounded by constants times $\exp(-\nu u-X\sinh u/2)$, and integration in $u$ costs at most $1/\nu$. The half-integral holomorphic weights $\ell>1$ have $\nu\ge1/2$. For $\nu$ larger than a sufficiently large multiple of $\max(1,X)$, the Bessel series additionally yields exponential decay in $\nu$. These estimates give uniform absence of holomorphic saddles. The isolated order $-1/2$, if separately present, has the explicit kernel $(2/(\pi X))^{1/2}\cos X$ and the same derivative bound, with an extra amplitude $O(X^{-1/2})$. See [DLMF 10.9](https://dlmf.nist.gov/10.9).

## Summing the scalar plus-space cuspidal family on a power-sized range

Work in the preceding level-four positive-index weight $1/2$ model. For $L\ge 2$ the diagonal spectral estimate of Andersen–Duke, Theorem 4.1, and the classical Weil bound give
\[
 \sum_{t_j\asymp L}\frac{L^{1/2}}{\cosh(\pi t_j)}|A_j(n)|^2
 \ll_\epsilon (Ln)^\epsilon(L^2+\sqrt n).
\]
Indeed one can take $\beta=1/2+\eta$ in their (4-1): summing the Weil factor $(c,n)^{1/2}\tau(c)\sqrt c$ divided by $c^{1+\beta}$ costs $O_\eta(n^\eta)$ by expanding the gcd. The plus family is a subset of a complete orthonormal basis. Majorize each supremum in $\mathcal B_j(K)$ by a sum of $O(\log(2K))$ dyadic running averages and apply this inequality one fundamental index at a time. The resulting bound is $O_\epsilon((LK)^\epsilon(L^2+\sqrt K))$ for the weighted sum of $\mathcal B_j(K)$.

The real-parameter Kuznetsov prefactor, after inserting the Hankel integral in Blomer (2.9), is $O(L^{1/2})$ for weight $1/2$, by Stirling; this is precisely the weight in the estimate just used. Combine the full Hecke block with the normalized stationary amplitude. For $L\asymp UH$ the total over all the selected cusp forms and both complete dyadic arithmetic ranges is
\[
 \ll_\epsilon R^\epsilon
 \frac{U^{1/2}}{T^2 L^{1/4}}(L^2+\sqrt K)
 \ll_\epsilon R^\epsilon
 \left(\frac{U^{9/4}H^{7/4}}{T^2}
        +\frac{U^{3/4}H^{1/4}}{T}\right).
\]
The second inequality uses $K\ll T^2 L$, which is the full determinant range from $c\ll T^4$. Thus $U^9H^7\le T^8$ is sufficient for a conjectural-size scalar plus-space cusp block, uniformly throughout its determinant range. This is a theorem about the fixed component; transferring it to all finite congruence pieces and the continuous spectrum is a separate problem.

Sources: [Andersen–Duke, Theorem 4.1](https://msp.org/ant/2020/14-6/ant-v14-n6-p06-s.pdf), [Blomer, formula (2.9)](https://arxiv.org/pdf/0803.4301).

## The exactly signed Rankin–Selberg residue of the entire determinant average

Here is an alternative to the fundamental-index expansion for the main pole. Let $f,g$ be cuspidal Maaß forms of identical half-integral weight $\kappa$, multiplier and real spectral parameter $t$ in a scalar congruence group. Fix an integer $m\ge1$. Work in a common finite-index congruence subgroup $\Gamma'$ of cusp width one at infinity on which $f(z)$ and $g(m^2 z)$ have the same multiplier. Such a subgroup exists for the standard scalar theta multiplier and finite-order congruence character at infinity; one may use an appropriate $\Gamma_1$ subgroup. Write $A_f(n)=\sqrt{|n|}\rho_f(n)$ in the Whittaker normalization. Define
\[
 D_\pm(s)=\sum_{h\ge1} A_f(\pm m^2h)\overline{A_g(\pm h)}h^{-s}.
\]
Put $a=\kappa/2$, $W_\pm(Y)=W_{\pm a,it}(Y)$,
\[
 I_\pm=\int_0^\infty W_\pm(Y)^2\,dY/Y,\quad
 K_\pm=\int_0^\infty W_\pm(Y)^2\,dY,\quad
 J_\pm=aI_\pm\mp K_\pm/2,\quad
 \mathfrak D=(I_+K_-+I_-K_+)/2>0.
\]
Then the two signed Dirichlet series extend meromorphically to a neighborhood of one with at most a simple pole there, and
\[
 \operatorname {Res}_{s=1}D_+(s)= m\,\frac{J_-}{\mathfrak D}
   \frac{\langle f,g(m^2\cdot)\rangle_{\Gamma'}}{\operatorname{vol}(\Gamma'\backslash\mathbb H)},
 \qquad
 \operatorname {Res}_{s=1}D_-(s)=-m\,\frac{J_+}{\mathfrak D}
   \frac{\langle f,g(m^2\cdot)\rangle_{\Gamma'}}{\operatorname{vol}(\Gamma'\backslash\mathbb H)} .
\]

Unfold the integral of $f(z)\overline{g(m^2z)}$ times the weight-zero Eisenstein series at infinity. Its residue is the normalized inner product displayed above. The unfolded series has the common prefactor $(4\pi m^2)^{1-s}/m$ and coefficient integrals $\int W_\pm(Y)^2Y^{s-2}dY$. Next use the raising operator $R_\kappa=iy\partial_x+y\partial_y+a$ on $f$ and pair the weight-two product with the Eisenstein series of weight minus two. The latter is regular at one: it is a scalar multiple, regular there, of the corresponding lowering of the weight-zero Eisenstein series, whose constant residue is annihilated. The new integrals at one are
\[
 \int_0^\infty (YW_\pm'(Y)\mp YW_\pm(Y)/2+aW_\pm(Y))W_\pm(Y)\,dY/Y=J_\pm.
\]
The derivative term integrates to zero by the endpoint behavior of the Whittaker function. Both pairs of integrals are holomorphic near one. Their determinant at one is $\mathfrak D$, so one can invert the two equations before taking residues. This separates the positive and negative indices without assuming equality of their coefficients.

For unramified $m=p$ prime, the multiple of $g(p^2z)$ in the normalized inner product is the matrix coefficient of the primitive spherical double coset. In the standard normalization $T(p^2)=p^{-1}$ times its $p^2+p$ translates, with the canonical theta lifts. Averaging translates against an invariant $f$ at the base level shows that the normalized inner product is $\lambda(p)/(p+1)$ times the base one when $g$ is a $T(p^2)$ eigenform of real eigenvalue $\lambda(p)$ and trivial nebentypus. This gives a main residue proportional to $p\lambda(p)/(p+1)$, and explains why the formal second-trace model contains an integral-weight Hecke eigenvalue. The signed-residue calculation does not supply the uniform bound on the remaining vertical integral.
