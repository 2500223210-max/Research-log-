# Exact odd-prime Hecke relations for the positive determinant packets

Let $\mathcal O=\mathbb Z[i]$, $\lambda=1+i$, and $\widetilde\Gamma$ be the subgroup of $\mathrm{SL}_2(\mathcal O)$ reducing modulo $\lambda$ to the two permutation matrices. Its projective image is $\Gamma$. For a positive integer $m$ let $\mathcal A_m$ be the positive integral Hermitian matrices of determinant $m$ and even trace. On a function $u$ on $\Gamma\backslash\mathbb H^3$ set
$$
 P_m(u)=\sum_{[A]\in\Gamma\backslash\mathcal A_m}
 \frac{u(A/\sqrt m)}{|\Gamma_A|}.
$$
The basepoint packet is $P_1(u)=u(I)/4$, by unimodular Gaussian reduction as in the [single-trace criterion](thin-determinant-criterion.md).

For an odd Gaussian integer $\alpha$ put $a=N\alpha$, and let $\mathcal B_\alpha$ be the integral two by two matrices of determinant $\alpha$ reducing to a permutation modulo $\lambda$. Here
$$
  (\mathcal H_\alpha u)(z)
   =\sum_{B\in\widetilde\Gamma\backslash\mathcal B_\alpha} u(B\cdot z),
  \qquad B\cdot z=BzB^*/\sqrt a .
$$
This **unnormalized** Hecke correspondence includes the imprimitive Smith types. Its degree is $\sum_{\mathfrak b\mid(\alpha)}N\mathfrak b$: full special-linear left cosets correspond to row sublattices with index ideal $(\alpha)$, counted by triangular Hermite forms. Every full left coset meets $\mathcal B_\alpha$ since its mod-$\lambda$ determinant is one and reduction of $\mathrm{SL}_2(\mathcal O)$ onto $\mathrm{SL}_2(\mathbb F_2)$ is surjective. Its intersection is one $\widetilde\Gamma$ left coset. Right multiplication by $\widetilde\Gamma$ permutes the left cosets.

### Split primes

Choose $\alpha$ with $(\alpha,\bar\alpha)=1$: its norm consists of odd primes $p\equiv1\bmod4$, with one Gaussian prime above each $p$ selected in $\alpha$. For $(m,a)=1$,
$$
                        P_{ma}(u)=P_m(\mathcal H_\alpha u).             \tag{1}
$$
For $A\in\mathcal A_{ma}$ consider the column sublattice $\Lambda=A\mathcal O^2+\alpha\mathcal O^2$. At a prime $\pi\mid\alpha$, the two elementary-divisor valuations of $A$ are nonnegative and sum to $v_\pi(\alpha)$ since $m$ and $\bar\alpha$ are units. Thus $\Lambda_\pi=A\mathcal O_\pi^2$. Away from $\alpha$ this sublattice is full, so its determinant ideal is $(\alpha)$. Pick a Gaussian basis matrix $B$ with determinant $\alpha$ and $B\equiv I\bmod\lambda$ by a right basis change of determinant one after a unit adjustment. Then $B^{-1}A$ is integral, and so is $A(B^*)^{-1}$. Since $\alpha$ and $\bar\alpha$ are coprime, $C=B^{-1}A(B^*)^{-1}$ is integral at every prime. It is positive, has determinant $m$, and has even trace since $B\bmod\lambda$ is a permutation. Conversely $A=BCB^*$ with $C\in\mathcal A_m$ has $\Lambda=B\mathcal O^2$: at the primes dividing $\alpha$ both $C$ and $B^*$ are invertible, and away from them $B$ is invertible. Hence this sublattice is unique.

For the stabilizer weights, first fix a representative $C$ and sum over the left cosets of $B$. The projective stabilizer $\Gamma_C$ acts on them by right multiplication. Dividing by $|\Gamma_C|$ counts each orbit with the reciprocal of its stabilizer order. These are precisely the simultaneous orbits of $(A,\Lambda)$, with their pair stabilizers, by integral basis change. Equivalently, starting with $A$, admissible $\Lambda$ form a finite $\Gamma_A$-set: its total stabilizer-weighted mass is its cardinality divided by $|\Gamma_A|$. This proves (1), and explains how multiple admissible sublattices contribute below.

### Inert primes

Let $p\equiv3\bmod4$ be prime; the norm of $(p)$ is $p^2$. The corresponding degree is $p^2+1$. With $v=v_p(m)$ the exact formula is
$$
 P_m(\mathcal H_p u)=P_{p^2m}(u)+
 \begin{cases}
    p P_m(u),&v=0,\\
    0,&v=1,\\
    p^2 P_{m/p^2}(u),&v\ge2 .
 \end{cases}                                                         \tag{2}
