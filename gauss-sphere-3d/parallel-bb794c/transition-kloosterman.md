# Completing the rational denominator across the endpoint transition

Assume \(R\asymp T\asymp t\), \(t\in\mathbb Z\), and \(|R-t|T\ll U\) with \(1\le U\le cT\). Write \(E_I\) for the normalized signed wave with \(j=n^2+u,\ u\in I\) as in the original square-offset note, for any hard subinterval of either \(|u|\asymp U\) dyad. Then the denominator completion below gives, allowing \(t^\epsilon\) throughout,
\[
 E_I\ll_\epsilon t^\epsilon(1+U/\sqrt T)\quad\hbox{under Dirichlet GRH}.
\]
In particular the hard transition \(|R-t|T\asymp U\) permits a full \(U\le\sqrt T\) target interval without a separated-slope hypothesis. This estimate is for signs retained among the offsets. It gives a special moving neighborhood, not a uniform result for every fractional endpoint at that width.

Take a smooth Whitney cutoff about \(u_0\asymp\pm U\) of width \(1\le w\le U\), with bounded fixed derivatives in \((u-u_0)/w\). Boundedly many such cutoffs per scale recover a hard interval down to unit endpoint layers. Windows \(w\le t^{c\eta}\) or \(U\le t^{c\eta}\) are covered trivially, for an arbitrarily small fixed \(\eta>0\). Truncate the rational density expansion at \(q\ll C\) as in the original square-offset note. The individual GRH error costs \(O_\epsilon(t^\epsilon w/\sqrt C)\). The dyadic odd and \(4\)-divisible denominator weights are fixed smooth functions of \(q/C\), by the smooth numerator truncation; all fixed derivatives on each \(q\asymp Q\) are bounded after scaling. One can insert a usual smooth dyadic partition of unity in \(q\).

After two-variable Poisson the archimedean phase is
\[
 R\sqrt{n^2+u}-(t+k/q)n-(h/q)u .
\]
The quadratic arithmetic factor at odd \(q\) equals a fixed constant times
\[
 q^{-2}\chi_{-4}(q)e_q(k^2\overline{4h}),\qquad (h,q)=1.
\]
In fact the \(u\)-sum sets the input numerator \(a=-h\bmod q\); completion in \(n\) gives the exponent \(+k^2\overline{4h}/q\), while the four quadratic characters cancel to \(\chi_{-4}(q)\). For \(q=2\bmod4\) the factor vanishes. For \(4\mid q\), \(h\) must be odd, \(k=2k'\) even, and the factor is a fixed constant times \(q^{-2}\chi_{-4}(h)e_q(k'^2\bar h)\), from the even Gauss formula. The coefficient at every retained mode is \(O(q^{-2})\).

On \(q\asymp Q\) the relevant integers satisfy \(h\asymp Q,\ |k|\ll QU/T\); outside enlarged ranges integration by parts in \(u\), respectively \(n\), gives arbitrary power saving since \(w,U\ge t^{c\eta}\). For the \(k=0\) row one needs no denominator cancellation. If the \(n\) phase can be stationary its second derivative in \(n/T\) has size \(U\); after stationary integration the \(u\) phase has second derivative \(\asymp 1/U\). Thus the whole normalized integral is \(O(1)\) for any \(w\), by the area \(w/\sqrt U\) if \(w\le\sqrt U\), or the second-derivative estimate on the \(u\) integral at larger \(w\). Summing \(O(q)\) relevant \(h\)'s against \(q^{-2}\) costs at most a logarithm over all \(q\). If \(k=0\) cannot be stationary in \(n\), remove it by integration by parts. The same uniform stationary-expansion remarks below apply near support edges.

