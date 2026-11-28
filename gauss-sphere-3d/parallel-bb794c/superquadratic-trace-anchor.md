# Smooth radial tests at arbitrarily long trace

Fix \(\delta>0,\ M>2+\delta\) and take \(R^{2+\delta}\le A\le R^M\). Let \(I\subset [R^2,(R+1)^2]\) be an integer interval. Its \(O(1)\) square arguments can be removed at a cost \(O_\epsilon(R^{1+\epsilon})\), since \(r_3(n)=\sum_{|b|\le\sqrt n}r_2(n-b^2)\ll_\epsilon n^{1/2+\epsilon}\). Write \(I'\) for the rest and \(d=a^2-h\), \(A<a<2A,\ h\in I'\). All implied constants may depend on \(M,\delta\).

Choose a real even \(\Phi\in C_c^\infty((-4/5,4/5))\) equal to one on a neighborhood of zero and an even, nonnegative, nonzero \(\eta\) supported in \(1/3<|u|<1/2\). For \(w\ge0\) put
\[
 k_{a,h}(w)=\frac{W(a/A)}{AZ_A}[\Phi(\sqrt A w)+b_{a,h}\eta(\sqrt A w)],
 \quad
 b_{a,h}=\frac{\sqrt h-d\int_0^\infty\Phi(\sqrt A w)\sinh^2w\,dw}
                  {d\int_0^\infty\eta(\sqrt A w)\sinh^2w\,dw} .
\tag{1}
\]
Here \(Z_A=A^{-1}\sum_aW(a/A)\). Both denominator and the size bound for the first integral times \(d\) have scale \(\sqrt A\), and \(b_{a,h}\) has bounded derivatives of every order in \(a/A,h/R^2\). The exact normalization is
\[
 \int_{\sqrt d}^\infty [\Phi+b_{a,h}\eta](\sqrt A\operatorname{arcosh}(s/\sqrt d))
 \sqrt{s^2-d}\,ds=\sqrt h .
\]
For sufficiently large \(R\), \(s\ge\sqrt d>a-1\) and all times on support satisfy
\(s=\sqrt d\cosh(u/\sqrt A)\le a+(2A)(\cosh(0.8/\sqrt A)-1)<a+1\).
The unique integral time is \(s=a\), and there \(\sqrt A w=O(R/\sqrt A)\) is in the plateau of \(\Phi\). The orbital lattice sum is exactly the sharp original shell. The constant spectrum is \(2\pi\sum_{h\in I'}\sqrt h+O(R\log A)\) by the same length-independent endpoint estimate for \(\sum_{d\le t}\mathfrak S(d)\) as in [the quadratic trace](quadratic-time-anchor.md). The interval after removing the square cases has \(O(1)\) components.

The sine integral stripped of the same external \(1/(\rho\sqrt d)\) factor is
\[
  \frac{\sqrt d}{\sqrt A}\int_0^\infty
 [\Phi(u)+b_{a,h}\eta(u)]\sinh(u/\sqrt A)
 \sin(\rho u/\sqrt A)\,du. \tag{2}
\]
Its amplitude is smooth and odd across the origin, with compact support and uniformly bounded derivatives. Thus one may cut at \(|\rho|\le A^{1/2}R^\epsilon\) to arbitrary polynomial accuracy, and no spectral length larger than \(\sqrt A\) is imposed by the small distance of the integral slice from the identity. For each fixed scalar form the sine divided by \(\rho\) and all its homogeneous \(a,h\) derivatives have size \(O_f(A^{-1/2})\); further moment adjustment is described below.

The continuous spectrum satisfies \(O_\epsilon(R^{1+\epsilon})\) here on Dirichlet GRH. Indeed (2) can first be integrated with respect to \(u\) on its fixed support, with a uniformly bounded amplitude. Then the two phases correspond to \(S_\pm=\sqrt d\exp(\pm u/\sqrt A)=a+O(\sqrt A)\), so the smoothed dyad of size \(T\) is controlled by the central kernel in [the divisor audit](quadratic-anchor-divisor-audit.md) with \(A\) in place of \(S\) and \(U=\min(T,\sqrt A)\). The same argument gives \(O_\epsilon(R^{1+\epsilon}T/U)\) from \(k^2\ne4n^2h\). The excluded equality would require square \(h\). Low spectral parameters use \(1/\sqrt A\) in place of \(1/R\) in the sine quotient. Terms with a large ratio of the reciprocal Dirichlet variables cost \(O(T(1+T)^{-B})\) in the smoothed kernel, whose total after normalizing the \(a\)-average is controlled by \(R^{1+\epsilon}\), including polylogarithmic \(T\). The fixed exponent \(M\) permits the polynomial Dirichlet lengths in this calculation.

## High-pass flexibility and the small prescribed mass

To enforce any fixed number \(D\) of vanishing low-frequency moments for the *mass-zero component*, use \(D+1\) separate smooth even bumps away from \(0\). One uniformly invertible set of conditions avoids almost linearly dependent moment rows. Put \(u=\sqrt A w\). After multiplying integrands by harmless powers of \(A\), use the functions
\[
 B_j(u)=\sqrt A\sinh(u/\sqrt A)u^{2j+1},\quad 0\le j<D,
 \qquad
 B_*(u)=\sqrt A\sinh(u/\sqrt A) A^{D+1/2}
 \left[\sinh(u/\sqrt A)-
 \sum_{j=0}^{D-1}\frac{(u/\sqrt A)^{2j+1}}{(2j+1)!}\right].
\]
On any fixed compact positive interval these converge in every finite \(C^k\) norm to \(u^{2j+2}\), respectively \(u^{2D+2}/(2D+1)!\). Narrow bumps around distinct fixed positive nodes in \((1/3,2/3)\) give an invertible moment matrix by the Vandermonde determinant, uniformly for all large \(A\). Adjusting \(\Phi\) by their bounded linear combination makes all \(D+1\) integrals vanish. For this mass-zero component the integral in (2) is \(O_D(\min(1,(|\rho|/\sqrt A)^{2D+1}))\), uniformly with its parameter derivatives, and its hyperbolic volume also vanishes exactly, since the volume integrand is a linear combination of \(B_*,B_0,\ldots,B_{D-1}\). Finally add the term \(b_1\eta(\sqrt A w)\) that restores the prescribed volume; its coefficient has size \(O(R/\sqrt A)\) and vanishes near the lattice slice. This small mass correction generally has a nonzero low-frequency transform.

The remaining tempered cuspidal sum has coefficients at \(a^2-h\), averaged at \(a\asymp A\), while its relevant large parameters approach \(\sqrt A\). This is an exact freedom in the choice of representation. The fixed-form estimates for this quadratic sequence do not provide uniform control when the spectral parameter varies with \(A\).

## Every prescribed polynomial initial spectral range can be made admissible

For \(1+|r_f|\asymp T\), use the [fixed-level scalar bounds](low-cuspidal-spectrum.md) \(|c_f(1)\langle K_o,f\rangle|\ll_\epsilon T^{1+\epsilon}\), the Weyl count \(O(T^2)\), and the Rankin--Selberg estimate \(\sum_{n\le 4A^2}|\lambda_f(n)|^2\ll_\epsilon A^{2+\epsilon}T^\epsilon\). The \(O(AR)\) integers \(a^2-h\) are distinct for large \(R\), since consecutive squares differ by \(\gg A\) while differences in \(h\) are \(O(R)\). Consequently
\[
   A^{-1}\sum_{a,h}|\lambda_f(a^2-h)|
       \ll_\epsilon A^{1/2+\epsilon}R^{1/2}T^\epsilon . \tag{3}
\]
For \(T\le\sqrt A\) the sine integral divided by \(\rho\) is \(O(R/A)\) for the small volume correction, and \(O_D(A^{-1/2}(T^2/A)^D)\) for the mass-zero component. This remains valid in the removable limit at zero. The total absolute contribution per dyad is
\[
 \ll_{\epsilon,D}(AT)^\epsilon
 \left\{R^{3/2}A^{-1/2}T^3+R^{1/2}T^3(T^2/A)^D\right\}. \tag{4}
\]
For any fixed \(B>0\), choose \(A=R^M,\ M>\max(2,6B+1)\) and then \(D\) sufficiently large. Formula (4) proves that all nonconstant tempered cuspidal parameters up to \(R^B\) together are \(O_\epsilon(R^{1+\epsilon})\) for this representation. If \(M>\max(2,6B+3)\) with a strict margin, the same total is \(O(1)\). The unproved range starts beyond any *prescribed* polynomial in the physical radius when its own long trace has been chosen accordingly; its upper cutoff grows along with \(A\).

## A completely separated scalar shell in a high spectral annulus

A fixed \(A\)-independent test suffices if one allows a negligible geometric error. Fix \(D\ge1\) and choose even \(\phi\in C_c^\infty((-4/5,4/5))\), equal to one near zero, with \(\int_0^\infty u^{2j+2}\phi(u)\,du=0\) for \(0\le j<D\); existence follows from the same polynomial moment matrix. Replace (1) by
\[
 \frac{W(a/A)}{AZ_A}\frac{a}{\sqrt d}\frac{w}{\sinh w}\phi(\sqrt A w).
\]
At \(s=a\) the two middle factors are precisely
\(\operatorname{arctanh}(\sqrt h/a)/(\sqrt h/a)=1+O(R^2/A^2)\).
The geometric change in the whole shell is \(O_\epsilon(R^{4+\epsilon}/A^2)\). The volume integral after stripping \(W/(AZ_A)\) is
\[
 \frac{a\sqrt d}{A}\int_0^\infty u\,\sinh(u/\sqrt A)\phi(u)\,du
 =O_D(A^{1/2-D}) .
\]
After the local singular factor and all \(a,h\) this is \(O_{\epsilon,D}(R A^{1/2-D+\epsilon})\). The continuous estimate above applies since \(w/\sinh w\) and \(a/\sqrt d\) are bounded. The sine factor after \(ds=\sqrt d\sinh w\,dw\), **including the initial averaging weight**, is exactly
\[
  \frac{a W(a/A)}{A^2 Z_A}\,H(\rho/\sqrt A),\qquad
  H(b)=\int_0^\infty u\phi(u)\sin(bu)\,du .      \tag{5}
\]
In particular \(H\) is Schwartz and \(H(b)=O_D(|b|^{2D+1})\) at zero. For each fixed \(\eta>0\) the small-\(T\) term of (4), now using only the second summand, removes \(|\rho|<\sqrt A R^{-\eta}\) to any fixed negative power by choice of \(D\). Schwartz decay similarly removes \(|\rho|>\sqrt A R^\eta\). With the universal constants of the scalar adjunction, the remaining sum is proportional to
\[
 \frac1{A Z_A}\!
 \sum_{\sqrt A R^{-\eta}<|2r_f|<\sqrt A R^\eta}
 c_f(1)\langle K_o,f\rangle\frac{H(2r_f/\sqrt A)}{2r_f}
 \sum_{a,h\in I'} \frac aA W(a/A)\lambda_f(a^2-h),            \tag{6}
\]
where the \(a\)-sum runs over all positive integers in the support of \(W(a/A)\), and the notation \(h\in I'\) restricts only the second index. On Dirichlet GRH this *single annulus* of the signed tempered cusp spectrum, with its inherited normalization, equals \(\sum_{h\in I'}r_3(h)+O_\epsilon(R^{1+\epsilon})\), assuming the previously established vanishing or continuation of exceptional scalar projections in the parent trace. Equivalently, finitely many exceptional scalar parameters with polynomial-size coefficients enter the same Taylor remainder by analytic continuation of (5). In (6) \(\phi\) and \(W\) are fixed, and the Hecke sum has no varying archimedean test. A pointwise proof now requires its main term \(2\pi\sum_{h\in I'}\sqrt h\) at accuracy \(O_\epsilon(R^{1+\epsilon})\); an upper bound of that size on the entire signed annulus would be false in general.
