# Completing the returned determinant and the rational denominator

The size \(K\asymp t^{4/9}\) in the [second denominator Kuznetsov estimate](returned-denominator-kuznetsov.md) was limited by small nonzero square labels \(k^2\), including \(k=\pm1\). The following additional treatment of the same signed finite sum gains the factor \(\sqrt D/N\) over the original moduluswise Weil estimate. It is needed only for \(N\ge\sqrt D\). Let
\[
  Z=\sqrt{ND},\quad P=\sqrt Z,\quad A=t\sqrt{N/D},\quad
  V=QK/A\gg1,\quad B=Q\sqrt{D/N},\qquad N\le D\ll t.
\]
Assume \(Z/K\gg t^{c\eta}\), \(K/P\gg t^{c\eta}\), with fixed smooth cutoffs and arbitrary small-power allowances. On one smooth denominator dyad \(q\asymp Q\), determinant dyad \(n\asymp N\), the new bound is
\[
                 \ll t^{O(\eta)+\epsilon} K\sqrt Q\,(D/N)^{3/4}.     \tag{1}
\]
The cutoff \(u\asymp D\) obtained by integrating the physical Mellin transform by parts is held fixed, as is \(s_0=t+O(1)\). No rationality of either real test variable is needed. The same finite dyad may independently use either of the two bounds previously proved.

## Three real stationary integrations

