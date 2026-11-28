# Completing the square label returns a quadratic density at a shifted trace

Assume Dirichlet GRH. Keep the hypotheses and notation of [the crossed determinant completion](third-completion-at-the-return.md). Let \(H=B/Q=\sqrt{D/N}\), \(J=B/V=t/K\), assuming \(N\ll D\), up to arbitrarily small powers, and \(K\ge t^{c\eta}\). The signed finite denominator dyad obeys
\[
              \ll_\epsilon t^{O(\eta)+\epsilon}\,
                  {t H\over\sqrt B}
                = t^{1+O(\eta)+\epsilon}(D/N)^{1/4}Q^{-1/2}.      \tag{1}
\]
This method uses the oscillation in \(k/b\), and estimates the entire dyad of square labels, including \(|k|=1\). It allows polynomial \(Q\) on either side of \(A\). In particular its minimum with the original \(K(ND)^{1/4}\sqrt Q\) never exceeds \(t^\epsilon(tK\sqrt D)^{1/2}\). All the large-\(ND\) finite denominator dyads are consequently within the \(O(t^{1+\epsilon})\) target when \(K\le\sqrt t,\ D\ll t\). This statement is restricted to the high Mellin stationary return \(Z\gg Kt^{c\eta}\); the small-\(ND\) region requires its own treatment.

## The two finite Fourier inversions

In the crossed determinant formula replace \(u\) by its nearest integer \(U\) in \(q u/(4b)\), and \(s_0=t+O(1)\) by the integer \(t\) in the phase \(-\sigma s_0k/(2b)\). The removed factors have all fixed scaled derivatives bounded since \(Q/B\ll1,\ V/B=K/t\ll1\). The archimedean amplitude already has bounded derivatives in \(q/Q,b/B,k/V\). First restrict to positive \(b\); the negative case conjugates both arithmetic signs, and \(\chi_{-4}(-b)\) differs by a fixed sign. Integer sign changes in the linear Fourier index below only relabel its full sum.

For odd source \(q\), reciprocity followed by ordinary Poisson in \(q\) modulo \(c=4b\) gives, up to a fixed factor, terms of the form
\[
 {A\over Q}\sum_{b\asymp B}{1\over b}
     \sum_{h\in\mathbb Z}\sum_{k\in\mathbb Z}
       S_{\chi_{-4}}(U+h,k^2;c)\,e_c(-2\sigma t k)\,
       f\bigl(b/B,k/V,hQ/c\bigr).
\]
The smooth frequency kernel \(f\) has compact \(k/V,b/B\) support and is Schwartz in \(hQ/c\), including after any fixed number of scaled derivatives in all variables. Fixed factors \(1/4\) from \(Q/c\) have been suppressed. In the even source class \(q=4q_0,\ k=2k_0\), one gets instead \(b\) odd, \(c=b\), and
\[
  \chi_{-4}(b)S(U+h,\bar4 k_0^2;b)e_b(-\sigma t k_0)
\]
inside the same expression, with another fixed normalization and \(k_0\) supported on a dyad comparable with \(V\). These assertions result from ordinary Poisson on the smooth real test; no cutoff with independent arbitrary values at different \(k\)'s is permitted.

Write \(S_d(M)=d^{-3}\sum_{\ell(d)}^* g_d(-\ell)^3 e_d(\ell M)\), the original three-square density coefficient. For any integer \(l\), define the \(c\)-periodic \(F_c(a)=S_c(a^2-l)\) and \(\widehat F_c(\nu)=c^{-1}\sum_{a(c)}F_c(a)e_c(a\nu)\). The coefficient identities in [the second-Kuznetsov audit](returned-kuznetsov-red-team.md) give
\[
 S_{\chi_{-4}}(l,k^2;4b)=\text{const}\,(4b)^2\widehat F_{4b}(2k),
 \qquad
 \chi_{-4}(b)S(l,\bar4 k_0^2;b)=b^2\widehat F_b(k_0)
 \quad (b\ \hbox{odd}).
\]
Here \(S_\chi(-l,-k^2;c)=\chi(-1)S_\chi(l,k^2;c)\), whereas the ordinary simultaneous sign change has no factor. For \(c=4b\) the dependence of \(F_c\) on \(a\) already has period \(c/2\). Insert its Fourier formula and Poisson-sum \(k\) on the whole integer line with the compact smooth amplitude shown above. The Fourier variables are \(2(a-\sigma t)/c\) in the even target modulus and \((a-\sigma t)/c\) in the odd target modulus. In the even target modulus each integer class modulo \(c/2\) occurs twice with the identical density value. In either case the result is a fixed scalar times
\[
          cV\sum_{j\in\mathbb Z}
             S_c\bigl((\sigma t+j)^2-l\bigr)\,
             f_1(b/B,hQ/c,j V/c).
\]
The harmless factor 2 in the last Fourier argument on the even target class may be absorbed in \(f_1\). This Schwartz function in the last two variables, and all their derivatives, have uniform bounds; compact support in the first variable is preserved. Consequently after restoring the foregoing factors the full expression is bounded by a fixed number of sums
\[
 K\sum_{h,j\in\mathbb Z}\sum_{b\asymp B}^{\flat}
         S_{c(b)}(\Delta_{h,j})\, G_{h,j}(b/B),\quad
  \Delta_{h,j}=(\sigma t+j)^2-(U+h).
                                                                    \tag{2}
\]
Here \((c(b),\flat)\) stands for \((4b,\text{all }b)\) or \((b,\text{odd }b)\), and \(AV/Q=K\). The derivatives of \(G_{h,j}\) are \(O_{i,L}((1+|h|/H+|j|/J)^{-L})\). It matters that the high-frequency symbol obtained in the crossed completion is smooth in \(k/V\) even after the full stationary phase has been removed.

