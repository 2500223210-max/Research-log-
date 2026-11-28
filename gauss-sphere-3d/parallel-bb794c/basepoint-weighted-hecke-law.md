# The basepoint weight has a square bias of known size

Let \(b_f=c_f(1)G_f(I)/r_f\) on the real classical cuspidal spectrum with \(r_f>0\), in the [weight-one lift conventions](theta-projection-and-half-cusp.md). All measures below are the unnormalized invariant hyperbolic volumes of that calculation. For a fixed \(W\in C_c^\infty((1,2))\) and \(K\to\infty\), the signed first moment is
\[
 \sum_f b_f\lambda_f(d)W(r_f/K)=
 \frac{2K^2}{\pi^{3/2}}\left(\int_0^\infty v W(v)\,dv\right)
     \frac{1_{d=\square}}{\sqrt d}
 +O_{\varepsilon,\delta,W}\left(K^{1+\varepsilon}d^\varepsilon+
                   \frac{d^{1/2+\varepsilon}}K\right).                 \tag{1}
\]
This holds uniformly for \(d\le K^{2-\delta}\). For a square \(d=n^2\) it holds in the substantially larger range \(n\le K^{2-\delta}\), for each fixed \(\delta>0\). The extension to all polynomial indices is proved at the end. The argument is unconditional.

## Geometry and spectral cutoff

The per-eigenspace adjunction identifies the left side with \(\sqrt\pi/(2\sqrt d)\) times the Bianchi cuspidal point-packet sum with multiplier \(h_K(\rho)=2W(\rho/(2K))/\rho\), extended evenly on the real line. The full geometric side at \(I\) is a sum over the actual integral positive time \(a\), weighted by \(r_3(a^2-d)\) and by the radial kernel at \(w=\operatorname{arcosh}(a/\sqrt d)\). In particular a center orbit occurs once when \(d=n^2\), from \(nI\), and its multiplicity in the unrolled geometric sum is one. For nonsquare \(d\) every nonempty term has \(\sinh w\ge d^{-1/2}\), since its spatial length is at least one. For \(d=n^2\), every other nonempty term has \(a\ge n+1\), hence \(w\gg n^{-1/2}\).

To use an arbitrarily smooth spectral dyad, write \(h_K=K^{-1}F(\rho/K)\) on the real axis with \(F\) an even bump supported away from zero. Truncate its inverse ordinary Fourier transform in the scaled variable to time \(|u|\le K^\gamma\), smoothly, with \(0<\gamma<\delta/3\). Schwartz decay gives difference \(O_{A,B}(K^{-A}(1+|\rho|/K)^{-B})\) on the real spectrum for all \(A,B\). On \(\mathbb H^3\) the radial inverse at \(w>0\) is the sine integral of \(\rho h_K(\rho)\) divided by \(2\pi^2\sinh w\). Hence the kernel of the truncated multiplier vanishes for \(w>C K^{-1+\gamma}\). The above spacing now excludes all but the listed central orbit. This spectral approximation may be made before taking the geometric side: on the scalar cuspidal side the known individual bound \(b_f\ll_\varepsilon(1+r_f)^\varepsilon\), fixed polynomial coefficient bounds and the two-dimensional Weyl upper bound absorb the error for polynomial \(d\). The identities on nonzero real eigenspaces permit this comparison directly even with multiplicities.

At zero geometric distance the inverse radial transform gives \((2\pi^2)^{-1}\int_0^\infty h_K(\rho)\rho^2d\rho\), equal to \(4K^2\int v W(v)dv/\pi^2\) up to arbitrary power errors after truncation. The Bianchi constant and bounded exceptional projections removed in taking the cuspidal part cost at most \(O(d^{1/2+\varepsilon}/K)\) after normalizing. Indeed the finite packet has mass \(O(d^{1+\varepsilon})\) and each fixed cuspidal exceptional form is bounded; the constant is bounded as well. For these parameters the truncated multiplier is \(O(1/K)\), by its compactly truncated Fourier integral at bounded imaginary argument. Any residual term at this point is covered by the explicit Eisenstein residues. On the two continuous cusp series, the [exact point and packet formulas](continuous-spectrum.md) bound the product after division by \(\sqrt d\) by \(O_\varepsilon(d^\varepsilon(1+|\rho|)^{1+\varepsilon})\). This uses the fixed-character classical bound on \(1/L(1+i\rho,\chi_{-4})\) and the ordinary functional equation of \(\zeta\). Integration against the multiplier costs \(O_\varepsilon(d^\varepsilon K^{1+\varepsilon})\). These estimates prove (1).

