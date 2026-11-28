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

### Small denominators at any real endpoint

Smoothly localize $u$ on a fixed dyadic interval of either sign. To impose a sharp subinterval, multiply by its discrete Fourier expansion on a cyclic group of length comparable with $U$, with a smooth exterior cutoff equal to one throughout the original interval. The sum of absolute Fourier coefficients of an interval is $O(\log(2U))$. A modulation $e(\gamma u)$ only shifts the continuous dual frequency in what follows.

For $q\le T/L$ apply two-dimensional Poisson in $n,u$. The $u$ character forces the additive unit numerator modulo $q$; the completed $n^2$ Gauss sum has size $O(\sqrt q)$. Thus the joint normalized Fourier coefficient is $O(q^{-2})$ for every pair of integer dual labels. Put $z=n/T,\ v=u/U,\ \mu=U/T^2$. The nonlinear phase divided by $(R/T)U\asymp L$ is
\[
 \Phi(z,v)=(\sqrt{z^2+\mu v}-z)/\mu,\qquad
 \det\nabla^2\Phi=-1/[4(z^2+\mu v)^2].
\]
Uniform two-dimensional stationary phase and nonstationary integration outside the frequency rectangle give a normalized integral of size $O(U/L)=O(1/H)$, with rapidly decreasing tails outside intervals containing $O(1+qL/T)$ possible $n$ labels and $O(1+qH)$ possible $u$ labels. Their centers are shifted by $\beta$ and $\gamma$ and the bounds are uniform in these shifts. In detail, on a fixed compact scaled support the gradient map is locally invertible on a uniformly finite cover and the Hessian is bounded with a determinant bounded away from zero. On the enlarged dual rectangle stationary phase is uniform in the additional linear frequencies. Outside it at least one linear frequency exceeds the nonlinear gradient scale; integration by parts gives arbitrary decay in the scaled excess. Hence the total low-denominator bound is
\[
 \ll_\epsilon t^\epsilon\sum_{q\le \min(C,T/L)}
       (q^{-1}+L/T)\ll_\epsilon t^\epsilon.
\]
If $T/L<1$ there are no such denominators; the large-denominator bound remains valid. This small-denominator step uses the signed offset sum for nonintegral $R$.

Balance $T^{1/4}U^{3/4}/\sqrt C$ against $U\sqrt{CL}/T$ by taking $C=T^{5/4}U^{-1/4}/\sqrt L$. In the stated target window this is at least one; outside that window when this prescription drops below one the trivial $O_\epsilon(t^\epsilon U)$ bound suffices for the displayed estimate. More explicitly a prescription below one implies $H>T^{5/2}U^{-3/2}$, so $H^{1/4}U^{9/8}/T^{3/8}>T^{1/4}U^{3/4}\ge U$ for $U\le T$. This completes the unconditional proof.

Under Dirichlet GRH, the implied Lindelöf bound on $\Re s=1/2+\epsilon$ bounds the truncation error instead by $O_\epsilon(t^\epsilon U/\sqrt C)$. The same proof gives
\[
 |E_U(R,T)|\ll_\epsilon t^\epsilon(1+H^{1/4}U^{5/4}/\sqrt T),
 \qquad U\le T^{2/5}H^{-1/5}\quad\hbox{at target scale}.
\]
Take $C=T/\sqrt L$; if it drops below one the claimed estimate already dominates the trivial $U$. The threshold grows for $T>t^{1/3}$.

### A genuinely shifted rational square center

Fix $\alpha=a/b\in[0,1)$ in lowest terms with $b\le t^{C_0}$. Replace the offset by $u=j-(n+\alpha)^2$ in the same signed band or its subinterval. Uniformly for $1\le U\le T/4$ the new bounds are respectively
\[
 t^\epsilon\left(1+\frac{b^{1/2}H^{1/4}U^{9/8}}{T^{3/8}}\right),
 \qquad
 t^\epsilon\left(1+\frac{b^{1/2}H^{1/4}U^{5/4}}{\sqrt T}\right)
 \quad\hbox{under Dirichlet GRH}.
\]
The target windows are $U\le b^{-4/9}T^{1/3}H^{-2/9}$ unconditionally and $U\le b^{-2/5}T^{2/5}H^{-1/5}$ conditionally. Offsets $|u|<1$ cost $O_\epsilon(t^\epsilon)$ trivially, since there are at most two choices per $n$. These estimates are per center. A cover using a growing number of rational centers must also account for the number of centers and their overlaps.