On \(|h|\ll Ht^{\eta},\ |j|\ll Jt^\eta\) and \(K\ge t^{c\eta}\) with sufficiently large fixed \(c\), \(\Delta_{h,j}\asymp t^2>0\). The tails are arbitrarily small by the symbol bounds and the elementary \(|S_c(M)|\ll c^{-1/2+\epsilon}\), valid for all integers \(M\) directly from the complete quadratic Gauss bound. There are no exclusions for square values of \(\Delta\). The character of discriminant \(-4\Delta\) is nonprincipal even in this case.

## The density series on a smooth denominator block

For a fixed positive \(M\ll t^{O(1)}\), uniformly in polynomial \(B\), both choices of target class satisfy
\[
 \sum_{b\asymp B}^{\flat} S_{c(b)}(M)G(b/B)
        \ll_{\epsilon} t^\epsilon B^{-1/2+\epsilon}
\]
on Dirichlet GRH, with finitely many fixed smooth seminorms of \(G\) on the right. For clarity this holds for each class individually. The coefficients \(S_c\) are multiplicative by the Chinese remainder theorem. For odd \(p\nmid M\) their Euler polynomial in \(p^{-z}\) is \(1+\chi_{-4M}(p)p^{-1-z}\), by the quadratic Gauss sum and the Ramanujan sum. For \(p\mid M\) the even exponent \(2a>0\) contributes \(p^{-3a}c_{p^{2a}}(M)\), \(c_d\) denoting a Ramanujan sum; the only possible odd exponent \(2a+1\) requires \(v_p(M)=2a\), and its coefficient has size \(p^{-a-1}\). Thus for \(\Re z=-1/2+\epsilon\) the finitely many bad odd polynomials and the finitely removed Euler factors cost \(O_\epsilon(M^\epsilon)\), by the divisor bound. The good Euler product equals the good part of \(L(1+z,\chi_{-4M})/\zeta(2+2z)\). Its reciprocal zeta is absolutely bounded on this line, and Dirichlet GRH gives the Lindelöf bound for the numerator, allowing fixed powers of the line height with an arbitrarily small exponent. The sign of the discriminant keeps the numerator entire in the strip. For \(c=4b\), split \(b=2^v b_{\rm odd}\) first and insert \(S_{2^{v+2}}(M)\); the bound \(O(2^{-v/2})\) directly from the Gauss sum gives an absolutely convergent extra local series on every such shifted line. Mellin inversion of the smooth test and contour shift prove the bound. Applying it to (2) and summing the Schwartz label weights costs \(t^{O(\eta)+\epsilon} K(1+H)(1+J)/\sqrt B\), equal to (1) on the relevant ranges up to small powers.

The original rational-density truncation error on GRH can be suppressed by choosing its cutoff to be a sufficiently large fixed power of \(t\); throughout the two Poisson steps that cutoff only contributes a normalized smooth denominator weight. No second spectral Kuznetsov estimate or constraint \(Q\le A\) is used to prove (1). For unconditional estimates in (2), a uniform average over the shifted discriminants \((\sigma t+j)^2-U-h\) of the quadratic \(L\) bounds would be needed to match (1); the fourth moment over all discriminants loses too much in the short two-parameter range at the new crossover.
