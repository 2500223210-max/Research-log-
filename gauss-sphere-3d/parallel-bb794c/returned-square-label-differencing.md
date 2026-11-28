# Bilinear differencing in the nonzero square Fourier labels

In the high-return notation \(Z=\sqrt{ND}\), \(P=\sqrt Z\), \(A=t\sqrt{N/D}\), \(V=QK/A\gg1\), start with the exact signed finite sum obtained after the first physical time-coordinate Poisson and the real stationary integrations in the [cross-completion proof](returned-cross-completion.md). At a modulus \(q\asymp Q\), the two actual variables are the integer determinant \(m=4n\asymp N\) and a nonzero integer \(|k|\asymp V\). Split the signs of \(k\). For \(4\mid q\) use the integer \(k/2\) as the summation variable; constant factors in its range and phase have no effect. Up to fixed constants call the square-index variable \(k\) on both branches, and let \(T_q(m;k)\) denote the complete Kloosterman sum divided by \(\sqrt q\). It has inverse index a fixed unit multiple of \(k^2\), possibly \(\bar4\, k^2\) at odd \(q\), and the conductor-four character in the even case. The exterior factor for each signed sum over \(m,k\) is \(\asymp AP/(NQ^{3/2})\). Its remaining phase and amplitude have the form
\[
       f(m,k)=c\sqrt{m(q_0u-c's_0k/q)},\qquad b_0(m/N,k/V,q/Q)
\]
with fixed nonzero real constants, \(s_0\asymp t\), \(u\asymp D\), and \(|s_0k/(qu)|\asymp K/Z\ll1\). The amplitude has bounded fixed scaled derivatives. Small powers from stationary expansions can be included throughout. In particular the phase common to all \(k\) at leading order is genuinely the same signed square-root phase in \(m\).

For \(N^2\gtrsim A\), put \(H_*= (N^2/A)^{1/3}\) and \(H\asymp\min(V,H_*)\), decreasing by a fixed constant if needed to respect the support in the shift. The finite denominator dyad bound is
\[
              \ll t^{O(\eta)+\epsilon}\frac{KP\sqrt Q}{\sqrt H}.       \tag{1}
\]
If \(H\) is bounded the former moduluswise estimate gives the same bound with a fixed factor. The argument holds for \(N\le D\), so \(A\gg N\) up to fixed constants.

### The completed correlation

For \(h\ge1\) in the shifted square label apply the full \(m\)-Fourier transform as in the [determinant difference computation](returned-determinant-differencing.md). After the sum over \(m\bmod q\), the correlation of \(T_q(m;k+h)\) and \(\overline{T_q(m;k)}\) becomes a unit sum over \(x,x+b\) with phase
\[
        c_q(k+h)^2/x-c_q k^2/(x+b) \pmod q
\]
at additive frequency \(b\), where \(c_q\) is an invertible residue on the odd part of \(q\). Reflecting the signs of \(m,b\) or conjugating all factors only changes the display by harmless signs. At a prime \(p\parallel q\), if \(b\ne0\bmod p\) and at least one of the two square labels is nonzero modulo \(p\), there is at least one simple pole and the rational additive Weil bound is \(O(\sqrt p)\). If \(b=0\) the phase reduces to a constant multiple of \(h(2k+h)/x\), whose sum over units is bounded except when \(p\mid h(2k+h)\). The remaining degeneracy in the two-distinct-pole case, \(p\mid k,k+h\), also divides this same integer. Thus, with \(s=q_{\rm pow}\) the entire powerful part of \(q\), and \(q_1=q/s\) its squarefree part consisting of primes of exact exponent one, the correlation has absolute bound
\[
        \ll_\epsilon q^{1/2+\epsilon}s^{1/2}(q_1,h(2k+h))^{1/2}.
\]
Here the whole two-adic factor, if present, was estimated trivially inside \(s\). On a negative \(k\) dyad keep \(k,k+h\) of the same sign by fixed enlargements or by reflection first; in particular \(h(2k+h)\ne0\). Although \(k,h\) are small compared with many moduli, for each fixed pair the *denominator average* satisfies
\[
   \sum_{q\asymp Q}q_{\rm pow}^{1/2}(q_1,h(2k+h))^{1/2}
     \ll_\epsilon t^\epsilon Q.
\]
Indeed sum first over powerful \(s\le2Q\) and bound the remaining sum over all \(q_1\le2Q/s\) by \(O((Q/s)t^\epsilon)\) by a divisor expansion. The sum \(\sum_{s\le2Q,\,s\text{ powerful}}s^{-1/2}\ll\log(2Q)\), by the elementary representation \(s=a^2 b^3\). The diagonal mean in \(m\) is \(O_\epsilon(t^\epsilon N)\) for each \(k,q\), as in the preceding determinant proof.

### Differencing before the modulus sum

At fixed \(m,q\), apply the finite van der Corput inequality to the \(k\)-sum, with \(h\le H\). Sum that inequality in \(m\), keeping the real parts of the shifted sums until after summing in \(m\). This order preserves cancellation in the common determinant variable. Equivalently one may apply the vector-valued difference identity in the Hilbert space \(\ell^2_m\) and then use Cauchy in \(m\) to bound the scalar bilinear sum. For each \(h,k\), the difference phase in \(m\) is again a constant multiple of \(\sqrt m\), with magnitude
\[
 \asymp Z\frac{s_0h}{qu}\asymp Kh/V.
\]
The first and second scaled derivatives on the \(m/N\) dyad have this same magnitude. Completing the \(m\)-sum brings \(O(qKh/(VN))\) frequencies, as \(qKh/(VN)\asymp Ah/N\gtrsim1\) uniformly. The second-derivative test, including the smooth product amplitude in \(m/N\), costs \(O(N/\sqrt{Kh/V})\) per such frequency. Nonstationary tails have the same total bound as in the linked determinant difference argument. Thus the normalized shift contribution is bounded by
\[
  t^\epsilon q_{\rm pow}^{1/2}(q_1,h(2k+h))^{1/2}\sqrt{qKh/V}.
\]
Let \(S_q\) be the full normalized \((m,k)\)-sum before its common exterior factor. Cauchy in \(m\), the Hilbert-space difference inequality, and the denominator average now give
\[
 \frac1Q\sum_{q\asymp Q}|S_q|^2
 \ll t^\epsilon N\left(\frac{NV^2}{H}
               +V^2\sqrt{QKH/V}\right).
\]
For clarity the off-diagonal on the right arises from \((V/H)\sum_{h\le H}\sum_{k\asymp V}\sqrt{QKh/V}\) after the common smooth support is enlarged. No cancellation between distinct moduli is required at this step. Cauchy in \(q\) returns an absolute mean over moduli. Relative to \(NV\), the square root bound is \(\ll t^\epsilon(H^{-1/2}+(AH/N^2)^{1/4})\), proving (1) with the chosen \(H\). Both finitely many parity/sign branches obey the same estimate by using their respective normalized complete coefficients. The old exterior factor with \(O(Q)\) moduli and \(NV\) indices is exactly of order \(KP\sqrt Q\).

### Combining the ranges

For \(V\ge H_*\ge1\), combining the increasing bound (1) with the decreasing second-Kuznetsov bound \(\sqrt A\,P K^{3/2}/\sqrt{NQ}\) valid on \(Q\le A\), gives the square root of their product,
\[
               t^{1/3} K^{5/4} D^{1/12}.                              \tag{2}
\]
Indeed the former moduluswise crossing acquires the factor \(A^{1/12}N^{-1/6}\); all powers of \(N\) cancel. For \(H_*<1\) the old moduluswise estimate itself is even smaller than the formal extension needed for (2). For \(1\le V<H_*\), (1) gives \(KP\sqrt{Q/V}=t^{1/2}\sqrt{KN}\), sufficient for \(N\le t/K\). If \(N>t/K\), instead use the [determinant difference and second Kuznetsov](returned-determinant-differencing.md), whose joint cost is
\[
 t^{2/7}K^{9/7}D^{1/7}N^{-1/14}
       \ll t^{5/14}K^{19/14}
\]
for \(D\ll t\). This is at most \(t\) when \(K\le t^{9/19}\). If its completion condition \(QZ\gtrsim N^2\) fails the simpler cross-completion gives \(K\sqrt D\ll t\). Denominators \(Q>A\) were already covered by \(t^{-1/4}K^{9/4}\), and \(V\) below a small fixed constant has no nonzero physical time label.

For \(D\ll t\) the uniform cost in (2) is \(\ll t\) when \(K\le t^{7/15}\). The large-conductor requirement and real stationary expansion used only where the former \(t^{1/4}K^{5/4}(ND)^{1/8}\) exceeds \(t\) still have fixed power margins, since \(K<t^{1/2-\delta}\). Elsewhere the original estimates apply. The low-edge and folded low-index range was already extended to \(N_c\le K\) in the preceding note. Thus the signed smooth real cuspidal bands through \(t^{7/15}\) in the sharp trace have the target \(O_\epsilon(t^{1+\epsilon})\) cost. The uncontrolled higher bands remain part of the full pointwise problem.
