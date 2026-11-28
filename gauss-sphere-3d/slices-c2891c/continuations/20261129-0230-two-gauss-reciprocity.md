# The exact reciprocal phase after both Gaussian transformations (odd moduli)

Continue [the all-real signed offset estimate](20261129-0228-signed-offset-completion.md). Write \(N=R^2\) for the squared radius, and initially \(q\) odd. Unfold Poisson also in \(d\) for each term of (2). The stationary slopes in the \(a\) and \(d\) directions are respectively \(m/q\) and \(n/q\), with \(n\equiv b\bmod q,\ (n,q)=1,\ n>0\). The archimedean phase is
\[
 R\sqrt{a^2+d}-(m/q)a-(n/q)d.
\]
In variables \(y=\sqrt{a^2+d}\), \(a\), it becomes two quadratic polynomials,
\(Ry-(n/q)y^2+(n/q)a^2-(m/q)a\).
The compact support is still coupled. At the stationary point \(y=Rq/(2n)\), \(a=m/(2n)\) the phase is exactly
\[
              (Nq^2-m^2)/(4nq).
\]
The localization is \(n\asymp qR/A,\ |m-qR|\asymp qRD/A^2\), with the side determined by the sign of \(d\). It is also possible to derive this expression by the two successive nondegenerate one-dimensional stationary computations in the preceding note. The normalized archimedean amplitude is \(O(D/F)\), \(F=RD/A\). A formulation that integrates \(y,a\) separately must preserve the narrow \(y^2-a^2\) cutoff. When \(F\) is a large power, the successive expansions have uniformly controlled remainders to arbitrary order; this note only identifies their carrier and finite factor.

For odd \(q\) and a unit \(b\), completing the square in (2) gives *exactly*
\[
 q^{-4}G(b,0;q)^3G(-b,m;q)
    =q^{-2}(-1/q)\, e_q(m^2\overline{4b}).
\]
Here \((-1/q)\) is the Jacobi symbol. Indeed \(G(b,0;q)=\varepsilon_q\sqrt q (b/q)\) and \(\varepsilon_q^4=1\). Since \(n\equiv b\bmod q\), additive reciprocity combines the finite and archimedean phases to give
\[
 e_q(m^2\overline{4n})\,e((Nq^2-m^2)/(4nq))
 = e\big(Nq/(4n)\big)\,e_{4n}(-m^2\overline q).
\]
Thus the arithmetic part is now a single quadratic phase with inverse \(q\bmod 4n\); the Jacobi dependence on \(b\) has disappeared. For *integral* \(N\), let \(J\) be a nearest integer to \(R\), \(s=m-Jq\), and \(B=N-J^2\), so \(|B|\le R+1\). Reduction in the second modulus gives the exact expression
\[
            e_{4n}\big(Bq-2Js-s^2\overline q\big).
\]
The high parameter \(N\) is replaced by the signed integer offset \(B\) and a linear \(Js\) term. This is a finite Gauss identity for every odd modulus, including prime powers, and every stationary integer pair above. It identifies a candidate for retaining additional cancellation between the \(q\) and \(s\) sums. Since \(s\) can have nonzero center \(q(R-J)\), and a smooth \(q\) interval usually fills only a part of \(4n\), no complete-modulus cancellation has been asserted. Extending the last formula to \(4\mid q\) requires separate local factors at two; the preceding signed-offset upper bound already includes those moduli.
