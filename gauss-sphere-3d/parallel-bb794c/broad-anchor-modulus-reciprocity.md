# The full Gaussian transform at a broad time anchor

Use the [broad anchor](wide-anchor-sphere.md). Put \(Y=\lfloor X\rfloor+1/2,\ R=\sqrt Y\), \(W\in C_c^\infty((\alpha,\beta))\) with \(2<\alpha<\beta\), \(\int W=1\), and \(Z_R=R^{-1}\sum_a W(a/R)\). Choose a smooth mass-one \(\eta\) supported in \((-\delta,\delta)\), \(0<\delta<1/2\), and let \(P_Y(x)=\int\eta(z)\mathbf1_{x\le Y+z}\,dz\). At all nonnegative integer \(x\), this equals the original sharp ball indicator.

Normalize a geometric row with its actual \(1/c\), the factor \(W(s/R)/(RZ_R)\), and \(J_0\) rather than half its value. Include the full original Gaussian plane in each row. The sum of these uncut rows is then \(iN(X)/(2\pi)\), by formula (2) of [the single-unit calculation](single-numerator-reciprocity.md) and all numerators at fixed \(Q=gc\). The actual positive-index rows require the explicitly separate original origins at infinity and zero. This normalization concerns the geometric rows, not a termwise identification of automorphic continuous spectra.

For one row write the arithmetic coefficient as \(\zeta e(-Ad/c+\gamma n)\). The following table gives its precise meaning, including the factor from the conjugate of the binary theta coefficient. Write \(n=|v|^2,\ v\in(\mathbb Z+\sigma)^2\); the seed is \(e(\sigma g)\).

| cusp | \(c,A\) | \(\gamma\) | \(\zeta\) | \(\sigma\) |
|---|---|---|---|---|
| infinity | \(4\mid c,\ A\) unit | \(\bar A/c\) | \(\chi_4(A)\) | 0 |
| zero | \(c=2q,\ q\) odd, \(A=2b,\ (b,q)=1\) | \(\overline{4b}/q\) | \(i\chi_4(q)\) | 0 |
| one-half | \(c=2q,\ A\) unit, \(Ah\equiv1\bmod c\) | \(h/c\) | \(\chi_4(h)\) | \(1/2\) |

At \(q=1\) the zero row uses \(b=\gamma=0\). At the half cusp the combination of the last two factors is independent of the lift of \(h\). Only \(Q\ll R\) occurs before the \(g\)-transform: the cone and ball require \(|s-Q/2|\le R+O(1/R)\).

## Separation of physical time and radius

For fixed \(s,d>0\), set \(S=\sqrt{s^2-d}\) when it exists. Fourier transforming in \(g\), using \(Q-2s\) as axial variable of the two-sphere of radius \(2S\), gives
\[
 \sum_g e(\sigma g)\mathbf1_{4sQ-Q^2-4d>0}
 J_0\left(\frac{2\pi\sqrt n}{c}\sqrt{4sQ-Q^2-4d}\right)
 =\frac1\pi\sum_{k\in\mathbb Z+\sigma}e(-2sk/c)
 \frac{\sin(4\pi S\sqrt{n+k^2}/c)}{\sqrt{n+k^2}}.               \tag{1}
\]
The elementary identity behind this is \(\int_{-a}^a J_0(2\pi u\sqrt{a^2-z^2})e(-wz)\,dz=\sin(2\pi a\sqrt{u^2+w^2})/(\pi\sqrt{u^2+w^2})\), by the Fourier transform of sphere area. Extend the input by zero outside its cone. It has only positive \(g\) because \(d>0\), and the equality at a cone endpoint has the symmetric Fourier convention before integration. Apply (1) as a distribution paired with the smooth \(s\)-test.

