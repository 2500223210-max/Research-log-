# Wider square-offset bands and a divisor restriction on their centers

Put \(H=t/T\), where \(t\) is a large positive integer, \(1\le T\le t\), and \(|R-t|\le3\) with \(R\asymp t\). Write \(b(j)=r_3(j)/(2\pi\sqrt j)\). For \(1\le U\le cT\), let \(J\) be any interval contained in \([U,2U]\) or \([-2U,-U]\). For \(1\le G\ll T\) and fixed smooth \(W\) compactly supported in \((1,2)\), set
\[
 E_{U,G}=\sum_{\substack{n\ge1\\(n,t)\ge G}}\ \sum_{u\in J\cap\mathbb Z}
      \frac{b(n^2+u)}{\sqrt{n^2+u}}W(\sqrt{n^2+u}/T)e(R\sqrt{n^2+u}).
\]
Only positive arguments are used. The implied constants may depend on the fixed \(c\). For \(K=HU^2/T^2\) the bounds are
\[
\begin{split}
 |E_{U,G}|&\ll_\epsilon t^\epsilon\left(1+
       \frac{T^{1/8}U^{3/8}(1+\sqrt K)^{1/2}}{G^{7/8}}\right),\\
 |E_{U,G}|&\ll_\epsilon t^\epsilon\left(1+
       \frac{\sqrt U(1+\sqrt K)^{1/2}}{G}\right)
       \qquad\text{under Dirichlet GRH}.
\end{split}
\]
Taking \(G=1\) bounds every center. The estimates complement the narrower polynomial target windows of the near-square note. They allow hard offset endpoints without additional smoothness. The same bounds hold with a sharp condition \(|u|\le n+O(1)\) of nearest-square type, by intersecting the interval at each individual \(n\).

### Arithmetic count for the truncated densities

Use the same finite approximation \(\sum_{q\ll C}v_q(C)S_q(j)\) as in the near-square note. Its coefficient at each reduced frequency \(-a/q\) is \(O(q^{-3/2})\), including the dyadic factor, and \(v_q(C)=O(1)\). There are \(O_\epsilon(t^\epsilon TU/G)\) pairs in the displayed set. Indeed the eligible \(n\asymp T\) lie in the union of the progressions indexed by divisors \(g\mid t,\ G\le g\ll T\) with \(g\mid n\). Each \(j\) occurs a bounded number of times from the separation of squares. The fourth-moment truncation error from the companion note is therefore
\[
 O_\epsilon(t^\epsilon C^{-1/2}T^{1/4}(U/G)^{3/4}).
\]
The pointwise Lindelöf bound supplied by Dirichlet GRH gives \(O_\epsilon(t^\epsilon U/(G\sqrt C))\).

Fix a modulus \(q\) and a reduced numerator. At a fixed \(n\) choose \(h\equiv a\bmod q\) with \(D_0=|t/(2n)-h/q|\le1/2\), resolving ties either way. The first derivative of the offset phase after removing the nearest integral linear term is
\[
 R/(2\sqrt{n^2+u})-h/q
 = t/(2n)-h/q+O(1/T+HU/T^2).
\]
The variation bound is \(O((1+K)/U)\), with constants depending on \(c,W\). Its second derivative in \(u\) has magnitude comparable with \(H/T^2=K/U^2\) on the support. The weight as a function of \(u\) has supremum and total variation \(O(1/T)\), so interval exponential-sum bounds apply directly by partial summation, including to every \(n\)-dependent subinterval.

