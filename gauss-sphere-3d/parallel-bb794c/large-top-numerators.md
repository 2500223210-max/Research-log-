# Large top numerators extend the positive-frequency reduction to \(g\ge c\)

Keep the notation, sharp cutoffs and normalized top unit from [the theta dispersion calculation](theta-dispersion-propagation.md). For any fixed \(\delta>0\), the three positive-index geometric rows restricted simultaneously to
\[
 g\ge c,\qquad \delta c\le |A|\le c/2
\]
contribute \(O_{\varepsilon,\delta,W}(t^{1+\varepsilon})\), uniformly in a sharp determinant interval \(1\le d\le D\le4t\). This partial estimate uses the signs of the individual top units inside each fixed modulus.

Use the same initial blocks, edge reductions and notation \(P,U,L,F,B\) as in the cited proof. At the upper edge \(|Q-4t|\le C_0\), we now only know \(c\le\sqrt Q\), so the positive frequencies are no longer negligible. The radial rescaling still gives rapid decay for \(n\gg t^\eta c^2/Q\ll t^\eta\). There are only \(O(1)\) eligible integers \(Q\), their divisor counts are subpower, and the \(d\) sum for each unit is bounded after partial summation: the physical transform and its \(d\)-derivative are \(O_A((1+\sqrt{Qn}/c)^{-A})\), respectively \(O_A(Q^{-1}(1+\sqrt{Qn}/c)^{-A})\). This gives \(O_\varepsilon(t^\varepsilon)\) here. The small-\(Q\) contribution again follows by uncut planar completion with a fixed power of \(Q\).

On all other dyads set \(G_0=t/c\) and write \(A\asymp A_0\) for the absolute values of centered numerator representatives, with signs separated. Now \(c\ll\sqrt P\), which still ensures \(c|\Delta_df|\ll t^\eta c/P\ll1\). The derivative bounds for the sharp \(d\) sum previously used hold also as normalized derivatives in \(A/A_0\) with \(J\ll c/A_0\). Smooth separation of the reciprocal-difference symbols in this variable therefore costs only bounded factors. The linear phase in \(d\) is a coefficient of the outer unit only.

In each normalized endpoint or difference term apply the sharp \(g\)-transform as before. The error per original \(n\), with \(J\) removed, is \(O(F^{-1/2}\log(2t)+B^{-1})\). Summing over \(c\ll\sqrt P\), \(L\le t^\eta c\sqrt{U/P}\) now gives at most \(O(t^{O(\eta)}[\sqrt{PU}+PU/t])\ll t^{1+O(\eta)}\). At \(P\asymp t\), \(U\gg1\), \(F\gg\sqrt U\); if \(F\) is bounded, then \(U\) is bounded and the preceding near-front rescaling applies instead. For the other blocks \(F\gg1\) suffices for the \(J_0\) symbol and the sharp transform.

For the main terms, absorb the addition of \(k\)-linear Fourier modes into \(\beta\). The new fixed-\(n\) exponential sum has the form
\[
 X_n=\frac1B\sum_{k\in\mathbb Z+\sigma}w(k/B)
  e\!\left(\frac{\pm2\sqrt{s^2-d}}c\sqrt{n+k^2}+\beta k\right),
 \qquad \sqrt{n+k^2}\asymp B .
\]
In an end sector the smooth \(k\)-cutoff restricts \(|k|\asymp B\). In a middle sector \(L\asymp B\), so the last comparability is automatic. The symbols in \(n/L^2,k/B,A/A_0\) are separated as in the earlier proof. The sharp stationary interval is also separable for this estimate: for each \(n\), \(k/\sqrt{n+k^2}\) is strictly increasing. The allowed \(k\) form an interval depending on \(n\); use finite Fourier expansion on the fixed \(k\) box with coefficient suprema costing \(O(\log(2t))\). These coefficients may depend arbitrarily on \(n\). We remove their bounded suprema after applying the squared \(n\)-norm, where they multiply \(X_n\).

On \(n\asymp L^2\), in its fixed integer or half-integer progression,
\[
 \sum_n|X_n|^2\ll_\varepsilon t^\varepsilon
 \left[\frac{L^2}{B}+\frac{L^2\sqrt{G_0}}{B^{3/2}}
                    +\frac{B^{3/2}}{\sqrt{G_0}}\right].               \tag{1}
\]
The diagonal \(k^2=h^2\) gives the first term. For other pairs the second derivative in \(n\) of the difference of the two square-root phases is comparable to \(G_0|k^2-h^2|/B^5\). This follows by the mean value theorem on \((n+u)^{-3/2}\). The second derivative test followed by summing \(k,h\) gives the last two terms. The inverse-square-root term uses \(\sum_{|k|,|h|\ll B,\,k^2\ne h^2}|k^2-h^2|^{-1/2}\ll B\log(2B)\) by factoring \(k-h,k+h\). The large-square-root term only needs \(|k^2-h^2|\ll B^2\).

At fixed \(c\), take Cauchy in the top unit after the \(1/A_0\) normalization of its weight. The rational frequencies \(e(\gamma_A n)\) coming from the opposite index are spaced by at least \(1/c\). At one-half there is a single denominator-\(c\) row with \(n\) in a fixed half-integer progression; the other two cusps have denominator \(c\) or \(c/2\) as in the previous note. The one-variable additive large sieve on \(n\asymp L^2\) therefore bounds the normalized top/unit and \(n\)-sum by
\[
 \ll_\varepsilon t^\varepsilon
  \sqrt{\frac{c+L^2}{A_0}}
  \left[\frac{L^2}{B}+\frac{L^2\sqrt{G_0}}{B^{3/2}}
                    +\frac{B^{3/2}}{\sqrt{G_0}}\right]^{1/2}.         \tag{2}
\]
Here \(|b_b(n)|\ll_\varepsilon n^\varepsilon\) is absorbed in the norm. All three terms in brackets are nondecreasing in \(L\) since \(B=Lt/\sqrt{PU}\).

For \(P\ll t,\ U\asymp t\), insert \(L\le t^\eta c\sqrt{t/P}\) into (2) with \(A_0\gg_\delta c\), giving
\[
 \ll t^{O(\eta)+\varepsilon}\sqrt{ct/P}
 \left(c+\sqrt P+c^2t/P^{3/2}\right)^{1/2}.
\]
For \(c\ll\sqrt P\), the dyadic sum over \(c\) is \(O(t^{1+O(\eta)+\varepsilon})\); its two largest terms there are \(\sqrt{tP}\) and \(t\). For \(P\asymp t\), use \(L\le t^\eta c\sqrt{U/t}\). The resulting expression is
\[
 \ll t^{O(\eta)+\varepsilon}\sqrt{1+cU/t}
  \left(cU/t+U/\sqrt t+c^2/\sqrt t\right)^{1/2}.
\]
It is largest at \(U\asymp t,\ c\asymp\sqrt t\), where the full dyadic modulus sum is \(O(t)\) before losses. Reducing \(\eta\) completes the asserted bound. Formula (2) retains an explicit intermediate-numerator tradeoff; the small top frequencies are outside this uniform claim.
