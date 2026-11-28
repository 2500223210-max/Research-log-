# The returned mixed-derivative estimate at arbitrary endpoints

Let \(1\le T\le t\), \(H=t/T\), \(R\asymp t\) real and within a fixed distance of the integer \(t\), \(1\le U\le cT\). Let \(S_I\) be the signed radial sum of the [hard-offset dual wave](../team_spectral/hard-offset-dual-wave.md), with \(I\) any interval within a dyad of offsets of size \(U\), on either sign. Assume Dirichlet GRH. For every \(R\) as above,
\[
 |S_I|\ll_\epsilon t^\epsilon \min\left(U,\
 H+H^{4/5} U^{1/5}\left(\frac{\max(U,T/H)}{T}\right)^{2/5}\right).        \tag{1}
\]
In particular for \(U\gg T/H\) the previously integral-endpoint formula \(H+H^{4/5}U^{3/5}T^{-2/5}\) holds at every endpoint, up to support-dependent constants. The estimate remains a bound on offset intervals, with the familiar \(O_\epsilon(t^\epsilon H)\) for complete smooth dyads.

Choose an auxiliary integer \(s\) with \(|R-s|=O(1)\), set \(\beta=R-s\), \(B=|\beta|T\), \(U_*=\max(U,B/H)\). We first prove the result with \(\max(U,T/H)\) replaced by \(U_*\), assuming either \(B\le c_1 HU\) or \(B\ge C_1 HU\) for sufficiently small or large support-dependent constants. Take a translated smooth offset cutoff of width \(1\le w\le U\). In a signed returned time-frequency dyad \(|l|\asymp A\ll t^\eta T/w\), put \(K=AU/T\), \(J=AU_*/T\). The double Poisson formula with all displayed normalizations in the cited note shows at the original negative radial branch that the squared spatial frequency \(j\asymp t^2\) satisfies
\[
 |j-(R-l)^2|\ll t^\eta H(1+K).
\]
If \(Hw<t^{5\eta}\), the original trivial \(w\) bound suffices. Otherwise \(A/t\ll t^{-4\eta}\). The \(K\le t^{2\eta}\) dyads, including \(l=0\), cost \(O_\epsilon(t^{O(\eta)+\epsilon}Hw/U)\) by counting \(O(t^\eta H(1+K))\) squared frequencies per \(l\), each with representation weight \(r_3(j)/\sqrt j\ll_\epsilon t^\epsilon\). Implicit constants in auxiliary small powers can be increased harmlessly.

For \(K>t^{2\eta}\), set \(m=\operatorname{nint}(R^2-s^2)\), an integer. Write \(j=(s-l)^2+m-z\). Then \(z\) is integral and
\[
 |z-2\beta l|\ll t^\eta H(1+K),\qquad |z|\ll t^{O(\eta)}HJ .
\]
For an integral sharp \(R^2\), \(m=R^2-s^2\) exactly. At the single exceptional offset \(m-z=0\), bounding each \(r_3((s-l)^2)/|s-l|\ll_\epsilon t^\epsilon\) and using the measure \(w/T\) over \(O(t^\eta T/w)\) time labels costs only \(O_\epsilon(t^{O(\eta)+\epsilon})\) over all dyads combined.

