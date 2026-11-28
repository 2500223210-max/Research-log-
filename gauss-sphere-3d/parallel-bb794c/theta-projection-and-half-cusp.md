# Adjoint theta projection at the point and the half cusp

Use the unitary weight \(-1\) convention, \(Q=t^2-x^2-y^2-z^2\), and Petersson inner products linear in the first argument. Write \(Y=\Gamma_0(4)\backslash\mathbb H\) with character \(\chi=\chi_{-4}\), and \(M=\Gamma^+\backslash\mathbb H^3\) with unnormalized invariant hyperbolic volume. The scalar kernel is
\[
 \Theta(z,P)=y\sum_X e(Q(X)x)\exp[-2\pi y(2[X,P]^2-Q(X))],
 \qquad \Theta(z,I)=y\theta(z)\overline{\theta(z)}^3 .
\]
The sum runs over the entire integral Lorentz lattice, \([X,P]\) denotes the associated bilinear scalar product normalized by \([X,X]=Q(X)\), and \(P\) is the positive unit-time vector. Taking complex conjugates gives the opposite weight and exchanges the index signs.

For a Bianchi cusp eigenfunction \(u\) and a classical scalar cusp eigenfunction \(f\), define
\[
 F_u(z)=\int_M\Theta(z,P)\overline{u(P)}\,dP,\qquad
 G_f(P)=\int_Y\Theta(z,P)\overline{f(z)}\,d\mu(z).
\]
At every real spectral parameter \(r>0\), choose orthonormal bases for the entire corresponding cuspidal eigenspaces on both quotients, writing \(1+\rho_u^2\) and \(1/4+r_f^2\) for their eigenvalues. If \(c_f(+d)\) is the unscaled Whittaker coefficient at the positive index, then
\[
 \boxed{\quad
 \sum_{\rho_u=2r}u(I)\overline{P_d(u)}
  =\frac{2d}{\sqrt\pi}
       \sum_{r_f=r}c_f(+d)
       \left\langle y\theta(z)\overline{\theta(z)}^3,f\right\rangle_Y .
 \quad}                                                            \tag{1}
\]
The scalar product on the right is absolutely convergent against each cusp form, including at the other cusps. Formula (1) sums all multiplicities; no individual transfer norm or Rallis formula enters. The plane analogue has factor \(4\sqrt\pi d\) and negative coefficient, from the signed packet formula. It uses convergent periods of cuspidal functions.

## Differential identity, cusp limits and adjunction

With \(q=Q(X),s=[X,P],\alpha=2\pi y\), the hyperbolic nonnegative Laplacian on a function of \(s\) equals \(-(s^2-q)\partial_s^2-3s\partial_s\). On each individual summand of \(\Theta\), it acts by the multiplier
\[
             4\alpha(4s^2-q)-16\alpha^2s^2(s^2-q).
\]
This is exactly four times the multiplier of \(\Delta_{-1}=-y^2(\partial_x^2+\partial_y^2)-iy\partial_x\). Locally uniform differentiated Gaussian convergence proves the same identity for the full kernel. Cuspidal decay permits integration by parts in either variable against its cusp eigenfunction.

Here is a direct check that \(G_f\) itself is cuspidal when \(r_f>0\). It suffices to work on the conjugate full Picard quotient and its single cusp, by the lattice identity in [the two-seed note](two-seed-hecke-packets.md). On this model use the transformed integral lattice with even diagonal and \(1+i\)-divisible complex off-diagonal:
\[
 B=\begin{pmatrix}a&b\\\bar b&c\end{pmatrix},\qquad
 q=(ac-|b|^2)/N,\qquad N=2 .
\]
The majorant at horizontal coordinate \(\zeta\) in a bounded cell and height \(h\) is, up to the choice of which diagonal is placed first,
\[
 \mathcal Q_P(B)=\frac1{2N}\left[
      a^2h^2+2|b-a\zeta|^2+
   h^{-2}\{c-2\Re(\bar\zeta b)+a|\zeta|^2\}^2\right].
\]
Split the classical modular fundamental domain into its six \(\mathrm{SL}_2(\mathbb Z)\)-copies and move each back to the standard fundamental domain, where \(y\ge\sqrt3/2\). Each theta slash is a fixed finite combination of translates of the lattice, and the corresponding scalar \(f\)-slash is rapidly decreasing as \(y\to\infty\). The same description gives polynomial bounds in \(h,y\) for the theta kernel and its fixed derivatives, sufficient for Fubini against cusp forms in both variables. Explicitly the displayed Gaussian separates successively in \(c,b,a\); each Gaussian sum is at most a constant times one plus the reciprocal of its width parameter, uniformly in the center.

