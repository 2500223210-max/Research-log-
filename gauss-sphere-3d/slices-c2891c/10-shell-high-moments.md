# Higher moments of the stationary rational spectrum

Let $e(t)=\exp(2\pi i t)$, $a(n)=r_3(n)/\sqrt n$, and $T_Q$ be the rational polynomial in the spectrum note. For a periodic function, $\mathbb E$ denotes its average over a complete period. The rational characters can equivalently be realized on the profinite integers with normalized Haar measure. For $H\ge1$ let $D_H(n)=\sum_{j=1}^H(a(n+j)-2\pi)$.

**Result.** For every fixed integer $k\ge1$ there is a constant $C_k$ such that the limiting $2k$th moment of $D_H$ over a moving endpoint is $O_k((\log(2H))^{C_k})$ for every $H$. For $k\ge2$, a finite sample with $X<n\le2X$ satisfies a bound $O_{k,\delta}((\log(2H))^{C_k})$ uniformly for $H\le X^{1/(4k^2)-\delta}$, for any fixed positive $\delta<1/(4k^2)$. For $k=1$ the companion spectrum note proves the bound for $H\le X^{2/9}$. The order of limits and the length restriction matter for pointwise applications.

### Zero-sum denominator constraints

In an exact relation $\sum_{i=1}^s \pm h_i/q_i=0\pmod1$ between reduced rationals, each positive maximal $p$-adic valuation among the $q_i$ occurs at least twice. This follows by multiplying by their least common multiple and reducing modulo $p$. Given $q_i$, the total number of numerator solutions, even if nonunits are allowed, is $\prod q_i/\operatorname{lcm}(q_1,\ldots,q_s)$. Indeed, addition maps the product of the cyclic groups onto the group of order given by the least common multiple.

