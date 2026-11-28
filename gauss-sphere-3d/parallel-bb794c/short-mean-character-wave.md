# A three-square character estimate for nonsquare waves on shorter integer windows

Assume Dirichlet GRH. The sharp signed integer-radius mean, with the notation of the previous two notes, satisfies
\[
 \frac1H\sum_k W((k-T)/H)\frac{D(k)}k
   =-\frac{\pi}{2L(2,\chi_{-4})}\log T+O_{\epsilon,W}(1),
 \qquad T^{7/13+\epsilon}\le H\le T.                              \tag{1}
\]
The new input estimates the actual weighted nonsquare waves, where the spectral interval is too long for simple averaging in the radius. Let \(L\gg H\) be the reciprocal radius of the one-sided mollifier from the short-mean note; its comparison between \(D(k)\) and \(D(k-y/L)\) costs the timelike determinants \(d\ll K=T/L\). Write \(U=T/H\) for the separate automorphic spectral bandwidth.

## A periodic approximation with conductor bounded by the truncation

Write \(f(n)=r_3(n)/\sqrt n\). The primitive formula [Chamizo–Iwaniec, (1.1)–(1.2)](https://ems.press/content/serial-article-files/37876) gives
\[
 f(n)=\pi^{-1}\sum_{d^2\mid n}d^{-1} c(n/d^2)L(1,\chi_{-4n/d^2}),
\]
with \(c(m)\) periodic modulo 8, equal to 0 in classes \(0,4,7\), 16 in class 3, and 24 otherwise. Their statement at primitive argument 1 follows directly from \(r_3(1)=6\) and \(L(1,\chi_{-4})=\pi/4\). For \(n,X\) polynomial in \(T\), \(X\ge1\), we may replace this by
\[
 \pi^{-1}\sum_{d^2\mid n}\frac{c(n/d^2)}d
     \sum_{\ell\ge1}\frac{\chi_{-4n/d^2}(\ell)}{\ell}
                       w(\ell d^2/X)
          +O_\eta(T^\eta X^{-1/2}),                              \tag{2}
\]
where \(w\) is smooth, equals one near zero, and vanishes above 2. Indeed each character has negative discriminant and is nonprincipal. Mellin inversion and the GRH Lindelöf bound on \(L(1/2+\eta+it,\chi)\) give an error \(O_\eta(T^\eta(X/d^2)^{-1/2})\) if \(d\le\sqrt X\), with the finitely removed Euler factors bounded by a divisor loss. Each of the at most \(\tau(n)\) remaining divisors \(d>\sqrt X\) contributes \(O(T^\eta/\sqrt X)\) even before the replacement. Arbitrary small exponent losses have been relabeled. The modulus of each retained summand as a function of \(n\) is bounded by \(8d^2\ell\le16X\).

## Nonsquare oscillation around the nearest square

It suffices to consider \(T^{7/13+\epsilon}\le H\le T^{0.61}\); larger windows are handled unconditionally by the cross-determinant result. Choose a small \(\eta>0\) depending on \(\epsilon\). The mollifier at resolution \(1/L\) multiplies the radial cosine waves by the Schwartz transform at \(\pm\sqrt n/L\). Truncate at \(\sqrt n\le LT^\eta\) with negligible error, and write \(n=m^2+b\), with \(m\) the nearest integer to \(\sqrt n\), \(b\ne0\). On a smooth dyad \(m\asymp M\), Poisson summation in the radius \(k\) gives the phase \(e(\pm T\psi_b(m))\), \(\psi_b(m)=\sqrt{m^2+b}-m\), and envelope \(\widehat W(\pm H\psi_b(m))\), with negligible contributions from other integer frequencies. Up to arbitrarily small tails it is enough to take \(0<|b|\ll T^\eta M/H\); in particular \(M\gg HT^{-\eta}\). All such \(b\) are automatically in the nearest-square ranges for every \(m\) in the dyad once \(T\) is large. Normalized smooth amplitudes include the factor \(M/\sqrt{m^2+b}\), the two Schwartz weights, and the dyadic cutoff, and have uniformly bounded scaled derivatives of any fixed order. This follows since every scaled derivative of either Schwartz argument is bounded by a fixed multiple of its absolute size. The outer coefficient is \(1/M\). The sine term of the ball formula is negligible at cost \(O(\log(2T)/T)\).

Apply (2) with \(X=T^{A\eta}(1+M/H)^2\) for a fixed sufficiently large \(A\). The sum of the replacement errors over \(m,b\), including the \(1/M\), is \(O(T^{-\eta})\) per dyad after taking the internal GRH loss small. For fixed \(b,d\) split the allowed \(m\) as \(m=a+d^2 y\), \(a^2=-b\bmod d^2\). Then
\[
 P(y)=\frac{m^2+b}{d^2}=d^2 y^2+2ay+(a^2+b)/d^2
\]
has discriminant \(-4b\).

For each odd \(\ell\) let \(S_\ell(k)\) denote the full additive Fourier sum modulo \(8\ell\) of \(c(P(y))\chi_{-4P(y)}(\ell)\). Even \(\ell\) gives zero. Uniformly in each admissible \(a\),
\[
 \sum_{\ell\le F}\frac{\max_k|S_\ell(k)|}{\ell}
          \ll_\eta (2|b|dF)^\eta\sqrt F.                          \tag{3}
\]
Write \(\ell=s u\), where \(s\) is the squarefree product of the primes exactly dividing \(\ell\) and \(u\) is powerful, coprime to \(s\). Use the trivial bound at \(8u\). For \(p\mid s\) not dividing \(2bd\), completing the square reduces the local twisted sum to \(\sum_x(\tfrac{x^2+c}{p})e_p(k'x)\), with nonzero \(c\). At \(k'=0\) the sum is \(-1\); at \(k'\ne0\) the identity \((y-x)(y+x)=c\) turns it into one classical Kloosterman sum with both parameters nonzero, giving \(O(\sqrt p)\) by [Weil's bound](https://www.renyi.hu/~gharcos/weil.pdf). At the remaining primes use \(p\). By CRT the resulting bound for \(|S_\ell|/\ell\) is \(O_\eta(F^\eta(s,2bd)^{1/2}s^{-1/2})\). Summing first over divisors of \((s,2bd)\) gives \(O_\eta((2|b|dF)^\eta\sqrt{F/u})\) for the \(s\)-sum. Finally \(\sum_{u\le F,\ u\ {\rm powerful}}u^{-1/2}\ll\log(2F)\), using \(u=x^2y^3\) with \(y\) squarefree. This proves (3).

Poisson summation in \(y\) now gives integrals \(I_k\) in the scaled coordinate \(m/M\) with phase \(\pm T\psi_b(m)-km/(8d^2\ell)\), multiplied by \((8d^2\ell)^{-1}S_\ell(k)\) and a constant of modulus one. Write \(V=T|b|/M\). The first and second scaled derivatives of \(T\psi_b\) have absolute sizes \(\asymp V\), since \(\psi_b'(m)=-b/(\sqrt{m^2+b}(m+\sqrt{m^2+b}))\) and \(\psi_b''(m)=b/(m^2+b)^{3/2}\). All higher scaled derivatives are \(O_r(V)\). The effectively stationary integer frequencies have \(|k|\asymp d^2\ell V/M\). On this range the ordinary second derivative test for integrals gives \(|I_k|\ll V^{-1/2}\), uniformly through the sides of the smooth support. Their number is \(O(d^2\ell V/M)\) since the stationary range excludes zero (if shorter than a constant it is empty). Other frequencies are negligible by repeated integration by parts: the normalized phase derivative is bounded below by a fixed multiple of \(V+|k|M/(d^2\ell)\) outside an enlarged stationary range. For the choices below \(M\le T^{0.9}\), whence \(V\gg T^{0.1}\). All coefficients and lengths are polynomial, so the total discarded error can be made arbitrary power small.

After the arithmetic factors \(1/d\ell\), the whole contribution for a fixed \(b\) is therefore
\[
 \ll_\eta T^\eta\frac{\sqrt{XV}}M .
\]
Indeed (3) supplies \(\sqrt X/d\) for the \(\ell\)-sum after the Poisson normalization and the stationary frequency count. The number of \(a\) modulo \(d^2\) is \(O_\eta(d^{1+\eta})\) by elementary prime-power square-root counting, including primes dividing \(b\). Thus the sum of those counts divided by \(d^2\) is \(O_\eta(T^\eta)\). Summing the last bound over \(|b|\ll T^\eta M/H\) gives
\[
 O\!\left( T^{O(\eta)}\frac{M\sqrt T}{H^{5/2}}\right)
\]
per dyad, where \(1+M/H\ll T^\eta M/H\) on nonempty dyads. The total error for the nonsquare cosine waves is consequently \(O(1)\) if \(T^{O(\eta)}L\sqrt T/H^{5/2}\ll1\).

## Combining the two resolutions

Choose
\[
 L=T^\eta\max(H,T^3/H^4).
\]
Here \(M\ll LT^\eta\le T^{0.9}\) on the indicated range after making \(\eta\) small. The two terms of \(L\sqrt T/H^{5/2}\) are \(T^\eta\sqrt T/H^{3/2}\) and \(T^\eta T^{7/2}/H^{13/2}\); the latter explains the exponent \(7/13\). The square waves in the mollified sum give \(-C_1\log L+O(1)\) by exactly the same Fourier cutoff argument as in the companion note.

For the boundary-layer comparison the cross-determinant proof applies with \(d\ll K=T/L\) and spectral cutoff \(U=T/H\ge K\). In particular \(K\le T^{2/5-\eta}\), since the maximum of \(\min(T/H,H^4/T^2)\) occurs at \(H=T^{3/5}\). The real spectral error is now \(T^{O(\eta')}\sqrt K\, U^2/T\) for any independently chosen small loss \(\eta'>0\); the present choice \(L\ge T^{3+\eta}/H^4\) makes it bounded. The nonconstant exceptional contribution is bounded by \(T^{-1/2+\eta'}(1+K)^{5/4}\). For clarity, the approximate arcosh phase incurs at most \(O(T^{-3+O(\eta')}K^2 U^3)\) here by the single-packet estimate on \(U\ge K\), with the same harmless low-parameter bound as before. All real-space derivative bounds are unchanged with \(L(s-\sqrt{s^2-d})\) replacing \(H(s-\sqrt{s^2-d})\) because \(Ld/T\ll1\). The arithmetic constant term subtracts \(C_1\log(T/L)\) after cancellation with the normalized Euclidean volume, by the same Mellin calculation. Adding it to the mollified term proves (1).
