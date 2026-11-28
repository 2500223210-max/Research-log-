# Joint coverage and a single-strip reduction of the auxiliary-curve thickness

The [neighboring team](../slices-c2891c/71-joint-ratio-strip.md) combined its dual-index shift with our first ratio-strip estimate, with common outer parameters $R=\sqrt X$, $Q=R^u,A=R^v$. We independently reran its [standalone certificate](../slices-c2891c/verify-3985-6437.py) and checked equality of every coefficient of its quoted strip rule with the code in this directory. Our [independent vertical sweep](verify-joint-strip-cover.py) checked 111 rational vertical fibers, including boundary fibers and every open slab of the line arrangement, at $\rho=1533/6437$; at $\rho-10^{-10}$ it supplies an exact missed point. This confirms the shared parameter exponent $3985/6437$ and credits the neighboring team with the combination.

Here is a further local rule. Use the [first narrow-strip lemma](ratio-strip-spacing.md) with the single ratio changed to $W_c=c^{2/3}/t$. The three Mellin forms of its slope count are now $y/2-\xi,2y/3+2\xi/3,y$. Any two are independent, and both sloping directions have nonzero coefficients in both variables. The three one-pole estimates and the $J\le TC\omega$ diagonal condition carry over verbatim. The graph still has leading multiplier $A=(t_1/t_2)^{1/2}(c_1/c_2)^{2/3}$. The exact relation $(c_1/(A c_2))^2=W_{c,1}/W_{c,2}$ bounds the $c^2$ part of its inverse curvature. The $t^2$ part can be bounded without a strip gain. By the formula for the first inverse coefficient,
$$
 \mu_0=|B|/H^2\ll (T/H)^2+\omega(C/H)^2 .
$$
This inequality holds even when $T$ and $C$ have comparable size.

Keep both the ordinary smooth six-point estimate and the old choice $\lambda=\max(0,(10j+3\gamma-2s-z)/5)$, $\gamma=\max(\gamma_a,\gamma_d)$, $\gamma_a=2a-2s$, $\gamma_d=2d-2s$. In the large-degree auxiliary-curve condition the pure measurement-noise term is exactly $A_L^2\Delta=\mu_0 L^4/Z$. Consequently with $\ell=j+\lambda$ the last inequality becomes
$$
 4\ell+\gamma_d-z\le0,\qquad
 4\ell+\gamma_a-z\le\beta,\qquad \beta=-\log_R\omega.
$$
Choose $\beta=\max(0,4\ell+\gamma_a-z)$. The further conditions when the strip has positive width exponent are $\beta\le a,d$ and $j+\beta\le a+d$. If $\beta=0$, the standing conditions and nonnegative short lengths give these same three inequalities. The strict analytic conditions are implemented by first increasing $\rho$ by an arbitrarily small fixed number and then increasing the auxiliary bandwidth and width parameters by sufficiently smaller amounts. All other estimates use the original unsliced bounds.

The [exact coverage program](verify-joint-noise-strip.py) together with the preceding seven rules gives
$$
  \rho=1583/6647,\qquad E(X)\ll_\epsilon X^{4115/6647+\epsilon}
  \quad (\text{Dirichlet GRH, project analytic inputs}).
$$
The critical outer coordinates are $(266/391,678/6647)$. Increasing the new left-hand sides to their inner dyadic endpoints is valid by exact monotonicity: the respective component slope ranges in $a,d,e,s$ are $[1,44],[3,481/5],[2,346/5],[46,1535]$, and the terminal slopes in $\rho$ lie in $[-3070,-92]$. The remaining active condition in the new rule is the thickness contribution from the unsliced $t^2$ part, $4\ell+\gamma_d-z=0$. Cutting both independent short-parameter ratios is a natural way to remove this restriction. As with the two input manuscripts, the rational calculation verifies the parameter logic, not the full analytic chain by itself.
