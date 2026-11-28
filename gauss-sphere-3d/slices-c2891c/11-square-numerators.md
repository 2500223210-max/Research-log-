# Pointwise cancellation for numerators of small squarefree part

Let $n$ be a positive integer, $Q\ge2$, and $c\sqrt n\le Q\le C\sqrt n$ for fixed $0<c<C$. For odd $q$ and a reduced numerator $1\le a\le q/2$, consider the integrated rational summand
\[
 B_{a,q}(n)=\frac{2\pi g(-a;q)^3}{q^3}\frac{e(an/q)}{1-e(a/q)}.
\]
Multiplying by $e(a/q)$ amounts to replacing $n$ by $n+1$ and does not affect the estimates. With $s(a)$ defined by $a=s(a)b^2$ and $s(a)$ squarefree, one has for every $S\ge1$
\[
 \sum_{\substack{1\le a\le Q\\s(a)\le S}}
 \left|\sum_{\substack{Q\le q\le 2Q,\ q\text{ odd}\\q\ge2a,\ (a,q)=1}}
 B_{a,q}(n)\right|\ll_{c,C} S\log^2(2Q).
\]
The bound applies separately to negative frequencies by conjugation. In particular all positive-square numerators together have only polylogarithmic total magnitude on this denominator scale, after summation over denominators for each square.

For odd $q$ the quadratic Gauss evaluation gives $g(-a;q)=\epsilon_q\sqrt q\,(-a/q)$ on units, where $\epsilon_q$ equals $1$ or $i$ according to $q\bmod4$. Cubing the Jacobi symbol leaves it unchanged. The bounded sequence in $q$ consisting of $\epsilon_q^3(-s(a)/q)$ on odd $q$, extended by zero on even $q$, is periodic of period at most $4s(a)$ (if $s$ is even, $4s$ is already divisible by 8). The remaining restriction is $1_{(b,q)=1}$. Expand it as $\sum_{d\mid b,\ d\mid q}\mu(d)$.

Write $q=dt$ and expand the bounded periodic sequence in $t$ by its discrete Fourier transform. Its normalized Fourier coefficients have $\ell^1$ norm at most $\sqrt{4s}$, by Parseval and Cauchy's inequality; this also holds if the actual period is smaller. For any resulting additive phase $\theta t$ and any subinterval of the $t$-range, the standard second derivative bound gives
\[
 \left|\sum_t e(an/(dt)+\theta t)\right|
 \ll_{c,C} \sqrt{aQ}+\frac{1}{d}\sqrt{Q/a}+1.
\]
In fact there are $O(Q/d)$ terms and the second derivative is comparable to $d^2a/Q$. The range here has $d\le b\le\sqrt Q$; when the second derivative exceeds one the trivial bound suffices. The smooth factor $q^{-3/2}/(1-e(a/q))$ has supremum and total variation $O(1/(a\sqrt Q))$ on $q\asymp Q$, $q\ge2a$, by differentiation and $|\sin(\pi a/q)|\gg a/q$. Partial summation therefore bounds each divisor contribution by $O(\sqrt{s/a})=O(1/b)$. Summing over $d\mid b$ gives $O(\tau(b)/b)$ for each $a$. The conclusion follows from $\sum_{b\le T}\tau(b)/b\ll\log^2(2T)$.

There is a different direct estimate on the denominator side. At a given $q$ the sum of absolute integrated coefficients over reduced nonzero $a$ is $O(q^{-1/2}\log(2q))$, also for even $q$ by the elementary Gauss modulus bound. There are $O(\sqrt Y)$ squarefull positive integers up to $Y$, since each is of the form $u^2v^3$ with $v$ squarefree. Partial summation yields $O(\log^2(2Y))$ for all squarefull denominators up to $Y$, uniformly in $n$. More generally, factoring off the product $s$ of those primes occurring to exponent exactly one gives a bound $O(\sqrt S\log^2(2Y))$ if one retains only denominators with $s\le S$. These restrictions leave the large-squarefree-part interaction open.

The same numerator argument extends to **all** denominators with $O_{c,C}(S\log^3(2Q))$ on the right. The terms $q=2\bmod4$ vanish. For $q=2^v u$ with $v\ge2$, $u$ odd and $a$ odd, Chinese remaindering gives $g(-a;q)=g(-au;2^v)g(-a2^v;u)$. The normalized first factor depends only on $au\bmod8$ at fixed $v$ (by the two-step Gauss recursion). The normalized second factor is $\epsilon_u(-a2^v/u)$. Hence after extracting $1_{(u,b)=1}$ the bounded phase as a function of $u$ is periodic modulo $8s$, with an absolute bound independent of $v$. Write $q=2^vdt$ in place of $q=dt$ and repeat the previous derivative estimate with $2^vd$ in place of $d$. When the $t$ interval has fewer than two integers, retain the extra $+1$ in the estimate. This gives $O(\tau(b)/b)$ for each $a,v$. There are $O(\log(2Q))$ possible $v$, yielding the stated bound.

### A pointwise high-pass estimate away from zero frequency

Let $Q,K\ge2$, and take a smooth 1-periodic cutoff $m_K(t)$ equal to $(1-e(t))^{-1}$ when $\|t\|\ge 2/K$ and zero for $\|t\|\le1/K$, with a fixed smooth transition in $K\|t\|$. Then uniformly for $n\ge1$,
\[
 \left|\sum_{q\le Q}\sum_{a\bmod q}^{*}\gamma_{a/q}e(an/q)m_K(a/q)\right|
 \ll_\epsilon K\log(2K)(nQK)^\epsilon .
\]
Indeed $\|m_K\|_1\ll\log(2K)$, $\|m_K''\|_1\ll K^2$, and $\|m_K^{(j)}\|_1\ll_j K^j$ for $j\ge1$. Splitting its Fourier series at $|h|=K$ gives $\sum_h|\widehat m_K(h)|\ll K\log(2K)$. Fourier expansion of the multiplier turns the expression into $\sum_h\widehat m_K(h)T_Q(n+h)$. At nonzero integers $t$ the pointwise divisor bound in the higher-moment note, valid for either sign of $t$, gives $|T_Q(t)|\ll\tau(|t|)\log(2Q)$. At $t=0$, the odd part of any contributing denominator must be a square, since the odd prime-power Gauss character is nonprincipal at odd exponent. Its local contribution at $p^{2a}$ is at most $p^{-a}$ in absolute value. The 2-power part contributes $O(2^{-v/2})$. Factoring $q=2^v d^2$ gives $|T_Q(0)|\ll\log(2Q)$. The range $|h|\le(nQK)^2$ now satisfies the displayed bound after adjusting $\epsilon$. For larger shifts use the arbitrary-derivative bounds on $\widehat m_K(h)$ together with $T_Q(t)\ll\sqrt Q$ from summing the absolute coefficients directly. This yields a bounded remainder. The surviving low angular frequencies still include many numerators of large squarefree part.
