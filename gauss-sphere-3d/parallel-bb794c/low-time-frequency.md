# Low time frequencies for a fixed Lorentz trace

Consider the [integer-time Fourier formula](weight-one-bessel.md) for the interval \(1\le d\le J\le4t\), with \(t\) a large positive integer, \(q\asymp Q\) odd, and \(Q\le t\). In the Kloosterman sum write the reduced additive numerator in centered form \(a\), and localize it to a smooth block \(A\le |a|\le 2A\), \(A\ll Q\), a fixed distance from nonzero multiples of \(q\). For a sufficiently small absolute \(c>0\) (depending only on the dyadic support conventions), suppose
\[
 (J+1)A^2\le cQ^2,\qquad B\le c\,Q^2/(tA).
 \tag{1}
\]
Then all integer time-Fourier frequencies \(|b|\le B\) together contribute \(O(1)\) to this normalized \(q,a\) block, for fixed smooth cutoffs and with the actual varying weight of the three-square expansion. The implicit constant is independent of \(t,J,A,B,Q\). Summing admissible dyadic blocks thus costs at most \(O(\log^2(2t))\), within the target for this subfamily. In the range \(Q=t^{3/4}, A=t^{1/8}, J\asymp t\) this removes time frequencies as large as a small constant times \(t^{3/8}\).

Here the normalized shell is divided by \(t\). The harmless fixed \(2\pi\) factor from the exact shell expansion can be restored. We take the Fourier representative with \(|b|\le q/2\) or use a smooth periodic partition of unity in \(b/q\). Under (1) \(B\) is already a sufficiently small fixed fraction of \(Q\), since \(Q\le t,\ A\ge1\).

**Proof.** For fixed \(a,q\), sum \(e(da/q)\) for \(1\le d\le j\) as a difference of two endpoint exponentials divided by \(1-e(a/q)\). It suffices to prove a bound uniform in \(j\le J\) for each of these endpoints. With the true weight
\[
 U(q,d)=\frac{\sqrt{t^2-d}}t V_1(q/\sqrt{t^2-d}),
\]
summation by parts expresses the answer as the terminal endpoint with coefficient \(U(q,J)\) and a sum of partial endpoints weighted by \(U(q,j)-U(q,j+1)\). The latter have size and all fixed \(q/Q\) derivative bounds \(O(t^{-2})\) on the stated ranges. Since \(J\le4t\), estimating those terms by the same proof costs \(O(1)\) in total. The cutoff in \(q\) and the smoothly localized numerator can be included in the amplitude.

The positive or negative endpoint \(d_0\) occurring in the phase has \(|d_0|\le J+1\). By additive reciprocity,
\[
 e(\overline{4a}\,b^2/q)
 = e(-\bar q\,b^2/(4a))e(b^2/(4a q)).
\]
This identity is on \((4a,q)=1\), with the usual signed-modulus convention if \(a<0\). The complete multiplier \(1_{(4a,q)=1}\chi_{-4}(q)e(-\bar q b^2/(4a))\) is bounded and periodic in \(q\) of period \(4|a|\). For fixed \(a,b,d_0\), the remaining oscillation is \(e(C/q)\), where
\[
 C=t b+b^2/(4a)+d_0 a.
\]
After factoring \(1/(|a|Q)\), the smooth amplitude, including \(q^{-2}/(1-e(a/q))\), has bounded rescaled derivatives. Conditions (1) imply \(4|a C|/Q^2\) is smaller than a suitable constant. Complete the periodic multiplier and apply Poisson in \(q\). Its normalized Fourier coefficients are bounded by 1. On \(q\asymp Q\) every nonzero dual mode \(k\) has phase derivative in the rescaled variable bounded below by a constant times \(|k|Q/|a|\). Further derivatives of \(C/q\) are \(O(|C|/Q)\). Repeated integration by parts bounds the sum of the nonzero terms by \(O_N(|a|^{-1}(|a|/Q)^N)\). The zero mode similarly costs \(O_N(|a|^{-1}(1+|C|/Q)^{-N})\).

On the allowed \(b\)-interval, \(dC/db=t+b/(2a)\asymp t\). Summing the zero-mode bound over \(b\) thus costs \(O(|a|^{-1}(1+Q/t))=O(|a|^{-1})\). This estimate includes possible near cancellation with \(d_0a\) and does not assume that every remaining phase is large. For the nonzero modes the cost summed over \(b\) is at most a constant times
\[
 \frac1{|a|}(1+B)(|a|/Q)^N\ll\frac1{|a|},
\]
because \(B\ll Q^2/(tA)\) and \(Q\le t\). Finally sum \(1/|a|\) on the chosen dyadic block. This proves the assertion for odd \(q\). No cancellation has been claimed for \(B\gg Q^2/(tA)\) from this argument.
