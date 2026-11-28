# Integer-radius first moment of the three-dimensional sphere discrepancy

Let \(D(r)=\#\{v\in\mathbb Z^3:|v|\leq r\}-4\pi r^3/3\) and \(\chi=\chi_{-4}\). For any fixed \(W\in C_c^\infty((1,2))\) of integral one, the following argument gives, unconditionally,
\[
 \frac1L\sum_{r\ge1}W(r/L)\frac{D(r)}r
 =-\frac{3\zeta(2)}{\pi L(2,\chi)}\log L+O_W(1).
 \tag{1}
\]
Here \(L\to\infty\) is a real parameter. In particular, choosing \(W\geq0\), at least one integer radius in each sufficiently large dyadic interval has discrepancy \(\leq -(3\zeta(2)/(\pi L(2,\chi))+o(1))r\log r\). This gives a lower bound on the attainable negative deviations. It is consistent with the pointwise upper-bound conjecture. No priority claim is made.

## 1. Square coefficients

Gauss's primitive three-square formula and the class-number formula give, for odd \(e\),
\[
 r_3^{\rm prim}(e^2)=6e\prod_{p\mid e}(1-\chi(p)/p).
\]
Indeed \(e^2\equiv1\pmod8\) and the imprimitive character of discriminant \(-4e^2\) induces \(\chi\), with \(L(1,\chi)=\pi/4\). The exceptional modulus \(e=1\) has six primitive vectors and yields the same formula. For even \(e\) all coordinates are even, so the primitive count vanishes. Summing over common divisors gives, for \(\Re s>2\),
\[
 \sum_{m\ge1}\frac{r_3(m^2)}{m^s}
 =\zeta(s-1)B(s),\qquad
 B(s)=\frac{6\zeta(s)(1-2^{1-s})}{L(s,\chi)} .
 \tag{2}
\]
The coefficients \(b(d)\) of \(B(s)\) satisfy \(\sum_{d\ge1}|b(d)|d^{-2}(1+\log d)<\infty\). Thus using (2) and the harmonic sum gives
\[
 \sum_{m\le Y}r_3(m^2)/m^2=B(2)\log Y+O(1),
 \qquad B(2)=3\zeta(2)/L(2,\chi).
 \tag{3}
\]
For instance, the tail in multiplying \(\log Y\) by \(B(2)\) is bounded by \(\sum_{d>Y}|b(d)|d^{-2}\log d\). The same convolution gives \(\sum_{m\le Y}r_3(m^2)\ll Y^2\) by summing \(\sum_{t\le Y/d}t\ll (Y/d)^2\).

## 2. A bound for all translated square sequences

Define \(r_3(n)=0\) at negative integers and use \(r_3(0)=1\). Uniformly for \(K\ge1\) and \(j\in\mathbb Z\),
\[
 \sum_{K\le k\le 2K}r_3(k^2+j)\ll K^2(1+|j|)^3 .
 \tag{4}
\]
The crude polynomial dependence on \(j\) suffices. For \(j=0\) use §1. If \(|j|>K\), the elementary bound \(r_3(n)\ll 1+n\) gives \(\ll K(1+K^2+|j|)\), which is sufficient.

Now let \(0<|j|\le K\). Write a representation as
\[
 x^2+y^2=j+(k-z)(k+z),\qquad u=k-z .
\]
Since \(|z|\ll K\), one has \(|u|\ll K\). The case \(u=0\) contributes \(O(K(1+|j|))\). For fixed \(u\ne0\), the integers \(x,y\) uniquely determine \(k,z\), if they exist, via \(k+z=(x^2+y^2-j)/u\). They lie in a disk of radius \(\ll\sqrt{|u|K}\) and satisfy a congruence modulo \(m=|u|\). Let \(\rho_m(j)=\#\{x,y\bmod m:x^2+y^2\equiv j\pmod m\}\). Each allowed residue pair contributes \(O((1+\sqrt{mK}/m)^2)=O(K/m)\) points because \(m\ll K\). It remains to bound
\[
 \sum_{m\le M}\rho_m(j)/m\ll M(1+|j|)^2.\tag{5}
\]

The local counts are multiplicative. For \(p\nmid2j\), the nonsingular conic has \(p-\chi(p)\) solutions modulo \(p\) and each has \(p\) lifts per level, so \(\rho_{p^e}(j)/p^e=1-\chi(p)/p\). The base count follows by summing \(1+(\frac{j-x^2}{p})\) and using \(\sum_x(\frac{x^2-j}{p})=-1\), or by factoring \((x-y)(x+y)=j\) to prove that elementary character identity. For every odd \(p\mid j\), \(\rho_{p^e}(j)/p^e\le2(e+1)\). In fact at split primes the invertible transformation \((x,y)\mapsto (x+iy,x-iy)\) modulo \(p^e\) reduces the equation to a product, which gives \(\le(e+1)p^e\) by sorting valuations of its first factor. At inert primes a solution modulo \(p\) to the homogeneous equation has both coordinates zero. For \(e\ge2\), if \(p^2\nmid j\) there is no lift; otherwise reduction gives \(\rho_{p^e}(j)=p^2\rho_{p^{e-2}}(j/p^2)\). Combined with the good-prime formula and \(e=1\), this gives the stronger uniform factor \(1+1/p\) at inert primes. At \(p=2\), for \(j\) odd at least one coordinate is odd; choosing the other coordinate gives at most four choices for the odd one modulo \(2^e\), and exchanging coordinates gives an absolute factor eight. If \(j\equiv2\pmod4\) both are odd and the same bound holds. If \(4\mid j\), both are even for \(e\ge2\) and \(\rho_{2^e}(j)=4\rho_{2^{e-2}}(j/4)\). Thus \(\rho_{2^e}(j)/2^e\le8\).

Write \(m=bg\) with \(b\) supported on primes dividing \(2j\), \((g,2j)=1\). The preceding sharper split and inert bounds give \(\rho_b(j)/b\le 8\tau(b)\) since at inert odd primes \(1+1/p\le e+1\). On the good part,
\[
 \sum_{g\le Z}\rho_g(j)/g
 \le\sum_{g\le Z}\prod_{p\mid g}(1+1/p)
 \le Z\sum_{a\ge1}a^{-2}.
\]
Finally \(\sum_{p\mid b\Rightarrow p\mid2j}\tau(b)/b
 =\prod_{p\mid 2j}(1-p^{-1})^{-2}\le(2|j|)^2\).
This proves (5) and (4).

## 3. Smoothing on the physical lattice

Use the Fourier transform with kernel \(e(-x\cdot\xi)\), \(e(t)=e^{2\pi i t}\). Take a radial nonnegative Schwartz density \(\rho\) of mass one with Fourier transform \(\phi(|\xi|)\) supported in \(|\xi|\le1\), for example \(\rho=|g|^2/\|g\|_2^2\) for radial nonzero \(\widehat g\in C_c^\infty(B_{1/2})\). Set \(h=L^{-1}\) and \(\rho_h(x)=h^{-3}\rho(x/h)\). Replacing \(1_{B_r}\) by its convolution incurs at each lattice point an error
\[
 \ll_A (1+L\,||v|-r|)^{-A},
\]
including points on the boundary. With \(r\asymp L\), \(n=|v|^2\asymp L^2\) gives \(L|\sqrt n-r|\asymp|n-r^2|\). Therefore the normalized, \(W\)-averaged error is bounded by
\[
 \ll_W L^{-2}\sum_{j\in\mathbb Z}(1+|j|)^{-A}
 \sum_{L\le r\le2L}r_3(r^2+j)\ll_W1
\]
by (4) once \(A>4\). To treat omitted ranges, restrict the preceding comparison to \(L^2/4\le n\le16L^2\). For smaller \(n\) the distance is \(\gg L\), and for larger \(n\) it is \(\gg\sqrt n\). The elementary bound \(r_3(n)\ll 1+n\) and arbitrarily large \(A\) make their total negligible.

## 4. Averaging the finite dual sum

The zero frequency equals the volume, since convolution preserves mass. The ball transform at \(s=|\xi|>0\) is
\[
 -\frac r{\pi s^2}\cos(2\pi rs)
 +\frac1{2\pi^2s^3}\sin(2\pi rs).
\]
Poisson summation thus produces a finite sum with \(n\le L^2\) and weight \(\phi(\sqrt n/L)\). After division by \(r\), the sine sum is \(O((1+\log L)/L)\) by grouping dual vectors into dyadic annuli, since \(\sum_{0<|v|\le L}|v|^{-3}\ll1+\log L\).

On the cosine sum, another one-dimensional Poisson summation gives
\[
 A_L(t)=L^{-1}\sum_{r\in\mathbb Z}W(r/L)e(rt)
 =\sum_{a\in\mathbb Z}\widehat W(L(a-t))
 \ll_{A,W}(1+L\|t\|)^{-A}.
\]
If \(n\) is not a square, let \(k\) be the nearest integer to \(\sqrt n\) and write \(n=k^2+j\). Then \(j\ne0\), \(n\asymp k^2\) and \(\|\sqrt n\|\asymp |j|/k\). For \(K\le k<2K\), \(K\le L\), its total normalized cosine contribution in absolute value is at most
\[
 \ll_{A,W}K^{-2}(K/L)^A\sum_{j\ne0}|j|^{-A}
 \sum_{K\le k\le2K}r_3(k^2+j)\ll_W (K/L)^A
\]
using (4), with the impossible terms included only on the positive upper bound side. Summing over dyadic \(K\le L\) gives \(O_W(1)\).

For square \(n=m^2\), the cosine is one. Here \(A_L(m)=1+O_{A,W}(L^{-A})\). The real radial function \(\phi\) satisfies \(\phi(0)=1\) and \(\phi(t)=1+O(t^2)\) for \(0\le t\le1\). Consequently
\[
 \sum_{m\le L}\frac{r_3(m^2)}{m^2}\phi(m/L)
 = B(2)\log L+O(1)
\]
by (3) and \(L^{-2}\sum_{m\le L}r_3(m^2)\ll1\). The factor \(-1/\pi\) proves (1).

## Numerical check and literature

The companion script `check-integer-radii.py` enumerates the two-dimensional disk exactly and sums its layers to obtain exact integer ball counts up to radius 4096. For the integral-one normalization of \(W(t)=\exp(-1/((t-1)(2-t)))\) on \(1<t<2\), adding \(3\zeta(2)\log L/(\pi L(2,\chi))\) to the discrete mean gives the following values.

| \(L\) | Mean plus predicted logarithm |
|---:|---:|
| 32 | 1.746786 |
| 64 | 1.540745 |
| 128 | 1.553243 |
| 256 | 1.559985 |
| 512 | 1.574446 |
| 1024 | 1.572298 |
| 2048 | 1.577370 |

The primitive representation formula used in §1 appears in [Chamizo–Iwaniec, On the Sphere Problem, (1.1)–(1.2)](https://ems.press/content/serial-article-files/37876). [Tsang 2000](https://doi.org/10.1112/S0024609300007505) proves an unconditioned two-sided omega bound on the \(r\sqrt{\log r}\) scale using continuous second and third moments. [Heath-Brown 1999](https://ora.ox.ac.uk/objects/uuid%3A4b17126d-c3a0-4827-8fa2-0ad82872d17e/files/me7f34dbccd8f722360ff3e424379cec9) states the \(r^{1+\varepsilon}\) conjecture. These references do not by themselves identify the first appearance of (1).

## A pointwise consequence for the finite wave sum

For every \(R\ge2\) and \(1\le J\le R\), the entire band near all perfect squares obeys
\[
 \sum_{\substack{1\le n\le R^2\\ |n-k(n)^2|\le J}} \frac{r_3(n)}n
 \ll J(1+\log R),\qquad k(n)=\operatorname{nint}(\sqrt n).
\]
Indeed, \(k(n)\le J\) contributes \(O(J)\) by annular summation of \(|v|^{-2}\) up to \(O(J)\). For \(k\asymp K\ge J\), (5) proves the sharper version of (4) with \((1+|j|)^3\) replaced by \(H(j)=\prod_{p\mid 2j}(1-1/p)^{-2}\) when \(0<|j|\le K\), apart from the \(u=0\) contribution. For the latter there are \(O(Kr_2(j))\) points, whose sum over \(1\le j\le J\) is \(O(KJ)\) by the elementary two-dimensional disk bound. The dyadic block is thus \(O(J)\), since
\[
 \sum_{1\le j\le J}H(j)\ll J\prod_p\big(1+((1-1/p)^{-2}-1)/p\big)\ll J .
\]
The \(j=0\) contribution follows from §1. Splitting at \(J\) before the dyadic partition avoids ambiguous blocks straddling the endpoint. In particular, any family \(|n-k(n)^2|\le R^{o(1)}\) is already negligible on the conjectured exponent scale, even after absolute values.
