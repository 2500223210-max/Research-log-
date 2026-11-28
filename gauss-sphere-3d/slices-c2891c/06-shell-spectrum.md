# The rational spectrum and a matching short-shell upper bound

Retain $a(n)=r_3(n)/\sqrt n$ and the sharp window $D_H$ of the companion note. Define $S_H(t)=\sum_{j=1}^H e(jt)$, and index rational frequencies by reduced fractions $h/q$ modulo one, including $0/1$. Their coefficients are
\[
 \gamma_{h/q}=2\pi q^{-3}g(-h;q)^3,\qquad
 |\gamma_{h/q}|^2=4\pi^2 k(q)q^{-3}.
\]
Here $k(q)=1$ for odd $q$, $0$ for $q=2\bmod 4$, and $8$ for $4\mid q$. For even $q$ and odd $h$, writing $x=y+d$ in the squared Gauss sum shows that only $d=0,q/2$ survive the $y$ sum. Thus $|g(h;q)|^2=q[1+e(hq/4)]$ and the rule follows.

### Exact Parseval mass and a power-saving approximation

Choi, Kumchev and Osburn, *On sums of three squares*, International Journal of Number Theory (2005), identify the constant in Müller's power-saving estimate:
\[
 \sum_{n\le x}r_3(n)^2=Bx^2+O(x^{14/9}),\qquad
 B=\frac{8\pi^4}{21\zeta(3)}.
\]
The statement and the relation to Müller appear together on pp. 1–2 of [the authors' manuscript](https://tigerweb.towson.edu/akumchev/a18.pdf). Partial summation gives the corresponding smooth normalized mean square $2B+O_W(X^{-4/9})$ on any dyadic window of mass one. This holds also with shift $j\le X$ and weight $W((n-j)/X)$ uniformly, for fixed smooth $W$ compactly supported in $(0,\infty)$ with integral one. Indeed, the test applied to the summatory formula is $W((t-j)/X)/(Xt)$, with derivative $O_W(X^{-3})$ on its support $t\asymp_W X$.

The elementary odd Euler product and the separate 2-factor give
\[
 \sum_{h/q}|\gamma_{h/q}|^2
 =4\pi^2\frac{6\zeta(2)}{7\zeta(3)}
 \left(1+8\sum_{v\ge2}\frac{\phi(2^v)}{2^{3v}}\right)
 =\frac{16\pi^4}{21\zeta(3)}=2B.
\]
The tail of this sum for $q>Q$ is $O(1/Q)$. Put $Q=X^{4/9}$ and
\[
 T_Q(n)=\sum_{q\le Q}\sum_{h\bmod q}^{*}\gamma_{h/q} e(hn/q).
\]
Use the smooth inner product from the companion note. The Poisson formula there applies equally to every reduced numerator with a uniform error $O_A((Q/\sqrt X)^A)$. The off-diagonal row sums of the Gram matrix are $O_B(Q^2(1+X/Q^2)^{-B})$ by separation. Thus for fixed $M$ the Gram operator differs from the identity by $O_{W,M}(X^{-M})$ upon increasing $B$. The combined mixed coefficient error is also arbitrarily small, since there are $O(Q^2)$ rational modes and the coefficients have bounded total squared norm. All statements continue to hold if the arithmetic argument is shifted by $0\le j\le X$: the resulting phases are $e(hj/q)$ and the transformed smooth weights have uniformly bounded seminorms. Expansion of the square now gives
\[
 \frac1X\sum_n W(n/X)|a(n+j)-T_Q(n+j)|^2\ll_W X^{-4/9},\qquad 0\le j\le X.
\]

### Sharp-window variance

For each fixed positive integer $H$ define
\[
 V(H)=\sum_{q>1}\sum_h^*|\gamma_{h/q}|^2 |S_H(h/q)|^2.
\]
The unweighted sum of $|S_H(h/q)|^2$ over all *nonzero* residues $h\bmod q$ is $r(q-r)$, $r=H\bmod q$, by full-period cancellation and character orthogonality. It bounds the sum over reduced residues. Hence
\[
 V(H)\ll\sum_{q\le H}\frac1q+H\sum_{q>H}\frac1{q^2}\ll\log(2H).
\]
For the seminorm $\|f\|^2=X^{-1}\sum_nW(n/X)|f(n)|^2$, with $W\ge0$ of mass one, the shifted approximation and the triangle inequality imply
\[
 \left|\|D_H\|-\left\|\sum_{j=1}^H(T_Q(\cdot+j)-2\pi)\right\|\right|
 \ll_W H X^{-2/9}.
\]
The squared norm of the polynomial differs from the truncated $V(H)$ by $O_{W,M}(X^{-M}\log(2H))$. In particular, choosing a fixed $W$ strictly positive on $[1,2]$ and normalizing its integral proves the unweighted estimate
\[
 \frac1X\sum_{X\le n\le2X}|D_H(n)|^2\ll\log(2H)+H^2X^{-4/9},\qquad 1\le H\le X .
\]
Together with the companion lower bound this gives order $\log H$ for $H_0\le H\le X^{2/9}$. For fixed $H$ the smoothed mean square converges to $V(H)$ as $X\to\infty$. Continuous smooth majorization and minorization of the interval indicator (and normalization by the integrals) give the same limit for the unweighted dyadic mean. The truncation tail of $V(H)$ is $O(H/Q)$ when $H\le Q$.

### Averaging the width

Let $Y$ be a positive integer. There is an explicit constant in the width average:
\[
 \frac1Y\sum_{h=1}^Y V(h)=\frac{32\pi^2}{21\zeta(3)}\log Y+O(1).
\]
Indeed, frequencies with denominator $q>Y$ have total contribution $O(1)$ by the previous orthogonality bound. For $q\le Y$, the width average of the nonnegative summands differs from the mean over a complete period by at most $2q/Y$ times that complete-period mean. The total complete-period energy at a given $q$ is $O(q^{-1})$, so the sum of the remainders is $O(1)$. The elementary period mean of $|S_h(a/q)|^2$ is $[2\sin^2(\pi a/q)]^{-1}$. Logarithmic differentiation of the sine product, followed by the limit at zero, gives $\sum_{a=1}^{q-1}\csc^2(\pi a/q)=(q^2-1)/3$. Möbius inversion restricts to coprime numerators and gives $J_2(q)/3$ for $q>1$, with $J_2(q)=q^2\prod_{p\mid q}(1-p^{-2})$. The main term is therefore
\[
 \frac{4\pi^2}{6}\sum_{1<q\le Y}\frac{k(q)J_2(q)}{q^3}.
\]
Writing $k(q)J_2(q)/q^2=f_2(q)\sum_{d\mid q,\ d\text{ odd}}\mu(d)/d^2$, the 4-periodic factor $f_2$ is $1$ on odd arguments, $0$ on $2\bmod4$ and $6$ on $0\bmod4$. Its mean is $2$. Summing first over odd $d$ gives the summatory mean $2Y\prod_{p\text{ odd}}(1-p^{-3})+O(1)$. Partial summation gives the announced constant. For a fixed smooth averaging weight of mass one and $Y\le X^{2/9}$ the same leading term holds when $Y\to\infty$: for each width $h\le Y$ the norm error against $\sqrt{V(h)}$ is $O_W(1)$ by the previous bounds, hence the squared norm differs by $O_W(\sqrt{\log(2Y)})=o(\log Y)$.

These estimates control second moments over the moving shell endpoint. The quadratic Parseval identity supplies no corresponding pointwise estimate or uniform higher-moment cancellation.