For \(0<\Delta\le 1\), the number of eligible \((n,h)\) with \(h\ne0,\ D_0\le\Delta\) is
\[
 O_\epsilon(t^\epsilon(1+Tq\Delta/G)).
\]
To see this put \(m=2nh-tq\), so \(|m|\ll Tq\Delta\). When \(m\ne0\), any divisor \(g\mid(n,t)\) divides \(m\); counting nonzero multiples of every \(g\mid t\) with \(g\ge G\) costs \(O_\epsilon(t^\epsilon Tq\Delta/G)\). For a fixed \(m\), the nonzero product \(2nh=tq+m\) permits \(O_\epsilon(t^\epsilon)\) choices, for polynomial \(q\). The product cannot vanish with \(h\ne0\), and \(m=0\) contributes just \(O_\epsilon(t^\epsilon)\) choices as well. If one restricts to \(D_0>0\), the leading one can be omitted because \(m\ne0\).

### Offset exponential sums

The exceptional \(h=0\) requires \(q=1,\ H=O(1)\) from the closest-lift condition and \(n\asymp T\). On this slice \(t/(2n)\) is bounded below by a positive constant and is at most \(1/2\). For large \(T\), the true derivative thus stays a fixed distance from the integers and the first derivative test gives \(O(1)\) before the \(1/T\) weight. For bounded \(T\) the trivial bound is sufficient. This contributes \(O_\epsilon(t^\epsilon)\).

If \(K\le1\), use the trivial offset length \(U\) on \(D_0\le C_0/U\) with a sufficiently large fixed \(C_0\). For \(D_0\asymp V/U>C_0/U\), the first derivative stays at distance \(\gg V/U\) from every integer, so its monotonicity gives \(O(U/V)\). The near pairs cost \(O_\epsilon(t^\epsilon q^{-3/2}(U/T+q/G))\), and each remaining dyadic interval costs \(O_\epsilon(t^\epsilon q^{-1/2}/G)\) by the arithmetic count without the leading one.

If \(K>1\) and \(K/U\) is smaller than a fixed constant, use the van der Corput second derivative bound \(O(\sqrt K+U/\sqrt K)=O(U/\sqrt K)\) when \(D_0\le C_0K/U\). The resulting cost per modulus is
\[
 O_\epsilon(t^\epsilon q^{-3/2}(U/(T\sqrt K)+q\sqrt K/G)).
\]
For \(D_0\gg K/U\), the same dyadic first derivative estimate as above costs \(O_\epsilon(t^\epsilon q^{-1/2}/G)\) per dyad. If \(K/U\) is bounded below, the second derivative bound is \(O(\sqrt K)\) everywhere. There are \(O_\epsilon(t^\epsilon Tq/G)\) pairs even without the derivative restriction, giving the same bound \(O_\epsilon(t^\epsilon q^{-1/2}\sqrt K/G)\). Single-point offset intervals also satisfy these tests with the implicit constants. Thus the full finite part costs
\[
 O_\epsilon\!\left(t^\epsilon\left(1+\frac{(1+\sqrt K)\sqrt C}{G}\right)\right).
\]
To obtain the claims balance the two \(C\)-dependent terms. The choices are \(C=T^{1/4}U^{3/4}G^{1/4}/(1+\sqrt K)\) and \(C=U/(1+\sqrt K)\), respectively. If an optimum is below one, the original \(O_\epsilon(t^\epsilon U/G)\) bound suffices, since the unconditional error coefficient \(T^{1/4}(U/G)^{3/4}\gg U/G\) for bounded \(c\). All parameter ranges producing bounded \(T\) are absorbed trivially.

At full width \(U\asymp T\), the uniform estimate without any divisor restriction is \(O_\epsilon(t^\epsilon T^{1/2}H^{1/4})\) in both versions. Combining it with the elementary complete-wave bounds \(O_\epsilon(t^\epsilon \min(T,H))\) peaks at \(T\asymp t^{3/5}\) and gives \(t^{2/5+\epsilon}\). This does not improve the published \(13/42\) exponent for the normalized full sphere error. At full width a possibly growing family of centers can already be kept at target when \(G\ge T^{4/7}H^{2/7}\) unconditionally or \(G\ge T^{1/2}H^{1/4}\) under Dirichlet GRH. Which centers occur depends on the divisors of the chosen integer \(t\).
