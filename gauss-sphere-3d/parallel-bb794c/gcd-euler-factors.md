# Euler factors for the common divisor of a marked Gaussian direction

In the [exact positive primitive-direction partition](gaussian-direction-partition.md), write \(h=gH,\ m=gM,\ (H,M)=1,\ n=t^2-d>0\), and fix a Gaussian integer \(y\) with
\[
 N(y)=2tHM-M^2-H^2d,\qquad N(y)+(tH-M)^2=H^2 n .
\]
Let \(L(g)=L_{gH,gM}(y;d)\) be the multiplicity defined in that partition, and \(\alpha=tH-M\). All its prime-power values can be evaluated without enumerating a pair of residue classes. In particular \(L\) is multiplicative. For odd \(p\nmid N(y)\),
\[
 L(p^s)=\#\{v\bmod p^s:v^2\equiv-n\bmod p^s\}. \tag{1}
\]
At \(2\), \(L(2)=2\) for odd \(H\), and \(L(2)=0\) for even \(H\). All \(L(2^s)\) vanish for \(s\ge2\).

### Exact rule at the other odd primes

For \(p\mid N(y)\) we necessarily have \(p\nmid H\), as \(N(y)\equiv-M^2\bmod H\). Put \(q=p^s,\ b=(\Re y,\Im y,q)\). If \(b\nmid\alpha\), the factor is zero. If \(b=q\) and \(b\mid\alpha\), its value is
\[
 (q/p)(p-\chi_{-4}(p)).
\]
If \(b<q\) and \(b\mid\alpha\), write \(y'=y/b,\ \alpha'=\alpha/b,\ q'=q/b\). For \(p\nmid N(y')\) the value is
\[
 b\,\#\{v\bmod q':v^2\equiv-N(y')-(\alpha')^2\bmod q'\}.
\]
For \(p\mid N(y')\), it equals \(b\) if \(p\nmid\alpha'\) and zero otherwise. This last case can arise only at a split prime, since \(y'\) is primitive at \(p\). The [enumeration](check-gcd-factors.py) checks 35,064 local factors at four primes, against the original pair of simultaneous congruences.

### Proof from two conics

Take \(c_0\equiv M^{-1}y\bmod H,\ b_0=(y-Mc_0)/H\), and put \(K=(1+N(c_0))/H,\ B=(d+N(b_0))/M\). Both are integers by the norm equation and \((H,M)=1\). One also has \(2t=HB+MK+2\Re(\bar b_0c_0)\). The admissible lifts have \(c=c_0+Hz,\ b_1=b_0-Mz\), with \(z\bmod g\mathbb Z[i]\). Their two constraints reduce exactly to
\[
 H N(z)+2\Re(\bar c_0z)+K=0,\qquad
 M N(z)-2\Re(\bar b_0z)+B=0\quad\bmod g . \tag{2}
\]
Hence the Chinese remainder theorem proves multiplicativity. Over \(q=p^s\) with \(H\) a unit, the change from \(z\) to \(c\) is bijective. Eliminating the quadratic term with the second congruence gives the equivalent system
\[
 N(c)=-1,\qquad 2\Re(\bar y c)=2(tH-M)\quad\bmod q .
\]
For odd \(p\) with \(N(y)\) a unit, multiplication by \(\bar y\) is invertible. The imaginary coordinate of \(\bar y c\) must square to \(-H^2 n\). For \(p\mid H\), take \(b_1\) instead; then \(M,N(y)\) are units and the corresponding equations are \(N(b_1)=-d,\ 2\Re(\bar y b_1)=2(tM-Hd)\). The remaining coordinate squares to \(-M^2n\), yielding (1) in either case. At \(2\), the original norm of \(c\) must be \(-1\bmod h\), excluding \(4\mid h\). For \(2\parallel h\) and \(H\) odd there are exactly two classes of odd norm modulo 2 and the linear condition is automatic.

At an odd bad prime with \(H\) a unit, divide the linear constraint by \(b\). When \(b=q\) only the norm conic remains. Its count over an odd prime is \(p-\chi_{-4}(p)\) and Hensel lifting multiplies this by \(p\) for each higher power. If \(b<q\) the pair of conditions can first be solved modulo \(q'\); each solution then lifts \(b\) times on the smooth norm conic to \(q\). For \(N(y')\) a unit, multiplying by \(\bar y'\) yields the displayed root rule. Otherwise use the split coordinates \(y'=(y_+,y_-)\), with exactly one unit component. Put \(c=(u,-1/u)\) on the norm conic. One has \(y_-u^2-2\alpha'u-y_+=0\) with \(u\) a unit. Interchanging the split coordinates if necessary, take \(y_-\) a unit. Modulo \(p\), this has exactly one nonzero simple root when \(\alpha'\) is a unit and none otherwise. Hensel lifting gives the claim.

### Summation over every common divisor

If \(y\ne0\), put \(b_*=(\Re y,\Im y,\alpha)\), so \(b_*^2\mid n\); each prime of \(b_*\) is coprime to \(H\). With \(\chi\) the primitive character of \(\mathbb Q(\sqrt{-n})\), the Dirichlet series of these nonnegative multiplicities is
\[
 Z(s)=\sum_{g\ge1}\frac{L(g)}{g^s}
     =\frac{\zeta(s)L(s,\chi)}{\zeta(2s)}\,P(s)\qquad(\Re s>1).
\]
Here \(P\) is a finite product of analytic local corrections on \(\Re s>1/2\), supported at primes dividing \(2n N(y)\). On \(\Re s\ge1/2+\delta\),
\[
 |P(s)|\ll_{\delta,\epsilon} b_*^{1/2}(2nN(y))^\epsilon. \tag{3}
\]
For primes outside that support the roots at every positive exponent number \(1+\chi(p)\), giving the displayed good Euler factors. For a bad odd prime write \(e=v_p(b_*)\). For \(s_0\le e\) its coefficient \(L(p^{s_0})\) is at most \(2p^{s_0}\). For \(s_0>e\) it is either zero or \(O(p^e p^{(s_0-e)/2})\), by the local formulas and the bound \(2p^{v/2}\) for the number of roots of \(z^2=k\bmod p^v\). These bounds also cover primes with \(e=0\) and \(p\mid H\). Thus each exceptional local series at \(\Re s\ge1/2+\delta\) is \(O_\delta(p^{e/2})\); division by its good model costs \(O_\delta(1)\). The product of these constants is absorbed into the arbitrarily small power of the integer in (3). If \(y=0\), then \(H=1,\ \alpha\ne0\); the support of the odd part of \(g\) is confined to divisors of \(|\alpha|\), and \(Z\) is a Dirichlet polynomial with \(Z(1/2+\delta)\ll_\epsilon |\alpha|^{1/2+\epsilon}\).

Consequently for the partition weight \(W\), \(G=\sqrt d/M\ge1\), Dirichlet GRH gives
\[
 \sum_{g\ge1} L(g)W(g/G)
 =G\,\widehat W(1)\operatorname{Res}_{s=1}Z(s)
 +O_{\epsilon}\!\left(G^{1/2+\epsilon}b_*^{1/2}(2tHM(1+N(y)))^\epsilon\right). \tag{4}
\]
Use \(b_*=|\alpha|\) for \(y=0\) and take the residue to be zero then. The Mellin transform of \(W\), \(\widehat W(s)=\int_0^\infty W(x)x^{s-1}dx\), decreases faster than any power vertically in a fixed half-plane strip with \(\Re s>0\). Shifting the integral to \(1/2+\delta\), boundedness of \(1/\zeta(2s)\), (3), and Dirichlet Lindelöf implied by GRH give (4). Formula (4) preserves the exact quadratic discriminant for each individual Gaussian norm representation and handles all common divisors at once. The sum of its residual terms and of its errors over the remaining \(H,M,d,y\) still requires analysis.
