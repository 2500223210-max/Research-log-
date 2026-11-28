# Retaining the second component of the centered short difference

This note uses the same two signed $m$ shifts, variable separation and initial GRH bounds as [the signed two-shift proof](59-unmerged-smooth-terminal.md). Write $D$ for the first shift dyad, $E$ for the second, and $M$ for the original smooth integer length. The sign placement and fractions $D/D_*$ and $E/E_*$ are unchanged. The next centered Taylor term gives the exact two principal phase coordinates (constant multipliers omitted)
\[
 \begin{array}{ll}
 x_0=h^{1/3}a^{2/3}d_1, & y_0=\Delta_{d_2}z^{-1/3},\\
 x_1=h^{1/3}a^{2/3}d_1^3, & y_1=\Delta_{d_2}z^{-7/3},
 \end{array}
\]
where each has to be rescaled to a fixed compact positive annulus, using absolute values for the negative signs. The two product sizes are $Z$ and $P=Z(D/M)^2$; the error has scaled derivatives $O_j(Z[(D/M)^4+\Xi])$. Indeed the cubic centered Taylor coefficient is a nonzero fixed multiple of the third derivative of $z^{2/3}$, and the remaining finite difference is in $d_2$. In particular the fourth relative remainder still contains the small multiplicative factor from differencing in $d_2$. Bounded remainder contributes only bounded smooth Fourier separation.

Only $P>1$ requires a new rule. At precision $1/Z$ for the first coordinate and $1/P$ for the second, the two-dimensional Bombieri--Iwaniec sieve bounds the squared normalized exponential sum by
\[
 O_\epsilon(R^\epsilon ZP\,\mathcal E_x\mathcal E_y),
\]
where the two quantities are normalized simultaneous near-pair counts for the relevant pair of coordinates. The multidimensional inequality follows from the standard product-band double large sieve, or by its proof with a tensor product of the one-dimensional Fourier majorants. We prove optimal bounds for both counts in this branch.

**Pure first family.** Put $H_0=HA$, $N_x=H_0 D$. The $x$ coordinates imply simultaneous logarithmic constraints. Two nonnegative Fourier majorants with widths $1/Z,1/P$ give an integral with prefactor $1/(ZP)$ over $|u|\ll Z$, $|v|\ll P$. The two Dirichlet sums of lengths $H,A$ have frequencies proportional to $u+v$; the remaining sum of length $D$ has frequency $u+3v$. Under RH the first two squared factors together cost
\[
 R^\epsilon[H_0+H_0^2(1+|u+v|)^{-A_0}],
\]
and similarly for $D$ at its own frequency. The generic term costs $N_x$. Each single-pole ridge integrates to $O(P)$ before normalization; their intersection contributes $O(1)$ because the linear forms are independent. If $Z\gg\max(H_0,D)$ the one-ridge terms are bounded by $O(R^\epsilon N_x)$. Therefore
\[
 \mathcal E_x\ll R^\epsilon[N_x^{-1}+(ZP)^{-1}].
\]
The three sums may be taken smooth and unweighted when counting positive near-pairs, regardless of the original separated amplitude.

