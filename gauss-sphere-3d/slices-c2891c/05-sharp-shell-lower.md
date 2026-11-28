# A finite-scale lower bound for normalized spherical shells

Put $a(n)=r_3(n)/\sqrt n$ for positive integers $n$, and $e(t)=\exp(2\pi i t)$. The representation count includes all signs and permutations. For an integer $H\ge1$ write
\[
D_H(n)=\sum_{j=1}^{H}(a(n+j)-2\pi).
\]

**Theorem.** For every $0<\delta<1$ there are positive constants $c_\delta,H_\delta$ such that for real $X\ge1$ and integers $H_\delta\le H\le X^{1-\delta}$,
\[
\frac1X\sum_{X<n<2X}|D_H(n)|^2\ge c_\delta\log H.
\]
Thus the range $H\le X^{1/5}$ requires only absolute constants. This is a lower bound for the sharp shell; only the auxiliary average over its left endpoint is smoothed. The argument does not assert a pointwise upper bound or priority for the resulting estimate.

### Additive coefficient at a rational frequency

Fix a nonnegative $W\in C_c^\infty((1,2))$ with integral 1. Write $g(h;q)=\sum_{v\bmod q}e(hv^2/q)$. For odd $q>1$, coprime $h$, integer $0\le j\le X$, and $q\le\sqrt X$, one has
\[
\frac1X\sum_n W(n/X)a(n+j)e(-hn/q)
= 2\pi e(hj/q)\frac{g(-h;q)^3}{q^3}
+O_{A,W}((q/\sqrt X)^A) \qquad(A>3).
\]
Indeed, putting $m=n+j=|v|^2$ turns the weighted sum into a sum over $v\in\mathbb Z^3$ of $e(-h|v|^2/q)$ times $X^{-3/2}F_{j/X}(v/\sqrt X)$, with the factor $e(hj/q)$ outside and
\[
F_t(y)=|y|^{-1}W(|y|^2-t).
\]
Extend the function by zero near the origin. For $0\le t\le1$ these functions have uniformly bounded Schwartz seminorms. Their common integral is $2\pi$, by the substitution $s=|y|^2-t$ in the radial integral. Poisson summation in each residue class modulo $q$ gives the displayed main term. Bounding the complete three-dimensional twisted sum at each other dual frequency trivially by $q^3$, the error is at most
\[
 C_{A,W}\sum_{k\in\mathbb Z^3\setminus\{0\}}(1+\sqrt X|k|/q)^{-A}\ll_{A,W}(q/\sqrt X)^A.
\]
No primitivity is imposed. For every odd $q$ and coprime $h$, the substitution $u=x-y,v=x+y$ is a bijection modulo $q$, so
\[
 |g(h;q)|^2=\sum_{u,v\bmod q}e(huv/q)=q.
\]
This avoids any choice of Jacobi sign and includes nonsquarefree $q$.

### A family of nearly orthogonal characters

Use the positive inner product $\langle f,g\rangle=X^{-1}\sum_n W(n/X) f(n)\overline{g(n)}$. Write $u_q(n)=e(n/q)$. In one dimension Poisson summation gives, uniformly in real $\theta$,
\[
\left|X^{-1}\sum_n W(n/X)e(n\theta)\right|\ll_{B,W}(1+X\|\theta\|)^{-B},\qquad B>1.
\]
At the origin the same sum equals $1+O_{B,W}(X^{-B})$. Fix $\kappa=\delta/16$, $L=H^{1/2+\kappa}$, $U=H^{1/2+2\kappa}$, and use all odd $q\in[L,U]$. Since
\[
 (1-\delta)(1/2+2\kappa)\le1/2-3\delta/8,
\]
we have $U\le X^{1/2-3\delta/8}$. Distinct frequencies have separation at least $U^{-2}$. The Gram matrix has diagonal entries $1+O_B(X^{-B})$ and off-diagonal row sum $O_B(U(1+X/U^2)^{-B})$. Choosing $B$ depending on $\delta$, its operator norm is at most 2 for large $X$. The adjoint of the synthesis map therefore gives
\[
 2\|D_H\|^2\ge\sum_{q}|\langle D_H,u_q\rangle|^2 .
\]
The preceding coefficient formula, together with one-dimensional Poisson on the constant summand, gives
\[
 \langle D_H,u_q\rangle = 2\pi q^{-3}g(-1;q)^3\sum_{j=1}^H e(j/q)
 +O_{A,W}\big(H[(U/\sqrt X)^A+(1+X/U)^{-A}]\big).
\]
The vector of errors has Euclidean norm $O_{A,W}(U^{1/2} H[(U/\sqrt X)^A+(1+X/U)^{-A}])=O_{\delta,W}(X^{-1})$ upon choosing $A>3$ sufficiently large in terms of $\delta$. This choice is fixed throughout the stated range of $H$.

### Energy of the sharp window

Since $ |\sin(\pi/q)|\le\pi/q$, the squared norm of the main coefficient vector is at least
\[
 4\sum_{\substack{L\le q\le U\\q\ \mathrm{odd}}}\frac{\sin^2(\pi H/q)}q .
\]
For $f(t)=\sin^2(\pi H/t)/t$, the count of odd integers up to $t$ is $t/2+O(1)$. Partial summation gives the last sum without the factor 4 as
\[
 \tfrac12\int_L^U f(t)\,dt +O(1/L+H/L^2).
\]
Indeed $ |f'(t)|\le t^{-2}+\pi Ht^{-3}$. Substitution $u=H/t$ and integration by parts on the cosine term give
\[
 \int_L^U f(t)\,dt=\tfrac12\log(U/L)+O(U/H).
\]
The errors tend to zero while $\log(U/L)=\kappa\log H$. Combining the estimates shows that $\|D_H\|^2\gg_\delta\log H$. Since $W$ is nonnegative, bounded, and supported in $(1,2)$, this implies the theorem.

### Consequence for the ball discrepancy

Let $P(t)=\sum_{1\le n\le t}r_3(n)-(4\pi/3)t^{3/2}$. Stieltjes summation gives the exact identity
\[
D_H(n)=\frac{P(n+H)}{\sqrt{n+H}}-\frac{P(n)}{\sqrt n}
  +\frac12\int_n^{n+H}P(t)t^{-3/2}\,dt .
\]
Unit-cube covering gives $P(t)=O(t)$ for $t\ge1$. For $H=\lfloor X^{1/5}\rfloor$, the integral is $O(H/\sqrt X)=o(1)$, uniformly on the averaging interval. Thus
\[
\sum_{X<n<2X+H+1}|P(n)|^2\gg X^2\log X,
\]
and the maximum there is $\gg\sqrt{X\log X}$. Choosing $W$ supported in $(1,3/2)$ puts every contributing endpoint within $(X,2X)$ for large $X$, giving both consequences on that dyadic interval itself. Counting the origin changes $P$ by one and preserves the bounds.
