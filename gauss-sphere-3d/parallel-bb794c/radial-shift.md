# Unconditional cancellation of small radial gaps at a prescribed endpoint

Put $N=T^2$, $H=R/T\ge1$, $M=R^2$, and $b(n)=r_3(n)/(2\pi\sqrt n)$. For an integer $1\le d\le N/2$ define
\[
 C_d=\sum_{n\ge1}\frac{b(n)b(n+d)}{\sqrt{n(n+d)}}\,
 W(\sqrt n/T)\overline{W(\sqrt{n+d}/T)}\,
 e(R(\sqrt{n+d}-\sqrt n)).
\]
These are the actual off-diagonal radial-gap contributions to the squared complex wave, including all original representation coefficients. For each $B>0$,
\[
 |C_d|\ll_{\epsilon,B,W}M^\epsilon
 \left((1+Hd)^{-B}+\frac{(Hd)^{1/4}}{\sqrt N}\right).
\]
Consequently
\[
 \sum_{1\le d\le\min(N/2,(T^4/H)^{1/5})}|C_d|\ll_{\epsilon,W}M^\epsilon.
\]
The proof uses a mean over the natural entire dyadic $n$-block. It places no average on $M$.

### The product Fourier coefficients

As in the product reciprocity note, approximate $b(n)b(n+d)$ by $\sum_{a,b}V(ab/C)P_a(n)P_b(n+d)$ with $C\ge1$. After dividing by $N$ and summing over $n\asymp N$, the absolute error is $O_\epsilon(M^\epsilon C^{-1/2+\epsilon})$. In the shifted Mellin integral one needs $\sum_{n\asymp N}|L(1/2+\eta+it,\chi_{-4n})L(1/2+\eta+it,\chi_{-4(n+d)})|$. Apply Cauchy–Schwarz and bound both complete dyadic second moments by Heath-Brown's fourth moment, including the square-factor grouping for imprimitive characters used in the numerator note. Uniformity holds for $d\le N/2$ because both arguments stay between fixed multiples of $N$.

The resulting finite polynomial in $n$ has rational frequencies of reduced denominator $r\le8C$. Its coefficient at each $j/r$ is $O_\epsilon(r^{-3/2+\epsilon})$, uniformly in $C,d$. Indeed a component of denominator $q$ in $P_a$ is supported at $q=a$ or $4a$, and each positive denominator occurs only once. Its individual reduced Fourier coefficients are $O(q^{-3/2})$ by the Gauss formula (with one fixed extra factor at 2). For two denominators $q_1,q_2$ and a fixed reduced output frequency the number of preimage pairs is at most $(q_1,q_2)$. At a prime write $u=v_p(q_1)$, $v=v_p(q_2)$, $k=v_p(r)$. If $u\ne v$, primitivity forces $k=\max(u,v)$. The weighted upper bound then equals $p^{-3k/2}p^{-\min(u,v)/2}$. If $u=v$, one needs $u\ge k$, and the bound is $p^{-2u}$. For $k=0$ this gives local factor $1+O(p^{-2})$. For $k>0$ the sum is at most $O(1)p^{-3k/2}$ with an absolute constant. Multiplication yields the claimed bound; the shift and the bounded product cutoff cost no extra factor. This argument also works for up to four fixed shifts: at a given prime the number of preimages is at most $p^{\sum_i u_i-\max_i u_i}$, and if $k<\max_i u_i$ that maximum must occur at least twice. The macro-scale Mellin error for up to four shifts then follows by Hölder and the same unconditional fourth-moment theorem.

### Counting the archimedean stationary frequencies

Write $f(x)=R(\sqrt{x+d}-\sqrt{x})$ and $\lambda=Hd$. For $x\asymp N$ and $d\le N/2$, both $|Nf'(x)|$ and $|N^2 f''(x)|$ are comparable with $\lambda$. Higher scaled derivatives are $O_j(\lambda)$. After collecting $1/\sqrt{n(n+d)}$ into a uniformly smooth scaled weight divided by $N$, Poisson summation at each rational frequency gives integrals at all its integer translates. The real frequency zero integral is $O_B((1+\lambda)^{-B})$ by repeated nonstationary integration.

For nonzero real rationals with denominator $r\asymp Q$, separated by $\gg Q^{-2}$, only those in an enlarged interval with absolute value $\asymp\lambda/N$ can be stationary. They cost $O(\lambda^{-1/2})$ each by the second derivative test. There are $O(1+Q^2\lambda/N)$ such rationals, and there are none if $Q\ll N/\lambda$, since a nonzero such rational has magnitude $\gg1/Q$. Thus all their combined contributions over $Q\ll C$ are bounded by
\[
 \ll_\epsilon M^\epsilon\left(N^{-1/2}+\sqrt{C\lambda}/N\right).
\]
In fact the first part of the rational count contributes at most
$\lambda^{-1/2}\min(1,(\lambda/N)^{3/2})\le N^{-1/2}$ over dyadic $Q$, up to the allowed power. The second part sums geometrically to $\sqrt{C\lambda}/N$.

