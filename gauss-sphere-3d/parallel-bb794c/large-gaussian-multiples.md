# The positive-frequency propagation sum for large Gaussian multiples

Write \(t\ge2,\ 1\le D\le4t\), and fix \(W\in C_c^\infty((-1,1))\). Use \(c\) for the level-four width-normalized modulus and \(Q=gc\). For every one of the three cusps, the following part of the actual geometric row is within the sharp sphere target:
\[
 \sum_c\frac1c\sum_{g\ge c^2}\epsilon_b(g)\sum_{n>0}\overline{b_b(n)}
 \sum_{d=1}^D \overline{S_{\infty,b}(d,-n;c)}
 \int W(s-t)\mathbf1_{L^2>0}J_0(2\pi\sqrt n L/c)\,ds
 \ll_{W,\varepsilon} t^{1+\varepsilon},\qquad
 L^2=4sQ-Q^2-4d.                                            \tag{1}
\]
The standard weight from the indexed coefficients \(\sqrt n\) cancels against the Kuznetsov normalization after including the physical \(d^{-1/2}\) and reverse-lift \(d\); the expression above is the resulting geometric row up to a fixed constant. The cusp \(1/2\) uses \(n=m/2\), \(m\) odd, and \(|b_b(n)|\ll_\varepsilon n^\varepsilon\) on all three rows. The bound concerns the complete \(g\) sum before absolute values, with arbitrary consecutive \(d\) endpoints, and requires neither GRH nor a conjecture on Maaß forms. The cusp phases and scaling matrices are in [the finite row calculation](kl-ramanujan-propagation.md).

Fix a small \(\eta>0\), to be chosen in terms of \(\varepsilon\). In the range \(Q\le t^{10\eta}\) use the [radial Fourier transform](../root_notes/exact-trace-propagation.md) before estimating. It is an identity against a smooth physical function supported where \(|j|^2\ll tQ\) and \(d\) ranges over a window of length \(O(Q)\) for each \(j\). Completing the planar Gaussian variable, as in the three finite row calculations, bounds all rows for a given \(c,g\) by \(O(tQ^A)\) for a fixed absolute \(A\); the separately subtracted zero vector is \(O(tQ^A)\) as well. There are \(O(t^{20\eta})\) candidate pairs. This proves the required bound for these small values after reducing \(\eta\).

The propagation cone implies \(Q\le4t+4\). If \(|Q-4t|\le C\) for a sufficiently large fixed \(C\), then \(Q\asymp t\). The smooth radial function in the cited identity, rescaled by \(\sqrt Q\), is a uniformly smooth compactly supported function on the plane for every \(d\le4t\). The integrated kernel is therefore \(O_{A,C,W}((1+\sqrt{Qn}/c)^{-A})\). Since \(c\le Q^{1/3}\), all positive frequencies here have arbitrary power saving.

For the remaining \(Q\) partition into dyadic intervals \(Q\asymp P\), \(4t-Q\asymp U\), so \(P,U\gg1\), \(\max(P,U)\asymp t\), and \(P>t^{10\eta}/2\). For the upper range choose \(C\) large enough for \(L^2\asymp PU\), uniformly on the support in \(s\) and all \(d\le4t+1\). The same comparability holds in the lower range since \(P>t^{10\eta}/2\) and \(U\asymp t\). For fixed \(c\), the \(g\) interval has length \(O(B)\), where \(B=\min(P,U)/c\). The sine of the Gaussian seed at the half cusp is just the linear phase \(e(g/2)\).

