# Shifting the second family after one-axis Poisson

Conditionally on the initial GRH estimates and the preceding transformations in the neighboring post-Poisson proof, the following terminal branch, together with the sharp-spacing branch, yields the candidate
\[
 \rho=41/172,\qquad E_3(x)\ll_\epsilon x^{213/344+\epsilon}.
\]
All coordinates refer to the notation of [the preceding Poisson reduction](../parallel-bb794c/post-poisson-spacing.md). The joint certificate is [check_terminal_r_shift.py](check_terminal_r_shift.py). Its other new branch is the curvature estimate enumerated in [check_sharp_spacing.py](check_sharp_spacing.py). The number is conditional on the inherited reductions; the terminal calculation is given here separately.

For each $s=\log_R H\le u-2\rho$, put $k=2+2v-2u$, $b=v+k+s-u$, $g=(3s+k-2u)/2$. For $g\le0$ use the inherited trivial bound. For $g>0$ the first two difference windows have exponents $2g$ and $4g$; take their positive shifts in dyads $t\asymp T=R^d$, $r\asymp E=R^e$, with $0\le d\le2g$, $0\le e\le4g$. Keep the sign and the sum over $t$ throughout. Set
\[
 w=k+d+e-b,\quad L=R^{w-b},\quad p=4g+w/2-b .
\]
After Poisson in the centered ordinary coordinate the dual integer $|\ell|\asymp L$. If there is no retained integer, the nonstationary tails are negligible as in the original proof. We impose $k-b\ge1/100$ so $R^w$ is a large parameter uniformly. Thus the scalar stationary expansion and its bounded-symbol derivatives are available to arbitrary fixed order. For $p\le0$ the retained sum meets its required bound trivially. The equality cases $p,g=O(1/\log R)$ are absorbed in fixed constants or $R^\epsilon$.

For $p>0$ the normalized signed sum over $(h,t,r,|\ell|)$ must save $R^{-p}$. The leading phase and symbol error before the last difference have the form
\[
 A X_t(h)r^{3/4}|\ell|^{1/4}
 +O_{C^j}(R^w[(E/B)^2+(HA/Q)^2]),\qquad
 X_t(h)=((h+t)^{1/3}-h^{1/3})^{3/4}.
\]
The scalar $A$ on the first term is the coefficient inherited from the Legendre transform; the $A$ in the error ratio $HA/Q$ is the numerator-length parameter. Apply the ordinary one-axis differencing inequality on **$r$**, with window $V$ a fixed sufficiently small constant times $R^{2p}$. Take Cauchy over the entire index set to keep $t$ in the final signed average. Truncating to $r$ parity classes and using even differences $c$, where required by the centered Poisson sign, changes only fixed constants. Smooth majorants and zero continuation on a slightly enlarged $r$ dyad handle the endpoints. The diagonal contribution is $O(V^{-1})$ prior to the square root. For the positive shift $c\asymp C=R^a$, $0\le a\le2p$, the normalized contribution after squaring carries the relative measure $R^{a-2p}$. It must save $R^{-2p}$ at this stage; after the double large sieve square, the measure is $R^{2a-4p}$ and the required bound is $R^{-4p}$.

The exact leading phase is the product
\[
 A X_t(h)\big[(r+c)^{3/4}-r^{3/4}\big]|\ell|^{1/4},
 \qquad Z_*=R^{w+a-e}.
\]
The dyadic support and mean-value theorem give $Z_*$ as the actual normalized phase size. Finite differencing the error in $r$ gains $C/E$ in every fixed scaled derivative, including derivatives in $c$ and the other variables. Its exponential becomes a bounded smooth separable symbol provided
\[
 w+2p-e+2(e-b)\le0,\qquad
 w+2p-e+2(s+v-u)\le0 .
\]
Terms in a separated smooth symbol are summed by their rapidly decaying Fourier weights. For the smallest $c$, $w-e=k+d-b\ge1/100$, so $Z_*\gg R^{1/100}$ uniformly. All inequalities allow small constant multiples on endpoints.

