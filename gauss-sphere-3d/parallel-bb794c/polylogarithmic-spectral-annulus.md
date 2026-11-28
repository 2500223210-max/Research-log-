# A polylogarithmic spectral annulus with a radius-dependent test

In the [chordal trace](chordal-zero-volume-audit.md), let \(T=(\log R)^\beta\) and let \(U\) be any polylogarithmic upper cutoff furnished by the [Gevrey upper bound](polylogarithmic-trace-spectrum.md) with a strictly superlogarithmic exponential gain in both tails. For each fixed \(0\le\alpha<\beta\) and requested accuracy \(O_E(R^{-E})\), one can choose a radius-dependent test so that only
\[
         (\log R)^\alpha <|\rho|\le U,\quad \rho\text{ real},
\]
is required to reconstruct each \(r_3(h)\), uniformly for \(R^2\le h\le(R+1)^2\). One may in particular take \(\beta=\sigma+\delta\), \(U=(\log R)^{3+5\delta}\), \(\sigma=1+\delta,\ \delta>0\) fixed, as in that proof. All nonconstant complementary and threshold contributions may be omitted. Both the real cusp and real continuous spectrum in the annulus are retained. The reconstruction includes the main term. The lower cutoff here uses a varying test; a fixed number of vanishing moments at \(T=(\log R)^\beta\) gives only a logarithmic-power saving.

## Uniformly supported exact moments

Start with a fixed annular Gevrey-\(\sigma\) seed \(f\) supported in \([b,c]\subset(0,\infty)\), with \(\int f(x)\,dx/x=1\). For \(D\ge1\) set \(\delta_D=1/D,\ m_j=2j+3,\ 0\le j<D\), and let \(S f(x)=f(e^{-\delta_D}x)\). Define
\[
 f_D=\prod_{j=0}^{D-1}
           \frac{1-e^{-m_j\delta_D} S}{1-e^{-m_j\delta_D}} f .
\]
Mellin transformation multiplies the original transform by
\[
       \prod_{j<D}
       \frac{1-e^{(u-m_j)\delta_D}}{1-e^{-m_j\delta_D}}.
\]
It is one at zero and vanishes at \(3,5,\ldots,2D+1\). The support of every summand is contained in \([b,ec]\). The sum of absolute coefficients in the dilation expansion is at most
\[
     \prod_{j<D}\frac{1+e^{-m_j/D}}{1-e^{-m_j/D}}\le C^D ,
\]
since \(1-e^{-m_j/D}\ge c_1 m_j/D\) on the fixed interval \(0<m_j/D\le3\), and \(\prod m_j\ge D!\). Scaled derivatives of \(S^\ell f\), \(0\le\ell\le D\), are bounded by those of \(f\) at the same order. Consequently
\(\| f_D^{(n)}\|_\infty\le C^D C_0^{n+1}(n!)^\sigma\), uniformly in both \(D,n\). The odd harmonic dilation \(P_D(x)=2\sum_{n\,{\rm odd}}f_D(nx)/n\) is equally a combination of the \(S^\ell P_{\rm base}\) with total absolute coefficient \(C^D\). Thus all fixed-seed Gevrey constants in the upper-cutoff and spatial arguments carry **one overall factor** \(C^D\), rather than a factor \(C^{Dn}\) for the \(n\)-th derivative. The same linearity controls bounded variation, the Mellin contour on each fixed vertical line, flatness at zero to each fixed order, and the physical central-slice error. The compact interval for profile support is independent of \(D\). We have \(P_D(0)=1\), and \(\int x^{2j+2}P_D(x)\,dx=0\) for all \(0\le j<D\). In particular the exact volume remains zero.

## Uniform Taylor estimate for both real and bounded imaginary parameters

For real \(\rho\) or bounded imaginary \(\rho\) write
\[
 G_\rho(z)=
 \frac{\sin(2\rho\operatorname{arsinh}(z/2))}
      {\rho\sqrt{1+z^2/4}},
\]
using the removable limit at zero. This is odd and analytic on the disk \(|z|\le r=c_2/(1+|\rho|)\), with \(\sup |G_\rho|\le C/(1+|\rho|)\) there for a fixed small \(c_2>0\). Indeed the analytic inverse hyperbolic sine is \(O(|z|)\), so its product with \(\rho\) stays bounded; use the entire function \(\sin z/z\). This also applies at \(\rho=0\), and uniformly for all nonconstant complementary parameters (\(|\Im\rho|\le1\) in the original normalization). For \(|\rho|\le(\log R)^\alpha\), the full support satisfies \(|x/T|/r\ll(\log R)^{\alpha-\beta}=o(1)\). Cauchy's estimate on the circle bounds the remainder after degree \(2D-1\) by \(C(1+|\rho|)^{-1}(|x|/(Tr))^{2D+1}\). The extra power comes from oddness. The retained Taylor coefficients all integrate to zero against \(xP_D(x)\,dx\). Therefore
\[
 |H_{T,D}(\rho)/\rho|
   \le \frac{C_3^{D+1}}{1+|\rho|}
          \left(\frac{1+|\rho|}{T}\right)^{2D+1}.
\]
All constants here are independent of the Taylor order; a fixed-order smooth remainder would not suffice.

First choose \(M\) large enough in the geometric proof for the desired accuracy, keeping a fixed power of \(R\) in reserve. For \(A=R^M\), the polynomial cross-spectral estimates then furnish a fixed \(C_4=C_4(M)\) bounding the remaining combined coefficients, outer averages and low spectral masses by \(R^{C_4}\). Set \(D=\lceil K\log R/\log\log R\rceil\) with \(2K(\beta-\alpha)>C_4+E+2\). The Taylor bound is at most \(R^{-2K(\beta-\alpha)+o(1)}\), giving the asserted accuracy, including all bounded imaginary and threshold parameters. The new prefactors \(C^D=R^{o(1)}\) preserve the fixed geometric margin and both strictly superlogarithmic Gevrey exponential tails. The pointwise reconstruction and the upper cutoff consequently hold uniformly with this radius-dependent choice. No Hecke subconvexity estimate is required to discard the low band; its potentially large polynomial arithmetic weight has been included before the choice of \(D\).