In a translated lattice the nonzero \(a\)'s are bounded away from zero. Their full sum, with all its polynomial Gaussian multiplicities, decays faster than any power of \(h\) after integration against \(f\). At \(a=0\), Fourier summation in the one-dimensional \(c\)-coset produces a zero term
\[
  h\,C\sqrt y\sum_{b\in\mathcal B}e(-|b|^2\bar z/N)
\]
for a fixed lattice translate \(\mathcal B\) and constant \(C\), or a finite sum of this shape. The nonzero dual frequencies are exponentially damped by \(e^{-c_0h^2 k^2/y}\). On \(y\le h\) this gives arbitrary power savings, and on \(y>h\) polynomial theta bounds and the decay of the modular cusp form give the same. The horizontal coordinate has dropped out of the zero term. Equivalently \(H_0(z)=\lim_{h\to\infty}h^{-1}\Theta(z,P_h)\) on compact sets and with fixed derivatives. Therefore this global leading coefficient transforms by the correct scalar weight and character. Its local formulas show it has moderate growth at every modular cusp and \(\Delta_{-1}H_0=H_0/4\). Green's formula against \(f\), with vanishing cusp boundary terms, gives \(\langle H_0,f\rangle=0\) when \(r_f>0\). Hence \(G_f(P_h)\ll_{f,A} h^{-A}\), uniformly in the bounded horizontal cell. It is an eigenfunction of \(\Delta_M\) of eigenvalue \(4(1/4+r_f^2)\), and rapid decay forces its constant Fourier term at every Bianchi cusp to vanish (the corresponding ordinary differential equation has only powers, or powers times logarithms at a repeated root). Thus it lies in the discrete cusp space. The full-level cusp argument applies without change to its pullback to the smaller quotient.

For the forward lift \(F_u\), classical transformations give the same Gaussian for finitely many lattice components, and the modular constant terms consist precisely of the zero vector and nonzero integral rational isotropic lines. The former pairs to zero with \(u\); rational isotropic lines unfold against the zero torus Fourier coefficient of \(u\), which vanishes. For clarity, in a cusp chart carrying such a line to its standard direction the majorant on that line is independent of the horizontal coordinate and depends only on height and the scalar multiple of the line. Unfolding is justified against the absolutely integrable cuspidal test and Gaussian bounds, or first with finite height and then by dominated convergence. Thus \(F_u\) is cuspidal on every classical modular cusp. It has parameter \(r_f=\rho_u/2\). The fixed-(d) coefficient identity under the present antilinear convention is \(c_{F_u}(+d)=\sqrt\pi\overline{P_d(u)}/(2d)\).

Fubini now gives \(\langle G_f,u\rangle_M=\langle F_u,f\rangle_Y\). The finite cuspidal expansion at the single eigenvalue gives \(G_f(I)=\sum_u u(I)\langle F_u,f\rangle\). Expand \(F_u\) on the other finite eigenspace and extract its \(+d\) coefficient to obtain (1). In particular neither the Bianchi Eisenstein resolution nor any regularized Fuchsian plane period enters this cuspidal identity. It does not replace the independently evaluated continuous contribution to the original counting kernel.

One may work from the start on \(\Gamma^*=w^{-1}\mathrm{PSL}_2(\mathbb Z[i])w\). For normalized pullbacks \(u_{\Gamma^+}=u_{\Gamma^*}/\sqrt3\), the finite-index orbital stabilizer sum gives \(P_d^{\Gamma^+}(u_{\Gamma^+})=\sqrt3P_d^{\Gamma^*}(u_{\Gamma^*})\). The two factors cancel in (1); the orthogonal complement contributes zero. After changing variable by \(w\), the basepoint is \(p=wI w^*/\sqrt2\), and the modular Fourier index remains \(d=\det B/2\), so the factor in (1) is still \(2d/\sqrt\pi\). This is also apparent directly from the invariance of the complete Gaussian kernel under the simultaneous change of quadratic lattice and point.

