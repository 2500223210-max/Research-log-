# The scalar functional equation at and below the turning point

Let \(r_f\asymp K\), \(u\asymp D\), \(n\asymp N\), where \(f\) runs over the fixed-level classical weight-one Hecke spectrum in [the sharp short-window bound](short-spectral-window.md). Conjugate forms and the two fixed archimedean types can be separated. In the scalar functional equation for the sharp determinant prefix, denote the full contribution of a dual dyad, *with absolute values outside each form*, by \(E(K,D,N)\). The endpoint integral is included. For \(ND\le C K^2\) with any fixed \(C\),
\[
 E(K,D,N)\ll_{C,\epsilon}t^\epsilon\bigl(K^2+K^{5/2}N^{-1/2}\bigr).                 \tag{1}
\]
All parameters are polynomially bounded in \(t\). A fixed power of \(t^\eta\) may relax the transition comparison at the cost \(t^{O(\eta)}\); equivalently the adjacent ordinary nondegenerate dyads above the transition can be included. This is a bound for the spectral subrange and does not by itself yield a new bound for the sphere. The scalar point weight times \(1/r_f\) is already bounded by \(t^\epsilon\).

## Endpoint and local sieve conventions

Smooth the sharp endpoint at width one. The bounded number of integers in the difference costs \(t^\epsilon K\sqrt{K^2+D}\) separately by the full spectral large sieve. Shift the unshifted scalar \(L(s,f)\) to a fixed far-left line, applying the functional equation there. Truncate the original smooth Mellin transform effectively at \(|v|\le (D+K)t^\eta\), \(v=\Im s\), by repeated integration by parts in the physical input at frequency \(v\pm r_f\). The dual \(n\) beyond \(t^{O(\eta)}(D+K+K^2/D)\) contribute any power saving by increasing the left shift. Then move each *finite* retained dyad's full integral back to \(\Re s=-\eta\). Move the uncut integral and truncate afresh on its new line, avoiding any contour deformation of a smooth nonanalytic cutoff. All gamma numerator poles are on the right of these lines. On the new line the polynomial factors in the gamma modulus, \(nu\) and the powers of fixed constants introduced by this small shift cost \(t^{O(\eta)}\). One further integration by parts in the physical Mellin weight writes it as a bounded endpoint derivative measure times \(u^{s\pm ir_f}/(s\pm ir_f)\). Its absolute density is dominated by a single finite positive measure, independent of \(f\), of mass \(O(1)\). The smooth arcosh correction and bounded trace translations preserve the bound on this measure. The outer integral can consequently be estimated at fixed \(u\). All tails just discarded are estimated *before* the endpoint decomposition.

For \(1\le H\le K\), and any window of length \(O(H)\) centered at \(r_0\asymp K\), the local Hecke spectral large sieve in these applications is
\[
 \sum_{f\text{ in window}}\left|\sum_{n\asymp N}a_n\lambda_f(n)\right|^2
 \ll t^{O(\eta)+\epsilon}(KH+N)\sum_n|a_n|^2.                  \tag{2}
\]
Indeed enlarge the positive spectral sum to width \(H'=\min(K,t^{4\eta}\max(H,1,N/K))\). Apply the diagonal short-window estimate in the linked note, or the full sieve when \(H'\ge Kt^{-\eta}\). This only enlarges the sieve majorant. The original window remains available for variation estimates on weights. With \(N=1\) this also gives the counting bound \(t^{O(\eta)+\epsilon}KH\). Maximal prefixes on a fixed interval satisfy \(2\) with a squared logarithm loss by binary decomposition. After a common phase in \(n\) has been removed, a bounded form-dependent amplitude of bounded variation on that interval is therefore allowed. We suppress \(t^{O(\eta)+\epsilon}\) until the end, with \(\eta\) arbitrarily small.

Away from \(|v\pm r|\ll t^\eta\), write the Stirling phase of the two real gamma quotients as
\[
 \Phi(v,r,n)=v\log(cnu)-\sum_{\pm}(v\pm r)\log(|v\pm r|/e).
\]
The positive constant \(c\) absorbs the conductor and the Fourier convention. The lower-order Stirling terms are standard symbols in \(v+r,v-r\); the fixed sign and the archimedean type are separated. Including the \(1/n\) dual weight and the endpoint denominator, the leading size of the integrand is
\[
 {\sqrt{|v-r||v+r|}\over N|s\pm ir|}.
\]
Fixed \(v\)-derivatives cost the inverse distance to the nearer gamma edge. The full derivative is \(\Phi_v=\log(cnu/|v^2-r^2|)\), and a critical value \(\Psi=\Phi(v_*,r,n)\) satisfies \(\partial_{\log n}\Psi=v_*\).