For completeness, the nonstationary nonzero lifts with $|\xi|\ll\lambda/N$ have cost $O_B((1+\lambda)^{-B})$ each, and their count obeys the same $1+Q^2\lambda/N$ estimate and the same nonempty restriction $Q\gg N/\lambda$. Those with $|\xi|\gg\lambda/N$ have cost $O_B((N|\xi|)^{-B})$. Sum them on dyadic $N|\xi|\asymp L\gg\lambda$, using $1+Q^2 L/N$ and $Q\gg N/L$. As $B$ is arbitrary the tails obey the same total bound.

If $\lambda\le N^2$, take $C=N/\sqrt\lambda$. The truncation error and the second part of the rational count then both cost $M^\epsilon\lambda^{1/4}/\sqrt N$. For $\lambda>N^2$ the right side already covers the trivial bound $O_\epsilon(M^\epsilon)$. Summing over $d$ gives the asserted range, since $D^{5/4}H^{1/4}/\sqrt N\le1$ precisely for $D\le(N^2/H)^{1/5}$. The contribution from larger gaps is unresolved.

## A signed sum over gaps up to the stationary width

Let $1\le D\le\min(N/2,\sqrt{N/H})$ and let $J$ be fixed smooth, compactly supported in $(1/2,2)$. Then
\[
 \left|\sum_{d\ge1}J(d/D)C_d\right|\ll_{\epsilon,W,J}M^\epsilon .
\]
The argument also works with signed $d$ on one comparable dyadic interval and with independent fixed smooth factors on the two shell radii. The hypothesis is nonempty only when $H\le N$. In the range $H<N^{1/3}$ the signed gap range extends beyond the range obtained by summing individual absolute bounds.

Apply the same joint numerator truncation $V(ab/C)$ in $b(n)b(n+d)$, with total error $O_\epsilon(M^\epsilon D/\sqrt C)$ for polynomial $C$ (relabel $\epsilon$ throughout). Keep the two input rational Fourier frequencies separate. A pair with reduced denominators $q_1,q_2$ has coefficient $O((q_1q_2)^{-3/2})$, and $q_1q_2\ll C$. Each input frequency has a unique numerator packet. Poisson summation in $n,d$ produces real rational lifts $\xi_1,\xi_2$ with these denominators. The two linear phases can be written $(\xi_1+\xi_2)n+\xi_2d$, since the input shell arguments were $n$ and $n+d$.

Write $n=Nz$, $d=Dv$ and $\alpha=\xi_1+\xi_2$. Uniformly on the fixed rescaled support,
\[
 R(\sqrt{n+d}-\sqrt n)=DH\,v/(2\sqrt z)+E(z,v)
\]
with every fixed scaled derivative of $E$ bounded by $O(HD^2/N)=O(1)$. The prefactor from the measure and the original two shell weights is $O(D)$ after rescaling. Integrating in $v$ first therefore gives
\[
 D\int A\bigl(z,D(\xi_2+H/(2\sqrt z))\bigr)e(N\alpha z)\,dz
\]
with $A$, along with its fixed $z$-derivatives, uniformly Schwartz in its second argument. Since $(2\sqrt z)^{-1}$ has derivative bounded away from zero on the scaled support, the $L^1$ norm in $z$ of the amplitude and of its $j$th derivative is $O_j((HD)^{j-1})$. The same bound carries arbitrarily rapid decay in $D$ times the distance of $-\xi_2$ to its admissible interval of size $O(H)$. Integrating by parts in $z$ thus bounds the normalized double integral by
\[
 \ll_B H^{-1}\left(1+\frac{N|\xi_1+\xi_2|}{HD}\right)^{-B}
\]
with the stated extra decay away from the admissible $\xi_2$ range. Exchanging the roles of $n$ and $n+d$, and using $-d$ as gap, gives the corresponding restriction on $\xi_1$ when needed.

In dyadic blocks $q_i\asymp Q_i$, assume $Q_1\le Q_2$ by symmetry. There are $O(HQ_1^2)$ rational lifts of the first frequency in its admissible interval. Given one such frequency, the count for the other in $|\xi_1+\xi_2|\ll HD/N$ is $O(1+Q_2^2HD/N)$ by Farey spacing. Dyadic enlargement absorbs the rapidly decaying tails just obtained. The total bound per pair of denominator blocks is
\[
 \ll_\epsilon M^\epsilon
  \left(Q_1^{1/2}Q_2^{-3/2}+(Q_1Q_2)^{1/2}HD/N\right).
\]
Summing with $Q_1Q_2\ll C$ and adding the initial error gives
$O_\epsilon(M^\epsilon(1+D/\sqrt C+\sqrt C HD/N))$.
Choosing $C=N/H$ proves the claim. The summands $C_d$ were retained with their complex signs until the simultaneous Poisson step.
