# Low Bianchi cuspidal parameters in the sharp single trace, up to a cube root

Let $t\ge10$ be the integer trace parameter, $1\le J\le4t$, and use the exact physical test $W(s-t)$ and the positive determinant sum $1\le d\le J$. For the discrete tempered spectral contribution to this sum, the entire part $0<\rho_u\le t^{1/4}$ satisfies
$$
                    O_{W,\varepsilon}(t^{1+\varepsilon}).            \tag{1}
$$
This working consequence uses the [basepoint scalar projection](basepoint-theta-unfolding.md), its [three-cusp local and global factors](theta-projection-and-half-cusp.md), and the fixed-level weight-one spectral large sieve. No Dirichlet or degree-two GRH is needed. The argument uses absolute values *after* summing the signed determinant coefficients, before summing the individual scalar forms. It covers sharp prefixes at every $J$ in the stated range. A sign change of the time-frequency convention gives the same estimates.

Here is the scalar input used below: for $K\le1+|r_f|\le2K$, an $L^2$ normalized level-four Hecke cusp form with positive and negative Fourier coefficients as in the basepoint formula satisfies
$$
              |c_{f,\infty}(1)\langle K_o,f\rangle|\ll_\varepsilon K^{1+\varepsilon}.
$$
For real $|r_f|\ge1$ this follows from the completed product expression for the special-point projection, the mean square of the degree-two Dirichlet polynomial of length $\ll K^{1+\varepsilon}$ on the relevant $v$ interval, and the first-coefficient Rankin--Selberg normalization. More explicitly the central gamma-pair has modulus $\ll e^{-\pi\max(|r_f|,|v|)}$, the dyadic multiplier is bounded, the mean square of each of $L(1/2+iv,f)$ and its contragredient on this interval is $\ll K^{1+\varepsilon}$, and the product $|c_f(1)c_f(-1)|e^{-\pi|r_f|}$ is $\ll K^\varepsilon$. For fixed bounded $r_f$ the earlier fixed-form estimates suffice. The normalization includes $c_{f}(d)=c_{f}(1)\lambda_f(d)/\sqrt d$, also at even $d$ with the normalized $U_2$ eigenvalue.

By adjunction and the physical sine transform, each $K$-dyad is therefore bounded by $t^\varepsilon$ times the sum over its scalar forms of the absolute value of a sharp prefix
$$
       \sum_{n\asymp D,\ n\le J}\lambda_f(n)n^{\pm ir_f}a_{f,s}(n/D)
$$
on each smooth determinant dyad $D\ll t$, integrated against a bounded trace weight in $s\in(t-1,t+1)$. One has uniform fixed-order derivatives of $a_{f,s}$: after factoring the unit constant $(2s)^{\mp 2ir_f}$ the remaining nonlinear phase in $2r_f\operatorname{arcosh}(s/\sqrt n)$ and each fixed scaled derivative are $O(KD/t^2)$. All bound claims below are uniform in $s$.

Use the fixed-level estimates $\#\{f:r_f\asymp K\}\ll K^2$, $\sum_{n\le D}|\lambda_f(n)|^2\ll_\varepsilon D(KD)^\varepsilon$, and
$$
  \sum_{f:r_f\asymp K}\left|\sum_{n\asymp D}b_n\lambda_f(n)\right|^2
   \ll_\varepsilon (KD)^\varepsilon(K^2+D)\sum_n|b_n|^2 .            \tag{2}
