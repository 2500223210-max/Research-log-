# A uniform odd-prime dilation filter and a cubic trace model

For fixed \(L>2\), let \(T=R^L,\ A=T^3,\ d=a^2-h\), where \(a\asymp A\) is smoothly averaged and \(h\) ranges over any interval of integers in \([R^2,(R+1)^2]\). The test below counts every true shell point at \(s=a\), to a negligible error. Its other integral times \(s=a+j,\ j\ge1\), and the actual constant spectrum have the same total up to \(O_\epsilon(R^{1+\epsilon})\). Thus the remaining **whole nonconstant spectrum** reconstructs \(\sum_h r_3(h)\) to that accuracy. The growing continuous and discrete components are both present. A pointwise volume asymptotic for this signed sum remains open.

We use \(D_q(h)=q^{-2}\#\{x\bmod q:|x|^2\equiv h\bmod q\}\), \(A_{p^k}=D_{p^k}-D_{p^{k-1}}\), \(D_1=1\), and \({\cal D}_h(s)=\sum_jD_{2j}(h)j^{-s}\). Let \(\bar D_h=\operatorname{res}_{s=1}{\cal D}_h\). The [many-trace calculation](multiple-time-dilation-filter.md) establishes three-dimensional Poisson summation for each \(j\ge1\), the short partial-sum estimate \(\sum_{j\le Y}D_{2j}(h)=Y\bar D_h+O_\epsilon((hY)^\epsilon)\), and the equality of the mean basepoint singular series in \(a\) with \(\bar D_h\) at every prime.

Take \(\phi_0\in C_c^\infty((b,B))\), \(0<b<B\) fixed, with \(\int\phi_0(u)\,du/u=1\). Set \(\Phi(x)=\sum_{n\ge1}\phi_0(nx)/n\) for positive \(x\). Poisson summation applied to the compact smooth function \(\phi_0(u)/u\) gives a smooth even extension with \(\Phi(0)=1\) and \(\Phi(x)-1=O_N(x^N)\), with differentiated versions to every order. In particular \(\Phi_{\rm odd}(x)=2\Phi(x)-\Phi(2x)\) has the same property, compact support and Mellin transform \(2\zeta^{(2)}(1+u)\widetilde\phi_0(u)\). No component of this profile depends on \(h\).

## The filter can be independent of the shift

For every odd \(p\), use the primitive character \(\chi_\Delta\) of the fundamental discriminant attached to \(-h\). Write \(X=p^{-s},\ z=X^2/p\) and \(P_p(X)=1+\sum A_{p^k}X^k\). If \(v_p(h)=2r+1\), the preceding odd-prime root formula gives
\[
 P_p=1+(1-1/p)\sum_{m=1}^r z^m-p^{-1}z^{r+1}
     =(1-X^2/p^2)(1+z+\cdots+z^r).
\]
If \(v_p(h)=2r\) let \(e=\chi_\Delta(p)\in\{-1,1\}\). Then
\[
 P_p=1+(1-1/p)\sum_{m=1}^r z^m+e p^{-r-1}X^{2r+1}.
\]
This polynomial is divisible by \(1+eX/p\): substitution of \(X=-ep\) gives zero. In fact its quotient is
\[
   U_p(X)=\sum_{m=0}^r z^m-\frac{eX}{p}\sum_{m=0}^{r-1}z^m,
\]
as multiplication immediately verifies. Thus in every odd local factor the inverse zeta factor extends over *all* odd primes, with a residual polynomial of degree \(2\lfloor v_p(h)/2\rfloor\). The exact factorization is
\[
 {\cal D}_h(s)=\zeta(s)L^{(2)}(s+1,\chi_\Delta)
            [\zeta^{(2)}(2s+2)]^{-1} P_{2,h}(2^{-s})
            \prod_{p\mid h,\ p>2} U_p(p^{-s}).
\]
For odd valuation \(U_p=\sum_{m=0}^r z^m\). Therefore the fixed filter
\(\Phi_{\rm odd}(x)=2\Phi(x)-\Phi(2x)\) in (3) restores exactly the necessary zeta factor for *every* shift. Its finest dilation is two. The \(h\)-dependent filter in the earlier calculation is sufficient but unnecessary.

The contour remainder in the leading geometric sum is, for every fixed \(B_1>2\),
\[
  \ll_{\epsilon,B_1}\sqrt a\,(h/V)^{B_1-1/2}(Ah)^\epsilon .
\]
On \(\Re s=-B_1\) the odd correction has size at most a constant per bad prime times \(\prod_{p>2} p^{(2B_1-1)\lfloor v_p(h)/2\rfloor}\); the product of the constants is \(O_\epsilon(h^\epsilon)\). The \(2\)-polynomial has degree at most \(v_2(h)+O(1)\) and coefficients \(O(2^{-k/2})\). The primitive functional equation at \(1+s\) costs \(|\Delta|^{B_1-1/2}\) times a fixed polynomial in height; the omitted Euler factor at 2 costs \(O_{B_1}(1)\). Combining the square part with the fundamental discriminant gives \(O_{\epsilon,B_1}(h^{B_1-1/2+\epsilon})\); the conductor at 2 introduces at most a fixed power of two. The rapid vertical decay of the annular Mellin transform completes the bound.

In the fixed-shift diagnostic, \({\cal D}_h(0)\) describes the actual surviving arithmetic invariant. At \(s=0\) each normalized prime factor \(1+\sum_{k\ge1} A_{p^k}(h)\) telescopes to the limiting local density \(\sigma_p(h)\), with the two-adic advance again giving the same limit. The product at the good primes is interpreted by the nonprincipal primitive Euler product at one. Since \(\zeta(0)=-1/2\), the genus-one Siegel formula gives \(r_3(h)=-4\pi\sqrt h\,{\cal D}_h(0)\). The normalization and genus-one hypothesis are also written explicitly in the [survey of three-square representations](https://www.sciencedirect.com/science/article/abs/pii/S072308692600023X). This value is absent as a residue of the filtered leading off-time Mellin integral, whose seed is entire.

## Cubic trace length with a separated archimedean multiplier

Let \(T=R^L,\ L>2\) fixed, \(A=T^3,\ V=T\), and take \(h\in[R^2,(R+1)^2]\). Work with the completely separated radial test
\[
 k_{a,h}(w)=\frac a{\sqrt d}\frac w{\sinh w}\Phi_{\rm odd}(Tw)
\]
inside the original \(a\)-average. In the geometric zero displacement its value is \(1+O(R^2/A^2)+O_N((RT/A)^N)\), using flatness at zero. For \(j\ge1\) the radial density becomes exactly \(a w\Phi_{\rm odd}(Tw)\). Put \(w_0=\sqrt{2j/a}\). On \(1\le j\ll V\), elementary Taylor expansion of \(\operatorname{arcosh}((a+j)/\sqrt{a^2-h})\) gives
\[
 w=w_0(1+O(j/a+h/(aj))),\qquad
 \left|(j\partial_j)^k(w/w_0-1)\right|
           \ll_k j/a+h/(aj)\quad(k=0,1).
\]
This follows by factoring \(w=\sqrt{2z}\,F(z)\), \(F(0)=1\) analytic, \(z=(a+j)/\sqrt{a^2-h}-1=(j/a)(1+O(h/(aj)))\). By smoothness of the fixed profile, the difference between \(a w\Phi_{\rm odd}(Tw)\) and \(a w_0\Phi_{\rm odd}(Tw_0)\) has size and scaled first derivative
\[
 \ll\frac{j^{3/2}}{\sqrt a}+\frac h{\sqrt{aj}} .
\]
Partial summation against \(D_{2j}(h)-\bar D_h\) costs \(O_\epsilon((Ah)^\epsilon[V^{3/2}/\sqrt A+h/\sqrt A])\); for continuous \(0<j<1\) the discrepancy of the two test functions is integrable with bound \(O(h/\sqrt a+1/\sqrt a)\). The main term with \(w_0\) has the uniform filtered contour estimate above (a fixed rescaling of \(T\) is immaterial). Here \(V/h\gg R^{L-2}\). For the \(a\)-average of \(\mathfrak S(a^2-h)\) the earlier endpoint estimate is uniformly \(O_\epsilon((Ah)^\epsilon)\): at odd primes dividing \(h\), \(\rho_h(p^k)\le 2p^{k/2}\), and the finite Euler losses in \(\sum_{\ell\le 4A^2}\rho_h(\ell)/\ell\) are \(O_\epsilon(h^\epsilon)\). The 2-adic number of classes at level \(v+2\) is \(O(2^{v/2})\), summable against \(2^{-v}\). The normalized radial volume still has bounded variation in \(a/A\), directly from
\[
  \int\sqrt{s^2-d}\, k_{a,h}(w)\,ds
       = a\sqrt d\, T^{-2}\int u\sinh(u/T)\Phi_{\rm odd}(u)\,du .
\]
Its size is \(O(A^2/T^3)\), so the division by \(A\) outside the endpoint estimate costs exactly \(O_\epsilon((Ah)^\epsilon A/T^3)\).

It follows that the full constant-spectrum contribution and the positive integer displacements differ in this test by \(O_\epsilon(R^{1+\epsilon})\), summing over any sharp subinterval in \(h\). The test includes square shifts as well for this geometric comparison. Its separated sine integral, including \(W/(AZ_A)\), is exactly \(a W(a/A)H(\rho/T)/(A T^2 Z_A)\) with \(H(y)=\int_0^\infty u\Phi_{\rm odd}(u)\sin(yu)\,du\). The whole nonconstant spectrum therefore supplies the sharp shell at this accuracy with trace \(a\asymp T^3\) and spectral range \(T R^\epsilon\); it carries a main term. No estimate for the growing continuous spectrum at this accuracy follows from the bulk cancellation alone.
