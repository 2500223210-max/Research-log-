# Rational times with a moving center in a short spectral interval

Let $M$ be dual radial size, $t\asymp R$ the original radius scale, $1\le M\le t$, $h=t/M$, and $1\le U\ll M$. Write $L=hU$. For either offset sign define
$$
 Z_d^\pm(R)=\sum_{n\ge1}\frac{r_3(n^2\pm d)}{2\pi(n^2\pm d)}
 W(\sqrt{n^2\pm d}/M)e(R\sqrt{n^2\pm d})
$$
with $W$ smooth and compactly supported in $(1,2)$. Put $R=p/b+\eta$, $B_0=|\eta|M$. Under $B_0\le cL$ (an absolute sufficiently small constant depending on the supports), the two separate signs obey
$$
 \sum_{d\asymp U}|Z_d^\pm(R)|
 \ll_{\epsilon} t^\epsilon\left(1+
 \frac{b^{3/2}\sqrt U L^{3/2}}{M}\sqrt{1+B_0/h}\right).                 \tag{1}
$$
The constant is uniform for $b\le t^{C_0}$ with $C_0$ fixed. In particular if $B_0\ll h$ with the stable-saddle condition above, the previous exact-rational bound incurs no additional power loss. For $b$ fixed the undiminished target range is $U\le M^{1/2}h^{-3/4}$ and the corresponding moving neighborhood can have radius a small constant times $t/M^2$. For example, if $M=t^{9/10}$ and $b$ is fixed, $|\eta|\le c t^{-4/5}$ permits $U\le t^{3/8}$; the earlier unrestricted-endpoint unconditional window is $t^{5/18}$ there. If $M\asymp t$ and $b$ is fixed, the last factor in (1) still permits the dyad $U\asymp t^{2/5}$ at $|\eta|\le c t^{-3/5}$. For much smaller $U$ at the latter endpoint the stable-saddle inequality must be checked separately. The new bound estimates a specified offset band; the rest of the radial frequencies are still needed for the pointwise problem.

## Exact phase and its dependence on the endpoint

Use the [finite-cutoff plane periods](truncated-spacelike-offset.md) and [trace congruence at level b](endpoint-level-and-averages.md), retaining $e(pn/b)$ as a packet weight. The positive-determinant hyperboloid has $n=\sqrt d\cosh r$ and spatial length $x=\sqrt d\sinh r$. The negative-determinant plane has $n=\sqrt d\sinh r$ and $x=\sqrt d\cosh r$, on the positive-time side relevant here. In both cases put $u=d/U$ and $\sqrt d e^r=2M u y$. Then, exactly,
$$
 \sqrt d e^{-r}=U/(2My),\quad n=M u y\pm U/(4My),\quad
 x-n=\mp U/(2My),\quad r=\log(2My/U)+\tfrac12\log d .
$$
The analytic phase after removing the trace character is $R(x-n)+\eta n$. Its two terms varying in $y$ therefore have shape $c_1L/y+c_2B_0u y$, with $|c_1|\asymp1$ and bounded $c_2$; the constants include the actual $R/t$ and the common reciprocal term from $\eta n$. There is no quadratic Taylor error in this change of variable. The parameters $u,y$ range over fixed positive compact sets. The Jacobians and the bounded scaled derivatives of the smooth weights follow from the exact expressions and $U\ll M$ on the original support (for bounded $M$ use the trivial estimate). The odd and even plane channels have the multipliers in the finite-cutoff note. At fixed sign of the spherical exponential the normalized integral has phase, in $v=\log y$,
$$
   L f(v)+B_0 u g(v)\pm\rho v,qquad f(v)=c'_1 e^{-v},\quad g(v)=c'_2 e^v .
$$
Constant powers of $2\pi$ are included in $c_i'$. The critical part is $|\rho|\asymp L$. The second derivative has magnitude $\asymp L$ when $B_0\le c L$. Off this dyad repeated integration by parts in $v$ gives arbitrary decay. For imaginary or bounded spectral parameters use the same integrations, including the smooth power weight. As in the finite-cutoff note all level, height and spectral masses used for this tail grow at most polynomially. It suffices that $L\ge t^{\delta_0}$ for an arbitrarily small fixed $\delta_0$: at smaller $L$, $U\le L$ and the entire band costs $O_\epsilon(t^\epsilon U)$ trivially, which is absorbed after relabeling the exponents.

## Spectral localization

Write $V\asymp L$ for the central frequency and subdivide it into bins of width
$$
 \Delta\asymp\max(U,V/(1+B_0)), \qquad U\ll\Delta\ll V .