For \(k\ne0\) we can restrict to \(Q\gg T/U\); there are \(O(QU/T)\) possible \(k\) and \(O(Q)\) choices of \(h\) per such \(Q\). At a fixed \(u\) of either sign the \(n\) integral is nonstationary unless \(P(q)=R^2-(t+k/q)^2\) has the sign of \(u\) and \(|P(q)|\asymp U\). Its critical value is \(\operatorname{sgn}(u)\sqrt{|uP(q)|}\). Derivatives in \(n/T\) of the nonlinear term are \(O(U)\), and its second derivative has magnitude \(\asymp U\). On each of boundedly many stationary patches, ordinary one-dimensional stationary phase to arbitrary order gives the normalized \(n\) integral as a sum of \(U^{-1/2}\) times uniformly smooth symbols in \(q/Q,u/U\), with that critical exponential. This uniformity uses \(|k|T/Q\ll U,\ R\asymp T,\ |R-t|T\ll U\). Exterior zero-extensions of the smooth amplitude handle saddles outside its support. All errors of order \(U^{-N}\) may be made negligible before completing \(q\).

Put
\[
 u_*(q)=\frac{(R^2-t^2)q^2-2tkq-k^2}{4h^2}.
\]
It has the same sign as \(u\) on the contributing patches and \(|u_*|\asymp U\). Subtract the exact joint critical value
\[
 M(q)=\frac{(R^2-t^2)q-2tk}{4h}-\frac{k^2}{4hq}.
\]
The remaining phase is exactly
\[
 -\operatorname{sgn}(u)\,(h/q)\,(\sqrt{|u|}-\sqrt{|u_*|})^2 .
 \tag{1}
\]
Take the nearest integer \(m\) to \(R^2-t^2\). Replacing \(R^2-t^2\) by \(m\) only in the first linear term of \(M(q)\) creates a bounded smooth test factor. At odd \(q\), additive reciprocity combines the last term of \(M(q)\) with the modular inverse from the arithmetic factor to give \(e_{4h}(-k^2\bar q)\). Thus after extracting constants in \(h,k\) the sum in \(q\) is an ordinary modular Kloosterman phase \(e_{4h}(m q-k^2\bar q)\) times the fixed \(\chi_{-4}(q)\). For \(q=4q_0\) the corresponding sum has modulus odd \(h\), variable \(q_0\), frequency \(m q_0/h\) and inverse index \(-k'^2\overline{4}\bmod h\); \(\chi_{-4}(h)\) is fixed. Completion in \(q\) or \(q_0\) therefore costs at most
\[
 O_\epsilon(Q^{1/2+\epsilon}(h,k^2)^{1/2})
 \tag{2}
\]
times the Fourier \(\ell^1\) norm of its remaining test. Expand the fixed odd-case character into additive characters modulo four if desired. The integer \(k\ne0\) is essential in summing this gcd independently of the added completion frequency.

### Uniform Fourier norm on narrow and wide hard-edge pieces

For each \(h,k\), after removing \(q^{-2}\) on its dyad, the Fourier \(\ell^1\) cost of the remaining test is \(O(t^{O(\eta)})\), uniformly in \(w\). The following details treat \(q\) as a real variable before sampling it at the Kloosterman period, which is comparable with \(Q\).

For \(w\ge t^\eta\sqrt U\), integrate (1) in \(u\) at its saddle \(u_*(q)\). The stationary width in \(u\) is \(\sqrt U\); on a width-\(w\) cutoff the expansion parameter \(w^2/U\) is at least \(t^{2\eta}\). Outside a fixed enlargement \(|u_*-u_0|\ll w\), the \(u\) integral is negligible by repeated integration by parts (one may first use a further factor \(t^\eta\) in the enlargement). On this enlargement subdivide the \(q\) interval into a bounded number of real intervals with lengths \(\Delta\le O(Q)\) on which \(u_*(q)\) ranges over \(O(t^{O(\eta)}w)\). The sublevel set of the quadratic polynomial \(u_*\) has at most two components. On each, every fixed derivative in \((q-q_0)/\Delta\) of \(u_*-u_0\) is \(O(t^{O(\eta)}w)\), by the degree-two polynomial derivative bound on an interval. Fixed enlargements and smooth subordinate cutoffs preserve this with the allowed powers. Use the coordinate \((u-u_0)/w\) in the expansion and factor \(U^{-1/2}\) from the first saddle. The resulting normalized leading amplitude has size \(O(1)\); higher terms have powers of \(U/w^2\). After the phase value \(M(q)\) is removed, these are smooth symbols on each \(\Delta\) with Fourier \(\ell^1\) norm \(O(t^{O(\eta)})\). One may alternatively use the exact square in (1) to change \(u\) to \(\sqrt{|u|}-\sqrt{|u_*|}\) prior to the Gaussian stationary expansion.

For \(w\le t^\eta\sqrt U\), localize first to
\[
 |u_*(q)-u_0|\ll t^{C_1\eta}(w+U/w).
\]
Outside this set the \(u\) derivative on the input window is \(\gg t^{C_1\eta}/w\) for a sufficiently large fixed \(C_1\), and the arbitrary-order integration by parts wins a power of \(t\). On the retained set the same quadratic polynomial argument bounds scaled \(q\) derivatives of \(u_*-u_0\) on each component of length \(\Delta\). For each fixed participating \(u\), the residual phase (1) and its fixed scaled \(q\) derivatives consequently cost
\[
 \Lambda=t^{O(\eta)}(1+U/w^2).
\]
There is a factor \(O(w/\sqrt U)\) from the actual integration range and the \(n\) saddle. A smooth cutoff on an interval of length \(\Delta\), of bounded size and first derivative \(O(\Lambda/\Delta)\), has periodic Fourier \(\ell^1\) norm \(O((1+\Lambda)^{1/2})\) after multiplying by this oscillation. Indeed Cauchy–Schwarz on Fourier coefficients with a Sobolev weight at frequency scale \(Q(1+\Lambda)/\Delta\), and Parseval for the function and its first derivative, give that bound independently of \(\Delta/Q\). Periodize over a fixed bounded number of Kloosterman periods before applying it; discrete sampling is bounded by the same Fourier norm by aliasing. Smooth partition functions needed near endpoints can be taken on comparable intervals: for a quadratic sublevel of radius \(V\), each component of the twice-enlarged sublevel contains a fixed proportional enlargement of its original component, by its explicit roots or the quadratic derivative bound. If a dyadic support boundary cuts such a component, work first on a fixed enlarged \(Q\)-dyad and keep the original smooth dyadic factor in the symbol. We therefore pay at most \(t^{O(\eta)}(w/\sqrt U)(1+\sqrt U/w)=O(t^{O(\eta)})\) throughout this range. All preceding estimates can first be truncated on a polynomial frequency box by arbitrary-order integration by parts in the original tests.

Finally \(\sum_{h\asymp Q}(h,k^2)^{1/2}\ll_\epsilon Q|k|^\epsilon\) by divisor expansion, since the range in \(h\) starts at a fixed positive multiple of \(Q\). Multiplying (2) by \(Q^{-2}\), then summing these \(h\)'s and the \(O(QU/T)\) choices of \(k\), gives \(O_\epsilon(t^{O(\eta)+\epsilon}\sqrt Q\,U/T)\). All denominators contribute \(O_\epsilon(t^{O(\eta)+\epsilon}(1+\sqrt C\,U/T))\). Under Dirichlet GRH take \(C=T\), use \(w\le U\) for the truncation error, and sum the Whitney pieces. This proves the stated bound after relabeling \(\eta,\epsilon\). A smooth fixed-width dyad by itself already has the elementary \(O_\epsilon(t^\epsilon)\) bound when \(R\asymp T\); it is the hard endpoint that requires the uniform Fourier norm above.

### Arbitrary radius ratio and an arbitrary displacement from the integer center

More generally let \(H=t/T\ge1,\ R\asymp t,\ B=|R-t|T\), take \(t\) within a fixed distance of \(R\), and write \(D_0=\max(B,HU)\). For every dyadic hard offset interval,
\[
 |E_I|\ll_\epsilon t^\epsilon
 \begin{cases}
  1+H^{1/4}U^{3/8}D_0^{1/2}T^{-3/8},&\text{unconditionally},\\
  1+H^{1/4}\sqrt{UD_0/T},&\text{under Dirichlet GRH}.
 \end{cases}                                                    \tag{3}
\]
The same right sides give bounds for the entire offset prefix up to \(U\), by summing dyads, since they increase in their endpoint even when \(B\) dominates the smaller \(Hu\)'s. In the moving critical neighborhood \(B\ll HU\), the guaranteed target widths are \(U\ll T^{3/7}H^{-6/7}\) unconditionally and \(U\ll T^{1/2}H^{-3/4}\) under Dirichlet GRH. The latter covers the transition from either side right up to a constant multiple, without a residual \(B\)-loss.

To verify the scaling one now has \(h\asymp HQ,\ |k|\ll QD_0/T\), and the normalized first saddle gain is \((HU)^{-1/2}\). The \(u\) saddle has width \(\sqrt{U/H}\), and the normalized full joint gain is therefore \(1/H\). For narrow \(w\le t^\eta\sqrt{U/H}\), localize \(|u_*-u_0|\ll t^{O(\eta)}(w+U/(Hw))\). The analogue of (1) has \(h/q\asymp H\), hence the residual derivative scale is \(t^{O(\eta)}(1+U/(Hw^2))\). The product of the narrow normalized integral \(w/\sqrt{HU}\) and its Fourier cost \((1+U/(Hw^2))^{1/2}\) is \(O(t^{O(\eta)}/H)\). Wide \(w\) gives the same \(1/H\) by stationary phase. For \(k=0\) this integral bound alone suffices, with \(O(Hq)\) labels giving the same logarithmic contribution.

When \(B\gg HU\) the relevant \(k\) can be much larger than \(QHU/T\), and it would be incorrect to claim that \(P(q)/(H^2U)\) varies slowly throughout the whole \(Q\) dyad. First restrict \(q\) smoothly to the stationary sublevel \(|P(q)|\asymp H^2U\) of the required sign. Equivalently \(|u_*(q)|\asymp U\) up to the bounded ratios \(q/Q,h/(HQ)\). On each component of a suitable constant enlargement, the polynomial bound for \(u_*\) in its local scale gives bounded derivatives of \(P(q)/(H^2U)=4(h/(Hq))^2 u_*(q)/U\). Equally, the linear term \(T(t+k/q-R)/(HU)\) is uniformly smooth there, since it is \(-T P(q)/(HU(R+t+k/q))\). Nonstationary cutoffs can be made on a slightly larger sublevel, with arbitrary decay in the initial phase scale \(HU\). The remaining localization for the \(u\) saddle only shrinks these patches. Thus all the preceding Fourier norm bounds are valid independently of their possibly much shorter \(q\)-lengths.

The Kloosterman modulus is now comparable with \(HQ\), so its completion costs \(O_\epsilon((HQ)^{1/2+\epsilon}(h,k^2)^{1/2})\). For the \(O(QD_0/T)\) nonzero \(k\)'s (none when this count is sufficiently small), summing over \(h\asymp HQ\) gives \(O_\epsilon(t^\epsilon HQ)\) for the gcd factor per \(k\). With \(Q^{-2}\) and the \(1/H\) Fourier norm, the full truncated contribution is
\[
 O_\epsilon\bigl(t^\epsilon(1+H^{1/2}D_0\sqrt C/T)\bigr).
\]
On an initial width \(w\le U\), the truncation errors are at most \(O_\epsilon(t^\epsilon T^{1/4}U^{3/4}/\sqrt C)\) unconditionally by the sparse fourth moment, and \(O_\epsilon(t^\epsilon U/\sqrt C)\) under GRH. Balancing gives (3). If the optimal \(C\) is below one, each balanced bound dominates the original trivial \(O_\epsilon(t^\epsilon U)\), since \(T^{1/4}U^{3/4}\gg U\) for \(U\ll T\). As throughout, sufficiently small \(w\) or \(U\) are treated trivially and the auxiliary exponent in large supports and tails is absorbed in the requested \(t^\epsilon\).

### Rational time and the primes shared with its denominator

Fix a reduced shift \(a/b\), let \(s=t+a/b,\ B_\eta=|R-s|T,\ D_0=\max(B_\eta,HU)\), and assume \(b\) is polynomial in \(t\). Formula (3) continues to hold with an additional factor \(\sqrt b\) on each nonconstant term and this new \(D_0\). The archimedean first saddle and its \(u_*(q)\) are unchanged except that \(t+k/q=s+K/(bq)\), where \(K=bk-aq\). Thus \(O(bQD_0/T)\) possible nonzero \(K\)'s occur in an odd \(q\)-dyad. The exceptional \(K=0\) has at most one \(k\) at each modulus, already handled by the \(O(1/H)\) integral bound and the count of \(h\)'s. At fixed \(K\ne0\) the admissible \(q\) lie in one progression \(q=q_0+bz,\ k=k_0+az\). The residual \(u_*\) is a quadratic polynomial in \(q\) with real coefficients for each \(K\), since \(q^2(R^2-(s+K/(bq))^2)\) is quadratic. The previously established Fourier bounds apply on the new progression too, even if it covers a very short portion of a modular period.

At odd \(q\) the Kloosterman modulus is \(N=4h\). Its phase on the progression is
\[
 e_N\!\left(m(q_0+bz)-2t(k_0+az)
 -(k_0+az)^2\overline{q_0+bz}\right),\qquad (q_0+bz,N)=1.
\]
Here \(m=\operatorname{nint}(R^2-t^2)\), not \(\operatorname{nint}(R^2-s^2)\); retaining the original integral \(t\) and using \(K\) merely to label the progression ensures the first two terms are legitimate modular indices. The bounded residual from nearest-integer rounding occurs in the real amplitude. At fixed \(h,K\), complete the smooth \(z\)-sum modulo \(N\). At \(p\nmid b\) the change of variable \(q=q_0+bz\) is invertible and reduces it to an ordinary Kloosterman sum with inverse index proportional to \(K^2\), since \(b k=a q+K\). Linear completion frequencies change only the first Kloosterman index. At \(p\mid b,\ p^v\Vert N\), either \(q_0\) is a unit or there are no terms. In the former case \(K\) is also a unit. Adding any linear twist, the rational phase \(f(z)\) before the exponential has integral Taylor coefficients at each \(z\in\mathbb Z_p\) and
\[
 f''(z)=-2K^2/(q_0+bz)^3 .
\]
Its first derivative is a bijection modulo each odd \(p^s\) after an affine change modulo \(p\), by Hensel. For \(p=2\), on either parity class the difference of first derivatives at \(z,z'\) has exact valuation \(1+v_2(z-z')\), since the numerator of that difference after clearing unit denominators is \(-K^2(z-z')(2q_0+b(z+z'))\) and \(z+z'\) is even. Therefore any specified derivative residue modulo \(2^s\) has \(O(1)\) solutions \(z\bmod2^s\).

For completeness, at \(p\mid b\), splitting \(z=z_0+p^{v/2}w\) when \(v\) is even bounds the local sum by \(O(p^{v/2})\) from the bounded stationary root count. When \(v=2e+1\) is odd with \(e\ge1\), first split with \(p^{e+1}w\), forcing \(f'(z_0)=0\bmod p^e\); group the remaining \(p\) lifts of each derivative root modulo \(p^e\). Their phase is quadratic modulo \(p\), with quadratic coefficient \(f''/2\) a unit. For odd \(p\) this costs \(\sqrt p\) and for \(p=2\) a fixed constant; the \(p^e\) from the first splitting gives the same \(O(p^{v/2})\). At \(v=1\) the original phase modulo \(p\) is a nondegenerate quadratic polynomial for \(p\mid b\), again acceptable. Fixed dyadic character factors can be expanded into boundedly many additive characters. Combining local bounds gives (2) with \((h,K^2)^{1/2}\), with no modulus cost in \(b\).

For \(q=4q_0,\ k=2k_0\), start with \(K'=b k_0-2a q_0\), integral. Set \(g=(b,2)\). Only \(g\mid K'\) occurs, and after division the numerator parameters \(b/g,2a/g\) are coprime. This gives the same progression argument modulo the odd \(h\), where the inverse quadratic term has an extra fixed factor \(\overline4\), a local unit. Its number of effective labels is again \(O(bQD_0/T)\), unless there is just the isolated zero label. Therefore the net finite part is \(O_\epsilon(t^\epsilon(1+b H^{1/2}D_0\sqrt C/T))\) and balancing against the unchanged sparse or GRH tail proves the stated extension.