## Odd primes and the initial coefficient at the cusp one-half

Take \(\sigma=\left(\begin{smallmatrix}1&0\\2&1\end{smallmatrix}\right)\) and \(F=f|\sigma\). Then \(F(z+1)=-F(z)\), since the lower right entry of \(\sigma T_1\sigma^{-1}\) is three. Only frequencies \(\pm m/2\) for positive odd \(m\) occur. With the usual normalized \(T_p\), \(p\) odd, the exact transformed equation at this width-one cusp is
\[
 \lambda_f(p) F(z)=p^{-1/2}\left(
  \chi(p)F(pz)+\sum_{j=0}^{p-1}(-1)^j F((z+j)/p)\right).
\]
To check it write \(h_b=\left(\begin{smallmatrix}1&b\\0&p\end{smallmatrix}\right)\), \(h_\infty=\operatorname{diag}(p,1)\). If \(p\nmid1+2b\), take the representative \(0\le j<p\) with \(j\equiv b/(1+2b)\bmod p\). Then \(h_b\sigma=\gamma\sigma h_j\), \(\gamma\in\Gamma_0(4)\), with lower right entry \(1-2j\). The missing \(j=(p+1)/2\) comes from \(h_\infty\), with lower right entry \(-1\) and the prior coefficient \(\chi(p)\), giving \((-1)^j\). The exceptional \(b=(p-1)/2\) goes to \(h_\infty\) with lower right entry \(p\). The sum of roots of unity \(\sum_{j\bmod p}(-1)^j e(\pm mj/(2p))\) is exactly \(p\,1_{p\mid m}\) for odd \(m\). The usual prime-power recurrence therefore gives both signs:
\[
           \sqrt m\,c_F(\pm m/2)=\lambda_f(m)c_F(\pm1/2).
\]

Even the initial coefficient can be expressed in terms of the Fricke cusp. With \(T:z\mapsto z+1/2\), \(D:z\mapsto2z\), \(W=W_4\), the matrix identities are \(TWT=2\sigma\) and \(DW=2WD^{-1}\). Positive scalar multiples act identically in the unitary slash convention. Since \(U_2 f=\lambda_2 f\), one has \(f|T=\sqrt2\lambda_2 f|D-f\), whence
\[
 f|\sigma(z)=\sqrt2\lambda_2(f|W)((z+1/2)/2)-(f|W)(z+1/2).
\]
Consequently for odd \(m\)
\[
 c_{f|\sigma}(\pm m/2)
     =\sqrt2\lambda_2 e(\pm m/4)c_{f|W}(\pm m),\qquad
 c_{f|\sigma}(-1/2)=-i\sqrt2\lambda_2 c_{f|W}(-1).
\]
The \(e(-m/4)=-i\chi(m)\) factor cancels the Fricke eigenvalue twist at odd indices. The integer-frequency terms in the same identity cancel since \(\lambda_2\overline{\lambda_2}=1\). This describes both the shifted support and the exact local factors needed to unfold at one-half.

### The Fricke phase from the four \(U_2^2\) cosets

The two comparisons can be made completely local at every odd signed frequency. For any odd nonzero integer \(n\), with \(c_f(n)\) the coefficient on its actual sign,
\[
 c_{f|W_4}(n)=-i\chi(n)\lambda_2^{-2}c_f(n),\qquad
 c_{f|\sigma}(n/2)=\sqrt2\,\lambda_2^{-1}c_f(n).                   \tag{2}
\]
The inverses are unit-modulus numbers by the elementary isometry proof in the two-seed note. Indeed the four matrices \(h_a=\left(\begin{smallmatrix}1&a\\0&4\end{smallmatrix}\right)\) represent \(2U_2^2\) as a sum in the unitary slash convention. For odd \(a\), choose \(d\equiv a^{-1}\pmod4\), so
\[
 \tfrac14 h_a W_4=
 \begin{pmatrix}a&(ad-1)/4\\4&d\end{pmatrix}
 \begin{pmatrix}1&-d/4\\0&1\end{pmatrix}.
\]
The first matrix acts by \(\chi(d)=\chi(a)\). The terms \(a=0,2\) are respectively \((f|W_4)(4z)\) and \((f|\sigma)(4z-1/2)\), which have only even integral frequencies; the latter uses the half-integral support just proved. Therefore the odd \(n\) coefficient of \(\lambda_2^2 f|W_4\) is \(\tfrac12(e(-n/4)-e(-3n/4))c_f(n)=-i\chi(n)c_f(n)\). The previously derived half-cusp identity and \(e(n/4)=i\chi(n)\) give the second formula in (2). In particular for negative odd \(-m\) the Fricke multiplier is \(+i\chi(m)\lambda_2^{-2}\), while the half-cusp multiplier is the same \(\sqrt2\lambda_2^{-1}\) on both signs.

