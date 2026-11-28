# A polynomial-width signed near-square band in the original radial wave

Let $t$ be a large positive integer, $R=\sqrt{t^2-d}$ with $0\le d\le4t+1$, $1\le T\le t$, $H=t/T$. Put $b(j)=r_3(j)/(2\pi\sqrt j)$ and let $W$ be a fixed smooth function compactly supported inside $(1,2)$. On $1\le U\le T/4$, define
\[
 E_U(R,T)=\sum_{n\ge1}\sum_{U\le |u|\le 2U}
       \frac{b(n^2+u)}{\sqrt{n^2+u}}W(\sqrt{n^2+u}/T)e(R\sqrt{n^2+u}),
\]
omitting negative or zero arguments. Either sign interval or any of its subintervals can be used. Then, uniformly in the real sharp radial endpoint $R$,
\[
 |E_U(R,T)|\ll_{\epsilon,W}t^\epsilon
      \left(1+\frac{H^{1/4}U^{9/8}}{T^{3/8}}\right).
\]
Consequently the complete band $|j-n^2|\le T^{1/3}H^{-2/9}$ has normalized size $O_\epsilon(t^\epsilon)$ whenever the offset threshold is at least one. The exact-square contribution is $O_\epsilon(t^\epsilon)$ from $r_3(n^2)\ll_\epsilon n^{1+\epsilon}$. In the genuinely growing range the nearest $n$ is unique. For the integer radius $R=t$, the same estimate holds after taking the absolute value of the $n$ sum for each individual offset and then summing those absolute values.

### Truncating the rational densities on the sparse set

From the numerator-reciprocity note, write a smooth truncation of $b(j)$ as
\[
 \sum_{q\ll C}v_q(C)S_q(j),\qquad
 S_q(j)=q^{-3}\sum_{a\bmod q}^*g(-a,q)^3 e_q(aj),
 \quad g(a,q)=\sum_{x\bmod q} e_q(ax^2).
\]
The bounded $v_q$ are just the weights obtained from $P_a=S_{4a}+1_{2\nmid a}S_a$; they are independent of $n,u$. The error at a single $j$ is
\[
 \ll_\epsilon t^\epsilon C^{-1/2+\epsilon}
      \int_{\mathbb R}(1+|\tau|)^{-B}
        |L(1/2+\epsilon+i\tau,\chi_{-4j})|\,d\tau
\]
for polynomial parameters. Each integer $j\asymp T^2$ in the current set has bounded multiplicity, by the separation of successive squares. There are $O(TU)$ pairs. The fourth moment of these character values over *all* $j\ll T^2$ is $O_\epsilon(T^{2+\epsilon}(1+|\tau|)^{O(1)})$: write $j=Dq^2$, apply Heath-Brown's quadratic fourth moment to squarefree $D\ll T^2/q^2$ and sum the convergent $q^{-2}$ factors, allowing $j^\epsilon$ for the removed Euler factors. Hölder and the weight $1/\sqrt j$ therefore bound the total truncation error by
\[
 \ll_\epsilon t^\epsilon C^{-1/2}T^{1/4}U^{3/4}.
\]
Here and below arbitrarily small fixed powers are relabeled. The relevant source is [Heath-Brown, A mean value estimate for real character sums](https://doi.org/10.4064/aa-72-3-235-275).

### The larger rational denominators

Put $L=HU$. Write $R n$ modulo integral linear phases as $\beta n$, with $\beta=R-\operatorname{nint}(R)$. At fixed $u$ complete in $n\bmod q$. The coefficient at dual integer $k$ is
\[
 q^{-4}\sum_{a\bmod q}^*g(-a,q)^3 G(a,k;q)e_q(au),
 \qquad G(a,k;q)=\sum_{x\bmod q}e_q(ax^2+kx).
\]
For odd $q$ completing the square cancels the four Jacobi characters and leaves an ordinary Kloosterman sum, multiplied by a scalar of size $q^{-2}$. For $q=2\bmod4$ the cubic Gauss factor vanishes. For $4\mid q$ the expression vanishes at odd $k$; at even $k$ the product $g(-a,q)^3g(a,q)$ is a constant of size $O(q^2)$ times $\chi_{-4}(a)$. Use the fixed-conductor twisted Weil bound, or expand $\chi_{-4}$ into its two additive characters modulo four (the shift is in one Kloosterman index). In the latter proof the shift in $u$ by $\pm q/4$ increases the gcd with $q$ by at most a factor four. In every case the bound is
\[
 \ll_\epsilon q^{-3/2+\epsilon}(q,u)^{1/2}.
\]
For clarity about the shift at two, $v_2(u\pm q/4)$ can exceed $v_2(u)$ only when $v_2(u)=v_2(q)-2$, which costs at most a factor four after taking gcd with $q$.

The remaining normalized one-dimensional integral has phase
$R(\sqrt{n^2+u}-n)+(\beta-k/q)n$, up to the sign convention on $k$. On $n\asymp T$, the first nonlinear term has scaled first and second derivatives of size $\asymp L$, and all its higher scaled derivatives are $O_i(L)$. Thus the integral costs $O(L^{-1/2})$ uniformly, and has arbitrary decay when $T|\beta-k/q|$ is larger than a suitable multiple of $L$. For $q>T/L$, summing the integrals over $k$ costs $O(q\sqrt L/T)$, since the enlarged interval and its dyadic tails have total count $O(1+qL/T)=O(qL/T)$ at natural scale. Summing the Weil bound over these $q\ll C$ gives $O_\epsilon(t^\epsilon\sqrt{CL}/T)$ per $u$; expand $(q,u)^{1/2}$ by divisors to bound $\sum_{q\le C}q^{-1/2}(q,u)^{1/2}\ll_\epsilon C^{1/2}t^\epsilon$. The total upper-denominator cost is $O_\epsilon(t^\epsilon U\sqrt{CL}/T)$.

At $\beta=0$ the same per-offset estimate applies also to the nonzero $k$ at smaller $q$. There can be a stationary nonzero $k$ only for $q\gg T/L$, and when $q$ is below a small multiple of this threshold the nonzero integral sum decays as $(q/T)^B$. The $k=0$ integral costs $O_B((1+L)^{-B})$ by its nonzero first derivative, with the absolutely summable $q^{-3/2+\epsilon}(q,u)^{1/2}$ coefficients. This proves the asserted absolute-offset variant after summing $u$.