Put \(m=n+k^2\). Poisson summation in integer \(d\) now separates the two physical variables by changing \(x=s^2-d\); \(d\ge1\) is automatic from \(x\le Y+\delta\) on the time support. For \(m>0\), the result for this unit is
\[
 \frac{\zeta}{2\pi i c}\sum_{v,k}\frac{e(\gamma n)}{\sqrt m}
 \sum_{\ell\equiv A\ (c)} T_{\ell,k}
 \sum_{\epsilon=\pm1}\epsilon X^\epsilon_{\ell,m},                 \tag{2}
\]
where terms with \(m=0\) instead use the continuous sine quotient,
\[
 T_{\ell,k}=\frac1{RZ_R}\int_{\mathbb R} W(s/R)
             e\big(-(\ell s^2+2ks)/c\big)\,ds,\quad
 X^\epsilon_{\ell,m}=\int_0^\infty P_Y(x)
             e\big((\ell x+2\epsilon\sqrt{mx})/c\big)\,dx .
\]
The difference of the two \(x\)-integrands vanishes at zero. The formula can be obtained first at fixed \(n\), with smooth Fourier summation in \(g,d\); the last physical bounds below give arbitrarily rapid tails after the square-radius smoothing. The single \(m=0\) term equals the corresponding \(g\)-wave coefficient \(4S/c\). It occurs only at integer-lattice cusps. At \(\ell=0\), necessarily \(c=2,A=0\) at the zero cusp, \(T_{0,k}=\widehat W(2Rk/c)/Z_R\).

For \(\ell\ne0\) the exact Fresnel identity is
\[
 T_{\ell,k}=\frac{e(k^2/(\ell c)-\operatorname{sgn}(\ell)/8)}{RZ_R}
       \sqrt{\frac{c}{2|\ell|}}\,
  \int\widehat W(\xi)e\left(-\frac{k\xi}{\ell R}
                              +\frac{c\xi^2}{4\ell R^2}\right)\,d\xi .   \tag{3}
\]
Here \(c/(|\ell|R^2)\ll1/R\). For any fixed order the last integral is \(W(-k/(\ell R))\) plus the successive even derivatives multiplied by the corresponding Taylor coefficients of the quadratic exponential. The remainder after \(j\) terms is \(O_{j,A}((c/(|\ell|R^2))^j(1+|k|/(|\ell|R))^{-A})\), by Taylor's theorem with integration by parts in \(\xi\). Derivatives in the scaled variable \(k/(|\ell|R)\) have the same estimate, and a logarithmic derivative in \(c\) preserves its order. Thus on the stationary time support \(-k/(\ell R)\in[\alpha,\beta]\), in particular \(\sqrt m\ge |k|\ge\alpha|\ell|R\).

## Radial boundary and the reciprocal numerator

Write \(R_z=\sqrt{Y+z}\). The difference in (2) is exactly the \(\eta(z)\)-average of
\[
 2\int_{-R_z}^{R_z}u\,e\left((\ell u^2+2\sqrt m\,u)/c\right)\,du . \tag{4}
\]
Hence there are no lower-end terms at zero in any order. An interior stationary point would require \(\sqrt m\le|\ell|R_z\), incompatible with the preceding time support. The derivative in (4) is comparable with \(\sqrt m/c\). After rescaling \(u\) by \(R\), each further integration by parts gains \(O(c/(R\sqrt m))\ll1/(R|\ell|)\), uniformly with fixed differentiated symbols. The two first boundary terms in the integral *without* the factor 2 in (4) are
\[
 \frac{cR_z}{4\pi i}\sum_{\epsilon=\pm1}
 \frac{e((\ell R_z^2+2\epsilon R_z\sqrt m)/c)}
 {\sqrt m+\epsilon\ell R_z}.
\]
Combining (2)–(4), the leading term of a fixed \(\ell,k,v,\epsilon\), before the \(z\)-average, is
\[
 -\frac{\zeta\, e(-\operatorname{sgn}(\ell)/8)}{4\pi^2 R Z_R}
 \sqrt{\frac{c}{2|\ell|}}\,
 \frac{R_z W(-k/(\ell R))}{\sqrt m\,(\sqrt m+\epsilon\ell R_z)}
 e\left(\frac{(\sqrt m+\epsilon\ell R_z)^2}{\ell c}
              +\left(\gamma-\frac1{\ell c}\right)n\right).          \tag{5}
\]
All higher terms have the same oscillatory exponential and the stated derivative gains. At infinity \(\gamma-1/(\ell c)\) equals \(-\bar c/\ell\) modulo one, with signed denominator \(\ell\). At one-half retain the actual rational \(p/\ell,\ p=(h\ell-1)/c\), since \(n\) is half-integral; \(p\equiv-\bar c\bmod|\ell|\). At zero put \(\ell=2l,\ a=\overline{4b}\bmod q\). The residual coefficient is \(p/(4l)\) with \(p=(4la-1)/q\equiv-\bar q\bmod4|l|\), using the signed modulus in the exponential. This makes the residual arithmetic shift explicit at every cusp.