## The combined prime-two multiplier and a single Hecke packet bound

Use the three-cusp Gaussian expansion of \(E=\sqrt y|\theta|^2\) with common Mellin multiplier \((4/\pi)^s\Gamma(s)\zeta(2s)\) for the infinite and Fricke cusps and the additional factor \(2^{1-2s}-1\) for the half cusp. A possible constant term pairs to zero since \(\sqrt y\,\overline{\theta^2}\) has weight \(-1\) eigenvalue \(1/4\). Let \(z_2=\lambda_f(2)\), \(x=2^{-s}\), and use negative Fourier coefficients because the second factor of the weight \(-1\) special-point kernel is antiholomorphic. On the odd integers, with \(r_2=4(1*\chi)\),
\[
 \sum_{m\ {m odd}}r_2(m)\overline{\lambda_f(m)}m^{-s}
  =4\frac{L^{(2)}(s,f)L^{(2)}(s,\widetilde f)}
                {\zeta^{(2)}(2s)} .
\]
This follows from the unramified Hecke Euler factors; the contragredient is the \(\chi\)-twist. The three multipliers to be applied to this *same odd series* are, respectively,
\[
 \frac1{1-\bar z_2x},\qquad \frac{z_2^2}{1-z_2x},\qquad
                     \frac{z_2(2x^2-1)}{x}. 
\]
At the Fricke cusp the odd \(\chi(m)\) in (2) is one on the support of \(r_2(m)\), and the Fricke factor of the nonholomorphic weight \(-1\) version of \(\theta^2\) is \(+i\). At the half cusp, (2) applied to both the weight-one Eisenstein coefficient and the cusp coefficient gives the factor \(2^s z_2\), including the Mellin change from frequency \(m\) to \(m/2\). For the theta-square row this can also be checked directly using its periodic Fourier series and the identical slash calculation, since the constant Fourier term does not enter the cusp projection.

With \(h=z_2+\bar z_2\) their sum is
\[
 \frac{z_2(1-x^2)(-1+2hx-2x^2)}
                  {x(1-z_2x)(1-\bar z_2x)} .
\]
Multiplying by \(\zeta(2s)/\zeta^{(2)}(2s)\) and restoring both missing standard local Euler factors gives exactly
\[
                  M_f(s)=z_2\{2h-2^s-2^{1-s}\}.                   \tag{3}
\]
It is invariant under \(s\mapsto1-s\). At the central line its nonconstant part is \(-2\sqrt2\,z_2\cos(\Im(s)\log2)\).

In these Mellin normalizations the full unfolded formula is
\[
 G_f(I)=8\sqrt\pi\,\overline{c_f(-1)}
 \int_{(\sigma)}\pi^{-2s}\Gamma(s+ir)\Gamma(s-ir)
           L(s,f)L(s,\widetilde f)M_f(s)\,\frac{ds}{2\pi i},
                   \qquad \sigma>1.                                \tag{4}
\]
Indeed the remaining archimedean integral of the negative-frequency Whittaker row is \((4\pi n)^{1/2-s}\Gamma(s+ir)\Gamma(s-ir)/\Gamma(s)\). The factor four from \(r_2\), the constant \((4\pi)^{1/2}\) and the given Gaussian Mellin multiplier give exactly (4). In standard conductor-four completed \(L\)-functions the product \(\Lambda(s,f)\Lambda(s,\widetilde f)\) equals \(4\pi^{-2s}\Gamma(s+ir)\Gamma(s-ir)L(s,f)L(s,\widetilde f)\), by duplication of the two opposite parity archimedean gamma factors in each column. Thus the constant with this product is \(2\sqrt\pi\). A common overall factor multiplying all three Gaussian Mellin kernels would multiply (4) by that same constant.

