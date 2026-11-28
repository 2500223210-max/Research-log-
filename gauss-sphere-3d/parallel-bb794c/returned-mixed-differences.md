# Two differences and four Kloosterman traces

This continues the [square-label bilinear estimate](returned-square-label-differencing.md). Its main additional arithmetic input is Corollary 3.3 for the rank-two Kloosterman sheaf in [Fouvry–Kowalski–Michel, A study in sums of products](https://people.math.ethz.ch/~kowalski/sums-of-products.pdf). Throughout, \(m\asymp N>0\), \(|k|\asymp V=QK/A\gg1\), \(A=t\sqrt{N/D}\), \(Z=\sqrt{ND}\), \(P=\sqrt Z\), and \(N\ll D\). Split both signs of \(k\) and rescale the even labels in the case \(4\mid q\). Denominators and square labels are treated in dyads, with \(q\asymp Q\). The normalized individual arithmetic coefficient is \(T_q(m;k)\) from the preceding note. The real phase is \(f(m,k)=c\sqrt{m(q_0u-c's_0 k/q)}\), with smooth bounded scaled amplitudes after extracting the physical prefactor.

Apply a difference in \(k\) of length \(H\) by the Hilbert-space van der Corput inequality as before, then a difference in \(m\) of length \(L\) to each resulting single determinant correlation. The four integer arguments in the doubly shifted trace product, in some order, are
\[
    T_q(m;k),\quad T_q(m;k+h),\quad
    T_q(m+l;k),\quad T_q(m+l;k+h),\qquad
    1\le h\le H,\ 1\le l\le L.
\]
Conjugations do not affect the local square-root bound at good odd primes, where the usual normalized Kloosterman sum is real.

### Averaged complete four-trace bound

Take any additional additive Fourier frequency modulo \(q\); it need not be coprime. At a prime \(p\parallel q\) not dividing
\(l k(k+h)h(2k+h)\), the local normalized functions are classical \(\mathrm{Kl}_2\) composed with the four affine maps with slopes \(c k^2,c(k+h)^2\) and translated inputs \(m,m+l\), where \(c\) is a unit from the CRT normalization and any \(\bar4\) factor. All four maps are distinct in \(\mathrm{PGL}_2(\mathbb F_p)\). Corollary 3.3 of the cited paper applies even for zero additive frequency and gives \(O(\sqrt p)\). Any convention discrepancy at a zero of one of the affine maps changes the sum by \(O(1)\), as the two original Kloosterman indices are primitive on the good prime. At a bad simple prime all local factors with unit second index have bounded pointwise size. If one of \(k,k+h\) vanishes mod \(p\), that label is a normalized Ramanujan sum: its size is \(O(p^{-1/2})\) off zero and \(O(\sqrt p)\) at zero. Considering the two possible positions \(m=0,-l\) gives the trivial local bound \(O(p)\), except when \(p\mid l,k,h\), in which case \(O(p^2)\) suffices. Indeed when exactly one label vanishes and \(p\mid l\) only its two repeated factors can spike, and when both labels vanish with \(p\nmid l\) their spikes are at two distinct positions. This gives a uniform majorant regardless of the additive frequency.

Write \(q=sq_1\), where \(s\) contains the full prime powers of exponent at least two and \(q_1\) is composed of primes of exact exponent one. At \(s\) the ordinary individual Weil bound gives, for the product of four normalized terms after summing in \(m\),
\[
   \ll t^\epsilon\sum_{m\bmod s}(m,s)(m+l,s)
   \ll t^\epsilon s(s,l).
\]
Expand both gcd's by divisors, use compatibility \((d,e)\mid l\), and count solution classes; each contributes at most \(s(d,e)\) after the two divisor weights. The conductor-four case is included, since the fixed character may be split into additive shifts of the first index by \(\pm q/4\), and its two-adic part increases the gcd with \(q\) by at most four. Thus, putting \(M_0=k(k+h)h(2k+h)\ne0\), a bound for the complete Fourier transform is
\[
   t^\epsilon\sqrt q\, s^{1/2}(s,l)
      (q_1,M_0)^{1/2}(q_1,l)^{1/2}(q_1,l,k,h).
\]
Its factor following \(\sqrt q\) has mean \(O(t^\epsilon)\) in \(l\le L\), \(q\asymp Q\), for each fixed \(k,h\) on these dyads. To see this, fix \(s,q_1\), set \(g=(q_1,k,h)\), and split \(q_1\) into the coprime factors \(g\) and \(q_1/g\). The \(l\)-dependent factors are bounded by \((s,l)(q_1/g,l)^{1/2}(g,l)^{3/2}\). These three moduli are pairwise coprime. Divisor expansion and summation \(l\le L\) cost \(L t^\epsilon g^{1/2}\): a triple product dividing some \(l\) is at most \(L\), so its count is at most \(L\) divided by that product. Multiplication by \((q_1,M_0)^{1/2}\) leaves at most \((q_1,M_0)\), since \(g\mid M_0\). Sum \(q_1\le 2Q/s\) to obtain \(O(t^\epsilon Q/s)\), then sum \(s^{1/2}\) over powerful \(s\), using \(\sum_{s\le2Q,\ s\text{ powerful}}s^{-1/2}\ll\log(2Q)\). This proof also gives the same averaged bound on each dyadic subinterval of \(l\asymp L_1\le L\), with \(L_1\) replacing \(L\).

The diagonal of the *first* shifted sequence inside the second difference has squared norm
\[
  \sum_{m\asymp N}|T_q(m;k)T_q(m;k+h)|^2
   \ll t^\epsilon N(q,k^2,(k+h)^2).
\]
The same divisor expansion uses \([d,e]\le C N\) on nonempty classes, each weighted by \(de\), leaving a factor at most \(N(d,e)\). For fixed \(k,h\) its denominator average is \(O(t^\epsilon N)\). The original undifferenced diagonal was already bounded uniformly.

### Real estimates and averaging the inequalities

The first phase difference in \(k\) has size \(W\asymp Kh/V\) on the \(m/N\) scale and is a scalar multiple of \(\sqrt m\). After shifting \(m\) by \(l\), the mixed difference has first and second scaled derivatives of modulus \(\asymp W l/N\) with bounded higher derivatives on the same scale. If \(Wl/N\ge1\), complete in \(m\): the scaled real Fourier coefficients have size \(O(N/\sqrt{Wl/N})\) on \(O(1+q Wl/N^2)\) principal frequencies, with rapid tails. If \(Wl/N<1\), the whole difference is just a bounded scaled symbol and use size \(O(N)\) on \(O(1+q/N)\) frequencies with rapid tails. With the arithmetic estimate above the averaged bound for a mixed correlation is consequently at most its arithmetic excess factor times
\[
     t^\epsilon\left(\sqrt q+\frac{N}{\sqrt q}
                         +\sqrt{q W l/N}\right).
\]
These are pointwise upper bounds before the harmless arithmetic mean, and no independence of the real and finite phases is required.

In detail let \(G_{q,k,h}\) be the first shifted \(m\)-sum. An application of van der Corput in \(m\), followed by averaging its right-hand side over \(q\), gives uniformly after averaging \(k,h\) on the stated ranges
\[
 \frac{\mathbb E|G_{q,k,h}|^2}{N^2}
 \ll t^{O(\eta)+\epsilon}
 \left( L^{-1}+\frac{\sqrt Q}{N}+Q^{-1/2}
             +\sqrt{AHL/N^3}\right).
\]
Here the average of the shifted diagonal just discussed handles the first term, all sums on the right are nonnegative, and \(QK/V\asymp A\). Bound \(h,l\) in the real factor by \(H,L\), and then use the already uniform positive arithmetic averages. The preceding Hilbert-space square-label difference and Cauchy in \(q,k,h\) therefore bound the original absolute mean of the bilinear sum relative to its trivial moduluswise cost by
\[
 t^{O(\eta)+\epsilon}\left(
 H^{-1/2}+L^{-1/4}+(Q/N^2)^{1/8}+Q^{-1/8}
                          +(AHL/N^3)^{1/8}\right).                    \tag{1}
\]
Choose \(H\asymp\min(V,(N^3/A)^{1/7})\), \(L\asymp H^2\), whenever both are at least one; use suitable small constant multiples and integer roundings. Because \(A\gtrsim N\), \(L\ll N^{4/7}\) is admissible. The last term of (1) is bounded by \(H^{-1/2}\). If the formal optimum in \(H\) is smaller than one the previous moduluswise bound is stronger than its formal extension. For a bounded \(V\) the earlier estimate is already as good as the bounded-shift part of (1).

### Consequence for the signed finite sum and the whole low spectral family

On \(Q\le A\), each term in (1) multiplies the original increasing bound \(KP\sqrt Q\); combine it with the decreasing bound \(\sqrt A P K^{3/2}/\sqrt{NQ}\). The elementary inequality \(\min(X_1+\cdots+X_s,Y)\le\sum_i\min(X_i,Y)\) permits these independent comparisons. On the unconstrained optimum for \(H\), the resulting bound is
\[
 t^{2/7} K^{5/4}D^{3/28}N^{1/28}.
\]
Take its minimum with \(t^{2/7}K^{9/7}D^{1/7}N^{-1/14}\) from the [single determinant difference](returned-determinant-differencing.md); they meet at \(N^3=KD\), giving \(t^{2/7}K^{53/42}D^{5/42}\). If that single determinant difference is unavailable because \(QZ<N^2\), the independent cross-completion simply gives \(K\sqrt D\) instead.

For the \(Q^{-1/8}\) term of (1), the increasing/decreasing balance is \((t^3 K^{17}D^2N^2)^{1/14}\). Its intersection with that same decreasing-in-\(N\) determinant estimate occurs at \(N^3=tK\), giving \(t^{11/42}K^{53/42}D^{1/7}\). The \((Q/N^2)^{1/8}\) term directly balances at \((t^5 K^{23}D^2)^{1/18}\), sufficient when \(K\le t^{11/23}\). If the optimum is limited by \(H=V\), the associated leading term is \(t^{1/2}\sqrt{KN}\), sufficient for \(N\le t/K\); at larger \(N\) use \(t^{5/14}K^{19/14}\), as in the preceding bilinear note. This latter term allows \(K\le t^{9/19}\). All comparisons permit an arbitrarily small power of slack.

The first two combined powers are at most \(t\) for \(D\ll t\), \(K\le t^{25/53}\), and the remaining terms allow larger powers. The high-modulus, low-index and low-edge regimes and the source and returned continuous subtractions have already been covered in the [determinant difference](returned-determinant-differencing.md) and [low-edge return](low-edge-denominator-kuznetsov.md). Parameters where the separated stationary expansion is needed have the same fixed power gaps as there because \(25/53<1/2\). Thus the whole family of smooth signed tempered cuspidal blocks on the sharp trace is at target through the spectral exponent \(25/53\). The complementary high Bianchi spectrum remains open.