**Curved second family.** Put $N_y=ME$ and center the $d_2$ difference using $z'=2z+d_2$ with fixed parity or a larger unrestricted lattice. The normalized magnitudes of $y_0,y_1$ have forms $d_2 (z')^{-4/3}$ and $d_2 (z')^{-10/3}$ times constants and smooth factors $1+O_{C^j}((E/M)^2)$. Thus if $P(E/M)^2\ll1$, two simultaneous near-neighbors must obey
\[
 |\log(d_{2,1}/d_{2,2})|+|\log(z'_1/z'_2)|\ll 1/P.
\]
Subtract the two log conditions to get the $z'$ claim, then substitute into the first. Inverting the exact first coordinate at fixed $d_{2,1},d_{2,2}$ gives the graph
\[
 z'_1=\alpha z'_2+g(z'_2),\quad
 \alpha=(d_{2,1}/d_{2,2})^{3/4},\quad
 |M^j g^{(j)}|\ll_j D_0:=E^2/M.
\]
This is the ordinary compact implicit inverse of the $-4/3$ power law, including its scaled derivatives, on a sufficiently enlarged annulus. When $E^2\le M$ the perturbation is indeed small relative to $M$. Enlarge the first tolerance to $\xi=\max(1/Z,E/M^2)$ and let $W=M\xi$, $K_*=1/W=\min(Z/M,M/E)$. Require $P\ll E$ and $P\ll K_*$. Thus $W\ll1$ in the nontrivial $P$ branch; if $W\asymp1$ then $P=O(1)$ and the ordinary one-dimensional short-difference bound applies.

Conditional on the two shifts, use a periodic majorant of width $W$ at $\alpha z'_2+g(z'_2)$ and Poisson in $z'_2$ exactly as in [the inverse-graph proof](41-inverse-spacing.md). The zero mode is bounded by $O(R^\epsilon W M E^2/P)$, using that $O(E+E^2/P)=O(E^2/P)$ pairs of shifts have bounded $P$-scaled logarithmic ratio. For a Fourier dyad $k\asymp K\ll R^\epsilon K_*$, nonstationary truncation leaves
\[
 |\alpha-m/k|\ll R^\epsilon((KM)^{-1}+D_0/M)=:\delta .
\]
Every integral costs at most $M$. The pure pairs $(d_{2,1},d_{2,2},k,m)$ must also have shift-ratio tolerance $1/P$. Double logarithmic Fourier majorants, with generic factor $EK$ and independent pole forms $3u/4+v$ and $-u$, yield
\[
 \ll R^\epsilon[EK+(EK)^2\delta/P+\delta EK(E+K)].
\]
The last two terms account for the joint pole and the two single-pole ridges, respectively. For very large tolerances one can drop the first condition, keeping the short ratio of shifts and dyadically covering the $m$-range; in the branch here $D_0/M\le1/M$ and all retained small-$K$ tolerances are harmless. Multiply by $WM$ per frequency dyad. In each term the resulting powers of $K$ are nondecreasing, so one can upper-bound with $R^\epsilon K_*$; as $K_*,E\gg P$, the final single-ridge terms are then bounded by the joint-pole expression. The aggregate is
\[
 \ll R^{O(\epsilon)}[ME+(E^2/P)(1+D_0/W)+WM E^2/P].
\]
Divide by $(ME)^2$. Since $W\ge E/M$, $D_0/W\le E$, and the contribution at this lower end is $\ll E/(P M^2)$. More directly all high-density terms are $\ll ((1/Z)+E/M^2)/P$. If $E^2\le M$ the latter curvature floor is bounded by $1/(ME)$. Hence
\[
 \mathcal E_y\ll R^\epsilon[N_y^{-1}+(ZP)^{-1}].
\]

The resulting terminal squared bound is $R^\epsilon[ZP/(N_xN_y)+1/N_x+1/N_y+1/(ZP)]$. At $P\le1$ the earlier scalar rule applies; its $E\le M^{3/5}$ is implied by $E^2\le M$. For dyadic quantification use the same $d_* =\max(2g,8g-s-v,4g+2m_0-k-s)$ and $e_*=4g$. In log notation $w=k+s+d+e-2m_0$, $p_c=w+2d-2m_0$. Sufficient uniform tests in addition to $N_x,N_y,Z\ge R^{8g}$ and $Z/(N_xN_y)\le R^{-8g}$ are
\[
 2e_*\le m_0,\quad s+v\le m_0,\quad 2d_*\le m_0,\quad
 w_*+4(d_*-m_0)\le0,\quad w_*+2(s+v-u)\le0,
\]
\[
 p_{c,*}\le e_*,\quad p_{c,*}\le m_0-e_*,\quad
 p_{c,*}+2(e_*-m_0)\le0,\quad
 8g+k-v-3m_0+p_{c,*}\le0 .
\]
The test $p_c\le w-m_0$ is exactly $2d\le m_0$. All are strongest at the top $d,e$: $p_c-e$ is constant in $e$. In the two-dimensional case $P>1$ these imply $Z\ge M\ge HA,D$. The terminal diagonal terms other than the double diagonal are the same as, or smaller than, their one-dimensional predecessors; the new double diagonal is monotone after multiplication by the squared dyadic weights. All upper tests are strongest at maximal $s$ as well: $s+v-m_0$ is constant, and the candidates for $d_*$ have slopes at least 3. Reducing auxiliary $\epsilon$ absorbs all dyadic smooth losses.

[Standalone rational coverage certificate](verify-499-806.py). The result uses the upstream signed Poisson reduction and Dirichlet GRH. Independent verification of the complete analytic argument is outstanding.
