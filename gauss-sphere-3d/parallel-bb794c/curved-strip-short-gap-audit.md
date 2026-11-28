# Auditing narrow curvature strips against coarse slope boxes

This note checks the root group's new local rule, independently of its outer polytope optimization. Write \(\mu_C=(C/H)^2,\ \mu_T=(T/H)^2,\ \mu\asymp\mu_C\), on a dyad \(C\ge T\). Let \(Y=TC\), \(W_t=t/c^{4/3}\), \(W_c=c^{2/3}/t\), and
\[
 F=P/(tc^{4/3})=25W_t/144+5W_c/32 .
\]
Take disjoint intervals of widths \(U,V\) for \(\log W_t,F/W_{c,\mathrm{typ}}\), respectively, with \(V\le U\le1\), \(V'=V+(\mu_T/\mu_C)U,\ \Lambda=V'/V\), and \(J'=\Lambda J\). Widths are understood up to fixed dyadic constants. The coordinates have a uniformly bounded nonsingular derivative on each fixed rescaled dyad: the determinant with the two log-ratio coordinates is \(5W_c/(32W_{c,\mathrm{typ}})\). If \(T\min(U,V),C\min(U,V)\gg1\), the true cells contain \(O(YUV)\) pairs of short parameters each, hence \(O(Y^2UV)\) pairs in the same cell overall. The mean-value theorem bounds their \(\log W_c\) separation by \(O(V')\).

