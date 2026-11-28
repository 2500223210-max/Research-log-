# A single Gaussian cutoff for the sharp endpoint with a power-saving normalized error

With \(K,S_N,R=\sqrt N,F(N)=E(N)/R\) as in [the reflected cutoff](46-gaussian-cutoff-reflection.md), one has unconditionally for every integral \(N\ge2\)
\[
 \boxed{\quad
 F(N)=\pi+\frac{2\pi}{1-R^{-3/7}}\,S_N(R^{10/7})
         + O\big(R^{-1/7}\log(2R)\big).\quad}                    \tag{1}
\]
Thus a nonflat, positive raw Gaussian kernel on scale \(q\asymp N^{5/7}\) can be used on its own, retaining a power-decaying normalized error at each endpoint. The oscillatory sum \(S_N\) remains to be bounded. This is an alternative to the original difference kernel with cutoff \(q\asymp N^{1/2}\).

We sharpen the error estimate in (1) of the preceding note. Uniformly for \(2\le T\le\sqrt R\), the error in keeping **both** dilations there is
\[
 O\big((T^2+\log^2(2R))/R\big).                                  \tag{2}
\]
We work before dividing by \(R\), and write \(w_L(u)=\sqrt u K(L/\sqrt u)\) for \(u>0\), flatly extended by zero otherwise. All rescaled derivatives of \(K\) are bounded; as a consequence \(|w_L'(u)|\ll u^{-1/2}\), \(|w_L''(u)|\ll u^{-3/2}\) uniformly for all \(L>0\). For \(\alpha\notin\mathbb Z\), \(z=e(\alpha)\), a single summation by parts gives the endpoint term \(w_L(N)z^N/(1-z^{-1})\). Its error is bounded by \(O(\|\alpha\|^{-3/2})\), uniformly in \(L,N\): bound the sum of first differences up to \(1/\|\alpha\|\) absolutely, and bound its tail by the Dirichlet test with the total variation of the first differences given by the displayed second derivative estimate. This costs \(O(\|\alpha\|^{-1/2})\) before the extra endpoint denominator. For each \(q>1\), the sum over reduced numerators after insertion of \(q^{-3}G(a,q)^3\) now costs \(O(1)\), since \(\sum_{a=1}^{q-1}\|a/q\|^{-3/2}\ll q^{3/2}\). A smooth cutoff supported on \(q\ll T^2\) costs \(O(T^2)\). The \(q=1\) discrepancy between the **combined** main weight and the ordinary volume power sum also costs \(O(T^2)\), by the cancellation of the square-root term in the preceding note.

On the complement \(q\gg T^2\), use a second explicit endpoint term. For \(L=q/(\lambda_q T)\) or \(Tq/\lambda_q\), the identity \(w_L(u)=L H(u/L^2)\) implies
\[
 \sup_{u\ge0}|w_L''(u)|+\int_0^\infty|w_L'''(u)|\,du\ll L^{-3}.
\]
Two explicit endpoint terms and a third discrete summation by parts therefore leave a remainder \(O(L^{-3}\|\alpha\|^{-3})\). After summing the Gauss weights on one \(q\), this is \(O(T^3 q^{-3/2})\), and summing \(q\gg T^2\) costs \(O(T^2)\).

It remains to sum the retained second endpoint term. We use the arithmetic Poisson computation in [the original endpoint note, section “Pointwise polylogarithmic absolute error”](../working/circle-method.md). Here are the uniformity checks needed to apply it at a moving \(T\). On \(q\asymp Q\), the backward difference \(w_L(N)-w_L(N-1)\) and any fixed number of \(Q\partial_q\)-scaled derivatives (equivalently derivatives in \(q/Q\)) are \(O_J(R^{-1}(1+Q/(2TR))^{-J})\) on the dyad. This follows by integrating \(w_L'\) over \([N-1,N]\); the smaller dilation has still faster upper cutoff. The elementary fixed odd/4-divisible alternatives \(\lambda_q\) are treated separately, so they add no derivative. A smooth partition at \(T^2\) also has bounded scaled derivatives. After multiplying by the squared geometric denominator, the Gauss amplitude is \(O(Q^{1/2}/(Ra^2))\) with the requisite scaled derivatives. For \(Q>R^{7/4}\) the rapid decay just noted beats every fixed power because \(TR\le R^{3/2}\). On the rest \(a(N-1)/Q\gg R^{1/4}\), so the same repeated nonstationary integrations as in the cited computation are uniform. Specifically write \(a=2^\nu d b^2\) with odd squarefree \(d\) and odd \(b\); the coprimality expansion involves \(l\mid b\). After quadratic reciprocity the normalized periodic Fourier coefficients have size \(O(d^{-1/2})\), and there are \(O(a l d R^2/Q^2)\) stationary modes when their fixed multiple interval is nonempty. Each costs \(O(Q^2/(R^2a^{5/2}l\sqrt d))\), by the second derivative test. Fixed factors \(1,4,8\) have been absorbed. Hence the \(a,l\) contribution is \(O(\sqrt d/a^{3/2})\) per smooth dyad. Summing \(a,l\) and then \(Q\) costs \(O(\log^2(2R))\). This verifies (2), including both raw Gaussian scales.

Finally \( |S_N(R/T)|\ll\sqrt{R/T}\log(2R)\) without cancellation. After using (2), the normalized error from dropping it is \(O(R^{1/2}T^{-3/2}\log(2R))\); the endpoint error is \(O((T^2+\log^2(2R))/R)\). The two powers balance at \(T=R^{3/7}\), proving (1). Bounded \(R\) can be absorbed in the absolute constant.
