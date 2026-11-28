# Square-modulus stationary classes at a general reduced height

In the direction formula fix a positive odd reduced height \(H\), a reduced norm \(M\) coprime to \(H\), and an odd common divisor \(g\) coprime to \(H\). Put \(\alpha=tH-M,\ d=(2tHM-M^2-N(y))/H^2\). The two periodic conditions in \(y\in\mathbb Z[i]\) are the norm test \(N(y)=-\alpha^2\bmod H^2\) and the lift count
\(\#\{c\bmod g:\ N(c)=-1,\ \Re(\bar y c)=\alpha\bmod g\}\).
Let \(P_{H,g,M}(k)\) be the positive-sign normalized Fourier coefficient of their product, of modulus \(q=H^2g\) in each coordinate. Then for every \(k\in\mathbb Z^2\) with \((N(k),q)=1\),
\[
 P_{H,g,M}(k)=\frac1{H^3g}
       \sum_{\substack{r\bmod H^2g\\r^2\equiv-N(k)\bmod H^2g}}
       e\left(\frac{(tH-M)r}{H^2g}\right). \tag{1}
\]
No special character or eighth root of unity occurs. This exposes the same negative quadratic congruence on the whole modulus, with its full sign.

For the \(H^2\) factor reduce \(y\) first modulo \(H\). Since \((\alpha,H)=1\), each \(y_0\) is primitive at every prime of \(H\). Lifts \(y=y_0+Hz\) with prescribed norm impose a single surjective affine linear relation on \(z\bmod H\). Their positive Fourier sum vanishes unless \(k\bmod H\) is a scalar multiple of \(y_0\). Since \(N(k)\) is a unit, the scalar is a unit as well. These stationary classes are in bijection with \(r^2=-N(k)\bmod H\). Each \(r\) lifts uniquely to the same equation modulo \(H^2\), including when \(H\) has repeated prime factors. One center of the appropriate fiber is \(y_*=-\alpha k/r\bmod H^2\). It has \(N(y_*)=-\alpha^2\bmod H^2\), and \(k\cdot y_*=\alpha r\bmod H^2\). All \(H\) points in this fiber have the same exponential. Dividing by \(H^4\) gives \(H^{-3}\sum_r e_{H^2}(\alpha r)\). The \(g\)-factor is (2) of the [height-one argument](height-one-main-term.md), with \(\alpha=tH-M\); the unit norm condition gives \(g^{-1}\sum_r e_g(\alpha r)\). Chinese remaindering scales the Fourier input by \(\bar g\bmod H^2\) and by \(\overline{H^2}\bmod g\), respectively. The corresponding square roots scale by exactly those same units, proving (1).

### A short-root count with the conjectured power in a balanced range

Let \(H\asymp D,\ g\asymp G,\ D,G\ge1\) and \(0<K=N(k)\) a fixed integer. For any fixed \(C>0\), the number of triples in these ranges with \(|r|\le CDG,\ H^2g\mid r^2+K,\ (K,Hg)=1\) is
\[
 \ll_{\epsilon,C} (2KDG)^\epsilon\,(D+G).\tag{2}
\]
Thus for \(D\le G\) it is of size \(O_\epsilon(G(2KDG)^\epsilon)\). Indeed there are at most \(2^{\omega(H)+1}\) roots modulo \(H^2\) (here \(H\) is odd). For each \(H\) the number of \(r\)'s is \(\ll_\epsilon H^\epsilon(1+DG/H^2)\). For each \(H,r\), the possible \(g\)'s divide the positive integer \((r^2+K)/H^2\). The divisor bound and summation over \(H\asymp D\) yield (2).

For smooth determinant weights \(d\asymp t\) and \(H,M\asymp D,\ g\asymp G,\ DG\asymp\sqrt t\), the real \(y\) integral at fixed \(k\) is a smooth symbol in \(M/D\) times \(O(tH^2)\). This is immediate by scaling \(y\) by \(H\sqrt t\): the Fourier variable becomes \(k\sqrt t/(Hg)\), bounded for fixed \(k\), and the weight becomes a smooth compact function of that scaled coordinate and \(M/D\). The coprimality of \(M,H\) can be kept throughout. For the actual primitive sum insert \(\sum_{v\mid (H,M)}\mu(v)\) and write \(M=vb\). Smooth summation in \(b\) gives a factor \(O_N((D/v)(1+(D/v)\|vr/q\|)^{-N})\). Since \(v\mid H\), choose the centered representative \(u=r\bmod(q/v)\). Then \((D/v)\|vr/q\|=D|u|/q\); the short interval \(|u|\ll q/D\asymp DG\) is independent of \(v\). Every root \(u\bmod q/v\) lifts uniquely to a root \(r\bmod q\), since every prime of \(v\) still divides \(q/v\), the modulus is odd, and the root is a unit. Consequently the relevant absolute count, including the \(1/v\) in the \(M\) amplitude, is bounded for any \(L\ge1\) by
\[
 \sum_{H\asymp D}\sum_{v\mid H}\frac1v
 \#\{\,|u|\le LDG,\ g\asymp G:(H^2/v)g\mid u^2+K,\ (K,Hg)=1\,\}
 \ll_\epsilon (2KL DG)^\epsilon(D+LG).
\]
Indeed the number of \(u\)'s per \(H,v\) is at most \(O_\epsilon(H^\epsilon(1+LDGv/H^2))\); each \(g\) divides the nonzero integer \((u^2+K)/(H^2/v)\). Summing proves the bound, and dyadic \(L\) absorbs all Fourier tails. From \(tH^2/(H^3g)\cdot D\ll t/G\), the **whole fixed-\(k\) contribution with the actual primitive \(M\) condition** is \(O_\epsilon(t^{1+\epsilon}(1+D/G))\) in these balanced blocks. In particular it is within the conjectured error scale for \(D\le G\). All constants can grow polynomially in \(1+|k|\) at fixed orders of differentiation. Nonunit Fourier inputs, the bad common primes of \(H,g\), large \(D/G\), and the sharp determinant endpoint require additional estimates.

For the short-root range explicitly write \(r^2+K=H^2g s\); when \(|r|\asymp DG\) one has \(s\asymp G\). Then
\[
 \frac{t |r|}{Hg}
  =t\sqrt{s/g}-\frac{tK}{Hg(|r|+H\sqrt{gs})}.
\]
At \(DG\asymp\sqrt t\) the correction is \(O(K)\). After the \(M\)-average the original signed phase in (1) retains \(e(tr/(Hg))\), providing a possible way to control large reduced heights for which absolute counting is insufficient.