For the linearized inverse slope \(A\), the formula \(B=\tfrac23(P_1/A-AP_2)\) and \(A^2=t_1c_1^{4/3}/(t_2c_2^{4/3})\) give the exact identity
\[
 B=\frac{2t_1c_1^{4/3}}{3A}(F_1-F_2).
\]
Thus \(\mu_0=|B|/H^2\ll\mu_C V\). The sum of the separate absolute first-order parameter perturbations is at most \(O(\mu_T U+\mu_C V')=O(\mu U)\). Consequently the true second-order correction to the slope is \(O(\mu^2 U)\), by the old analytic inverse expansion and subtraction in the coarse coordinates.

The proof below uses the following conservative standing conditions:
\[
 1\le J\le J'\ll H,\quad (J')^2\ll Z,\quad \mu J'\ll1,\quad
 H^2\mu_{\max}(J')^2\ll Z,\qquad \mu_{\max}\asymp\mu_C V .
\]
Small strict slack suffices for the old conic reference; \(\mu^2J^2 J'/H\ll1\) also follows from \(\mu J'\ll1,\ J/H\ll1\). Retain \(J\ll YUV\) for the diagonal term. The preceding second-order correction allows weaker variants, but no such weakening is needed for this audit.

For fixed actual parameter pair order the matched heights and keep one target partner per source height, at a bounded multiplicity cost. A point is assigned to its subsequent gap, with the final point counted separately. In a near-linear branch \(\mu_0\ll\max(\mu^2,(J')^{-2})\), the slope correction has upper bound \(\mu_*\ll (J')^{-2}\) and \(\mu_*\ll\mu U\). Count all subsequent gaps \(l\le J'\) by the coarse rectangle; the rest have \(O(H/J')\) possible starting points per pair. In a curved branch, fix a dyad for \(\mu_0\); the second derivative has one sign and magnitude \(\asymp\mu_0/H\). Use the short cutoff
\[
 L_0'=\min(J',\sqrt{H/(\mu_0 J')}).
\]
The [coarse Fourier inequality](anisotropic-joint.md) bounds the tuples of rational slopes with denominator and numerator \(\asymp L\) by
\[
 R^\epsilon\{YL+\delta Y^2 L^2 U V'(1+1/(UL))\},\quad
 \delta\asymp H/(ZL)+\mu_0 .
\]
It is enough that the two ratios are close in the coarse coordinates; actual cells together have no multiplicity because each true pair occurs in only one cell. The major-width factor is \(U\) up to a fixed constant, since \(V'\ll U\).

If \(\mu_0 L J'\ll1\), multiply this slope inequality by \(O(H/L)\). The resulting \(YL\) term costs \(HY\); the thickness terms together cost \(O(H^2Y^2 UV'/(UZ))\), and the curvature terms cost \(O(HY^2 UV'/J')\). For the curvature term without \(L\) use \(\mu_0/U\ll\mu\ll1/J'\). In the near-linear branch use \(\mu_*\) in these same inequalities for every \(L\le J'\).

If \(\mu_0 L J'\gg1\) and \(L\ll L_0'\), repeated gaps with the same rational slope have multiplicity \(O(1+H^2/(\mu_0 Z L^2))=O(1)\), by \(H^2\mu_0(J')^2\ll Z\). Thus the unmultiplied coarse Fourier bound suffices. Its curvature part uses \(\mu_0 L^2\ll H/J'\), and its term \(\mu_0 L/U\) is at most \(\mu J'\ll1\ll H/J'\). Its thickness part is already within the bound above by \(L\ll H\). Summing all short-gap dyads and normalizing by \((HY)^2UV\) gives
\[
 R^\epsilon\{1/(HYUV)+\Lambda/(UZ)+1/(HJ)\}.
\]
In particular it is \(J'\), not \(J\), in the short-gap cutoff, and the diagonal still has \(UV\), not \(UV'\).

The remaining starting points for a given true parameter pair are separated by \(L_0'\), since each has a following gap exceeding that length. If \(L_0'\gg J\), there are already \(O(H/J)\) points. Otherwise \(\mu_0\gg H/(J^2J')\), \(L_0'\asymp\sqrt{H/(\mu_0J')}\). Use windows of length \(JK\) exactly as in [the high-degree argument](padic-curve-spacing.md). For five selected points the stability error is
\[
 \frac{\Delta (L_0'/(JK))^{-4}}{\xi^2}
   =\frac{H^4}{Z\mu_0(L_0')^4}\asymp H^2\mu_0(J')^2/Z .
\]
The old smooth remainders may all use the original \(\mu\); the measurement noise in the initial and modular six-point determinants may use the true \(\mu_0\le\mu_{\max}\). In fact the smooth remainder also satisfies an intermediate estimate from the coarse parameter perturbation. The true pair count \(O(Y^2UV)\) times \(O_\epsilon(HR^\epsilon/J)\) per pair is precisely sufficient after the outer Cauchy penalty \(1/(UV)\). The active long condition is \(\mu_0\gg H/(J^2J')\), not the old \(\mu_0\gg H/J^3\). This completes the local short/long compatibility audit. It does not verify an outer coverage exponent.

## A verified endpoint for the fixed conservative rule

Using the [root group's unchanged six-parameter rule](invariant-curvature-strip.md), its 30 vertex tests are feasible at
\[
 \rho=\frac{7577}{31817},\qquad (1+\rho)/2=\frac{19697}{31817}=0.6190715655152905\ldots .
\]
The [standard-library certificate](verify-invariant-strip-endpoint.py) adds seven rational width witnesses to the existing geometry and checks all faces through the original vertex argument. At the zero-deficit point \((u,v)=(21574,3210)/31817\) the witnesses \((\beta_x,\beta_f,h)=(96,544,192)/31817\) make constraints \(1,2,24,27,34\) in the zero-based source ordering equalities. The other coordinates \(s,d,e,a,w,b,p,j,z\) have respective numerators \(6420,3018,6036,3146,20998,14962,1573,5524,17724\).

To obtain strict analytic inequalities while keeping the same endpoint in the bound with an arbitrary epsilon, reduce the actual terminal \(j\) by \(\eta>0\), and increase the coarse-loss exponent \(h\) by \(\eta/2\). Requiring the weaker spacing \(1/(H J R^{-\eta})\) costs \(R^\eta\) only in the outer bound. At every vertex a single rational witness works both at \(\eta=0\) and at \(\eta=10^{-6}\), with all new rows strictly negative at the latter and largest residual \(-1/2000000\). Affine interpolation verifies strictness for all intermediate positive \(\eta\) and then for every point of each six-dimensional polytope. Choose \(\eta\) small enough in terms of the final \(\epsilon\) before selecting the fixed auxiliary polynomial degree and absorbing constants. This certifies the stated candidate within the inherited estimates; it does not establish optimality among all possible local rules.