The first point set $(h,t)$ has size scale $N_1=HT$. For $T\ll H^{3/5}$, the Fouvry–Iwaniec short difference spacing bound at exponent $1/3$ gives $O(R^\epsilon[N_1+N_1^2\delta])$ pairs at tolerance $\delta$ in the normalized coordinate. Raising the positive normalized differences to $3/4$ is uniformly bi-Lipschitz. The same short difference theorem at exponent $3/4$ applies on $(r,c)$ if $C\ll E^{3/5}$. For nonsymmetric shifts use $(2r+c,c)$ and enlarge the parity-restricted centered domain. If a dyad contains only a bounded number of shift values, the derivative of a normalized one-coordinate difference is bounded above and below at its natural dyadic scale; the result follows directly. The primary reference for the short-difference form is Robert–Sargos, *Three-dimensional exponential sums with monomials*, J. reine angew. Math. 591 (2006), §1, formula (1.2) and its attribution to Fouvry–Iwaniec, https://perso.univ-st-etienne.fr/rool6510/robert-2006-crelle.pdf .

To adjoin $|\ell|^{1/4}$ to the second point set, majorize the positive pair indicator smoothly in logarithms. If $S(u)$ is the sum over normalized $(r,c)$ differences to the power $iu$, ordinary Fourier majorization and the short-difference bound give
\[
 \delta\int_{|u|\ll1/\delta}|S(u)|^2du\ll R^\epsilon[EC+(EC)^2\delta].
\]
For example cover the spectral interval by a centered positive-definite Gaussian and count the resulting dyadic logarithmic distances. RH gives the remaining smooth Dirichlet sum over $\ell$ magnitude $\ll R^\epsilon\sqrt L+L(1+|u|)^{-A}$ by shifting its zeta Mellin contour, as the exponent $1/4$ is nonzero. The generic portion costs at most $R^\epsilon L[EC+(EC)^2\delta]$; the pole costs $O(R^\epsilon\delta L^2(EC)^2)$. Together these are $O(R^\epsilon[N_2+N_2^2\delta])$, $N_2=ECL$. Fixed parity, smooth arithmetic correlations and all first-family support restrictions may be dropped when making these positive counts. In particular no assumption about a sharp partial Dirichlet polynomial with arbitrary coefficients enters this reasoning.

At $\delta=1/Z_*$ the square of the normalized terminal signed sum is therefore
\[
 \ll R^\epsilon\left[
 Z_* /(N_1N_2)+N_1^{-1}+N_2^{-1}+Z_*^{-1}\right].
\]
Multiply all four terms by $R^{2a-4p}$. They are nondecreasing in $a$, so test $a=2p$. In addition to the shift-size and smooth-error constraints, the four inequalities are
\[
 4p\le s+d+2e-b,\quad 4p\le s+d,\quad 2p\le e+w-b,\quad 2p\le w-e.
\]
Here $10p\le3e$ supplies both $C\le E^{3/5}$ and $C\le E$ (with small constants when exponents meet). Likewise $5d\le3s$ covers the other short-difference condition.

It remains to quantify over the original dyads. At fixed $s$, $dp/dd=dp/de=1/2$. The third of the four displayed conditions is exactly $8g\le b+e$; impose $8g\le b$ to cover every $e$. All other conditions have left-minus-right nondecreasing in $d,e$, so take $d=2g,e=4g$. In that case $s$-slopes of $(b,g,d,e,w,p)$ are $(1,3/2,3,6,8,9)$. For the two smooth-error inequalities the resulting slopes are $30$ and $22$; all other terminal inequalities also increase in $s$ (e.g. the double diagonal condition has slope $21$). The lower bound $k-b\ge1/100$ is strongest at maximal $s$. This proves sufficiency of the exact rational halfplanes in the accompanying script, applied at $s=u-2\rho$. For a very small $t$ or $r$ one need not use its original fraction-of-window saving; all tests already hold dyadwise.

The joint script first subtracts the older closed rules and the verified curvature terminal rule, then subtracts the present closed intersection. Its exact rational polygon clipping covers the full starting triangle at $\rho=41/172$ and leaves positive area at $\rho-10^{-10}$. The displayed contact $(55/86,7/86)$ makes only the double diagonal active among the new rule's inequalities. A weaker bound obtained from the $r$ rule alone has a different obstruction.
