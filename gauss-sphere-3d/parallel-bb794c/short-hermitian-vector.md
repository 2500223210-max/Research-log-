# Fixed trace and the shortest Gaussian vector

For integral \(t\), let \(A\) range over positive integral binary Gaussian Hermitian matrices of trace \(2t\) and determinant \(d>0\). Its count is \(r_3(t^2-d)\). The [single-trace criterion](thin-determinant-criterion.md) only needs \(d\le J\le4t\). Write \(m(A)\) for the minimum of \(w^*Aw\) on nonzero Gaussian integer columns. A minimizing column is primitive. In a basis beginning with it, center the off-diagonal coefficient modulo the minimum. The second diagonal is at least the minimum, and Gaussian rounding gives \(d\ge m(A)^2/2\). If a primitive column has norm \(m<\sqrt d\) for this Hermitian form, it is the unique short direction up to the four units. Independent columns \(u,w\) must have \((u^*Au)(w^*Aw)\ge d|\det(u,w)|^2\ge d\).

For such a direction put \(h=\|w\|^2\) in the ordinary Euclidean norm. The number of matrices with \(m<\sqrt d,\ (h,m)=1\), summed over \(d\le J\), equals
\[
 2\sum_{d=1}^J\sum_{1\le m<\sqrt d}
   \sum_{\substack{h\le 2tm/d\\(h,m)=1}}
        r_2(2thm-m^2-h^2d). \tag{1}
\]
Here \(r_2(0)=1\) and negative arguments give zero. The two sides have been [independently enumerated](check-hermitian-cusp.py) for \(t=4,7,10,15,22\), and for each individual positive \(d\le\min(4t,t^2-1)\).

## Parametrization and multiplicities

Use a determinant-one matrix \(g=(w',v)\) with \(w'_1=\bar w_2,\ w'_2=-\bar w_1\). Thus \(w^*w'=0\) and \(w^*v=\det(w',v)=1\). Write
\[
 g^*g=\begin{pmatrix}h&c\\\bar c&k\end{pmatrix},\qquad
 A=g\begin{pmatrix}a&b\\\bar b&m\end{pmatrix}g^*,\qquad hk=1+|c|^2 .
\]
The trace is \(ha+2\Re(\bar cb)+km\) and the determinant is \(am-|b|^2\). Eliminating \(a\) gives
\[
 u=hb+mc,\qquad |u|^2=2thm-m^2-h^2d. \tag{2}
\]
In particular \(h\le 2tm/d\). Different determinant-one completions of \(w'\) change \(c\) by a multiple of \(h\). Fix one representative of each class \(c\bmod h\). Conversely every class with \(N(c)\equiv-1\bmod h\) corresponds to exactly eight primitive columns \(w'\). Indeed the positive integral matrix with entries \(h,c,(1+N(c))/h\) is unimodular. Gaussian reduction gives an integral factorization \(g^*g\) with \(g\in\mathrm{SL}_2(\mathbb Z[i])\). The minimum of the unimodular form is at most \(\sqrt2\), hence equals one, and orthogonalization splits the form. All factorizations differ by a left factor in the special unitary Gaussian group, which has order eight. The second column is determined by the first, the chosen \(c\) and the determinant.

When \((h,m)=1\), (2) fixes \(c=m^{-1}u\bmod h\) and gives \(N(c)\equiv-1\bmod h\). Then \(b=(u-mc)/h\) is integral. Equation (2) implies \(h\mid m(2t-2\Re(\bar cb)-km)\), so the integer in parentheses is divisible by \(h\), giving the integral \(a\) required by the trace. The resulting matrix is positive since \(m,d>0\), and (2) enforces its determinant. Conversely every one of the eight columns and each admissible \(u\) gives one marked matrix. Dividing by the four associates of the unique shortest column gives the factor two in (1).

## A bound for all small minima without the coprimality restriction

Uniformly in \(t\ge2,\ J\le4t,\ M\ge1\),
\[
 \#\{A:1\le\det A\le J,\ m(A)\le M\}\ll_\epsilon t^{1+\epsilon}M^2.
 \tag{3}
\]
In particular the whole range \(m(A)\le t^{o(1)}\) is within the allowed error of the single-trace criterion by absolute counting.

Write \(g_0=(h,m)\), \(h=g_0h'\), \(m=g_0m'\). Then \(u=g_0 y\) and
\[
 |y|^2=2th'm'-m'^2-h'^2d .
\]
Each nonnegative right side has \(O_\epsilon(t^\epsilon)\) representations. For an upper bound it suffices to mark a minimizing vector for each \(A\), so \(m\le\sqrt{2J}\). Formula (2) bounds \(h\), and all represented numbers are polynomial in \(t\). The class \(c\) is prescribed modulo \(h'\) since \(m'\) is invertible modulo \(h'\). Its lifts modulo \(h\) with \(N(c)\equiv-1\bmod h\) number at most
\[
 g_0\prod_{p\mid g_0}(1+1/p)\ll_\epsilon g_0^{1+\epsilon}.
\]
At an odd old prime the norm conic is smooth and has exactly \(p\) lifts for each modulus increment. At a new odd prime the count modulo \(p^e\) is \(p^e(1-\chi_{-4}(p)/p)\). There are two roots mod 2 and none mod 4. The remaining trace condition can only decrease this upper bound. Each admissible class gives eight marked columns. Thus, for fixed \(d,m\), the total cost over \(h\le 2tm/d\) is at most
\[
 O_\epsilon(t^\epsilon)\sum_{b\mid m} b\,\Big\lfloor\frac{2tm}{db}\Big\rfloor
 \ll_\epsilon t^{1+\epsilon}m/d .
\]
Summing over \(m\le M\) and \(d\le J\) proves (3). The typical region \(m(A)\asymp\sqrt d\) still requires subtraction of its main term with a uniform remainder.