To prove them write $n=bz+r$ for $0\le r<b$, $B=br+a$, $C_r=\lfloor B^2/b^2\rfloor$, $\theta_r=B^2/b^2-C_r$. One has $u=v-\theta_r$ with $v\in\mathbb Z$ and
\[
 j=b^2 z^2+2Bz+C_r+v,\qquad s=b^2(C_r+v)-B^2=b^2u.
\]
For $b>1$, $(s,b)=1$. The total number and multiplicity of $j$ in the sparse input have the same bounds as before. The $u$-cutoff is a modulation in the integer $v$ when the sharp edge is imposed. For a fixed $r$ the $z$ length is $T/b$ and the prefactor from its measure relative to $T$ is $1/b$.

For low $q\le T/(bL)$, Poisson in $z,v$ gives a coefficient $O(q^{-2}(q,b^2)^{1/2})$ from $G(\ell b^2,k+2\ell B;q)$, with its additive unit $\ell$ set by the $v$ label. The integral costs $O(1/(bH))$ and the label counts are $O(1+bqL/T)$, $O(1+qH)$. Summing the $b$ residue classes cancels the measure factor. The low-$q$ cost is still $O_\epsilon(t^\epsilon)$ by divisor expansion of $\sum_{q\le T/(bL)}(q,b^2)^{1/2}/q$.

For the larger $q$ one needs its one-dimensional $z$-completion with cancellation in $\ell$. At fixed $v,r$ let $Q=b^2q$. In the normalized $z$ sum substitute $x=b^2z+B\bmod Q$, so the quadratic phase is $(\ell(x^2+s)+k(x-B))/Q$ on $x=B\bmod b^2$. Replace each original unit $\ell\bmod q$ by the average of its unit lifts modulo $Q$: this preserves the phase on the specified $x$ since $x^2+s$ is divisible by $b^2$. The number of lifts is $\varphi(Q)/\varphi(q)\gg_\epsilon b^{2-\epsilon}$. Expand the $x$ congruence by the $b^2$ additive characters. After the complete quadratic Gauss sum in $x$, the coefficient is bounded by
\[
 q^{-3}\frac{\varphi(q)}{\varphi(Q)}
    \frac1Q\, b^2\ O(bq^2)\ O_\epsilon(Q^{1/2+\epsilon}(Q,s)^{1/2})
 \ll_\epsilon (bt)^\epsilon q^{-3/2}(q,s)^{1/2}.
\]
Here $bq^2$ is the magnitude bound for $g(-\ell,q)^3g(\ell,Q)$. Its dependence on the unit $\ell$ is constant or has modulus four: $Q/q=b^2$ is a square, so all variable odd quadratic characters disappear. If $Q$ is even and $4\mid Q$, the mixed $x$ Gauss sum vanishes unless its linear argument is even; then completion leaves an ordinary inverse phase. If $q=2\bmod4$ its cubic factor is zero. When $q$ and $Q$ are odd there is no parity restriction. Thus the final complete $\ell$ sum is an ordinary Kloosterman sum with first index $s$, possibly with a fixed modulus-four coefficient; the same Weil and fixed-shift argument applies. The equality of the gcds uses $(s,b)=1$.

For $q>T/(bL)$ the $z$ integral contributes $O(L^{-1/2}/b)$ times the summable label count $O(bqL/T)$, hence $O_\epsilon(t^\epsilon\sqrt{CL}/T)$ per $r,v$. Summing gives $O_\epsilon(t^\epsilon bU\sqrt{CL}/T)$. Balance with the unchanged sparse truncation error; the unconditional optimum is $C=T^{5/4}U^{-1/4}/(b\sqrt L)$ and the conditional one $C=T/(b\sqrt L)$. If an optimum is below one the displayed bound dominates the trivial offset count by the same comparison as above. The formulas also cover $\alpha=0$ by the original argument. Adding all offsets up to the stated widths costs at most a harmless dyadic factor.