## The central interval

Take \(|v|\le 2V_0\), \(V_0=K^{2/3}t^\eta\), and assume \(K\gg t^{20\eta}\); smaller \(K\) can absorb every polynomial in \(K,N,D\) in this range, since \(ND\ll K^2\). Here \(V_0\ll K\). The smooth cutoff includes both signs and its derivatives are \(O_j(V_0^{-j})\). Only
\[
 |r-\sqrt{cnu}|\ll (V_0^2/K+K/V_0)t^{2\eta}
                     \ll K^{1/3}t^{4\eta}                          \tag{3}
\]
survives. Outside this range the scaled first derivative in \(v/V_0\) is bounded below by a constant times \(t^{2\eta}(1+V_0^3/K^2)\) when \(nu\asymp K^2\), whereas all higher scaled derivatives are \(O_j(V_0^3/K^2)\). For \(nu\) a fixed factor away from the central critical range the derivative is even larger. Repeated integration by parts gives any power saving. The integrand has modulus \(O(1/N)\).

If \(N\le K^{2/3}\), sum over each \(n\) first. Its active window \(3\) has \(O(K^{4/3})\) forms and \(\sum_f|\lambda_f(n)|\ll K^{4/3}\) by \(2\) and Cauchy. Integration over \(v\) and summing \(n\) cost \(K^2\). Otherwise partition the spectral parameter into windows of length \(K^{1/3}\). In each, \(3\) restricts \(n\) to a fixed interval of length \(O(NK^{-2/3}t^{4\eta})\) about the center resonance. One can discard the complementary \(n\) after estimating each full \(v\)-integral by parts; all retained \(n\) in a given window may then use that whole \(v\)-integral. At fixed \(v\), the exact integrand separates as a form-dependent function times \(n^{-1-\eta+iv}\), so \(2\) applies with a common \(n\)-phase. Minkowski in \(v\), Cauchy over all forms, and the \(O(K^{2/3})\) windows give
\[
 {K V_0\over N}\sqrt{K^{2/3}(K^{4/3}+N)NK^{-2/3}}
 \ll K^{7/3}/\sqrt N+K^{5/3}.                                   \tag{4}
\]

## The two separated roots close to the fold

Now partition \(V_0\ll |v|\asymp V\le c_0K\) with small fixed \(c_0>0\), separating signs. A contributing root has \(v_*^2=r^2-cnu\asymp V^2\); in particular \(nu\asymp K^2\). With a slightly enlarged smooth cutoff in \((r^2-cnu)/V^2\), all other terms are negligible by repeated integration by parts. In \(z=v/V\) the stationary parameter is \(V^3/K^2\gg t^{3\eta}\), the scaled second derivative divided by this parameter is bounded away from zero, and higher phase derivatives after the linear part are uniformly bounded on the same scale. The scaled linear term has uniformly bounded derivatives with respect to the normalized deviation \((r^2-cnu)/V^2\). Parameter-dependent stationary phase therefore yields
\[
 {K\over N\sqrt V}\, e^{i\Psi(n,r)} b(n,r).
\]
On the active interval the symbol satisfies \(|b|+ (NV^2/K^2)|\partial_n b|\ll t^{O(\eta)}\). For example, after subtracting the critical value, write the scaled phase in \(z\) as an integral of its first derivative from \(v_*/V\) to \(z\); this derivative divided by \(V^3/K^2\) and its derivatives in the normalized deviation and \(z\) are bounded. Thus the stationary expansion to any fixed order has these symbol bounds, with \(O_A(t^{-A})\) residual upon choosing sufficiently many terms.

