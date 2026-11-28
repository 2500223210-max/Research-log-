# A second reduction of the positive-frequency geometric sum

In [the physical row and notation](large-gaussian-multiples.md), the range \(g\ge c^{3/2}\) of the three actual positive-index Kuznetsov geometric rows contributes
\[
 O_{\varepsilon,W}(t^{1+\varepsilon})
\]
after summing any sharp interval \(1\le d\le D\le4t\). This strengthens the elementary \(g\ge c^2\) threshold. The new cancellation uses the quadratic phase in the genuine second index and the Fourier frequencies dual to \(g\). The statement includes the sign \((-1)^g\) at the half cusp. It controls a proper geometric subseries; the small-\(g\) rows and the automorphic continuous comparison are separate.

Take a small loss parameter \(\eta>0\). As in the earlier proof, \(Q=gc\lesssim4t\). Treat \(Q\le t^{10\eta}\) directly by the uncut Gaussian Poisson identity; its polynomial dependence on \(Q\) is admissible. For \(|4t-Q|\le C_0\) with \(C_0\) fixed large use the rescaled radial Fourier transform. Since \(c\le Q^{2/5}\), all positive frequencies are negligible. For the other dyads set \(Q\asymp P,\ 4t-Q\asymp U\), with \(\max(P,U)\asymp t\), and write \(n\asymp L^2\). Then \(L_{\rm phys}^2=4sQ-Q^2-4d\asymp PU\). The \(s\) integral removes all
\[
 L>t^\eta c\sqrt{U/P}
\]
by integration by parts. We may use sharp dyadic \(g\) intervals, including the original cutoff. Write
\[
 G=\min(P,U)/c,\quad F=L\sqrt{PU}/c,\quad B=Lt/\sqrt{PU}\asymp F/G.
\]
Here \(F\gg t^{1/10}\), \(B\gg1\), up to fixed constants (and \(L\ge1/\sqrt2\)). In low-\(P\) blocks \(F\gg t^{1/2}P^{1/10}\), and for high-\(P\) blocks \(F\gg t^{1/10}U^{1/2}\).

Open the top unit as in the earlier argument. Its two indices supply \(e(\alpha_0 d+\gamma n)\) with the reduced denominator of \(\gamma\) equal to \(c\) at infinity and one-half, or \(c/2\) at zero. For \(\alpha_0\ne0\bmod1\) put \(J=\|\alpha_0\|^{-1}\). The Bessel phases \(f=\pm\sqrt n L_{\rm phys}/c\) have \(|\Delta_d f|\ll t^\eta/P\), so \(J|\Delta_d f|\ll t^\eta c/P\ll1\). Discrete summation by parts in \(d\) before the \(g\)-transform gives two endpoint terms and \(O(D)\) difference terms. Their amplitudes are \(O(JF^{-1/2})\) and \(O(JF^{-1/2}/(PU))\). The same is true for all fixed derivatives in the scaled variables \(g/G\) (allowing a translated interval) and \(n/L^2\). These facts follow by differentiating the exact reciprocal difference denominator as in [the first reduction](large-gaussian-multiples.md). After summing differences \(D/(PU)\ll1\). The exceptional zero top at \(c=2\) was already handled by that reduction for \(g\ge4\); the smaller \(g\) there have \(Q\) bounded. In the rest of the proof suppress the common \(J\) and difference normalization.

## Transformation in the Gaussian multiple

In each Bessel phase apply the elementary sharp van der Corput transform in \(g\), with the seed shifting the dual integers by \(\sigma=0\) or \(1/2\). Its main frequencies \(k\in\mathbb Z+\sigma\) have \(|k|\ll B\). Put \(m=n+k^2\). The phase becomes
\[
 \psi_\pm=\frac{2}{c}\left(\pm\sqrt{s^2-d}\sqrt m-sk\right).
\]
Its stationary point obeys \(cg_*=2s\mp2\sqrt{s^2-d}\,k/\sqrt m\). Both follow by differentiating the circle \(\sqrt{4(s^2-d)-(cg-2s)^2}\). On the stationary range \(\sqrt m\asymp B\). In the interior \(\sqrt m\asymp L\asymp B\) follows from \(n\asymp L^2\); in either end sector the stationary slope has \(|k|\asymp B\). The original amplitude \(F^{-1/2}\) times \(|f''|^{-1/2}\) has size \(O(B^{-1})\).

