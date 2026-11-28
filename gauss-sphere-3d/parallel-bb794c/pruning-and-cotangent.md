# Endpoint pruning of rational packets and cotangent singularities

Use the notation of the finite numerator reciprocity note. All endpoint estimates below are uniform. They do not provide the cancellation of the remaining core.

## 1. Pruning on the denominator side

Let $V$ be the smooth cutoff from Section 5 of the companion note, $A=T^2$, and $Q=4AH$. At fixed $q$, sum the terms of $\sum_a V(a/A)B_a$ with this denominator. With $\lambda=q/(2HA)$ denote by $K_\lambda$ the inverse Fourier transform of
\[
 \widehat K_\lambda(\xi)=\frac{W(|\xi|)}{2i\xi}V(\lambda|\xi|).
\]
It is a real odd Schwartz function. Its Schwartz bounds are uniform in $0\le\lambda\le2$. Poisson summation in one dimension yields exactly
\[
 \sum_{n\in\mathbb Z}S_q(n)K_\lambda((n-M)/(2H)).
\]
To check constants, insert the finite Fourier expansion of $S_q$. The dual arguments are $2Ha/q$ for nonzero signed $a$ coprime to $q$. Combining $\pm a$ with the outer $2H$ Jacobian leaves the coefficient $q^{-1/2}/a$ and the imaginary part in $B_a$. No $q>Q$ enters.

Write $q=2^j w^2r$ with $r$ odd and squarefree. For $j\ge3$ the normalized primitive quadratic Gauss sum at $2^j$ depends on its odd first argument modulo 8. In its additive transform this forces $2^{j-3}\mid n$. Together with the small cases this gives
\[
 |S_{2^j}(n)|\ll 2^{-j/2}1_{2^{\max(j-3,0)}\mid n}.
\]
For the odd part, Section 6 of the companion note gives
\[
 |S_{w^2r}(n)|\le (wr)^{-1}\sum_{h\mid\operatorname{rad}(w)}
       h^{-1}1_{w^2/h\mid n}.
\]
In an arbitrary interval of length $L$ the number of simultaneous multiples is at most $1+L/(2^{\max(j-3,0)}w^2/h)$. Dyadically summing the uniformly Schwartz profile around $M$ therefore bounds the absolute contribution for $w\asymp U$ and given $j$ by
\[
 \ll_{\epsilon,W,V}Q^\epsilon
 \left(2^{-j/2}+ H\,2^{-3j/2}U^{-2}\right).
\]
Here one sums $1/r$ up to $Q$, uses $\sum_{w\asymp U}1/w\ll1$, and bounds the divisors of $w$ by $O_\epsilon(Q^\epsilon)$. Summation over dyadic $U$ and $j$ proves that every denominator with $2^{3j/2}w^2\ge H$ can be removed together at cost $O_{\epsilon,W,V}(M^\epsilon)$. Changing the threshold by a fixed factor has the same conclusion. On the numerator side the same volume argument, applied starting from $m=1$ through $4T^2$ on the wave side, removes all $a=2^jv^2s$ with $2^{3j/2}v^2\ge T$. The common stationary-phase error stays within $O(M^\epsilon)$.

There is also a simultaneous, weaker two-sided pruning. Ignore the power of 2 and denote the square roots of the largest odd square divisors by $v(a)$ and $w(q)$. If
\[
 V_a\ge\sqrt T,\quad V_q\ge\sqrt H,\quad V_aV_q\ge T\sqrt H,
\]
one may impose both $v(a)\le V_a$ and $w(q)\le V_q$ at once at cost $O_{\epsilon,W,V}(M^\epsilon)$. Indeed each omitted set alone was handled above. The intersection is bounded absolutely in the original raw sum. For each $a$, the number of $q<2aH$ with $w(q)>V_q$ is at most $\sum_{w>V_q}2aH/w^2\ll aH/V_q$. Further,
\[
 \sum_{\substack{a\le2A\\v(a)>V_a}}a^{-1/2}
 \ll\sum_{v>V_a}v^{-1}\sum_{b\le2A/v^2}b^{-1/2}
 \ll \sqrt A/V_a .
\]
The bounded primitive Gauss factor now gives $O(\sqrt{AH}/(V_aV_q))$ for the intersection. For example take $V_a=T^{3/4}$ and $V_q=T^{1/4}\sqrt H$. At the two separate strongest thresholds the argument does not control the intersection.

