# A reciprocal trace formula for each numerator

Use the [three actual basepoint cusp rows](kl-ramanujan-propagation.md), with the same physical normalization as in [the large Gaussian multiples estimate](large-gaussian-multiples.md). Choose
\[
 W=\mathbf1_{[-1/2,\,1/2]}*\eta,\qquad \eta\in C_c^\infty((-1/4,1/4)),\quad \int\eta=1 .
\]
This is a smooth integer-trace isolator with \(W(0)=1\), \(W(j)=0\) for other integers and \(\widehat W(j)=0\) for every nonzero integer. The latter identity is needed for a single-numerator estimate; mere smooth compact support gives an additional leading term.

Put \(Q=gc\), \(L^2=4sQ-Q^2-4d\). For \(4\mid c\), \(A\bmod c\) ranges over the units at infinity. For \(c=2q\) with \(q\) odd the half cusp gives odd units \(A\bmod c\), and zero gives \(A=2b\) for the units \(b\bmod q\). Choose centered representatives with either single convention at the tie. Write \(K=gA\). The uncut planar Gaussian frequency sum for this one unit, with factor \(1/c\) and omitting universal spectral factors, is
\[
 \frac{i}{2}\sum_{k\in\mathbb Z^2}
 \int W(s-t)e(-Ks)\mathbf1_{L^2>0} J_0(\pi |k|L)\,ds.                 \tag{1}
\]
Here each row includes its entire original Gaussian lattice, including the origin at infinity and zero. To obtain the positive Fourier indices in the actual spectral row one subtracts this term afterwards. At the half cusp only odd norms occur before transformation and there is no initial origin. Formula (1) is exact for every \(d>0\) and sufficiently large integer \(t\) in the physical range.

Indeed perform the original two-dimensional Poisson completion against the smooth physical \(W\) first. Its per-unit output, with \(z=d+|j|^2\), is
\[
 \frac{i}{2\pi Q}\sum_{j\in\mathbb Z^2}W(s_j-t)e(-Ks_j),\qquad
 s_j=Q/4+z/Q .                                                       \tag{2}
\]
At infinity this follows from \(e_c(-Az)=e(-K s_j)\). At zero the character is \(e_q(-bz)\) and \(K=2bg\). At one-half the contribution \((-1)^{g+z}e_q(-\overline2 A z)\) equals \((-1)^g e_{2q}(-A z)=e(-Ags_j)\); \(A,q\) are odd. The factor in (2) follows either by scaling the planar transform or directly from \(d(L^2/4)/ds=Q\). Applying ordinary Poisson summation again to the smooth function in (2) gives (1), since \(2\pi r\,dr=\pi Q\,ds\), \(2r=L\). In particular the formula includes the two-dimensional origin without a wavefront half-mass ambiguity.

For each fixed even \(Q\), the pairs of actual cusps, \(g\) and numerators above represent every \(K\bmod Q\) exactly once. Given the reduced denominator \(r=Q/(Q,K)\), use \(c=r\) at infinity if \(4\mid r\), \(c=r\) at the half cusp if \(r\equiv2\bmod4\), and \(c=2r\) at zero when \(r\) is odd. In the last case \(2r\mid Q\) since \(Q\) is even and \(r\) odd. The image of the centered representatives is the centered residue system modulo \(Q\).

## An actual subset at the pointwise target

For every \(\varepsilon>0\) there is \(\eta_0>0\) such that the sum of the actual **positive-index** geometric rows with \(0<|A|g\le t^{\eta_0}\), over all \(c,g,A\) and every sharp interval \(d\le D\le4t\), is \(O_{W,\varepsilon}(t^{1+\varepsilon})\). This includes \(g=1,|A|=1,c\asymp t\), where the top \(d\)-frequency can coincide with the physical derivative in the original positive-index representation. We establish the bound before summing over \((g,A)\), which here costs \(O(t^{2\eta_0})\).