The \(z\)-derivative of the boundary phase is \((\ell+\epsilon\sqrt m/R_z)/c\), whose magnitude is comparable with \(\sqrt m/(c R)\) on the time support. Each integration by parts in \(z\) gains an inverse power of this parameter. The derivatives of the rational amplitudes are uniformly bounded in the rescaled coordinates since \(|\ell|R/\sqrt m\le1/\alpha\). In particular the effective ranges are \(\sqrt m\ll cR^{1+\eta}\), \(|\ell|\ll cR^\eta\), for arbitrary fixed \(\eta>0\) with arbitrarily small polynomial tails. There is rapid decay in the relative alias size \(|\ell|/c\); a unit-width smooth radius cutoff does not make the alias support exactly finite.

For estimates of the discarded time tail, if \(|k|/(|\ell|R)\) lies away from the support, (3) supplies arbitrary powers of \((|\ell|R^2/c)^{-1}\). When \(\sqrt m\le2\beta|\ell|R\) there are only polynomially many \(v,k\) for a given \(\ell,c\). When larger, the nonstationary radial argument already applies independently of \(k\), giving arbitrary decay once \(\sqrt m/(cR)\) is large. This justifies summable remainders after choosing enough fixed differentiations.

## What happens if all residual moduli are combined

The other order of Poisson isolates the precise tautological part. In (2) of the single-numerator calculation let \(F(s)=W(s/R)P_Y(|j|^2+(s-Q/2)^2)/(RZ_R)\). The determinant grid \(s_j=Q/4+(d+|j|^2)/Q\) is a translate of \(Q^{-1}\mathbb Z\) by an integer multiple of \(Q^{-1}\), because \(Q\) is even. Thus its weighted projection has
\[
 Q^{-1}\sum_d F(s_j)e(-Ks_j)=\sum_{h\in\mathbb Z}\widehat F(K+hQ).
\]
At fixed \(Q\) the numerators \(K=gA\) form a complete residue system. The physical Fourier integer is \(K+hQ=g(A+hc)=g\ell\), before the \(g\)-transform (1). Summing in \(Q=2H\) and putting \(s=H+z\) gives \(e(-(K+hQ)H)=1\). For each physical Fourier integer \(j_3\) the sum of the time factors over \(H\) is \(R^{-1}Z_R^{-1}\sum_H W((H+z)/R)=1+O_A(R^{-A})\), with all fixed derivatives. The support allows all integral \(H\), because \(|z|\le R+O(1/R)\) and \(s>\alpha R\). Therefore the corresponding physical wave is the ordinary axial transform of the ball,
\[
 \sum_{j\in\mathbb Z^2}\int P_Y(|j|^2+z^2)e(-j_3z)\,dz,
\]
up to the rapidly decreasing time aliases. The surviving signed-modulus question in (5) must keep a proper modulus/arithmetic combination to provide information beyond this identity.
