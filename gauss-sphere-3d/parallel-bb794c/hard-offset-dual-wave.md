# Signed waves on a hard square-offset interval by two ordinary Poisson sums

Let \(1\le T\le t\), \(H=t/T\), \(R\asymp t\) real, \(1\le D\le cT\), and \(I\) any real interval in \([D,2D]\) or \([-2D,-D]\). For fixed smooth \(w\) compactly supported in \((1,2)\), set
\[
 S_I=\sum_{k\ge1}\sum_{j\ge1,\;j-k^2\in I}
       \frac{r_3(j)}{j}w(\sqrt j/T)e(R\sqrt j).
\]
Uniformly in these parameters one has unconditionally
\[
 |S_I|\ll_{\epsilon,w,c}t^\epsilon\min(D,H^{2/3}D^{1/3}).
                                                                    \tag{1}
\]
This is for an aggregate of offsets with their signs retained. At full smooth width in the offset it gives the sharper \(O_\epsilon(t^\epsilon\min(D,H))\). When the initial offset set covers the complete frequency dyad without any cutoff, that last \(H\) bound is already the elementary radial Poisson bound. No nearest-square condition is included when \(D\) is a constant multiple of \(T\).

First consider a translated smooth determinant weight \(b((j-k^2-d_0)/W)\), \(1\le W\le D\), with uniformly bounded fixed rescaled derivatives and supported where \(|j-k^2|\asymp D\) of constant sign. The trivial estimate is \(O_\epsilon(t^\epsilon W)\), since there are \(O(T)\) eligible centers \(k\asymp T\), \(O(W)\) integers per center, and \(r_3(j)\ll_\epsilon j^{1/2+\epsilon}\) by slicing into two-square counts. Bounded \(T\), where \(k\asymp T\) may lose a uniform lower constant depending on \(c\), is covered by increasing the implicit constants.

For the improvement we need only consider \(W\ge (H^2D)^{1/3}\), with \(HW\ge t^{3\eta}\) for a small fixed \(\eta>0\). When \(HW<t^{3\eta}\) the trivial cost is \(O(t^{3\eta})\), within (1). Take \(r=|x|\asymp T\). Poisson summation on the positive \(k\) test (smooth, since the support stays far from zero), followed by Poisson on \(x\in\mathbb Z^3\), gives integrals with temporal frequency \(l\in\mathbb Z\) and spatial frequency \(m\in\mathbb Z^3\). Making the substitution \(k=\sqrt{r^2-d}\) in the Fourier integral of the \(k\) test gives \(d=d_0+Wv\), with the Jacobian \(W/(2\sqrt{r^2-d})\). Radial Fourier inversion at \(m\ne0\) yields two phase signs
\[
 (R\pm |m|)r-l\sqrt{r^2-d}.
\]
The normalized integral for each frequency has prefactor \(O(W/(T|m|))\), times an integral in \(r/T,v\) against a smooth compact amplitude with all fixed derivatives bounded. This follows from the radial factor \(2r\sin(2\pi|m|r)/|m|\) and the original \(r^{-2}\) weight. At \(m=0\) the prefactor is instead \(O(W)\) from the radial measure without the sine.

The terms \(|l|>t^\eta T/W\) are negligible after integrating by parts in \(v\), since the phase derivative there has magnitude \(\asymp |l|W/T\); every higher derivative is \(O_a(|l|W/T)\). For a direct justification of the summed tail first restrict to \(|l|,|m|\le t^{10}\) at arbitrary small error. The original four-variable weight is supported in a polynomial box; its fixed coordinate derivatives are \(O_a(t^{2a+O(1)})\), so Cartesian integration by parts in the largest dual coordinate proves this truncation, with an order chosen for the desired error. In the remaining polynomial box the \(v\) integrations can absorb its cardinality. On the retained range \(|l|\le t^\eta T/W\ll t^{1-2\eta}\). Thus \(|m|\not\asymp R\), including zero, gives arbitrary power decay by integrating in \(r/T\): its first phase derivative is \(\gg T(R+|m|)\) and all higher derivatives from the square root are \(O_a(|l| D/T)\). The plus branch has the same decay.

For the negative branch write \(J=|l|D/T\). The first derivative in \(r/T\) is \(T(R-|m|-l)+O(J)\); the second derivative has absolute value \(\asymp J\) throughout for \(l\ne0\), since \((\sqrt{r^2-d})''=-d/(r^2-d)^{3/2}\). Higher scaled derivatives are \(O_a(J)\). Consequently outside the enlarged window
\[
 \big||m|-(R-l)\big|\le t^\eta(1+J)/T
\]
one has arbitrary power decay by repeated integration by parts. Inside it the ordinary second derivative lemma for integrals costs \(O((1+J)^{-1/2})\), also covering \(l=0\) by the trivial integral bound. The number of possible integer squared lengths \(|m|^2\) in this window with \(|m|\asymp R\) is \(O(t^\eta H(1+J))\) by its width. Each has \(O(t^\epsilon R)\) vector representatives. Therefore for fixed \(l\) the contribution costs
\[
 \ll t^{\epsilon+\eta}\frac WT H\sqrt{1+|l|D/T}.
\]
There are \(O(t^\eta T/W)\) retained time frequencies, giving \(O(t^{\epsilon+3\eta} H\sqrt{1+D/W})\). Thus, in the range needed for (1), the smooth cost is bounded by the minimum of this quantity and the trivial width. In particular at \(W\asymp D\), the same argument gives the full smooth \(\min(D,H)\), including small \(HD\) by the trivial estimate with a small power loss.