Put \(F=\sqrt{nPU}/c\), and \(f=\pm\sqrt n L/c\). Here \(F\gg t^\delta\) for a fixed \(\delta>0\) when the block contains positive \(n\). For instance \(c\ll P^{1/3}\) gives \(F\gg P^{1/6}U^{1/2}\gg t^{1/6}\) on the large-\(P\) side and \(F\gg t^{1/2}\) on the small-\(P\) side. Write \(J_0(2\pi F')\) on \(F'\asymp F\) as a sum of symbols of size \(O(F^{-1/2})\) times \(e(\pm F')\), with each fixed logarithmic derivative of the same order. Repeated partial integration in \(s\), using
\[
 |f_s|\asymp \sqrt{nP/U}/c ,
\]
removes all \(n>t^{2\eta}c^2 U/P\) up to \(O_A(t^{-A})\) after summing the polynomially many other variables. Denote the resulting upper bound for \(n\) by \(N\).

The decisive estimate in \(g\) is uniform on all dyads, including very asymmetric ones. We have
\[
 |f_{gg}|\asymp \frac{\sqrt n\,c\,t^2}{(PU)^{3/2}}=\lambda .
\]
This follows by differentiating the circle \(\sqrt{4(s^2-d)-(gc-2s)^2}\). For a symbol of size \(F^{-1/2}\) and bounded rescaled variation in \(g\), the second derivative test bounds its exponential sum by
\[
 \ll F^{-1/2}(B\sqrt\lambda+\lambda^{-1/2})
 \ll \frac{Bc t}{PU}+\frac{\sqrt{PU}}{t\sqrt n}\ll1 .        \tag{2}
\]
If \(B<1\) there are \(O(1)\) integers and the trivial estimate suffices. Formula (2) is uniform over subintervals; a factor \(e(g/2)\) has zero second derivative.

It remains important to implement the sharp \(d\) sum without losing \(t/P\) in the small-\(P\) range. Open each geometric Kloosterman sum. At fixed unit the \(d\) dependence is \(e(\alpha d)\) with \(\alpha=A/c\) at infinity and the half cusp, and \(\alpha=b/q\) at zero for \(c=2q\). The remaining unit phase is independent of \(g,d\). Let \(A_0(g,d)\) denote the Bessel amplitude and set \(\delta f(g,d)=f(g,d+1)-f(g,d)\). On these ranges
\[
 |\delta f|\asymp E:=\sqrt n/(c\sqrt{PU})\ll t^\eta/P,\qquad
 |\partial_d\delta f|\ll E/(PU),\qquad
 |\partial_d A_0|\ll F^{-1/2}/(PU).
\]
The same bounds hold after applying \(B\partial_g\) any fixed number of times. This is immediate by differentiating \(L^2\): its \(g\)-derivatives on the indicated \(B\)-scale are \(O(PU)\), and the same is true uniformly in \(d\).

If \(\|\alpha\|>0\), then \(\|\alpha\|\ge1/c\) and \(cE\ll t^\eta c/P\ll t^{-4\eta}\). Write \(R_d=(1-e(\alpha+\delta f(g,d)))^{-1}\), with \(|R_d|\ll J=1/\|\alpha\|\). If \(\alpha=0\), possible only for the zero cusp at \(c=2\), take \(J=E^{-1}\); the phase increment then has size \(\asymp E\ll1\). In either case \(|\partial_d R_d|\ll J/(PU)\), since \(JE\ll1\), and these bounds persist under \(B\partial_g\). Discrete summation by parts is exact: multiply \(A_0 R_d\) by \(e(\alpha d+f(g,d))-e(\alpha(d+1)+f(g,d+1))\). It produces two endpoint amplitudes \(O(F^{-1/2}J)\) and \(O(D)\) difference amplitudes \(O(F^{-1/2}J/(PU))\), all with the same rescaled \(g\) symbol estimates. Applying (2) to each and summing uses \(D/(PU)=O(1)\), giving \(O(J)\). This argument also applies before the remaining integration against \(W(s-t)\).

For nonzero top frequencies the sum over units of \(J\) is \(O(c\log(2c))\), cancelling the explicit \(1/c\). Thus each nonzero \(c,n\) row costs \(O(t^\varepsilon)\). Since \(c\ll P^{1/3}\),
\[
 \sum_{c\ll P^{1/3}}\sum_{0<n\le t^{2\eta}c^2U/P}1
 \ll t^{2\eta}U\ll t^{1+2\eta}.
\]
For the zero-frequency exception sum \(J=c\sqrt{PU/n}\) over positive \(n\le N\) at fixed \(c=2\), obtaining \(O(t^\eta c^2 U)\). There are \(O(\log^2 t)\) dyads. These estimates yield (1).

Thus the positive-frequency pointwise problem can be confined on the geometric side to \(g<c^2\), besides the continuous-spectrum matching and other spectral terms discussed in the parent calculation. The full untruncated Gaussian sum reproduces the original shell. Estimate (1) uses genuine signed dispersion of the complementary Gaussian multiples.