Fix such \(g,A\). Both \(g,|A|\le t^{\eta_0}\). For \(Q\le t^{10\eta_0}\) use (2) trivially: \(|j|^2\ll tQ\), and for each \(j\) the support restricts \(d\) to \(O(Q)\) integers. For \(|Q-4t|\le C\) with fixed sufficiently large \(C\), only \(O_C(1)\) values of \(Q\) occur. In (1), the \(k=0\) contribution is bounded trivially by \(O_C(t)\). For \(k\ne0\), the radial function in (2) is supported on \(|j|\ll_C\sqrt Q\), and after rescaling by \(\sqrt Q\) its fixed order derivatives are \(O_{C,W,m}((1+|K|)^m)\). Thus the sum of nonzero dual frequencies is negligible after choosing the derivative order large, for \(\eta_0<1/10\) and \(Q\asymp t\).

In all other dyads \(Q\asymp P,\ 4t-Q\asymp U\) we have \(\max(P,U)\asymp t\), \(\min(P,U)\gg1\), \(L^2\asymp PU\) throughout the integration, and \(P>t^{10\eta_0}/2\). Consequently the new \(k=0\) term is precisely \(e(-Kt)\widehat W(K)=0\). Set \(\xi=|k|\ge1\). Integration by parts in \(s\) discards
\[
 \xi>t^{\eta_0}(1+|K|)\sqrt{U/P}
\]
to arbitrary power, as the two Bessel phases have \(s\)-derivative \(\asymp\xi\sqrt{P/U}\). The symbol amplitude of \(J_0(\pi\xi L)\) is \(O((\xi\sqrt{PU})^{-1/2})\). For fixed \(A,g\) the allowed \(c\) form \(O(|A|+1)\) progressions of modulus \(M\ll1+|A|\), with the centered-representative condition restricting only the interval. Indeed coprimality with \(A\) (or \(A/2\) at zero) and a residue class modulo four suffice. In the progression coordinate \(c=c_0+M\ell\), the interval length is \(O(\min(P,U)/(gM))\). The magnitude of the second derivative of \(f=\pm\xi L/2\) in \(\ell\) is comparable to \(\xi (gM)^2t^2/(PU)^{3/2}\). After multiplying by the Bessel amplitude the second derivative test yields
\[
 O\left(\frac{\min(P,U)t}{PU}+\frac{\sqrt{PU}}{\xi gM t}\right)=O(1)
\]
on each progression and each subinterval. An interval shorter than a lattice step can instead be treated by the trivial bound.

In the sharp \(d\)-sum, the phase increment has size \(\asymp \xi/\sqrt{PU}\ll t^{2\eta_0}/P<1/4\) for sufficiently large \(t\). Use the same exact discrete summation by parts as in the [large-multiples calculation](large-gaussian-multiples.md). The reciprocal denominator has size \(J\asymp\sqrt{PU}/\xi\); one \(d\)-derivative costs \(1/(PU)\) relative to its size, also after one derivative in the rescaled progression coordinate. The Bessel amplitude has the same derivative property. The sum over each progression and \(d\) therefore costs \(O(J(1+D/(PU)))=O(J)\). Summing over nonzero \(k\) costs
\[
 \ll \sqrt{PU}\sum_{0<|k|\le t^{\eta_0}(1+|K|)\sqrt{U/P}} |k|^{-1}
 \ll t^{\eta_0}(1+|K|)\,U.
\]
Together with the number of progressions, the number of \(g,A\) and the dyadic losses this is \(O_\varepsilon(t^{1+\varepsilon})\) after reducing \(\eta_0\).

Finally subtract the original Gaussian origin at infinity and zero. Its geometric factor for each numerator is \(c^{-1}e(-Ad/c)\), times a bounded phase independent of \(d\), times the integral of \(W\) over \(s>Q/4+d/Q\). The integral has bounded total variation in \(d\). For nonzero centered \(A\), partial summation costs \(O(1/|A|)\) after dividing by \(c\). There are \(O(t/g)\) possible \(c\), so even after summing \(g,A\) these terms are \(O(t\log^2(2t))\). The separate \(A=0\) occurs only at the width-two zero cusp and is included for \(g\ge4\) in the previously proved large-multiples bound. This establishes the positive-index assertion above.