$$
Fixed constants allow truncation at $V$ for the edge cases. Use the previous orbital proof with the even sum of a nonnegative compact-Fourier-support majorant centered at $V_0$ and $-V_0$ at scale $\Delta$. Multiply it by $(\rho/V)^{4m}$ to preserve nonnegativity on the real line and to obtain an **exact** zero at zero of arbitrarily high order. Normalize by a fixed constant to majorize the bin, where $|\rho|\asymp V$. The ordinary Fourier transform has support $|r|\le c_1/\Delta$ with $c_1$ sufficiently small. Its $j$th derivative has size $O_j(\Delta V^j)$ there, and $L^1$ norm $O_j(V^j)$, by writing the Fourier transform as a modulated rescaled bump and differentiating. The factor of high order at zero preserves all these size and support assertions, with constants depending on $m$.

With the $d^{-1/2\pm i\rho/2}$ determinant weight in all packets, their squared masses on a bin, for arbitrary further determinant coefficients bounded by one, are
$$
 \begin{array}{ll}
   \ll_\epsilon t^\epsilon b^3 U\Delta V^2 &\text{point packets},\\
   \ll_\epsilon t^\epsilon b^3 U\Delta V^{2i}&\text{plane packets of normal order }i=0,1.
 \end{array}                                                       \tag{2}
$$
The point diagonal is $O(U^{1+\epsilon}\Delta V^2)$ before level factors. For a noncoincident rank-one pair the bound is $O(\Delta V/\sinh r)$ before the two determinant weights. The original rank-one count therefore costs $O(U^{2+\epsilon}\Delta V)$, sufficient because $U\ll V$. The support retains the exact rank-one test since $U\ll\Delta$. For noncompact common-cusp plane pairs the bound for the integrated inner-plane kernel becomes $O(V^{2i}[\Delta\,1_{||r|-|\tau||\le c_1/\Delta}+1_{|r|\le C}])$, by the same integration by parts and the derivative norms above. Its $r$ integral is $O(V^{2i})$. The original geometric count gives $O(U^{2+\epsilon}V^{2i})$ besides the plane diagonal $O(U^{1+\epsilon}\Delta V^{2i})$. The zero at zero is needed for the complete transverse orbital integrals; the high-order zero absorbs the polynomially bounded imaginary spectrum as in the finite-cutoff proof. Incorporate the level index and the independent basepoint bound $O(\Delta V^2)$ as in the preceding papers.

## Stationary phase on each bin

On the saddle range let $F(\rho,u)$ denote the critical value of the displayed phase in $v$. A fixed enlargement of the support permits the smooth one-dimensional stationary expansion through any required order; outside the image of that support one uses nonstationary phase. For a global smooth construction solve for the unique stationary $v_*(\rho,u)$ on a slightly larger compact interval for each occupied patch; any saddle past the support gives coefficient zero to every order. Nondegeneracy and the implicit function theorem give
$$
 |\partial_u^j\partial_\rho^k F|\ll_{j,k} B_0 V^{-k}\quad(j,k\ge1).
$$
For example $\partial_\rho F=\pm v_*$ and $\partial_u v_*=O(B_0/V)$; each further $\rho$ derivative costs $O(1/V)$ and $u$ derivatives keep the factor $B_0/V$ since $B_0\ll V$. All smooth stationary coefficients, after division by their leading $V^{-1/2}$ scale, have bounded derivatives in $u,\rho/V$.

On a bin centered at $\rho_0$ choose a fixed $u_0$ in the dyad. The factor $e^{iF(\rho_0,u)}$ belongs to the fixed packet weight; the factor $e^{i(F(\rho,u_0)-F(\rho_0,u_0))}$ is a scalar. The residual phase has all positive-order $u$ derivatives $O_j(B_0\Delta/V)$. Set $J_0=1+B_0\Delta/V\ll1+B_0/h$. Extend the determinant amplitude smoothly on a larger fixed box and expand it in Fourier modes in $u$. At each $\rho$ Parseval bounds the squared sum of Fourier coefficients by $O(V^{-1})$. There are $O(t^{\epsilon'}J_0)$ effective modes; derivative bounds of arbitrary order give a negligible tail beyond this range, using polynomial spectral bounds or summing the decaying coefficients against (2). Cauchy in those labels yields an extra factor $O(t^{\epsilon'}\sqrt{J_0})$ relative to the original stationary cost $V^{-1/2}$. Each remaining spectral packet in (2) contains only fixed determinant coefficients independent of $\rho$. This order of estimates is needed because individual stationary Fourier coefficients can depend on $\rho$.

For an area packet, spectral Cauchy with the basepoint and (2), the physical prefactor $1/M$, and the stationary factor $V^{-1/2}$ costs $O_\epsilon(t^\epsilon b^{3/2}\sqrt{J_0 U}\,\Delta V^{1/2}/M)$ per bin. The point and first-normal packets have an additional $V$ in their square-root masses, canceled by $1/\rho$ in their multipliers. There are $O(V/\Delta)$ bins, giving (1). The proof allows arbitrary unit-modulus determinant weights before dualizing, as required by the sum of absolute values over $d$.
