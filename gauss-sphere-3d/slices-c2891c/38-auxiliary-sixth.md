# Sixth moment with an auxiliary linear twist

Let (W) be smooth with compact support in ((1,2)), (1\le M\le R), and write
\[
 U(r,t)=M^{-1}\sum_n W(n/M^2)e(r\sqrt n+tn).
\]
Then
\[
 R^{-1}\int_R^{2R}\int_0^1 |U(r,t)|^6\,dt\,dr\ll_{W,\epsilon} R^\epsilon .
\]
The averaging in the twist is part of this statement.

When (M^3\le R), the frequency curve in dimensionless coordinates is ((u,\sqrt u)) with (u=n/M^2). Its curvature is bounded away from zero on the support. Physical side lengths are (M^2) in the twist and (RM) in radius. Extend the twist interval periodically to length comparable to (RM) in physical units. Cover this square with squares of side (M^4) (allow a bounded enlargement at the boundary). Bourgain–Demeter curved planar decoupling at exponent 6 gives a factor (M^\epsilon) in norm on each square. Each cap of width (1/M^2) contains (O(1)) frequencies. The normalized square function is bounded since there are (O(M^2)) summands of size (O(M^{-1})). The proof in this range permits bounded coefficients.

When (M^3\ge R), let (H=R/M) and (\lambda=RM). Extend the twist by periodicity to the interval (0\le t\le\lceil H\rceil). Poisson summation in (n), followed by smooth uniform stationary phase, gives summands with phase (r^2/(4(k-t))) and amplitude (H^{-1/2}) times smooth uniformly bounded symbols in (r/R,t/H,k/H). Here (k-t\asymp H). To see the normalization, the integral before stationary phase has prefactor (M) and large parameter (RM). The tails outside a slightly enlarged stationary range decay rapidly by parts. A finite expansion makes the total remainder (O(R^{-10})), with (\lambda\ge R). Thus (O(H)) dual terms remain.

Put (x_1=r^2/R^2,x_2=t/H,\theta=k/H). The phase divided by (\lambda) is (\phi=x_1/[4(\theta-x_2)]). Lift to the degree-one homogeneous phase (\rho(x_3+\phi(x_1,x_2,\theta))) in frequencies ((\rho\theta,\rho)). Mixed rank is two by the last coordinate and the nonzero derivative of (1/(\theta-x_2)). For cinematic curvature the gradient in physical coordinates is (\rho(y,4x_1y^2,1)), where (y=1/[4(\theta-x_2)]). Its cone has one nonzero principal curvature at (x_1\asymp1). A bounded number of local patches suffice. Cover physical space locally by boxes of side $L=H^2\le\lambda$. For a box centered at $x^0$ in normalized coordinates, put $\delta=L/\lambda$ and subtract the constant-in-space phase at its center. The rescaled phase $[\phi(x^0+\delta y,\theta)-\phi(x^0,\theta)]/\delta$ has the same uniform rank and curvature constants and bounded symbol seminorms. Apply the variable-coefficient cone decoupling theorem of Beltran, Hickman and Sogge, *Variable coefficient Wolff-type inequalities and sharp local smoothing estimates for wave equations on manifolds*, Analysis & PDE 13 (2020), Theorem 1.4, at parameter $L$. In three ambient dimensions $p=6$ has $\ell^6$ loss $L^{1/6+\epsilon}$. Angular caps have width $1/H$, containing $O(1)$ values of $k/H$. The normalized $\ell^6$ sum of cap norms is $O(H^{1/6}H^{-1/2})$. Multiplication by $L^{1/6}=H^{1/3}$ exactly cancels this power. Restricting to radial frequency one makes the absolute value independent of the third physical coordinate; center phases are absorbed into the scalar coefficients. Discrete frequency masses in each box may be regularized to width $L^{-C}$ with fixed large $C$, so the arbitrarily rapidly decaying theorem remainder absorbs their polynomial input norms. Summation over boxes after taking sixth powers proves the joint estimate.

The large-length restriction to smooth scalar coefficients is essential for this statement about arbitrary modulations. For nonnegative $W$ that is positive on an interval, take coefficients $b_n=e(-r_0\sqrt n)$ with $r_0=3R/2$. On $|r-r_0|\le c/M$, $|t|\le c/M^2$ the summands have real part bounded below by a positive multiple of their amplitude. Its normalized joint sixth moment is at least a constant times $M^3/R$. This saturates the density term in a direct arbitrary-coefficient sixth-moment estimate and rules out an automatic extension to general weights.

## Sparse signed Gauss sampling saturates the critical obstruction

