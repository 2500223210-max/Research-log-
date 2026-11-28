# Low numerator projection and a short-shift formula for the long trace

Let \(S=R^2\), \(I\subset [S,(R+1)^2]\), \(a\asymp S\), \(W\in C_c^\infty((1,2))\) and \(Z=S^{-1}\sum_aW(a/S)\). Use the regulated time test in [the long trace](quadratic-time-anchor.md). We choose its off-integer values. Start with
\[
 \psi=\mathbf1_{[-1/16,15/16]}*\eta,\qquad
 \eta\in C_c^\infty((-1/32,1/32)),\quad \int\eta=1 .
\]
It has \(\psi(0)=1,\ \int\psi=1,\ \psi(n)=0\) for all nonzero integers, and \(\widehat\psi(n)=0\) at the same points. On its support \(h+2av+v^2\gg S\).

In the [single numerator formula](single-numerator-reciprocity.md) take \(d=a^2-h,\ Q=gc=2H,\ K=gA\). The sum of the uncut three cusp rows includes the full system \(K\bmod Q\), once each. Before subtracting the Gaussian origins, its \(K,Q\) term is exactly
\[
 {\cal G}_{Q,K}=\frac{i}{2\pi QSZ}\sum_{h\in I}\sum_{y=(j,b)\in\mathbf Z^3}
 W((H-b)/S)\psi(v)\frac{\sqrt h}{|y-ve_3|}\,e(-Kv),
 \qquad v=(|y|^2-h)/Q . \tag{1}
\]
Indeed \(b=H-a,\ s_j=Q/4+(d+|j|^2)/Q=a+v\) and
\(|y-ve_3|^2=h+2av+v^2\). On the summation support \(H\asymp S,\ |y|\asymp R\). For the upper bounds, use first \(|H-a|\le |y|\ll (S+H)^{1/2}\); this also proves \(H\asymp S\) independently of any advance restriction on \(H\). For \(|y|\gg R\) as a lower bound, the negative endpoint and \(H\le 2S+O(R)\) suffice. These facts and the same derivative estimates hold for the higher-order tests below, with constants depending on the fixed order.

## A simultaneous range of nonzero numerators

One may use the centered, sharp \(K\) representatives in this paragraph. For some fixed \(c>0\) and all \(0<|K|\le cR\), after Poisson summation in \(y\) every nonzero spatial frequency \(\nu\) is negligible to arbitrary power after summing over \(h,Q,K\). The phase is \(-K(|y|^2-h)/Q-\nu\cdot y\); choose \(c\) so that \(2|K||y|/Q\le 1/2\). Its gradient has size \(\gg1+|\nu|\); each further differentiation of the amplitude or integration-by-parts symbol costs \(O(1/R)\). Thus each integral is \(O_N(R^3[R(1+|\nu|)]^{-N})\).

For the spatial zero frequency use normalized surface measure \(d\omega\) and radial variable \(r=\sqrt{h+Qv}\). The integral in (1), including its prefactor, becomes
\[
 \frac{i\sqrt h}{SZ}\int \psi(v)e(-Kv)
 \int_{S^2} W((H-r\omega_3)/S)
 \,\frac{1}{\sqrt{1-2(v/r)\omega_3+(v/r)^2}}\,d\omega\,dv. \tag{2}
\]
The \(p\)-th Taylor term of \(W\) about \(H/S\) gives a constant times \(S^{-p}\) times a combination of the polynomials
\[
       v^l(h+Qv)^{(p-l)/2},\quad 0\le l\le p,\quad l\equiv p\bmod2 . \tag{3}
\]
This follows from the Legendre generating function and orthogonality of \(P_l(t)\) to \(t^p\) unless the two conditions hold. In particular the entire leading term vanishes for integer \(K\ne0\). For fixed \(p\), the sum of the absolute Fourier coefficients in \(K\) of each such polynomial times \(\psi\) is \(O_p(R^p)\) before the \(S^{-p}\). A Taylor remainder of order \(M\) and every fixed number of its \(v\) derivatives have size \(O_M((R/S)^M)\) on a compact interval; this follows by differentiating the integral remainder, since \(d_v^k r=O_k(R)\) there. Summing \(Q\asymp S,\ h\in I\) and \(K\) in (2) gives \(O(R^{2-p})\) for each \(p\ge1\) and a remainder \(O_M(R^{2-M})\). For \(p=1\) the only surviving polynomial in (3) is precisely \(v\), improving that term to \(O(R^2/S)=O(1)\). The entire low nonzero \(K\) complete-row contribution is therefore \(O(1)\).