Decompose the hard interval into \(O(\log(2D))\) smooth scales with \(O(1)\) pieces per scale, rescaled derivatives bounded, and width comparable to the distance to an endpoint. One construction successively inserts smooth cutoffs which are one beyond the current distance to *both* endpoints and zero below half that distance. The successive differences are supported in two intervals of the current scale; the innermost unit endpoint layers contain \(O(1)\) integers and are treated trivially. This construction works for open or closed endpoints and any interval length, including length below one. Up to width \((H^2D)^{1/3}\) the trivial bound suffices, and at all larger widths \(H\sqrt{1+D/W}\ll(H^2D)^{1/3}\) when \(D\ge H\). For \(D\le H\) use the trivial bound on the whole interval. Taking the auxiliary exponents small proves (1).

### A mixed second derivative on the returned trace under Dirichlet GRH

At the integral choice \(R=t\in\mathbb Z\) the bound strengthens, independently of (1), to
\[
 |S_I|\ll_\epsilon t^\epsilon
   \min\big(D,\ H+ H^{4/5}D^{3/5}T^{-2/5}\big).                    \tag{4}
\]
The same proof bounds the individual width-\(W\) cutoff above by
\[
 t^\epsilon\min\left(W,1+{HW\over D}+
               H\sqrt{D/T}(D/W)^{1/4}\right).                     \tag{5}
\]
The unit covers bounded scales. If \(HW<t^{5\eta}\), the trivial width cost is at most a small power and is enough. Here assume \(HW\ge t^{5\eta}\).

Keep the retained nonzero spatial modes and negative angular sign from the preceding proof. Put \(l\) in a signed smooth dyad \(|l|\asymp L\le t^\eta T/W\), write \(K=LD/T\), and set \(|m|^2=(t-l)^2+b\) with integral \(b\). The previous nonstationary truncation gives \(|b|\ll t^\eta H(1+K)\). When \(K\le t^{2\eta}\), the total of all these dyads is \(O(t^{6\eta+\epsilon}HW/D)\), by summing the elementary bound \(t^{\epsilon+\eta}(W/T)H\sqrt{1+K}\) per time mode; this includes \(l=0\) since \(D\ll T\). If \(K>t^{2\eta}\), \(b=0\) is negligible: its radial phase derivative has size comparable to \(K\). For \(b\ne0\) the only arithmetic weight left after radial Fourier inversion is exactly \(r_3((t-l)^2+b)/\sqrt{(t-l)^2+b}\); the remaining amplitude, including the Jacobian, is independent of \(l,b\) apart from the smooth dyadic \(l\)-cutoff. The phase (in cycles) at fixed \(d=d_0+Wv\) is
\[
 F(l,r)=g_b(t-l)r+l h_d(r),\quad
 g_b(k)=k-\sqrt{k^2+b},\quad h_d(r)=r-\sqrt{r^2-d}.
\]
All integrations here have \(r\asymp T\), \(k\asymp t\), \(|d|\asymp D\). In the scaled variables \(l/L,r/T\) one has
\[
 |F_{12}|\asymp K,\qquad |F_{11}|\ll t^\eta K(L/t)^2,\qquad
 |F_{22}|\ll K,\qquad |F_1|\asymp K .
\]
These subscripts indicate derivatives in the scaled variables. For instance the mixed derivative is \(LT[-g_b'(t-l)+h_d'(r)]\); the second term has magnitude \(\asymp D/T^2\) while the first is \(O(|b|/t^2)\), smaller by \(O(t^\eta L/t)\). Also \(g_b''(k)=O(|b|/t^3)\). The same comparisons show the claimed first derivative: the main term there is \(Lh_d(r)\) and the perturbation is smaller by \(O(t^\eta L/t)\). All scaled derivatives of order at least two are \(O_a(K)\). Hence the Jacobian of the scaled gradient divided by \(K\) is uniformly nonsingular, for \(L/t\ll t^{-4\eta}\). On a fixed finite covering by small boxes the two-dimensional stationary phase bound gives \(O(K^{-1})\) for the normalized smooth integral against any linear perturbation in the scaled \(l\) variable. This follows, for example, by the inverse function theorem for the gradient on the small boxes, followed by nonstationary integration on dyadic annuli around its critical preimage. If the critical point is outside a box one may extend the same derivative bounds to a slightly enlarged support. Outside \(|\xi|\asymp K/L\) for a perturbation \(-\xi l\), integration just in \(l/L\) gives arbitrary power decay in \(K+L|\xi|\); in particular \(\xi=0\) gives negligible mass. Constants in the enlarged derivative range are absolute at fixed initial cutoffs.