Set $M=R^{1/3}$, $P=R^{1/6}$, $X=M^2$. At these parameters the direct part of the sixth-moment proof allows every bounded coefficient sequence $b_n$, at the same $R^\epsilon$ cost. Let $\Gamma_P(n)$ be the smooth dyadic sphere singular-series block, with denominator cutoff positive on an inner annulus. On a fixed inner $n$-annulus,
\[
 X^{-1}\sum_n W(n/X)|\Gamma_P(n)|^2\gg P^{-1}
\]
for nonnegative smooth $W$ positive on an interval. In fact its Fourier expansion consists of distinct reduced fractions $a/q$ separated modulo one by $\gg P^{-2}$. Smooth orthogonality kills all off-diagonal pairs to arbitrary accuracy since $X/P^2=R^{1/3}$. The diagonal alone over odd squarefree $q$ is $\gg P^{-1-\epsilon}$ by the quadratic Gauss formula, $\varphi(q)\gg_\epsilon q^{1-\epsilon}$ and positive density of odd squarefree integers (alternatively use primes and accept a logarithm). The sharper $\gg P^{-1}$ follows by restricting to $q$ with $\varphi(q)/q$ bounded below on a positive-density subfamily; only the weaker assertion is needed. The GRH dyadic sup bound $|\Gamma_P(n)|\ll P^{-1/2} R^\epsilon$ now implies a normalized first absolute moment $\gg P^{-1/2}R^{-O(\epsilon)}$.

Take $s_0\asymp R$ prescribed, put $b_n=e(-s_0\sqrt n)\overline{\Gamma_P(n)}/|\Gamma_P(n)|$ at nonzeros, and set $b_n=0$ otherwise. The scalar family with these bounded coefficients satisfies the critical joint sixth moment. At the single radius $s_0$ the signed Gauss linear combination of its values at the same reduced fractions reconstructs
\[
 X^{-1/2}\sum_n W(n/X)b_n e(s_0\sqrt n)\Gamma_P(n)
 \gg R^{-O(\epsilon)}M/\sqrt P=R^{1/4-O(\epsilon)}.
\]
This precludes any better general pointwise consequence based solely on that joint sixth moment, even retaining the exact signed Gauss coefficients and all their sampling locations. Extra information on the scalar coefficients or their phase correlations is indispensable for that route.

## Unconditional extension to the three-square coefficients

Write $a_n=r_3(n)/\sqrt n$ up to fixed smooth dyadic multipliers. For $R\ge M$ the same joint sixth-moment bound holds for the normalized arithmetic wave with coefficients $a_n$. Use the unconditional exact circle expansion and dyadic coefficient mean-square truncation recorded in work/continuous-fourth.md and arithmetic/integer-radius-rms-unconditional.md. For $Y\le M$ the low-denominator term is a sum over $q\le Y$ of reduced additive fractions $a/q$, with individual weights $O(q^{-3/2})$ times smooth symbols in $q/M,n/M^2$ of uniformly bounded seminorms. The residual has normalized squared coefficient mass $O(R^\epsilon/Y)$.

When $M^3\le R$, direct decoupling with unit-size caps and the mean square of all coefficients suffice. In the other range put $K=(M^3/R)^{1/2}\ge1$, $H=R/M$, $\lambda=RM=(HK)^2$. The original planar decoupling at scale $\lambda$ gives caps with $O(K)$ terms. For each cap $I$, at fixed $r$, exact $t$-Parseval and Cauchy give
\[
 \Big\|\sum_{n\in I} c_ne(r\sqrt n+tn)\Big\|_{L^6(dt)}
 \le |I|^{1/3}\Big(\sum_{n\in I}|c_n|^2\Big)^{1/2}.
\]
A physical box of side $\lambda$ includes at least a full period in $t$ since $\lambda\ge M^2$; use bounded period enlargement or rapid weights. Planar decoupling sums these estimates in $\ell^2$. The residual therefore costs $O(R^\epsilon K^{1/3}/\sqrt Y)$ after normalization.

For the denominators in $q\asymp P$, the scalar transform now places the direction at $\theta=(k-a/q)/H$ in the preceding variable-coefficient cone estimate. There are $O(HP^2)$ such directions per fixed patch, separated by $\gg1/(HP^2)$ since each fraction is reduced. Their amplitudes and each fixed rescaled derivative are $O(H^{-1/2}P^{-3/2})$. Direction-dependent symbols can be separated by Fourier expansion in the normalized physical coordinates, whose coefficients decay faster than any fixed power uniformly in the direction; common physical modulation is harmless. If $P\le\sqrt K$, apply the variable-coefficient $\ell^6$ inequality at the smaller box scale $L=(HP^2)^2\le\lambda$, giving total norm
\[
 O(R^\epsilon L^{1/6}(HP^2)^{1/6}H^{-1/2}P^{-3/2})
 =O(R^\epsilon P^{-1/2}).
\]
If $\sqrt K\le P\le K$, use $L=\lambda$. There are $O(\sqrt\lambda)$ caps, each containing $O(P^2/K)$ directions by the same spacing. The analogous estimate is
\[
 O(R^\epsilon \lambda^{1/6}(\sqrt\lambda)^{1/6}(P^2/K)H^{-1/2}P^{-3/2})
 =O(R^\epsilon\sqrt{P/K}).
\]
Choosing $Y=K^{2/3}$ makes every term critical. The auxiliary twist remains unrestricted in the moment. The sharp sphere is the slice $t=0$.