The original Gaussian origins at the infinity and zero cusps contribute at most \(O_\epsilon(R^{1+\epsilon})\) to that band. Indeed for fixed \(K\ne0\), \(g\mid K\), and \(Q=gc\asymp S\) runs over \(O(S/g)\) admissible values for each \(g\le |K|\). The single-numerator origin has modulus at most \(1/c\ll g/S\) times the bounded physical integral over its propagation cone at \(s=a+v\). The latter requires \(|H-a|^2\le h+Qv\ll S\), leaving \(O(R)\) choices of \(a\) for each of the \(O(R)\) choices of \(h\). The outside normalization is \(1/(SZ)\). Hence each nonzero \(K\) costs at most \(O(\tau(|K|))\). Subtracting these two origins gives the claimed pointwise target for the actual positive-index low-numerator rows.

Arbitrarily high-order cancellation is possible for these same complete rows. Let \(\psi_1=\psi\), and for \(j=0,\ldots,M-1\) let \(L_j(u)\) be the interpolation coefficients for evaluation at zero from \(u,u+1,\ldots,u+M-1\). Put
\[
 \psi_M(v)=\sum_{j=0}^{M-1}\psi_1(v-j)L_j(v-j).
\]
Its integer samples are unchanged (only \(v-j=0\) can contribute at an integer, and \(L_j(0)=\mathbf1_{j=0}\)). Since \(\sum_n\psi_1(u+n)=1\), interpolation gives
\[
  \sum_{n\in\mathbf Z}(u+n)^p\psi_M(u+n)=\mathbf1_{p=0}
  \qquad(0\le p<M).
\]
Hence (3) has zero Fourier coefficients against \(\psi_M\) for every \(K\neq0,\ p<M\), while \(\int\psi_M=1\). The sum of the absolute values of (2) over \(Q,h\) and all nonzero \(K\) is \(O_M(R^{2-M})\). The off-zero spatial frequencies are again negligible when \(|K|\le c_MR\). The lower support endpoint is still \(-3/32\); the upper endpoint is now \(M-1+31/32\). The spectral truncation and volume normalization of the long trace continue to hold with constants depending on \(M\).

## A smooth modulus integral with no nonzero aliases

Use the first-order \(\psi\) for this statement. Choose a smooth \(\Theta\) supported in \((-0.505,0.505)\) such that \(\sum_{z\in\mathbf Z}\Theta(u+z)=1\). Replace the complete \(K\bmod Q\) by the sum over all \(K\in\mathbf Z\) with weight \(\Theta(K/Q)\); this is exact since \(Qv\) is an integer at the sampled \(y,h\). The resulting full sum equals, to \(O_A(R^{-A})\) for every fixed \(A\), the sum over \(K,h,y\) of
\[
 \frac{i\sqrt h}{4\pi SZ}\int_0^\infty
 \frac{W((H-b)/S)\Theta(K/(2H))}{H}
 \frac{\psi((|y|^2-h)/(2H))}{|y-((|y|^2-h)/(2H))e_3|}
 e\!\left(-\frac{K(|y|^2-h)}{2H}\right)dH . \tag{4}
\]
For fixed \(K,h,y\), Poisson sum \(H\). The \(j\)-th phase derivative is \((K/H)v-j\), and \(|(K/H)v|\le 1.01\cdot31/32<0.98\), so it has magnitude \(\gg1+|j|\) for all \(j\ne0\). Derivatives of order \(k\ge2\) of the unscaled phase cost \(O_k(S^{1-k})\), and amplitude derivatives on the scale \(H\asymp S\) are bounded. Integration by parts absorbs the polynomial number of all \(K,y,h\) and the sum over \(j\ne0\).

For the surviving \(j=0\) integral its own oscillation yields, for each \(K,h,y\), including all constants in (4),
\[
 \ll_N S^{-1}(1+|K||\,|y|^2-h\,|/S)^{-N}. \tag{5}
\]
This provides a short integer-shift model. It gives a power-saving truncation \(|\,|y|^2-h\,|\le R^\eta S/|K|\) in every nonzero numerator band. At \(|K|\asymp S\), only shifts \(\ll R^\eta\) contribute. At shift zero (4) has no oscillation, and the sum over large \(K\) can reconstruct the original shell. Formula (5) alone does not estimate the high-numerator remainder after volume subtraction.