## 2. Removing deep cotangent spikes for every half-integer endpoint

Take $M=N+1/2\ge2$, $R=\sqrt M$, and $k\ge1$ integral. Let $D\le M$, with $d$ ranging over squarefree integers in $[D,2D]$. Put $Q_k=4k^2M$ and $d_*=\operatorname{sf}(4M)$ where $\operatorname{sf}$ denotes the squarefree kernel. Then $Q_kd$ is a square exactly when $d=d_*$. For $0<\eta\le1/4$,
\[
 \#\{D\le d\le 2D:\ d\ {\rm squarefree},\ d\ne d_*,
                \ \|2kR\sqrt d\|\le\eta\}
 \ll_\epsilon (kR)^\epsilon\,\eta kR\sqrt D .
\]
Indeed let $l$ be the nearest integer and $h=l^2-Q_kd$. This is a nonzero integer with $|h|\ll\eta kR\sqrt D$. For each $h$, the possible $l$ lie in an interval of length $O(kR\sqrt D)\ll Q_k$. The number of roots of $l^2=h\bmod Q_k$ is at most $O_\epsilon(Q_k^\epsilon\sqrt{(h,Q_k)})$, by CRT and elementary prime-power root counts. For $Y\ge1$ one has
\[
 \sum_{1\le|h|\le Y}(h,Q_k)^{1/2}
 \le 2Y\sum_{d\mid Q_k}d^{-1/2}\ll_\epsilon YQ_k^\epsilon.
\]
When the upper threshold for $|h|$ is below one the count is zero. Each $(l,h)$ determines at most one $d$.

Put $L(x)=\log|\cot(\pi x)|$. For $d\ne d_*$ all values at $x=kR\sqrt d$ are finite. Since $|L(x)|\le\log(C/\|2x\|)$ for an absolute $C$, layer integration of the preceding count gives, for every $Y\ge\log(4C)$,
\[
 \sum_{\substack{d\sim D,\ d\ {\rm sf}\\d\ne d_*}}\frac{r_3(d)}{d}
   (|L(kR\sqrt d)|-Y)_+
 \ll_\epsilon (kR)^\epsilon\, e^{-Y} kR.
\]
Here $r_3(d)/d\ll_\epsilon D^{-1/2+\epsilon}$. At $Y=\log(C'R)$, this costs $O_\epsilon(k(kR)^\epsilon)$ for a fixed sufficiently large $C'$.

This remains summable with the nonnegative coefficients in the squarefree Hecke decomposition. More explicitly, let $0\le c_d(k)\le\tau(k)$, and use weights $4^{-j}c_d(k)/k^2$ with phases $2^jkR\sqrt d$. For $k\le R^3$ the layer bound and $\sum 2^{-j(1-\epsilon)}\ll_\epsilon1$ bound the total excess by $O_\epsilon(R^\epsilon)$ after summing $k$ and the dyadic $D\le M$. For $k>R^3$, the nonzero integer $l^2-4(2^jk)^2Md$ implies $|L(2^jkR\sqrt d)|\ll\log(2+2^jkR\sqrt D)$. The remaining sum against $4^{-j}\tau(k)/k^2$ costs $O_\epsilon(R^\epsilon)$ even with the full $O_\epsilon(R^{1+\epsilon})$ mass over $d$. Thus every nonexact logarithmic peak may be clipped in absolute value at $\log(C'R)$ for $O_\epsilon(R^\epsilon)$ combined error. The unique exact kernel requires the original finite Fourier regularization.

For context, if $d$ is squarefree, the elementary Hecke identity on odd primes reads $r_3(du^2)=r_3(d)\sum_{k\mid u_o}\mu(k)\chi_{-4d}(k)\sigma_1(u_o/k)$ where $u_o$ is the odd part of $u$. Regroup as a convolution with the identity function to obtain $c_d(k)=\prod_{p\mid k}(1-\chi_{-4d}(p))$ for odd $k$. The odd harmonic sum is $\sum_{l\ {\rm odd}}\cos(2\pi l x)/l=L(x)/2$ away from half-integers. Our clipping statement concerns that logarithmic model itself. A proof identifying a finite band with the unregularized cotangent sum would also need to control its Fourier truncation. The clipping estimate is absolute, and gives no signed cancellation in the bulk.