First, every fixed even moment of $T_Q$ is bounded uniformly over $Q$. In the moment expansion use $|\gamma_{h/q}|\ll q^{-3/2}$ and the numerator count. The resulting sum over denominators satisfying the repeated-maximum condition is bounded by the Euler product of local sums
\[
 \sum_{\substack{v_1,\ldots,v_s\ge0\\ \max v_i\text{ repeated if positive}}}
 p^{-\max v_i-(\sum v_i)/2}=1+O_s(p^{-2}).
\]
For fixed maximum $v\ge1$, there are at most $(v+1)^s$ tuples and each summand is at most $p^{-2v}$. The asserted product converges. The same proof bounds the moments of a difference of two truncations uniformly. Orthogonality gives $\|T_{Q'}-T_Q\|_2\ll Q^{-1/2}$ for $Q'\ge Q$. Interpolating the $L^2$ and uniform $L^{4k}$ estimates gives a limit $T$ in $L^{2k}$ and
\[
 \|T-T_Q\|_{2k}\ll_k Q^{-1/(4k-2)}.
\]

For the sharp-window polynomial $U_{H,Q}(n)=\sum_{j=1}^H (T_Q(n+j)-2\pi)$ the sum of absolute coefficients at a single $q>1$ is $\ll q^{-1/2}\log(2q)$, since $|S_H(h/q)|\le |\sin(\pi h/q)|^{-1}$. Retain the repeated-maximum condition and discard the remaining numerator equations. For $s=2k$ this bounds $\mathbb E|U_{H,Q}|^{2k}$ by
\[
 C_s (\log(2Q))^{s}\prod_{p\le Q}
 \sum_{\substack{v_1,\ldots,v_s\ge0\\ \max v_i\text{ repeated if positive}}}p^{-(\sum v_i)/2}
 \ll_s (\log(2Q))^{C_s'}.
\]
Each local factor is at most $1+C_s/p$ by grouping by its maximum, so the last estimate follows from the elementary Mertens bound. For $Q\ge(2H)^{4k-2}$, the discarded part of the window has $L^{2k}$ norm at most $H\|T-T_Q\|_{2k}\ll_k1$. Taking $Q$ of this size proves the claimed stationary polylogarithmic estimate for $U_H=\sum_{j\le H}(T(\cdot+j)-2\pi)$.

### Arithmetic transfer and the cutoff

A useful pointwise bound on the rational truncation is $T_Q(n)\ll\tau(n)\log(2Q)$ for $n\ge1$. To see this, omit the harmless factor $2\pi$ and let $A_q(n)=q^{-3}\sum_{h\bmod q}^*g(-h;q)^3 e(hn/q)$. The Chinese remainder theorem shows that $A_q(n)$ is multiplicative in $q$. For odd prime powers $q=p^v$, the recursion $g(h;p^v)=p g(h;p^{v-2})$ for $v\ge2$ follows by summing the last base-$p$ digit. For even $v$ the remaining character in $h$ is constant, and for odd $v$ it is the Legendre character modulo $p$. In the former case the Ramanujan sum has magnitude at most $(q,n)$, and in the latter case the lifted character sum vanishes unless $v_p(n)=v-1$, when its magnitude is $p^{v-1/2}$. Therefore $|A_q(n)|\le q^{-1}\sqrt{(q,n)}$ in both cases. At $q=2^v$ the normalized Gauss factor depends only on $h\bmod8$: for $v\ge4$ the odd-square terms cancel after translating by $2^{v-2}$ and the even-square terms give the same two-step Gauss recursion. Thus the sum is zero for $v\ge3$ unless $2^{v-3}\mid n$, and $|A_{2^v}(n)|\ll q^{-1}\sqrt{(q,n)}$ with an absolute constant (also for $v\le2$). The factor with that constant occurs at most once. Finally sum $q^{-1}\sqrt{(q,n)}$ over $q\le Q$ by divisors of $n$. The result is $\ll\log(2Q)\sum_{d\mid n}d^{-1/2}\le\tau(n)\log(2Q)$.

We also have $a(n)\ll_\epsilon n^\epsilon$, by slicing off one square and the divisor bound for the two-square representation function (count the zero remainder separately). Thus both $a$ and $T_Q$ are $O_\epsilon(X^\epsilon)$ for $n\asymp X$ and $Q\le X$. Use a fixed positive smooth averaging weight on a dyadic interval. The spectrum note's proof gives the following for any fixed $0<\alpha<1/2$, $Q=X^\alpha$ and $0\le j\le X$:
\[
 \|a(\cdot+j)-T_Q(\cdot+j)\|_2^2\ll X^{-4/9}+Q^{-1}.
\]
Consequently the physical-window arithmetic $L^{2k}$ approximation error raised to the $2k$th power is
\[
 \ll_{k,\epsilon} H^{2k}X^\epsilon (X^{-4/9}+Q^{-1}).
\]
For $k\ge2$ choose $\alpha<1/(2k)$ sufficiently close to $1/(2k)$ that $2k\log H/\log X<\alpha$ by a fixed margin. The elementary Fourier expansion of $|U_{H,Q}|^{2k}$ then has nonzero frequencies at distance at least $Q^{-2k}$ from the integers and total absolute coefficient mass at most $O_k((\sqrt Q\log(2Q))^{2k})$. Smooth endpoint averaging annihilates those nonzero frequencies with arbitrary-power precision. It follows that its arithmetic moment equals its stationary moment up to $O_{k,\delta}(X^{-1})$. The stationary moments of $U_{H,Q}$ are bounded by a fixed power of $\log(2H)$ even if $Q$ is unrelated to $H$: use the direct polynomial bound if $Q\le (2H)^{4k-2}$, and compare with the polynomial at that cutoff by interpolation if $Q$ is larger. A smooth majorant gives the ordinary finite-sample upper bound. For fixed $H$, taking $X\to\infty$ and approximating interval indicators from above and below proves convergence to $\mathbb E|U_H|^{2k}$. 

### An obstruction to absolute bounds at the full cutoff

For an integrated rational polynomial with coefficient magnitude comparable to $Q^{-1/2}$ at frequencies $1/q$ for $Q\le q\le2Q$, consider $X\asymp Q^2$ and fix $k\ge2$. Even selecting only $q=1\bmod4$ leaves $\gg_k Q^k$ ordered $k$-tuples of frequencies in a sum interval of length $O_k(1/Q)$. Partition it into $O_k(Q)$ bins of width at most $1/(100X)$. Cauchy's inequality gives $\gg_k Q^{2k-1}$ ordered pairs of sums in the same bin, hence at distance at most $1/(100X)$. Their absolute coefficient mass is $\gg_k Q^{k-1}$. In contrast, the exact zero-frequency relations for this integrated polynomial have only polylogarithmic mass by the repeated-maximum argument. Relative to an average of length $X$, nearby distinct frequencies therefore cause a polynomial loss if all their magnitudes are summed. The stationary bounds alone do not control these near relations.

### Almost-sure pointwise bounds in the profinite model

Let $t$ range over the profinite integers with Haar probability measure and fix a measurable version of $T$. By translation invariance every $\sum_{j=1}^H(T(t+m+j)-2\pi)$ has the same distribution as $U_H$ for integer $m$. For dyadic $X$ the probability that at least one of the at most $X^2$ windows $1\le H\le X$, $0\le m<X$ exceeds $X^\epsilon$ in absolute value is
\[
 \ll_{k,\epsilon} X^{2-2k\epsilon}(\log(2X))^{C_k}.
\]
With $2k\epsilon>3$ these probabilities are summable over dyadic $X$. Borel–Cantelli, followed by intersection over countably many positive rational $\epsilon$, proves that for Haar-almost every $t$ all these window sums are $O_{t,\epsilon}(X^\epsilon)$ simultaneously for all $X\ge2$. A measurable representative of $T$ is defined along every integer translate for almost every $t$ because there are only countably many such translates. The countable orbit of ordinary integer translations of $0$ has Haar measure zero. This theorem therefore does not select the physical origin.