$$
The second uses positivity and the preconvex bound on the absolutely convergent Rankin--Selberg line (take a fixed arbitrarily small shift to the right of one). The third is [Drappeau, Proposition 4.7](https://drappeau.perso.math.cnrs.fr/documents/divtm-siegel.pdf) at a fixed singular cusp in normalized Hecke eigenvalues, with the upper preconvex bound on the residue to remove the harmonic weight. Small powers are absorbed through the proof.

Fix $\eta>0$. When $D\le K^2t^{4\eta}$ the absolute coefficient bound gives $O(t^{O(\eta)+\varepsilon}K^4)$. For $D>K^2t^{4\eta}$ replace the hard edge by a smooth one of width $\Delta=t^\eta\sqrt D$. If $J$ misses the support one simply uses the full smooth dyad or zero. The smoothed prefix is negligible to arbitrary order for each $f$. Here are details of this sometimes useful edge-aspect fact. Mellin invert the smooth cutoff including $a_{f,s}$, and shift to $\Re w=-A$; the Hecke $L(w\mp ir_f,f)$ is entire. On $|\Im w|\le V=\sqrt D\,t^{-\eta/2}$, the archimedean functional equation and absolute convergence on $\Re(1-w)=1+A$ give
$$
 |L(w\mp ir_f,f)|\ll_{A,\varepsilon}\big[(1+|\Im w|)(1+|\Im w\mp2r_f|)\big]^{A+1/2+\varepsilon}.
$$
The product is $\ll D t^{-\eta}$ up to absolute constants. The Mellin factor contains $D^{-A}$ with a bounded normalized integral, and polynomial factors can be absorbed by choosing $A$ sufficiently large. Outside this $v$-window every additional integration by parts in the smooth weight gains a factor $\ll D/(\Delta |v|)$, initially $t^{-\eta/2}$. Taking the derivative order after $A$ handles the polynomial growth along the shifted line. This proves the asserted negligible bound uniformly for fixed $\eta$.

The difference from the sharp cutoff is supported on one interval of length $O(\Delta)$. Throughout that interval the variation of $n^{\pm ir_f}$ is $O(K\Delta/D)\ll1$ and the full amplitude has bounded variation, uniformly even with the retained jump. Hence partial summation bounds each remainder by the largest initial partial sum of the $\lambda_f(n)$ on this interval, times a uniform constant. Inequality (2) holds also for the sum over $f$ of the squares of these individual prefix maxima, with a logarithmic square loss: expand each prefix in disjoint binary intervals, apply Cauchy--Schwarz to its at most logarithmically many pieces, and sum (2) over every binary interval at every level. Cauchy--Schwarz over $f$ gives
$$
 \ll t^{O(\eta)+\varepsilon}K\sqrt{(K^2+D)\sqrt D}
 \ll t^{O(\eta)+\varepsilon}K D^{3/4}.
$$
For $K\ll t^{1/4}$, both $K^4$ and $KD^{3/4}$ are $O(t)$. Summing dyads and taking $\eta$ sufficiently small proves (1). This leaves the full interval $t^{1/4}<\rho\lesssim t$, in which the sine transform can be appreciable.

## A longer unconditional range up to a cube root

Keeping the dual sum after the sharp edge is smoothed strengthens (1) to all $0<\rho_u\le t^{1/3}$. More explicitly, the contribution per pair of spectral and determinant dyads is
$$
          \ll_\varepsilon t^\varepsilon \big(K^3+K^{3/2}\sqrt D\big).      \tag{3}
$$
We give the details independently of the optimization in the shorter argument. Fix a small $\eta>0$.

If $D\le K^2t^{4\eta}$ and $D\le Kt^{6\eta}$ the elementary total $K^2D$ suffices. Otherwise smooth the hard edge at width $\Delta=Kt^{5\eta}$ and restrict Mellin frequency to $V=D/(Kt^{4\eta})\le K$. The conductor on the resulting window is $O(Dt^{-4\eta})$ and the smooth sum is negligible by the same leftward shift. Split the short difference into $O(1+K\Delta/D)$ consecutive intervals of length at most a constant times $D/K$ (integer roundings are harmless in this range). On each the phase has bounded variation. Apply the same maximal large sieve separately to each interval and sum square roots of their lengths by Cauchy--Schwarz. This costs
$$
   \ll t^{O(\eta)+\varepsilon}
      K\sqrt{(K^2+D)\Delta(1+K\Delta/D)}\ll t^{O(\eta)+\varepsilon}K^3.
$$
The last inequality uses $D\ge K$ and $D\le K^2 t^{4\eta}$.

If $D>K^2t^{4\eta}$, smooth at width $\Delta=K$. The boundary difference costs $\ll t^\varepsilon K\sqrt{(K^2+D)K}$ using bounded variation. For the smooth sum the needed **individual** bound is $\ll t^{O(\eta)+\varepsilon}D^{1/2}K^{-1/2}$. To prove it write the Mellin transform on $\Re w=-A$, with a large fixed $A$; use a smooth truncation $|v|=|\Im w|\ll V=t^\eta D/K$, negligible outside by repeated integrations in the original smooth cutoff. Fixed powers of $D,K$ may be absorbed by choosing that derivative order after $A$. On this line the dual Dirichlet series is absolutely convergent. The small range $|v|\ll K t^\eta$ gives arbitrary decay by $K^2t^{2\eta}/D\ll t^{-2\eta}$. Terms $n\gg t^{2\eta}V^2/D$ also give arbitrary decay using the factor $[(1+|v|)(1+|v\pm2r_f|)/(nD)]^A$ together with summability of the normalized coefficients.

For the remaining ranges first integrate the Mellin transform once by parts, writing it as $-w^{-1}\int u^w a'(u)du$ at physical determinant scale $u\asymp D$. The smooth amplitude has total variation $O(1)$ including both the changing cutoff and the bounded nonlinear phase; keep the truncation in $v$ outside this integral. On a signed dyad $|v|\asymp V'\gg K$, Stirling for the functional equation gives phase derivative $\log(Cnu/|v(v\pm 2r_f)|)+O_A(1/|v|)$ for a fixed positive normalization constant $C$, and second derivative $-1/v-1/(v\pm2r_f)+O_A(|v|^{-2})$. All further derivatives satisfy their symbol bounds, uniformly for $v\gg K$. A stationary dyad has $V'\asymp\sqrt{nD}$; the second derivative test including smooth amplitudes then costs $O(\sqrt{V'})$ in the unscaled $v$ integral. The amplitude from the shifted ratio, $n^{-1}$, and $1/w$ is $O_A(n^{-1}(nD)^{-A}(V')^{2A})$, with corresponding derivative bounds. Thus each stationary contribution is bounded by $O_A(D^{1/4}n^{-3/4})$. Outside a fixed factor of the stationary scale the phase derivative is bounded away from zero; integration by parts on that dyad repeatedly saves powers of $V'$, absorbing also the potential growth $(V'^2/(nD))^A$ on the upper side. The lower side has $V'\gg t^\eta$ or is already in the discarded small range. All errors can be summed over the polynomially bounded windows. The constants in $O(\eta)$ in the final bound come from the powers of the dual truncation and not from $A$.

The Hecke coefficient bound by partial summation, $\sum_{n\le M}|\lambda_{\tilde f}(n)|n^{-3/4}\ll t^\varepsilon M^{1/4}$ for $M\ge1$, now gives the individual claim by taking $M=t^{2\eta}V^2/D$. Summing over $O(K^2)$ forms costs $\ll t^{O(\eta)+\varepsilon}K^{3/2}D^{1/2}$. The boundary term has the same size in this range. Taking $\eta$ sufficiently small proves (3) and the $t^{1/3}$ conclusion. The remaining spectral range still grows from $t^{1/3}$ to order $t$.