## Consequences for a proposed mean-square saving

At \(d=1\) every real eigenspace separately satisfies
\[
 \sum_{f:r_f=r} b_f=
       \frac{\sqrt\pi}{8r}\sum_{u:\rho_u=2r}|u(I)|^2\ \ge0 .
\]
Here the packet \(P_1\) is precisely the point mass at \(I\) divided by four: Gaussian reduction gives one orbit and its projective stabilizer has four elements. The dyadic smooth main term in (1), for any nonzero nonnegative bump, and the \(O(K^2)\) classical level-four Weyl upper bound imply
\[
                \sum_{K<r_f<2K}|b_f|^2\gg K^2 .
\]
This directly rules out a factor \(K\) saving in the second moment. It is sufficient to use the smooth test as in (1). For the sharp first moment the point heat kernel also gives
\[
 \sum_{K<r_f\le2K}b_f\sim 3\pi^{-3/2}K^2 .
\]
Indeed the Bianchi heat kernel diagonal has leading term \(4(4\pi t)^{-3/2}\) at this orbifold point, and the two continuous contributions to spectral mass up to \(T\) are \(O_\varepsilon(T^{2+\varepsilon})\). The positive heat Tauberian theorem and partial summation give the displayed normalization.

## Square-index Dirichlet polynomials retain an explicit main term

For \(n l^2\le K^{1+\eta}\) with small \(\eta>0\), apply (1) to \(d=n^2\). Even the longest indices here are well inside its enlarged range. For example for coefficients \(|a_{n,l}|\le (nlK)^\varepsilon/(l\sqrt n)\) and uniformly smooth bumps \(W_{n,l}\) in the same compact interval, one obtains
\[
 \sum_f b_f\sum_{n l^2\le K^{1+\eta}}a_{n,l}\lambda_f(n^2)W_{n,l}(r_f/K)
 =
 \frac{2K^2}{\pi^{3/2}}\sum_{n,l}\frac{a_{n,l}}{n}
           \int v W_{n,l}(v)\,dv
 +O(K^{3/2+O(\eta)+O(\varepsilon)}).
\]
The error follows by absolute summation since \(\sum_{nl^2\le L}1/(l\sqrt n)\ll\sqrt L\). Slight symbol-derivative losses \(K^{O_j(\eta)}\) are admissible by using a sufficiently wider time cutoff and then choosing \(\eta\) small. The sum has the square-index shape of a symmetric-square approximate functional equation, including the local character on the square divisor inside its coefficients. The [high Hermite reduction](quadratic-anchor-hermite-pair.md) gives just such an Eisenstein component. To use this result in the full shell one must still insert the actual archimedean weights and both sides of that functional equation, combine any main terms with the other spectra, and control the bounded-parameter metaplectic cusp coefficients. The signed polynomial calculation alone makes no assertion about the size of the original sphere remainder.

## A bound at all polynomial indices and the square-index Gram matrix

In fact (1), with the factor \(O_{B,\varepsilon,W}(K^\varepsilon(K+\sqrt d/K))\), extends unconditionally to **every** \(1\le d\le K^B\), for any fixed \(B\). To see this without a gap assumption, use the same time cutoff \(L/K\) with \(L=K^\eta\) and let \(T=\sqrt d\). On its support \(\sinh w\ll L/K\), hence \(|v|\ll TL/K\) and \(0\le a-T\ll T L^2/K^2\). The noncentral multiplicity at any active time is \(r_3(a^2-d)\ll_{B,\varepsilon}K^\varepsilon TL/K\), by the elementary two-square divisor bound applied to one spatial coordinate. If \(TL/K\) is smaller than a sufficiently small constant there is no nonzero spatial vector. The normalized geometric kernel has absolute size \(O(K^2/T)\), using the sine integral or its value bound at zero. All noncentral terms together therefore cost at most
\[
 O_{B,\varepsilon}\left(K^\varepsilon(K L+T L^3/K)\right).
\]
Taking \(\eta\) arbitrarily small and keeping the continuous estimate above proves the assertion. It can remain preferable to use the earlier strict gap because then every contributing geometric term is known exactly.

