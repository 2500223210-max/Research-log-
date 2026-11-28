# Signed reciprocal correlations at one endpoint

This note concerns a smooth dyadic complex numerator packet. Its imaginary part is the packet in the finite reduction. Put $Q=AH$, $\eta_a(q)=1_{(q,a)=1}(g(a,q)/\sqrt q)^3$, $M=R^2$, $T=R/H$. The numerator cutoff has $1\le A\ll T^2$. A dyadic packet has the form
\[
 Z=\sum_{a\asymp A}\sum_{q\asymp Q}
       \frac{\eta_a(q)}{a\sqrt q}\,
       U(a/A)\,W(2Ha/q)e(-Ma/q)
\]
with smooth fixed compactly supported weights (or uniformly bounded families). Write $C_h$ for the subsum of $|Z|^2$ with determinant $a q'-a' q=h$. In particular $C_{-h}=\overline{C_h}$.

## 1. Non-stationary determinants at a fixed endpoint

For a sufficiently small $c>0$ depending only on the supports,
\[
 \sum_{|h|\le A}|C_h|\ll1,\qquad
 \sum_{0<|h|\le cA^2H/T^2}|C_h|
    \ll_{\epsilon,U,W} M^\epsilon .
\]
No average over $M$ enters. For the first estimate fix $(a,q)$. Primitivity implies $a q'\equiv h\bmod q$ fixes $q'$ in one residue class. Since $q'\asymp q$, there are $O(1)$ choices, and $a'$ is then determined. Thus each $h$ contributes $O(AQ/(A^2Q))=O(1/A)$ in absolute values.

For the second estimate fix $a,a'$ and $g=(a,a')$. A solution requires $g\mid h$. Parametrize the entire line by
\[
 q=q_0+(a/g)j,\qquad q'=q'_0+(a'/g)j .
\]
The product $\eta_a(q)\overline{\eta_{a'}(q')}$ has period $4g$ in $j$, by finite Gauss reciprocity. In each residue class the common unit step becomes $q\mapsto q+4a$, $q'\mapsto q'+4a'$. In the rescaled real variable $x$ indexing this progression, both smooth envelopes have derivatives $O_i(H^{-i})$ after extracting $O(1/(A^2Q))$. The combined phase is $f(x)=-Mh/(q(x)q'(x))$. On its support
\[
 |f'(x)|\asymp \lambda/H,\quad |f^{(j)}(x)|\ll_j \lambda/H^j
       \ (j\ge2),\qquad \lambda=M|h|/Q^2.
\]
For nonempty support the length is $O(H)$. Up to $\lambda\le cH$, the derivative is smaller than $1/2$. Poisson in $x$ and integration by parts show that the zero mode costs $O_B(H(1+\lambda)^{-B})$ and the sum of all nonzero modes costs $O_B(H^{1-B})$. The Gauss factors are bounded absolutely. The number of residue classes to sum at given $h$ satisfies
\[
 \sum_{\substack{a,a'\asymp A\\(a,a')\mid h}}4(a,a')
       \ll A^2 \sum_{g\mid h}g^{-1}\ll_\epsilon A^2(1+|h|)^\epsilon .
\]
As $\lambda=|h|(T/A)^2$, the zero-mode contribution from all $h\ne0$ in range is $O_\epsilon(M^\epsilon A/T^2)$. The nonzero-mode contribution is $O_\epsilon(M^\epsilon (A/T^2)H^{1-B})$, by the length of the $h$-range. Both are acceptable since $A\ll T^2$, including $H$ bounded. The bound is uniform for all positive real $M$.

For larger $h$ the first derivative meets nonzero integers. In the variable $y=q/a$, write $y'=q'/a'=y+h/(aa')$. The stationary condition in the common lattice progression is
\[
 4M(1/y^2-1/(y')^2)=m,\qquad
 |m|\asymp T^2 |h|/(A^2 H).
\]
Thus the first missing terms have $|m|\asymp1$ and the largest have $|m|\asymp T^2$. Controlling their signed sum over the remaining indices is open.

## 2. Neighboring Farey phases

If $q,q'$ are odd, $(a,q)=(a',q')=1$, and $a q'-a'q=1$, then exactly
\[
 \eta_a(q)\overline{\eta_{a'}(q')}=
 \begin{cases}1,&q\equiv q'\pmod4,\\-i,&q\not\equiv q'\pmod4.\end{cases}
\]
Indeed the symbols are $(a/q)=(q'/q)$ and $(a'/q')=(-q/q')$. Quadratic reciprocity and the primitive odd Gauss factor $\epsilon_q^3$ give the two displayed phases. For general positive or negative determinant $h$ with $(h,qq')=1$, multiply the right side by $(h/(qq'))$. This is an identity of individual signed pairs. The determinant-one slice by itself is already small by the first estimate.

## 3. Localization in the ratio $q/a$

If $\sigma=\sqrt H/T$ is large, the packets also admit a common pointwise mask independent of $a$. The stationary ratios $y_m=2R/\sqrt m$ with $m\asymp T^2$ are spaced $\asymp H/T^2=\sigma^2$. Fix $\epsilon>0$ with $\sigma\ge C M^\epsilon$ for a sufficiently large support-dependent $C$. Restrict the original rational sum smoothly to $|q/a-y_m|\le 2M^\epsilon\sigma$ for some $m$. Take the mask equal to one on the half-sized intervals and zero off the indicated union, including centers just outside the support of $W$ if needed. For $\sigma$ larger than a fixed multiple of $M^\epsilon$ the intervals have bounded overlap. The total length of their union in $q/a\asymp H$ is $O(M^\epsilon T\sqrt H)$, a proportion $O(M^\epsilon T/\sqrt H)$.

The omitted contribution is $O_{\epsilon,B,W}(M^{-B})$ for every fixed $B$, even after summing all $a\ll T^2$. To check it, use the periodic finite Fourier expansion of $\eta_a$ and Poisson in $q$, with $y=q/a$. Each phase is $-M/y-my/4$. On $y\asymp H$ its second derivative has magnitude $\asymp\sigma^{-2}$. Away from the deleted interval at its own stationary point its first derivative has magnitude $\gg M^\epsilon/\sigma$ for $m$ in the enlarged stationary range. Localize into smooth pieces of length $O(M^\epsilon\sigma)$, keeping only the support away from that center. On that scale the first derivative has magnitude $\gg M^{2\epsilon}$, the second derivative is $O(M^{2\epsilon})$ and higher derivatives are correspondingly smaller. Scaled mask derivatives are bounded and repeated integration by parts gains arbitrary powers of $M^{-\epsilon}$. There are only polynomially many pieces, numerators, and near Fourier modes. For $|m|\gg T^2$ the non-stationary first derivative is $\gg |m|$, which also supplies summable decay in $m$. This localization is nontrivial for $H/T^2$ a positive power of $M$. The stationary neighborhoods account for the unresolved contribution.