There is an unconditional individual Hecke-packet consequence of (4). First take \(\|f\|_Y=1\) and \(D_f(s)=\sum_n|\lambda_f(n)|^2n^{-s}\). Unfolding \(|f|^2\) against the infinite cusp Eisenstein series at its residue and using \(\mathrm{vol}(Y)=2\pi\) gives
\[
 |c_f(1)c_f(-1)|=\frac{\sinh(\pi r)}{2\pi^2\operatorname{Res}_{s=1}D_f(s)}.
                                                                    \tag{5}
\]
Here reflection gives \(|c_f(-1)|=|c_f(1)|/r\). The sum of the two archimedean norm integrals after taking out \(|c_f(1)c_f(-1)|\) is
\[
 \int_0^\infty (r|W_{-1/2,ir}(y)|^2+r^{-1}|W_{1/2,ir}(y)|^2)\frac{dy}y
 =\frac4{\pi r}\int_0^\infty x|K_{1/2+ir}(x)|^2\,dx
 =\frac{\pi}{\sinh\pi r}.
\]
The last step is the ordinary Mellin integral of a product of two \(K\)-Bessel functions. The positive Rankin–Selberg residue is \(\gg_\epsilon(1+r)^{-\epsilon}\) by the adjoint lower bound of [Hoffstein and Lockhart, Theorem 0.2 and the following nonzero-weight remark](https://www.math.columbia.edu/~goldfeld/CoeffMaassForms.pdf); omitting the fixed prime two costs an absolute factor.

Shift (4) to \(\sigma=1/2\). The gamma product is bounded by a constant times \(e^{-\pi\max(r,|\Im s|)}\), exactly by the hyperbolic-cosine formula, and (3) is bounded there. For \(r\ge2\) the ordinary vertical mean value satisfies
\[
 \int_{-2r}^{2r}|L(1/2+iv,f)|^2\,dv\ll_\epsilon r^{1+\epsilon}
\]
uniformly in such fixed-level newforms. In detail the approximate functional equation has conductor \(\ll (1+|v-r|)(1+|v+r|)\ll r^2\); both sums may be truncated to \(n\le r^{1+\eta}\), with arbitrarily small power tail, using a Gaussian Mellin kernel. To apply the Dirichlet polynomial mean-value theorem to the varying weights, use their Mellin representations on \(\Re w=1/\log r\) after truncating. The gamma ratios on this line are \(O((1+|\Im w|)^C e^{C|\Im w|})\) uniformly throughout the range, absorbed by the Gaussian; the dual functional-equation factor is of modulus one. Minkowski and the mean-value theorem then cost \(O(r^{1+\eta}\sum_{n\le r^{1+\eta}} |\lambda_f(n)|^2/n)\), up to logarithms. The last sum is \(O_\epsilon(r^\epsilon)\) by positivity and the conductor-to-an-arbitrary-power bound at \(1+\epsilon\) for the Rankin–Selberg function; see [Xiannan Li, Upper bounds on L-functions at the edge of the critical strip](https://arxiv.org/abs/0904.0850). Take \(\eta\) sufficiently small. The same bound holds for \(\widetilde f\); outside \([-2r,2r]\) exponential decay absorbs polynomial convexity bounds. Applying Cauchy in \(v\), (4) and (5) give
\[
                  |c_f(1)G_f(I)|\ll_\epsilon(1+r)^{1+\epsilon}.
\]
The two-seed argument shows that any fixed active packet of split-prime Hecke parameters uses at most the two classical newform lines \(f,Cf\); distinct such packets have disjoint sets of classical newform lines. Projecting (1) onto that Hecke packet by this exact decomposition, and taking \(d=1\), yields
\[
 \sum_{u\ {m in\ one\ joint\ packet}} |u(I)|^2\ll_\epsilon (1+r)^{1+\epsilon}.
\]
This applies to orthonormal bases and includes any Bianchi multiplicity at the same parameter and split Hecke system. For general odd \(d\), the same identity gives the bound \(O_\epsilon(\sqrt d\,|\lambda_f(d)|(1+r)^{1+\epsilon})\) for the packet's mixed correlation. Controlling the signed sum across many such packets with the oscillatory trace multipliers is a further problem.