Use the periodic approximation (2) and the completed quadratic character bound (3) in [the character-wave note](short-mean-character-wave.md) with length \(X\ge1\). Its error per argument is \(O_\epsilon(t^\epsilon/\sqrt X)\). The separate one-dimensional second derivative bound in \(r/T\) still costs \(K^{-1/2}\) at every \(l,b\). Thus the total substitution error on this dyad is
\[
 O_\epsilon(t^{\epsilon+\eta}(W/T)LH\sqrt K/\sqrt X).
\]
For each fixed \(b\), primitive divisor \(h\), and admissible \(a\bmod h^2\), substitute \(t-l=a+h^2y\) in the completed sum. The transformed frequencies are \(\xi=j/(8h^2q)\), with complete character sum \(S_q(j)\) in the notation of the character-wave note and the fixed modulus-eight factor. There are \(O(h^2q K/L)\) such nonzero frequencies in the stationary region; this bound also holds when the quantity is small because the zero mode was excluded. The Poisson measure factor \(L/(8h^2q)\) and the two-dimensional bound \(K^{-1}\) cancel this count. Summing the remaining \(\max_j|S_q(j)|/(hq)\) over \(q\ll X/h^2\) costs \(O_\epsilon(t^\epsilon\sqrt X/h^2)\) for each \(a\). The combined number of admissible classes with weight \(1/h^2\) is \(O_\epsilon(t^\epsilon)\), since the number of roots of \(a^2\equiv-b\pmod {h^2}\) is \(O_\epsilon(h^{1+\epsilon})\). Every parameter is polynomially bounded and the nonstationary tails are negligible since \(K>t^{2\eta}\). Restoring \(W/T\) and summing over \(b\) bounds the approximating part by
\[
 O_\epsilon(t^{\epsilon+\eta}(W/T)HK\sqrt X).
\]
Choose \(X=L/\sqrt K\asymp (T/D)\sqrt K\), exceeding one in this range for large \(t\). The resulting bound increases with \(L\) and is at most \(t^{O(\eta)+\epsilon}H\sqrt{D/T}(D/W)^{1/4}\) since \(L\le t^\eta T/W\). After summing dyads this proves (5). Finally on each of the smooth endpoint scales the elementary inequality \(\min(W,a+bW^{-1/4})\le a+b^{4/5}\), up to an absolute constant, and \(HW/D\le H\), prove (4).

There is another short truncation on the returned integer variable \(b\), giving simultaneously
\[
 |S_I|\ll_\epsilon t^\epsilon\min\big(D,\;H+(HD)^{1/3}\big)
                  \qquad (R=t\in\mathbb Z,\ \text{Dirichlet GRH}).  \tag{6}
\]
In the same dyads \(K>t^{2\eta}\) the range restriction on \(b\) can be imposed by a smooth cutoff equal to one for \(|b|\le C HK\) and zero beyond \(2CHK\), with a sufficiently large fixed \(C\). On the complement the first derivative in \(r/T\) has magnitude \(\gg |b|/H+K\) for \(|m|\asymp t\), as follows from the exact formula \(g_b(t-l)=-b/(t-l+\sqrt{(t-l)^2+b})\); nonstationary integration gives negligible error. On the smooth support the \(b\)-derivative of the phase is exactly \(-r/(2\sqrt{(t-l)^2+b})\), of absolute size comparable to \(1/H\). Every Dirichlet-GRH approximating term in (2) of [the character-wave note](short-mean-character-wave.md) is periodic as a function of its argument modulo some \(q\le16X\), even when its primitive square-divisibility condition is included. With \(X=c_1H\), \(c_1\) sufficiently small, Poisson in \(b\) for each fixed \(l,r,d\) now has no stationary integer frequency: all \(j/q\), including zero, are separated from this derivative by \(\gg H^{-1}+|j|/q\). The first scaled derivative on the \(HK\)-sized support is therefore \(\gg K+HK|j|/q\), and all higher scaled derivatives are \(O_a(K)\) since \(HK\ll t^2\). This kills every approximant to arbitrary power savings, even after summing its polynomial number of parts and all integer frequencies. Here retain the entire smooth \(b\) window including zero; the earlier observation that the isolated zero contributes negligibly is not needed for this argument.

The truncation remainder, integrated against the radial phase for each fixed \(l,b\), costs \(O_\epsilon(t^\epsilon(W/T)L\sqrt{HK})\), from the uniform \(H^{-1/2}\) pointwise truncation error, the \(HK\) possible offsets and \(K^{-1/2}\) radial saddle. Summed to \(L\le t^\eta T/W\) this is \(O(t^{O(\eta)+\epsilon}\sqrt{HD/W})\). The small \(K\) part costs \(O(t^{O(\eta)+\epsilon}HW/D)\) as before. If \(c_1H<1\), the unconditional result (1) is within a constant of (6). Applying the width bound on endpoint layers, with crossover \(W=(HD)^{1/3}\), proves (6).
