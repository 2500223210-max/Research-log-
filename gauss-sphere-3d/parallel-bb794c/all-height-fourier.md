# Uniform Fourier bounds for every reduced height, including overlapping primes

Let \(H,M\ge1,\ (H,M)=1,\ \alpha=tH-M\). In the positive marked formula \(d=(2tHM-M^2-N(y))/H^2\). If \(H\) is even, \(M\) is odd and \(N(y)\equiv-1\bmod4\), which is impossible. For odd \(H\) and an odd common divisor \(g\), regard the product of the test for integral \(d\) and the [Gaussian lift multiplicity](gcd-euler-factors.md) as a function \(F_{H,g,M}(y)\) of period \(Q=H^2g\) in each coordinate. The polynomial congruences define it for all \(y\), whether or not the resulting \(d\) lies in the desired interval. For \(g\) replaced by \(2g\) double this function; multiples of 4 have zero multiplicity. For the normalized Fourier transform, unconditionally
\[
 \widehat F(0)=\eta_H(g):=\frac1{H^2}\prod_{p\mid Hg}
        \left(1-\frac{\chi_{-4}(p)}p\right),\qquad
 |\widehat F(k)|\ll_\epsilon (2Hg)^\epsilon
        \frac{(k_1,k_2,H^2g)}{H^3g}. \tag{1}
\]
The right side for the nonzero modes retains its gain in \(H\) even when \(H\) and \(g\) share arbitrarily large prime powers.

At odd \(p\nmid H,\ p^s\parallel g\), the Fourier calculation in the [height-one note](height-one-main-term.md) applies with linear right side \(\alpha\). We give the full overlapping-prime calculation. Fix \(p^e\parallel H,\ e\ge1,\ p^s\parallel g\) (allow \(s=0\)), and put \(q=p^{2e+s}\). Here \(\alpha\) is a unit. The criterion \(N(y)\equiv-\alpha^2\bmod p^{2e}\) forces \(N(y)\) to be a unit. On this locus the lift multiplicity is the number of \(v\bmod p^s\) with \(v^2=-n\bmod p^s,\ n=(N(y)+\alpha^2)/H^2\). After an invertible scalar change in \(v\), the combined local factor counts solutions of
\[
 N(y)+p^{2e}v^2+\alpha^2=0\bmod q,\qquad v\bmod p^s .
\]
For the mean, fix \(v\). The right side for \(N(y)\) is a unit, so the norm conic modulo \(q\) has \(q(1-\chi_{-4}(p)/p)\) solutions. Sum over the \(p^s\) choices of \(v\) and divide by \(q^2\).

Using \(G(b,k;q)=\sum_{u(q)}e_q(bu^2+ku)\), the Fourier coefficient at \(k\) equals
\[
 q^{-3}\sum_{b(q)} e_q(b\alpha^2)G(b,k_1;q)G(b,k_2;q)G(b,0;p^s).
\]
For \(b=p^v b'\), \(0\le v<2e+s\), the term vanishes unless \(p^v\mid k_1,k_2\). Each of the two spatial Gauss factors has size \(p^v(q/p^v)^{1/2}\). Their surviving phase is a reciprocal additive phase in \(b'\), and their quadratic characters square to one. The last factor has size \(p^{(s+\min(v,s))/2}\) and contributes at most a quadratic character of \(b'\) (when \(s=0\) it equals one). The sum over \(b'\bmod q/p^v\) of the remaining phases is a Kloosterman or Salié sum with unit first index \(\alpha^2\), hence \(O((q/p^v)^{1/2})\) up to a fixed absolute constant for odd prime powers. For modulus \(p\) use the Weil bound or the Salié evaluation. At higher powers this is the ordinary prime-power stationary-phase bound: the derivative of \(A x+B/x\) has at most two simple unit roots modulo \(p\) when \(A\) is a unit, and none when \(B\) is a nonunit. The quadratic character depends only on \(x\bmod p\). Even and odd higher powers give at most two times the square root by lifting, using a single nondegenerate quadratic Gauss sum at the last step for odd powers. After normalization, this stratum contributes at most \(2p^{v-3e-s}\). The \(b=0\) term occurs only at \(q\mid(k_1,k_2)\), when it has size \(p^{-2e}\), also admissible for (1). Summing the geometric series in \(p^v\), multiplying over all primes, and absorbing fixed constants per prime proves (1). The exact phase on the unit, coprime part is given in the [square-modulus identity](height-square-modulus.md).

### A sharp estimate for the whole family of any given reduced height

Denote by \(\mathcal C_H(t,J)\) the part with this \(H\), including every \(M,g\) and \(1\le d\le J\le4t\). Extend \(\eta_H\) by \(\eta_H(2l)=2\eta_H(l)\) for odd \(l\) and by zero on multiples of 4. Its spatial mean contribution to the marked formula is
\[
 B_H(t,J)=2\pi H^2\int_0^J
 \sum_{\substack{(M,H)=1,\ g\ge1\\M^2+H^2d\le2tHM}}
       \eta_H(g)\,W(gM/\sqrt d)\,dd .
\]
For odd \(1\le H\le t^{O(1)}\),
\[
 |\mathcal C_H(t,J)-B_H(t,J)|
 \ll_\epsilon (2Ht)^\epsilon\left((tH)^{1/3}J^{5/6}+HJ\right). \tag{2}
\]
Indeed the disk smoothing argument for (2) of the [sharp height-one note](height-one-sharp.md) applies at modulus \(Q=H^2g\). At spatial radius \(r\), smoothing width \(h>0\) costs \((Hg)^\epsilon[(rh+h^2)/H^2+(Q/H)\sqrt{(r+h)/h}]\). If \(r\ge\sqrt{H^3g}\), take \(h=H^2(g^2/r)^{1/3}\); below that radius use \(h=\sqrt{H^3g}\). Thus the disk discrepancy is \(O_\epsilon((Hg)^\epsilon((rg)^{2/3}+Hg))\). For fixed \(g,M\) the radial total variation of the sharp determinant weight is at most \(2W(gM/\sqrt J)\), with support \(r\le\sqrt{2tHM}\). Sum over \(g,M\) by the rapidly decreasing weights, using \(\sum M^{-4/3}<\infty\) and \(\sum M^{-2}<\infty\). This yields (2); the polar Jacobian contributes the factor \(H^2\) in \(B_H\).

In particular all reduced heights \(H\le B\) together satisfy
\[
 \sum_{\substack{H\le B\\H\ {\rm odd}}}|\mathcal C_H-B_H|
 \ll_\epsilon (2Bt)^\epsilon \big(t^{1/3}J^{5/6}B^{4/3}+JB^2\big).
\]
For example every sharp \(J\le t^{2/3}\) permits all \(H\le t^{1/12}\) at the target discrepancy \(O_\epsilon(t^{1+\epsilon})\). The reference term here is the explicit spatial mean of each marked family. The sum of the means across *all* heights and the surviving large-height frequencies are separate issues in the full sharp ball problem.