Write \(m=4n\), an integer, and let \(a\) denote the physical integer time. First turn the two signed spectral integrations into their physical wave as in the [joint fold computation](joint-fold-return.md), this time in the positive high-Mellin range. In the variables \(p=\tau+r,q'=\tau-r\), both have magnitude \(\asymp Z\) and their signs agree. The normalized phase is the sum of \(p(1+\log(P_a/|p|))\) and \(q'(1+\log(Q_a/|q'|))\), where \(P_a=\sqrt{Cnu}\,e^{\ell-w_a}\), \(Q_a=\sqrt{Cnu}\,e^{-\ell+w_a}\), \(\ell=\log(2s_0/\sqrt u)\), and \(w_a=\operatorname{arcosh}(a/(2\sqrt n))\). The functional equation leaves only the positive-index row at these large frequencies, as already proved. Apart from smooth weights and the common exterior \(1/m\), the unitary Mellin gamma amplitude times the endpoint denominator is \(O(1)\). The effective physical profile per \(a\) is therefore \(Z/m\) times the phase \(\sigma(P_a+Q_a)\), \(\sigma=\pm1\).

Here the original spectral cutoff on \(p-q'\asymp K\) is narrower than the individual gamma dyads, so we spell out uniformity. Its spatial Fourier expansion permits one to write it as an integral of \(\widehat g(h)\exp(ih(p-q')/K)\), with any prescribed moments of \(\widehat g\) bounded for a fixed smooth cutoff. Additional smooth dyadic symbols with bounded derivatives in the separate \(p/Z,q'/Z\) coordinates can be kept in stationary phase. Factors depending smoothly on \((p-q')/K\), including original small arcosh corrections and their differentiated versions, admit the same expansion. On \(|h|\le t^\eta\), the two shifted roots are \(\sigma P_a e^{h/K}\), \(\sigma Q_a e^{-h/K}\) (harmless fixed sign changes apply). Ordinary nondegenerate stationary phase at scale \(Z\) gives the factor \(Z\). In the critical value expand the exponentials after the linear terms in \(h/K\); the quadratic size is \(O(Zh^2/K^2)\ll t^{-c'\eta}\), by taking the separation exponent larger than the handling loss. Higher terms and an arbitrary prescribed number of their symbol derivatives are controlled by choosing enough Taylor terms. The leading linear term reinstates a smooth spectral cutoff or its derivatives at \(\sigma(P_a-Q_a)/K\) by Fourier inversion. This proves, to arbitrary precision, that each normalized physical amplitude is smooth in \(a/A_m,m/N\) and the additional narrow profile coordinate \((P_a-Q_a)/K\), where \(A_m\asymp t\sqrt{m/D}\). It vanishes off a fixed enlargement in the profile coordinate, up to arbitrary-power error. Alternatively this is stationary phase with a cutoff varying on scale \(K\), wider than the \(\sqrt Z\) stationary scale. Compact physical pretrace and its continuous subtraction were handled before the finite-density expansion in the linked notes.

On the active shell the elementary identities for \(e^{w_a}\) show
\[
  P_a=p_0\,s_0 m/a+O(ZD/t^2),\qquad
  Q_a=q_0\,u a/s_0+O(ZD/t^2),
\]
with positive fixed constants \(p_0,q_0\) and all fixed scaled derivatives of the corrections bounded by the same quantity. It is \(O(1)\) since \(Z,D\ll t\); keep the corresponding unit complex exponentials as smooth amplitudes. The change of the narrow profile coordinate in this replacement is also \(O(1/K)\). The rapidly oscillating phase after the physical \(a\)-completion, in radians and up to the two conjugate signs, is exactly reduced to
\[
  \sigma\{p_0s_0m/a+q_0u a/s_0\}-2\pi k a/q .
\]
Its stationary point \(a_*\) is the positive root
\[
 a_*^2=p_0s_0m/(q_0u/s_0-2\pi\sigma k/q), 
\]
with denominator positive throughout \(|k|\asymp V\), since \(|s_0 k/(qu)|\asymp K/Z=o(1)\). The critical phase is
\[
             2\sigma\sqrt{p_0m(q_0u-2\pi\sigma s_0 k/q)} .
\]
The \(a\)-integral supplies the factor \(A/\sqrt Z=A/P\). Its narrow amplitude has width \(A K/Z\), wider than \(A/\sqrt Z\) since \(K/P\gg1\). To check differentiated uniformity introduce the coordinate \(y=(a-a_*)Z/(A_mK)\) and spectral parameter \(K^2/Z\gg t^{c\eta}\). After extracting the critical value, the phase divided by this parameter has a fixed nondegenerate minimum or maximum at \(y=0\) and bounded fixed derivatives on the enlarged compact \(y\)-box. The amplitude at \(a_*\) samples the narrow coordinate at a quantity comparable with \(k a_*/(qK)\asymp1\); this and its fixed derivatives in \(m/N,k/V,q/Q\) are bounded. The same holds for the profile throughout the \(y\)-box. Standard parameter-dependent stationary phase gives normalized amplitudes smooth in those three variables. In a nonstationary patch the same integrations give arbitrary power decay. Thus after these integrations each coefficient is \(O(AP/N)\) times a uniformly smooth weight and the displayed square-root phase; the rational Kloosterman factor \(q^{-2}S\) is still exact.

Expand the Kloosterman sum in its unit variable and apply ordinary Poisson in the **integer** \(m\). The new integer \(b\) has one unit congruence class modulo \(q\), indexed by that unit, and \(|b|\asymp B\) by the first derivative. We choose signs such that the real integral phase has an additional \(-2\pi b m/q\); other choices amount to reflecting \(b\). Its second derivative on \(m/N\) has magnitude \(\asymp Z\), uniformly away from zero. The real integral therefore has size \(O(N/P)\), since all fixed derivatives of the just-obtained test are on the full \(m/N\) scale. At the stationary point the critical phase in cycles is exactly of the form
\[
                 \alpha u q/b + \alpha' s_0 k/b
\]
with fixed real constants \(\alpha,\alpha'\) (and possible choices of their signs). This follows by completing the square in \(\sqrt m\). The stationary \(m_*/N\) is smooth as a function of \(b/B,q/Q,k/V\) on their compact dyads. The resulting normalized amplitudes have all fixed scaled derivatives there, by the one-dimensional stationary expansion with parameter \(Z\). The common scalar prefactor remaining before summation is now \(O(A/Q^2)\). Notice that no factor \(1/q\) results from Poisson at a fixed additive character: the physical Fourier frequencies are \(b/q\) in *one* residue class \(b\bmod q\); summing the Kloosterman unit selects exactly the coprime integers \(b\).

## Exact arithmetic reciprocity and completion in the denominator

At odd \(q\) the arithmetic phase still present is \(-k^2\overline{4b}/q\), times \(\chi_{-4}(q)\), up to consistent overall signs. As \((q,4b)=1\), additive reciprocity changes the phase in cycles to
\[
    k^2\bar q/(4b)-k^2/(4bq) \pmod1.
\]
The magnitude of the last real term is \(O(V^2/(BQ))\ll1\), since \(V^2/(BQ)=K^2\sqrt{D/N}/t^2\ll1\); its scaled derivatives are bounded as well. The term \(\alpha's_0 k/b\) from the real saddle is independent of \(q\). Choose \(h_0\) to be any nearest integer to \(4\alpha u\). The remaining real shift \((4\alpha u-h_0)q/(4b)\) has bounded fixed \(q/Q\) derivatives since \(Q/B\asymp\sqrt{N/D}\ll1\). Thus the long oscillation in \(q\) is an integer Kloosterman phase at modulus \(4|b|\) with inverse index \(\pm k^2\), multiplied by the fixed conductor character \(\chi_{-4}(q)\). Expand that character as two additive shifts when desired; gcd control only uses the inverse index.

For \(q=4q_1\) and \(k=2k_1\) the remaining arithmetic factor is \(\chi_{-4}(b)e(-k_1^2\bar b/(4q_1))\), with \(b\) odd and \((b,q_1)=1\). Reciprocity places the inverse \(\bar q_1\) modulo \(|b|\), with inverse index \(\pm k_1^2\overline4\); this is an integer residue since \(b\) is odd. The scalar correction again has size \(O(V^2/(BQ))\). The real linear term in \(q_1\) has coefficient \(4\alpha u/b\); round its numerator, giving the same bounded smooth remainder. Here \(\chi_{-4}(b)\) is independent of \(q_1\). These are the only nonvanishing parity cases of the original Gauss product.

For each \(b,k\), complete the smoothly weighted \(q\) or \(q_1\) sum modulo the indicated multiple of \(|b|\). Its complete ordinary Kloosterman bounds are \(\ll B^{1/2+\epsilon}(b,k^2)^{1/2}\), uniformly in the added first-index Fourier frequency. Since \(Q\ll B\), the sum of the scaled real Fourier weights is bounded: \((Q/B)\sum_{h\in\mathbb Z}(1+|h|Q/B)^{-2}\ll1\). This step does not assume a whole number of modulus periods in the original support. Finally \(\sum_{|b|\asymp B}(b,k^2)^{1/2}\ll_\epsilon Bt^\epsilon\) for each nonzero \(k\) by divisor expansion. The total bound is therefore
\[
   t^{O(\eta)+\epsilon}\, A Q^{-2}V B^{3/2}
           = t^{O(\eta)+\epsilon}\,K\sqrt Q(D/N)^{3/4},
\]
as asserted. When \(V\) is below a sufficiently small constant there are no nonzero physical \(a\) frequencies and the zero label is negligible; the dyads with \(V\asymp1\) are included in the argument.

## Consequence of all three finite-denominator bounds

With the decreasing second Kuznetsov bound \(\sqrt A P K^{3/2}/\sqrt{NQ}\), the present increasing bound has maximum possible minimum
\(t^{1/4}K^{5/4}(D/N)^{3/8}\). With the old moduluswise Weil estimate the corresponding expression is \(t^{1/4}K^{5/4}(ND)^{1/8}\). Use the former above \(N=\sqrt D\), the latter below. All relevant \(N\) are consequently bounded by \(t^{1/4}K^{5/4}D^{3/16}\), which is at most \(t\) when \(D\ll t\), \(K\le t^{9/20}\). On the low dual indices \(N\le K^8 D/t^4\), the required \(K/P\gg t^{c\eta}\) for the new argument holds with a fixed power of margin since \(P\le K^2\sqrt D/t\), hence \(K/P\gg t^{1/20}\) here. The previous sparse-density cutoff and \(Q\le A\) condition only require \(K^{11}\ll t^5\), which still holds in this range. A fixed-to-small-power transition \(Z/K\le t^{c\eta}\) is covered by the joint low/fold computations with their existing small powers; for the cross-completion gain one can restrict separately to parameters where the old bound exceeds \(t\), in which case \(Z/K\) has a fixed polynomial gap in this range. On the low conductor side, the [second denominator transform there](low-edge-denominator-kuznetsov.md) requires \(N_c=K^5/t^2\ll K^{2/3}\), \(K^{11}\le t^5\), and \(t^{1/4}K^{3/2}\le t\), all still valid for \(K\le t^{9/20}\). Together with the separate large-index spectral estimates, this yields the signed smooth real cuspidal spectral block through exponent \(9/20\). It does not estimate the entire sphere sum.