For odd \(m,n\), the good-prime Hecke relation gives
\(\lambda_f(m)\overline{\lambda_f(n)}
=\chi_{-4}(n)\sum_{l\mid(m,n)}\chi_{-4}(l)\lambda_f(mn/l^2)\).
Consequently the first-moment main term on such products, divided by \(2K^2\int vW(v)dv/\pi^{3/2}\), is
\[
  1_{mn=\square}\frac{\chi_{-4}(n)}{\sqrt{mn}}
                \sum_{l\mid(m,n)}\chi_{-4}(l)l .
\]
In particular, for \(\lambda_f(m^2)\overline{\lambda_f(n^2)}\), with \(m,n\le K^{1+\eta}\) odd, its absolute value is at most
\(K^\varepsilon (m,n)^2/(mn)\). This matrix has operator norm \(O_\varepsilon(K^\varepsilon)\), by taking absolute row sums and using
\(m^{-1}\sum_{l\mid m}l\sum_{j\le K^{1+\eta}/l}j^{-1}\ll_\varepsilon K^\varepsilon\).
The error per pair after spectral summation is \(O_\varepsilon(K^{1+O(\eta)+\varepsilon})\), including the divisor sum. This statement is a signed weighted Gram identity; positivity of each individual \(b_f\) is unnecessary.

For a concrete central polynomial take only odd good-prime coefficients. Set \(A(s)=\zeta(s)(1-2^{-s})\), and
\[
 P_f(K)=\sum_{\substack{l^2n\le K\\ln\ {\rm odd}}}
           \frac{\lambda_f(n^2)}{l\sqrt n}.
\]
Then for the same dyadic bump the signed moment is
\[
 \sum_f b_f W(r_f/K)P_f(K)
 =
 \frac{2K^2}{\pi^{3/2}}\Big(\int vW(v)\,dv\Big)
 \left\{\tfrac14 A(3/2)\log K+\tfrac14A'(3/2)
       +\tfrac12(\gamma_{\rm E}+\log2)A(3/2)\right\}
 +O_{\varepsilon,W}(K^{3/2+\varepsilon}).
\]
Here \(\gamma_{\rm E}\) is Euler's constant. Indeed \(\sum_{l\le Z,\ l\ \mathrm{odd}}l^{-1}=\tfrac12\log Z+(\gamma_{\rm E}+\log2)/2+O(1/Z)\), and \(\sum_{n\le K}n^{-3/2}O(\sqrt{n/K})=O(K^{-1/2}\log K)\). The omitted tail of the main term is \(O(K^{-1/2})\) after combining the two logarithms. The nonzero logarithmic coefficient is another reason to retain the squared-index main terms. A complete symmetric-square central value has its own second approximate-functional-equation piece and local factor at two.

## Exact diagonalization of the odd-index main terms

There is a useful elementary identity for the matrix just found. Write odd \(m=q r^2,\ n=q's^2\) with \(q,q'\) squarefree. Different squareclasses have zero main term. For \(q=q'\), define
\[
  B(q)=\prod_{p\mid q}(1+\chi_{-4}(p)/p),\qquad
  B_q(v)=\prod_{\substack{p\mid v\\p\nmid q}}(1+\chi_{-4}(p)/p).
\]
The matrix entry within this class is
\[
 M_{q r^2,q s^2}=\frac{B(q)}{rs}
                      \sum_{v\mid(r,s)}v^2B_q(v).                       \tag{2}
\]
To verify it, let \(H_q(g)=(\chi_{-4}(q)/q)\sum_{l\mid qg^2}\chi_{-4}(l)l\). Its value at \(g=1\) is \(B(q)\). In the normalized factor \(H_q(p^e)/H_q(1)\) the difference from exponent \(e-1\) is \(p^{2e}(1+\chi_{-4}(p)/p)\) if \(p\nmid q\), and \(p^{2e}\) if \(p\mid q\). Multiplication over prime powers proves (2).

For example the main quadratic form on arbitrary finite odd-index coefficients becomes the exact positive expression
\[
 \sum_q B(q)\sum_v B_q(v)
       \left|\sum_{k\ge1}\frac{a_{q(vk)^2}}{k}\right|^2 .
\]
It exhibits the unique source of off-diagonal terms inside each squareclass. Möbius inversion now gives an explicit set of normalized variables:
\[
   L_{q,v}(f)=\sum_{k\mid v}\frac{\mu(k)}k\,
                          \lambda_f(q(v/k)^2).
\]
Their limiting main Gram matrix, in the original \(b_f\)-weighted smooth average, vanishes off the exact pair \((q,v)=(q',v')\); its diagonal value is \(B(q)B_q(v)>0\). In particular the first moment vanishes unless \((q,v)=(1,1)\). This is an arithmetic subtraction on the actual Hecke coefficients. The quantitative errors are those of (1) summed over the finitely many divisors in the indicated variables. This calculation gives no saving from treating a variable of growing index as a fixed limit.
