# A mixed sixth moment for quadratics separated by one rational shift

For \(T\ge1\), a fixed smooth compactly supported amplitude \(w\), an arbitrary real \(\beta\), and \(\sigma=0\) or \(1/2\), put
\[
 \Theta_{T,\beta}(\alpha)=\sum_{x\in\mathbb Z+\sigma}
 w(x/T)e(\alpha x^2+\beta x).
\]
Let \((a,c)=1\), and allow different amplitudes and linear phases in each factor. For \(1\le L\ll B\),
\[
 \int_0^1
 |\Theta_{L,\beta_1}(\alpha)\Theta_{L,\beta_2}(\alpha)|^2
 |\Theta_{B,\beta_3}(\alpha+a/c)|^2\,d\alpha
 \ll_\varepsilon (2LBc)^\varepsilon
 \left[L^2 B+cL^2+\frac{L^4}{c}\right].                       \tag{1}
\]
The parameter \(\sigma\) contributes only a scalar phase and a bounded linear change in the quadratic-sum estimates below; its linear coefficient may depend on \(\alpha\) there. In particular \(L=B\asymp c\) gives the diagonal-scale \(O_\varepsilon(L^{3+\varepsilon})\) estimate, uniform in the rational numerator and linear phases.

If \(\alpha=u/q+\delta\), \((u,q)=1\), \(q\ll L\) and \(q(1+L^2|\delta|)\ll L\), Poisson summation on progressions modulo \(q\) gives
\[
 |\Theta_{L,\beta}(\alpha)|\ll L[q(1+L^2|\delta|)]^{-1/2}.    \tag{2}
\]
Indeed the complete Gauss sums are \(O(\sqrt q)\) also at the prime 2. The archimedean integrals in the dual variable \(j\) have size \(O((1+L^2|\delta|)^{-1/2})\) by the second derivative estimate for integrals. Frequencies with \(|\beta'-j/q|L\gg 1+L^2|\delta|\) have rapid decay by integration by parts, where \(\beta'\) includes the translation by \(\sigma\). Since \(q(1+L^2|\delta|)\ll L\), only \(O(1)\) relevant frequencies and a summable tail occur, giving (2). This is uniform in the linear shift.

Apply Dirichlet approximation to \(\alpha\) at length \(L\), and to \(\alpha+a/c\) at length \(B\). Split into dyads for their respective denominators \(q\asymp Q,r\asymp S\) and \(1+L^2|\delta|\asymp X,\ 1+B^2|\delta'|\asymp Y\). Thus \(QX\ll L,\ SY\ll B\). Write
\[
 H=\max(X/L^2,Y/B^2),\qquad h=\min(X/L^2,Y/B^2).
\]
An overlapping pair of center arcs occupies measure \(O(h)\). We claim that the number of possible pairs is
\[
 \ll_\varepsilon (2LBc)^\varepsilon
 \left[\frac{Q^2 S}{c}+Q^2 S^2 H+c Q^2 S H\right].           \tag{3}
\]

To prove this write \(g=(q,r)\), \(\ell=[q,r]\asymp A=QS/g\). Any difference of the two centers is some \(u/\ell\) on the circle, at distance \(O(H)\) from \(a/c\). For fixed \((q,r)\) and a fixed difference residue, at most \(g\) ordered center pairs are possible, by the kernel size of the map from the product of residue groups to \(\mathbb Z/\ell\). The number of denominator decompositions per \(\ell\) is at most \(\tau(\ell)^2\).

For \(A\gg c\), there are \(O(A/c+A^2H)\) possible pairs \((\ell,u)\). If \(AH\gg1\), count \(O(1+AH)\) residues for each \(\ell\). If \(AH\ll1\), use \(\|a\ell/c\|\ll AH\), count at most \(O(1+A/c)\) full or partial periods and \(O(1+cAH)\) residues in a period. For \(A\ll c\) with \(\ell<c\), equality of the fractions is impossible, hence \(cAH\gg1\) whenever a solution exists. The same argument gives \(O(cAH)\) pairs here; it still suffices when \(AH\gg1\) since \(A<c\). The transition \(A\asymp c\) is covered by the first estimate. Multiply each bound by \(g\) and sum \(g\ll\min(Q,S)\). The terms \(gA/c\) and \(gcAH\) are independent of \(g\), and summing \(gA^2H\) costs only a logarithm besides \(Q^2S^2H\). This proves (3).

Finally multiply (3) by \(hL^4B^2/(Q^2X^2SY)\) using the three copies of (2). The first term is at most \(L^4/c\) since \(h\le Y/B^2\). Use \(hH=XY/(L^2 B^2)\) for the remaining two terms, obtaining \(L^2S/X\ll L^2B\) and \(cL^2/X\). The dyadic sums cost logarithms. This proves (1). A numerical comparison using the convolution form of Parseval is in [the check](check-separated-theta.py).