For fixed \(z\) the remaining phase is, exactly in cycles,
\[
 F(l,r)=\big[R-l-\sqrt{(s-l)^2+m-z}\,\big]r
          +l(r-\sqrt{r^2-d}),\qquad |d|\asymp U,\ r\asymp T .
\]
In coordinates \(l/A,r/T\), on a fixed exterior support the following bounds hold:
\[
 |F_{12}|\asymp J,\quad |F_1|\asymp J,\quad
 |F_{11}|\ll t^{O(\eta)}J A/t,\quad |F_{22}|\ll K .
\]
Here the harmless power in the first comparisons is avoided as follows. Write \(b=m-z,\ g_b(k)=k-\sqrt{k^2+b}\), \(h_d(r)=r-\sqrt{r^2-d}\); then \(F_1=A[-g_b'(s-l)r+h_d(r)]\), \(F_{12}=AT[-g_b'(s-l)+h_d'(r)]\). The isolated perturbation \(z\) in \(g_b'\) costs \(O(t^\eta |z|/t^2)\) at worst by the mean value theorem (in fact the derivative in \(b\) is \(O(t^{-2})\) with an absolute constant on the support). This is at most \(t^{O(\eta)} J A/t\) **after scaling** in the two derivative formulas, which is \(o(J)\) using the stronger truncation \(Hw\ge t^{C\eta}\) for any required fixed \(C\); otherwise the trivial small-\(Hw\) treatment above applies with a larger auxiliary multiple. The main parts of the two terms have sizes \(A|\beta|/H\) and \(AU/T\), respectively. The two separation hypotheses ensure that one dominates, including when \(\beta=0\), uniformly in \(l,r,d\). Differentiating \(g_b\) twice gives \(|g_b''|\ll |b|/t^3\); higher fixed scaled derivatives of order at least two are \(O(J)\) with the preceding tiny truncation losses absorbed. Therefore the scaled Hessian divided by \(J\) has determinant bounded away from zero and entries bounded on the support.

Follow the cited note's completed character proof. Replacing the arithmetic weight \(r_3((s-l)^2+b)/\sqrt{(s-l)^2+b}\) by its GRH smooth character approximation of length \(X_0\) costs \(O_\epsilon(t^\epsilon X_0^{-1/2})\) pointwise. The radial second derivative alone gives \(O(K^{-1/2})\). For the substitution error, although the fixed-\(z\) union has length \(O(HJ)\), each individual \(l\) has only \(O(t^\eta HK)\) relevant \(z\)'s, with arbitrary decay in the shifted tails by radial integration by parts. Thus the cost is
\[
 \ll t^{O(\eta)+\epsilon}(w/T) A H\sqrt K/\sqrt{X_0}.
\]
The arithmetic approximation can be used under the original full smooth \(l\)-sum at fixed \(z\); do not impose a sharp \(l\)-dependent spectral window after reindexing. All discarded radial tails satisfy the same arbitrary decay after replacement, since both the original and approximate arithmetic weights have polynomial bounds.

At fixed \(z\) the complete quadratic character sum bound applies with **nonzero integer** discriminant parameter \(b=m-z\). Its factors involving \(b\) cost at most \(t^\epsilon\) since \(b\) is polynomial in \(t\). After splitting the primitive-square divisors in \(s-l\) the additional linear Poisson frequency \(\xi\) is nonzero with \(|\xi|\asymp J/A\), up to the rapidly decaying tails just as in the cited proof. The smooth two-dimensional integral is \(O(1/J)\) uniformly in \(\xi\) by the Hessian lower bound. The number of nonzero admissible labels is \(O(q h^2 J/A)\) at modulus \(8q h^2\); the resulting cancellation with the Poisson measure and the integral cost is unchanged. Consequently the approximation costs \(O_\epsilon(t^\epsilon(w/T)\sqrt{X_0})\) per \(z\), hence \(O(t^{O(\eta)+\epsilon}(w/T)HJ\sqrt{X_0})\) on this dyad. Take \(X_0=A\sqrt K/J=(T/U_*)\sqrt K\), which is \(\gg\sqrt K\) up to fixed constants since \(U_*\ll T\). Taking the largest \(A\ll t^\eta T/w\) gives the smooth bound
\[
 t^{O(\eta)+\epsilon}\min\left(w,\ 1+\frac{Hw}U+
            H\sqrt{U_*/T}\,(U/w)^{1/4}\right).
\]
Use the original Whitney decomposition and balance \(w\) against the last term. This proves the sharpened separated-range version of (1).

For the all-endpoint assertion one is free to choose \(s\). Start with the nearest integer to \(R\). If the two ranges are not separated, \(HU/T\) is bounded since \(|R-s|\le1/2\). Replace \(s\) by \(s+K_0\) with a sufficiently large fixed integer \(K_0\) depending only on the support and separation constants. The new \(B\) satisfies \(B\ge C_1 HU\), while \(|R-s|=O(1)\) still holds. In all cases \(U_*\ll\max(U,T/H)\). Taking the small auxiliary exponents into the final \(\epsilon\) gives (1).

### Removing GRH from the hard-offset return

There is also an unconditional variant, with the same finite arithmetic center:
\[
 |S_I|\ll_\epsilon t^\epsilon
  \min\left(U,\ H+H^{9/8}T^{-3/8} U_*^{1/2}U^{1/8}\right) .       \tag{2}
\]
Use \(U_*=\max(U,B/H)\) in the two separated ranges at a chosen integer center, or \(U_*=\max(U,T/H)\) at every endpoint by the same change of center. For an integer \(R\) this gives \(H+H^{9/8}T^{-3/8}U^{5/8}\). Thus when \(T\asymp t\) the signed wave on any hard offset interval through \(U\ll T^{3/5}\) has conjectural size unconditionally. These are sums with the signs **across** the offsets retained. The result for the earlier sum of the absolute individual trace sums has a different range.

For clarity use the rational density truncation of the [near-square note](radial-square-offset-band.md), instead of an assumption on individual central character values. Its error after cutting at \(C\ge1\) is bounded at \(j\) by \(t^\epsilon C^{-1/2+\epsilon}\) times a rapidly weighted integral of \(|L(1/2+\epsilon+i\tau,\chi_{-4j})|\). For every fixed nonzero offset \(b=m-z\), completing the retained rational densities in \(s-l\bmod q\) yields the uniform coefficient \(O_\epsilon(q^{-3/2+\epsilon}(q,b)^{1/2})\), as proved there for all odd and even \(q\). The two-dimensional integral in the current \(l,r\) box costs \(O(J^{-1})\); only \(O(qJ/A)\) nonzero \(l\)-labels per \(q\) can be stationary. Thus summing over \(q\ll C\) costs \(O_\epsilon(t^\epsilon\sqrt C)\) per \(z\) after the \(l\)-measure, since \(\sum_{q\le C}q^{-1/2}(q,b)^{1/2}\ll_\epsilon C^{1/2}t^\epsilon\). Restoring all external factors, the finite part of an \(A\)-dyad is at most \(t^{O(\eta)+\epsilon}(w/T)HJ\sqrt C\), as before.

For the error, for each \(l\) keep the actual window \(|j-(R-l)^2|\ll t^\eta HK\), with arbitrary-power radial integration tails and the one-dimensional \(K^{-1/2}\) bound inside. There are \(O(t^\eta AHK)\) pairs. The successive centers are separated by \(\asymp t\) since \(A\ll t^{1-c\eta}\), while \(HK\ll t^\eta t/w\) as \(U\ll T,\ A\ll t^\eta T/w\). Hence each \(j\asymp t^2\) occurs with multiplicity at most \(O(t^{O(\eta)})\). Hölder, together with the full quadratic fourth moment \(O_\epsilon(t^{2+\epsilon}(1+|\tau|)^{O(1)})\) on \(j\ll t^2\) cited in the near-square note (including square-factor grouping), bounds the substitution error by
\[
 t^{O(\eta)+\epsilon}\frac wT
         \frac{ t^{1/2}(AH)^{3/4}K^{1/4}}{\sqrt C}.
\]
One can truncate the complement on a polynomial box before summing and use crude polynomial pointwise bounds there to absorb every tail. Balance with the finite estimate by taking
\[
 C=\frac{t^{1/2}A^{3/4}K^{1/4}}{H^{1/4}J}
   =\frac{t^{1/2}T^{3/4}U^{1/4}}{H^{1/4}U_*}.
\]
This is at least a constant for our parameters, since \(U_*\ll T\). Notice that it is independent of \(A\). The balanced bound is
\[
 t^{O(\eta)+\epsilon}\frac wT\,t^{1/4}H^{7/8} A^{3/8}J^{1/2}K^{1/8}
 \ll t^{O(\eta)+\epsilon}H^{9/8}T^{-3/8} U_*^{1/2}U^{1/8}.
\]
Indeed the powers \(3/8+1/2+1/8=1\) of \(A\) cancel the external \(w\) upon \(A\le t^\eta T/w\). This bound can therefore be summed over the Whitney scales with only logarithms. The \(K\) small dyads cost \(O(t^{O(\eta)+\epsilon}Hw/U)\) per scale as before. This proves (2).

### Using an auxiliary rational trace

The same proof permits \(s=p/b\), \(\gcd(p,b)=1,\ b\le t^{C_0}\), within a fixed distance of \(R\). Put \(U_*=\max(U,|R-s|T/H)\) and keep either separation hypothesis for this \(s\). The unconditional right side of (2) acquires a factor \(\sqrt b\) only on its second, mixed-derivative term. The GRH mixed term following (1) acquires \(b^{2/5}\) after optimizing a hard edge. This sharpens restrictions on particular rational neighborhoods independently of the all-endpoint integer-center result.

In fact put \(l=bv+r,\ 0\le r<b,\ P_r=p-br,\ \theta_r=\{P_r^2/b^2\}\). On this progression
\[
 (s-l)^2=b^2v^2-2P_rv+\lfloor P_r^2/b^2\rfloor+\theta_r .
\]
The admissible arithmetic weight is \(j=(s-l)^2+b_z\) with \(b_z\in\mathbb Z-\theta_r\); index \(b_z\) in the translated set centered at \(R^2-s^2\) with the displacement \(-2(R-s)l\) as before. Only \(O(t^{O(\eta)}HJ)\) choices are needed per progression. At fixed \(b_z,r\) the normalized finite Fourier coefficient of \(S_q(j)\) in \(v\) is \(O_\epsilon((bt)^\epsilon q^{-3/2}(q,b^2b_z)^{1/2})\) by the general shifted-square completion of the near-square note; \(b^2b_z\) is integral and coprime to \(b\) when \(b>1\). The scaled \(l\)-measure becomes \(A/b\), while the nonzero label count is \(O(bqJ/A)\). They cancel, leaving the same \(O_\epsilon(t^\epsilon\sqrt C)\) per \(r,b_z\). The only net level loss in the finite polynomial is therefore the \(b\) progressions. The original approximation errors on the actually sampled \(j\) are unchanged. Rebalancing proves the stated costs. If the optimally balanced \(C\) falls below one, the dyad's original elementary estimate is already within the asserted bound: the error coefficient at \(C=1\) dominates that original bound, trivially under GRH, and unconditionally since \(AHK\ll t^{2+O(\eta)}\).

For example, at \(H\asymp1\) and fixed \(b\), a hard offset interval of dyadic size \(U\asymp T^{3/5}\) remains of conjectural size unconditionally throughout \(|R-p/b|\le c_1 U/T\). The condition here concerns that chosen dyad, rather than automatically every shorter dyad at the same displaced endpoint.

For the actual prefix \(0\le\pm d\le U\), only the terminal dyad has a nonzero hard edge. Decompose its interior into smooth full-width dyads down to \(d=1\); each costs \(O_\epsilon(t^\epsilon H)\) for every \(R\) by the elementary double Poisson bound, and the exact square costs \(O_\epsilon(t^\epsilon)\). Thus the same terminal endpoint ranges do give a bound for the entire signed prefix, without imposing the separation condition at every smaller offset. At bounded \(H\), fixed \(b\), this gives the full \(U\ll T^{3/5}\) prefix at \(|R-p/b|\le c_1 U/T\) unconditionally, and the full \(U\ll T^{2/3}\) prefix in the same neighborhood under Dirichlet GRH.