$$
In fact along the map $A=BCB^*$, the candidate index-$(p)$ column sublattices of $\mathcal O^2$ correspond to the lines of $\mathbb F_{p^2}^2$, via reduction modulo $p$. Choose a primitive row normal to such a line, so in an adapted integral basis its normal is the second coordinate. The condition on $A$ is that its second column and row be divisible by $p$ and its bottom-right entry by $p^2$. This criterion is independent of the lift of the adapted basis. The parity restriction creates no additional condition since $p$ is odd and $B$ may be chosen congruent to $I\bmod\lambda$.

If $A$ is primitive at $p$, its reduction has rank one and its image prescribes the unique candidate line. In an adapted basis write $A$ with entries $a,pz,p\bar z,pc$ where $a$ is a unit at $p$. Since its determinant is divisible by $p^2$, $p\mid c$; the line is indeed admissible. If $A=p A_0$, the only remaining condition is that the normal be isotropic for the reduction of $A_0$ modulo $p$. A nondegenerate binary Hermitian form over $\mathbb F_{p^2}$ has exactly $p+1$ isotropic lines, by the surjectivity of the finite-field norm. A rank-one form has exactly one, its radical. The zero form admits all $p^2+1$ lines. Their excess over one is therefore $p$, zero or $p^2$, respectively. Multiplication of matrices by a positive scalar fixes their normalized hyperbolic point and stabilizer. The multiplicity calculation above proves (2).

### Consequence for arithmetic times

Equations (1) and (2) reduce every odd $P_m$ to specified commuting Hecke polynomials applied to $P_e$, where $e$ is the product of inert primes occurring in $m$ to odd order. For $m$ an odd rational norm from $\mathbb Q(i)$, $e=1$. In particular when $m=a$ has only split prime factors and $u$ is a simultaneous Hecke eigenfunction with $a^{-1/2}\mathcal H_\alpha u=\lambda_\alpha(u)u$, the precise identity is $P_m(u)=\sqrt m\lambda_\alpha(u)u(I)/4$.

In the original squared-radius problem $m=|X-t^2|$ is integral when $X,t$ are integers. The midpoint substitution in the real wave makes the two Bessel arguments proportional to $\sqrt{md}$. A spectral formula presently weighted by $u(I)$ consequently contains the determinant-one packet. In the norm family the exact cost of inserting $P_m$ is a Hecke eigenvalue (or polynomial); a pointwise lower bound for that eigenvalue is not available and dividing by it is unjustified. Outside the norm family the base packet $P_e$ is an additional arithmetic object. These relations explain precisely the extra spectral data needed to interpret a Bessel argument as a genuine second Fourier index.

As an independent check, the local identities for the constant function agree with the explicit packet mass from the fixed-trace calculation. At a split $m=a$ this gives $\mathcal M(m)=\sigma_1(m)/4$. At inert $p\nmid m$, $\mathcal M(p^2m)/\mathcal M(m)=p^2-p+1$, and adding the extra $p$ gives exactly the degree $p^2+1$.

Taking $m=1$ and using both choices $\pi,\bar\pi$ above a split rational prime gives $(\lambda_\pi(u)-\lambda_{\bar\pi}(u))u(I)=0$ for simultaneous eigenfunctions of these two precisely normalized correspondences. Thus every unequal pair of split eigenvalues forces exact vanishing at this basepoint. This elementary consequence uses no choice of adelic extension or global lift. Such a restriction on which eigenfunctions can contribute does not reduce the total local spectral mass at $I$. Related work on the representation theory behind large special-point values on arithmetic hyperbolic three-manifolds is [Milićević](https://pure.mpg.de/rest/items/item_3122535/component/file_3122536/content); the signature $(3,1)$ theta-lifting context is developed by [Asai](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7FE54F898776055ABDDC58A152BCED0C/S0027763000021693a.pdf/on-the-doi-naganuma-lifting-associated-with-imaginary-quadratic-fields.pdf) and [Friedberg](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/C4FF8A9FA65FCC9D5E6681115A42F7F2/S0027763000020535a.pdf/on-the-imaginary-quadratic-doi-naganuma-lifting-of-modular-forms-of-arbitrary-level.pdf).

A [standalone finite check](check-hecke-packets.py) independently enumerates lines over $\mathbb F_{p^2}$ and tests both mass relations: 1,251 comparisons, including primitive, rank-one imprimitive and wholly divisible cases.
