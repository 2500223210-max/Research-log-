# Hard square offsets at a prescribed irrational time shift

Let \(\beta\) be a fixed irrational number with irrationality exponent 2. Let \(t\) run through the positive integers and \(T\asymp t\). Put \(R=t+\beta+O(1/T)\), including the explicit sequence of sharp squared radii
\[
 X_t=\operatorname{nint}\big((t+\beta)^2\big),\qquad R=\sqrt{X_t}.
\]
Assume Dirichlet GRH. Uniformly on \(U\le\sqrt T\), the normalized radial sum on **every hard interval within an offset dyad** \(j=n^2+u,\ U\le |u|\le2U\) is \(O_{\epsilon,\beta}(t^\epsilon)\). The complete positive offset prefix, negative prefix or symmetric band through this width also has this bound by dyadic summation. The theorem is about the indicated high radial-frequency block \(T\asymp t\) and its partial square-offset sums; the full sphere discrepancy still includes every other frequency block.

To prove the assertion use the [rational-center mixed return](moving-trace-grh.md). For an auxiliary \(p/b\) within \(O(1)\) of \(R\), put \(U_*=\max(U,|R-p/b|T)\). In either separated regime \(|R-p/b|T\le cU\) or \(|R-p/b|T\ge C U\), its bound at \(H\asymp1\) is
\[
 O_\epsilon\!\left(t^\epsilon(1+(bU_*/T)^{2/5}U^{1/5})\right).
\]
In particular \(bU_*\ll t^\delta T/\sqrt U\) suffices, with an arbitrarily small fixed loss.

Fix a small \(\delta>0\). If \(U\le t^{4\delta}\), use the trivial \(O_\epsilon(t^\epsilon U)\) bound and relabel the exponents. Otherwise let \(Q=\lfloor\sqrt U\, t^{-\delta}\rfloor\). Dirichlet approximation gives a reduced \(a/b\), \(1\le b\le Q,\ |b\beta-a|\le 1/Q\). By the irrationality-exponent assumption every reduced rational satisfies \(|\beta-a/b|\gg_{\beta,\delta'}b^{-2-\delta'}\) for any \(\delta'>0\). Since \(U\le\sqrt T\) and \(b\le\sqrt U\,t^{-\delta}\), taking \(\delta'\) sufficiently small gives \(|\beta-a/b|\gg t^\delta/U\). The \(O(1/T)\) perturbation of the actual radius has no effect on this separation. With \(p=bt+a\), the large-slope regime holds since \(U^2\le T\), and
\[
 bU_*\ll bU+T|b\beta-a|+b
      \ll U^{3/2}t^{-\delta}+t^\delta T/\sqrt U
      \ll t^\delta T/\sqrt U .
\]
This proves the claim after choosing the internal exponent losses to fit \(\epsilon\). For quadratic irrational \(\beta\) the elementary conjugate root bound gives \(|\beta-a/b|\gg_\beta b^{-2}\); reducing \(Q\) by a sufficiently small fixed factor already gives separation up to the endpoint. All real algebraic irrationals have exponent 2 by [Roth, Mathematika 2 (1955), 1–20](https://doi.org/10.1112/S0025579300000644).

For arbitrary \(\beta\) at a fixed \(U\le\sqrt T\), take \(Q\asymp\sqrt U\). The same Dirichlet approximant always meets \(bU_*\ll T/\sqrt U\). If it is not separated it satisfies \(cU/T\le|\beta-a/b|\le C U/T\). The [transition denominator estimate](transition-kloosterman.md) still suffices on such an arc whenever \(b\ll T/U^2\), from \(1+\sqrt b\,U/\sqrt T\). Thus a sufficient exceptional set is the union of annular rational arcs with \(c'T/U^2<b\ll\sqrt U\) and outer radius \(C'U/T\); its total measure in a fixed unit time interval is \(O(U^2/T)\) by summing over denominators. This is an explicit sufficient exception set rather than a characterization of actual large wave values.

For exact squared radii \(t^2\le X<(t+1)^2\), the shifts \(\sqrt X-t\) are separated by \(\gg1/t\). The preceding union contains \(O(U)\) arcs, so at any prescribed dyadic \(U\le\sqrt T,\ T\asymp t\), all but \(O(U^2+U)\) of these \(2t+1\) integral squared radii meet the stated hard-interval bound. For \(U=t^{1/2-\delta}\) this explicit exception count is \(O(t^{1-2\delta})\). Sum the arc counts geometrically over dyads to obtain the same order for a whole prefix, with harmless logarithms. This is a finite endpoint-distribution assertion and does not cover every integer \(X\).