For specificity the sharp transform is [Montgomery and Vaughan, Chapter 17, Corollary 17.15](https://public.websites.umich.edu/~hlm/math775/ch17.pdf). Translate the \(g\)-interval to the scale \(G\), without changing the absolute derivative parameters. The hypotheses hold with \(|f''|\asymp F/G^2,\ |f^{(j)}|\ll F/G^j\) for \(j=3,4\). For nonconstant amplitudes apply partial summation to the unweighted transform, obtaining the same error times supremum plus variation and the original amplitude evaluated at \(g_*\) on the main term. The error per original \(n\) is
\[
 O(F^{-1/2}\log(2t)+B^{-1}).
\]
If \(G<1\), the interval contains \(O(1)\) integers and its trivial bound \(O(F^{-1/2})\) is already within this error, with no main term. Summing the errors over a dyad of \(n\) gives \(O_\eta(t^\eta[L^2F^{-1/2}+L^2/B])\). At the frequency cutoff and \(c\ll P^{2/5}\), summing over \(c\) contributes at most \(t^{O(\eta)}[P^{1/5}\sqrt U+P^{4/5}U/t]\ll t^{1+O(\eta)}\). Logarithms, dyads, and the normalized top-unit sum are included at the end.

After removing \(1/B\), the stationary amplitude is a smooth function of \(n/L^2\) and \(k/B\) with bounded fixed derivatives on the relevant compact domains. In an end sector keep these two variables for this assertion. In the expression for \(cg_*\), use
\[
 1-\frac{|k|}{\sqrt m}=\frac{n}{\sqrt m(\sqrt m+|k|)}
\]
when subtracting near-equal quantities. Its right side, with all fixed scaled derivatives, is \(O(L^2/B^2)=O(PU/t^2)\), the required normalized end width. The offset from \(s-t\) and \(d\) is bounded on this width. This observation also verifies the bounds for the reciprocal-difference amplitudes. Smoothly extend off the stationary subinterval with fixed derivative bounds. In the end sectors this can be done on \(|k|\asymp B\) with a fixed subinterval in the ratios enlarged by a fixed multiplicative factor. In the middle sectors all denominators are bounded on a compact normalized interval. Separate the smooth \(n,k\) variables by a Fourier series or integral with summable coefficients. The stationary endpoint conditions for the original sharp \(g\)-interval have the form
\[
 a_1\sqrt m\le k\le a_2\sqrt m .
\]
On a fixed \(k\)-box of length \(O(B)\), finite Fourier expansion of this indicator costs \(O(\log(2B))\) in the sum of coefficient suprema over \(m\). Indeed for each \(m\) it is an interval of consecutive integers (or shifted integers), with coefficients \(\ll(1+\operatorname{dist}(\ell,M\mathbb Z))^{-1}\) on a discrete period \(M\asymp B\). Arbitrary dependence of these bounded coefficients on \(m\) is harmless in Cauchy below.

## The rational shift in the true second index

At infinity and zero write \(n=x^2+y^2\) for \(x,y\in\mathbb Z\). At one-half use \(x,y\in\mathbb Z+1/2\): their squared norms have exactly the given coefficients \(r_2(2n)\) for half-integral \(n\). Thus \(m=x^2+y^2+k^2\) has fixed fractional part zero or \(3/4\), respectively. The twist \(e(\gamma n)=e(\gamma m)e(-\gamma k^2)\) is exactly the rational shift of the third quadratic. The remaining phase is the product of a function of \(m\) of absolute value one and the linear phase \(e(-2sk/c)\).

The normalized smooth factor in \(n/L^2=(x/L)^2+(y/L)^2\) gives a smooth weight on a fixed planar box, which separates in \(x/L,y/L\) by Fourier expansion. Equivalently a Fourier mode \(e(jn/(C L^2))\) amounts to two fixed-box smooth quadratic weights with derivatives polynomial in \(j\); combined Fourier expansions have arbitrarily many decaying derivatives available. The extra \(k/B\) modes and the sharp endpoint Fourier characters only alter its linear twist. We may therefore weight the individual three variables by fixed smooth amplitudes and arbitrary linear phases, and admit coefficients of absolute value at most one depending on \(m\).

There are \(O(B^2)\) possible \(m\), so Cauchy cancels the leading \(B^{-1}\) and leaves the square root of
\[
 \sum_m\left|\sum_{m=x^2+y^2+k^2}
  w_1(x/L)w_2(y/L)w_3(k/B)e(\beta_1x+\beta_2 y+\beta_3 k-\gamma k^2)\right|^2.
\]
By Parseval this is exactly [the mixed, rationally separated theta sixth moment](rationally-separated-theta.md), bounded by
\[
 t^\varepsilon[L^2B+cL^2+L^4/c].
\]
This is uniform even for the highly asymmetric end sectors. At \(P\ll t,\ U\asymp t\) its square root is at most \(t^{O(\eta)+\varepsilon}c^{3/2}t/P\), since \(B,L^2/c\ll t^{2\eta}ct/P\). At \(P\asymp t\) it is at most \(t^{O(\eta)+\varepsilon}c^{3/2}\sqrt{U/P}\), since \(B,L^2/c\ll t^{2\eta}c\). The sum of the suppressed \(J\) over top units is \(O(c\log(2c))\), which cancels the original \(1/c\). Summing \(c\ll P^{2/5}\) in both ranges now gives \(O(t^{1+\varepsilon})\) with the internal loss parameters chosen sufficiently small. This proves the stated reduction.