Use spectral windows of length \(delta=K/V\). There are \(O(V)\) windows. In one such window the contributing \(n\) lie in a common interval of length \(O(1+M)\), \(M=NV^2/K^2\). For \(M\ge1\), remove the phase at the window center \(r_0\). The same-sign critical root there exists on the symbol support after enlarging it by a fixed factor, since \(K\delta/V^2=K^2/V^3\ll1\). The difference of the logarithmic \(n\)-derivatives of the two phases is at most \(O(K\delta/V)\). Its product with the relative \(n\)-length \(O(V^2/K^2)\) is \(O(1)\). Thus residual weights have bounded variation and \(2\) gives
\[
 {K^2\over N\sqrt V}\sqrt{V(K^2/V+N)M}
 \ll K^2\sqrt{V/N}+KV
 \ll K^{5/2}/\sqrt N+K^2.                                      \tag{5}
\]
If \(M<1\), sum over each \(n\). The active spectral window for this \(n\) has length \(O(V^2/K)\). The count and single-index sieve are both \(O(V^2)\), since \(N<K^2/V^2\ll V^2\). The total bound \(KV^{3/2}\ll K^{5/2}N^{-3/4}\) suffices.

## The two gamma edges and the ordinary stationary ranges

Near either gamma edge put \(v=\pm r+w\). First let \(|w|\asymp Q\gg t^\eta\) with \(Q\le c_1K\), for a sufficiently small fixed constant \(c_1\). Then \(nu\asymp KQ\) on stationary support, \(|\Phi_{vv}|\asymp 1/Q\), and the worst integrand has size \(\sqrt{KQ}/(NQ)\). Stationary integration contributes \(O(\sqrt Q)\) leaving \(O(\sqrt K/N)\). With \(z=w/Q\), parameters \(nu/(KQ)\), \(r/K\) on compact sets, subtract the critical value as in the preceding section. The normalized phase divided by \(Q\) and the normalized symbol have uniformly bounded derivatives on the root neighborhood. This gives a symbol with bounded logarithmic \(n\)-derivative on the full dyad. For either sign of \(v_*^2=r^2\pm cnu\) we have \(|\partial_r v_*|=|r/v_*|\ll1\). Removing the phase at the center of a **unit** spectral window thus gives bounded total variation on that dyad. Combining all unit windows by \(2\) and Cauchy gives
\[
 {K\sqrt K\over N}\sqrt{K(K+N)N}
     \ll K^2+K^{5/2}/\sqrt N.                                   \tag{6}
\]
If the critical point lies outside an enlarged support, the differentiated phase in \(z\) dominates \(Q\) and integration by parts is negligible. Overlap of smooth cutoffs is bounded.

In the remaining small-argument strip \(|w|\ll t^\eta\) use the exact gamma quotient. Its size including the reciprocal endpoint denominator, apart from \(1/N\), is \(\ll t^{O(\eta)}\sqrt K\) on \(\Re s=-\eta\), including at \(w=0\). At fixed \(w\), \(n^{iv}=n^{\pm ir}n^{iw}\). On unit windows \(n^{\pm i(r-r_0)}\) has bounded total variation, while the other two factors \(n^{iw\pm ir_0}\) are common throughout the window. Exact gamma factors and the frequency cutoff are independent of \(n\). Integrating the absolute bound over this short \(w\)-interval therefore gives \(6\), even if \(ND\ll K\).

Away from both the central region and the near-edge strips, \(|v|\asymp K\) and \(|v\pm r|\asymp K\) have ordinary nondegenerate curvature \(\asymp K^{-1}\), bounded \(|\partial_r v_*|\), and the same \(O(\sqrt K/N)\) bound on the symbol. Equation \(6\) applies again. For \(|v|\gg K\) and \(ND\le CK^2\), there are no stationary points beyond a sufficiently large fixed multiple of \(K\); the dyadic tails are rapidly decreasing. The adjacent ordinary region \(V\asymp\sqrt{ND}\ge K\), with \(ND\le K^2 t^{O(\eta)}\), has \(O(\sqrt V/N)=O(t^{O(\eta)}\sqrt K/N)\) and fits the same argument. The dyadic counts and \(4\)--\(6\) prove \(1\).

## Interface with signed small indices

The bound is \(O(t^{1+\epsilon})\) up to \(K\le t^{1/2}\) for \(N\ge K^5/t^2\), uniformly across the turning point. If a separately proved signed low-index bound were \(t^{1/2}K^{3/4}\sqrt N\), the two bounds would meet the desired size throughout at \(K\le t^{6/13}\). The low-index bound and the full spectrum at that cutoff are separate unresolved steps.
