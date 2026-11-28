# Reduction to pure quadratic twists, and the strength of separate cancellation

Fix the normalized wave block of the companion note with $M=R^2$, $1\le T\le R$. A sufficient hypothesis is square-root cancellation for each individual one-dimensional twist in the family below. It is stronger than a bound after summing the twists with their actual coefficients.

## 1. The remaining character periods can be kept at most $T M^\epsilon$

Use the primitive three-squares class-number formula in [Bellotti–Kerr, (3.1)–(3.2)](https://arxiv.org/html/2610.29636v1). In the divisor sum for $r_3(m)$ write $m=d^2 f^2 D$, where $d$ scales a primitive representation and $D$ is squarefree. The factor in a normalized wave term equals
\[
 \frac{c_{f^2D\bmod8}}{2\pi^2d^2f\sqrt D}\,
 L(1,\chi_{D^*})
 \prod_{p\mid2f}(1-\chi_{D^*}(p)/p).
\]
Here $D^*$ is the negative fundamental discriminant of $\mathbb Q(\sqrt{-D})$, with $|D^*|=D$ or $4D$. The Euler product restores the imprimitive character of modulus $4f^2D$. The wave weight and phase are $W(df\sqrt D/T)$ and $e(\pm Rdf\sqrt D)$. Put $U=T/(df)$, so $D\asymp U^2$ and $U\gg1$ unless the block is empty. Expand the finite product over $k\mid\operatorname{rad}(2f)$ with coefficients $\mu(k)/k$.

On each of the eight residue classes the factor $|D^*|/D$ is fixed and the root number of the primitive quadratic character is one. The usual smooth approximate functional equation for $L(1,\chi_{D^*})$ contains
\[
 \sum_{\ell\ge1}\frac{\chi_{D^*}(\ell)}{\ell}
          W_1(\ell/\sqrt{|D^*|})
 \quad+\quad C\,|D^*|^{-1/2}\sum_{\ell\ge1}\chi_{D^*}(\ell)
          W_0(\ell/\sqrt{|D^*|})
\]
with an absolute archimedean constant $C$. The fixed smooth weights decay arbitrarily fast at infinity and have bounded logarithmic derivatives of every fixed order, including at zero in the bounded form. For example one obtains these properties by Mellin inversion with the multiplier $\exp(s^2)$ and the gamma factors for an odd character. For every fixed $\delta>0$ the terms $\ell>U M^\delta$ cost $O_{\delta,B,W}(M^{-B})$ in the original wave sum by taking enough decay. The first branch has total absolute outer $\ell$-weight $O(\log(2M))$. In the second branch one can retain the rapid factor $(1+\ell/U)^{-2}$ when summing, giving $O(1)$ after its factor $1/U$. The smooth $D$-weight in each branch, after these scalar bounds are extracted, has uniformly bounded rescaled derivatives.

Apply $\mu^2(D)=\sum_{c^2\mid D}\mu(c)$ to the now explicit $D$-sum and put $D=c^2n$. Extend the residue-class constants and symbols using their elementary periodic formulas before this change. Odd prime factors of $k\ell$ yield the Jacobi symbol in $n$ of odd modulus dividing $k\ell$, including the imprimitive zero restrictions. A common prime of $c$ and this odd modulus gives zero. The factors at 2 and the discriminant residue classes are bounded periodic weights modulo 8. The absolute outer coefficient from $d,f,k,c$ is $O(d^{-2}f^{-1}k^{-1}c^{-1})$. Its sum over the allowed ranges costs $O_\epsilon(M^\epsilon)$, as follows first from $\sum_{k\mid 2f}1/k\le\tau(2f)$ and then harmonic summation. For the inner sum put
\[
 L=\frac{T}{dfc},\qquad t=Rdfc.
\]
It has the form $L^{-1}\sum_{n\asymp L^2}\psi(n)w(n/L^2)e(\pm t\sqrt n)$, where $\psi$ is the product of the Jacobi symbol and a fixed modulus-8 factor, and $w$ ranges through a bounded smooth family. Here $tL=RT$, and the odd period of $\psi$ is at most $k\ell\ll (T/d)M^\delta$. Cases with $L\ll1$ have a bounded number of terms whenever the dyadic support is nonempty.

Consequently an estimate of size $L M^\epsilon$ for each such inner unnormalized polynomial suffices, with arbitrarily small positive $\delta,\epsilon$. In contrast to the single-cutoff rational-packet estimate, this representation uses both parts of the functional equation. The needed cancellation for the individual polynomials has not been established.

## 2. Why a bound for all individual polynomials is a demanding hypothesis

A useful benchmark already appears for the unweighted polynomial. Suppose that for each bounded smooth family of weights on a fixed compact subinterval of $(0,\infty)$,
\[
 \left|\sum_{n}w(n/L^2)e(t\sqrt n)\right|
       \ll_\epsilon L(2+t+L)^\epsilon,\qquad t\ge L\ge1.
\]
This would imply $\Delta(x)\ll_\epsilon x^{1/4+\epsilon}$ in the Dirichlet divisor problem.

To prove this, average the classical truncated Voronoi formula in its cutoff $Y$ against a smooth probability density on $[\sqrt x,2\sqrt x]$. The uniform remainder $O_\epsilon(x^\epsilon+x^{1/2+\epsilon}Y^{-1/2})$ is $O_\epsilon(x^{1/4+\epsilon})$. The sum becomes a smooth cutoff of the usual $d(n)n^{-3/4}e(2\sqrt{xn})$ series, with prefactor of size $x^{1/4}$. It suffices to bound each dyadic block $n\asymp B$, $B\ll\sqrt x$, by $O_\epsilon(x^\epsilon)$. [Truncated Voronoi remainder](https://www.sciencedirect.com/science/article/abs/pii/S0022314X25002550).

Choose a smooth $\rho$ supported on $[0,2]$, equal to one near zero, with $\rho(u)+\rho(1/u)=1$. Expand $d(n)$ as the sum over $a b=n$; symmetry allows weight $2\rho(a/b)$. Consequently $a\ll\sqrt B$, and for fixed $a$ the sum over $b\asymp B/a$ has smooth amplitude, with all rescaled derivatives bounded even at $a\asymp\sqrt B$. The assumed estimate with $L=\sqrt{B/a}$ and $t=2\sqrt{xa}$ gives
\[
 B^{-3/4}\sum_{a\ll\sqrt B}(B/a)^{1/2}x^\epsilon\ll x^\epsilon.
\]
This proves the implication. It applies to the stronger universal pure-wave hypothesis. It does not give an implication from the three-dimensional sphere conjecture alone.
