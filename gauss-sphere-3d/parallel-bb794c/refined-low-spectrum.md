# Short determinant intervals on both sides of the scalar functional equation

This appendix refines the [cube-root range](low-cuspidal-spectrum.md) by using the spectral large sieve a second time, on the dual side of the functional equation. The notation $K,D,t,\lambda_f$ and the uniform scalar weight and maximal large sieve are as there. We obtain the conditional-on-the-preceding-lemmas working implication that the **whole** tempered cuspidal piece with $\rho\le t^{10/29}$ in the sharp single trace is $O_\varepsilon(t^{1+\varepsilon})$. The analytic ingredients used in these lemmas are unconditional. This exponent pertains to the Bianchi spectral parameter on a subfamily. It is distinct from the pointwise error exponent for the whole ball.

## The smaller determinant range

Suppose $D\le t^{4\eta}K^2$. In addition to the preceding short-boundary estimate
$$
 t^{O(\eta)+\varepsilon}\{K^{5/2}+K^{7/2}D^{-1/2}\}
$$
for $D\ge Kt^{6\eta}$, use a wider smoothing width $\Delta=D K^{-1/5}$. If this is less than one, the trivial $K^2 D$ is already sufficient. On $\Re w=1/2$ the Mellin transform of the smoothed prefix is $\ll\sqrt D/(1+|\Im w|)$ times rapid decay beyond $t^\eta K^{1/5}$. This follows by integrating the cutoff once using its total variation and applying the higher derivative bounds on its transition. Degree-two convexity at the spectral edge gives
$$
          L(1/2+i v\pm i r_f,f)\ll_\varepsilon
          [(1+|v|)(1+|v\pm2r_f|)]^{1/4+\varepsilon}.
$$
Thus the smooth piece over all forms is $\ll t^{O(\eta)+\varepsilon}K^{23/10}\sqrt D$. For the boundary use at most $O(1+K\Delta/D)$ intervals so that the varying twist has bounded variation. The maximal large sieve gives $\ll t^{O(\eta)+\varepsilon}K^2\sqrt{\Delta(1+K\Delta/D)}$, which gives the same bound. For $D\le K^{6/5}t^{6\eta}$ this is at most $K^{29/10}t^{O(\eta)+\varepsilon}$. For larger $D$ the preceding narrower-edge estimate gives the same. Bounded $K$ is incorporated in the small powers.

## The larger determinant range

Suppose $D>K^2t^{4\eta}$ and take physical smoothing width one. The hard-edge difference costs $O_\varepsilon(t^\varepsilon K\sqrt D)$ by the maximal large sieve. In the smooth dual expansion retain $n\le t^{O(\eta)}D$. In the Mellin variable for the unshifted $L(z,f)$, taking one integration of the amplitude by parts gives a factor $u^{\pm ir_f}/(z\pm ir_f)$ and a determinant scale $u\asymp D$. The original amplitude's derivative is bounded by a common positive measure of bounded total mass: a smooth bulk density $O(1/D)$, and $O(1)$ times a smooth bump on the unit boundary. Thus one can make all estimates at a fixed $u$ before integrating back. The dual polynomials have coefficients $\lambda_{\tilde f}(n)$, to which the same spectral large sieve applies by unitarity and conjugation. These operations hold with a smoothly truncated Mellin frequency as in the cube-root argument.

For $n\asymp N$, the two stationary terms have size $O(D^{1/4}N^{-3/4})$. A common oscillation in $n$ can be removed from each term so that its remaining *normalized* amplitude has scaled first derivative
$$
                      \ll 1+K^2/\sqrt{ND}.                              \tag{1}
$$
Here are details of this uniform derivative bound. Write $z=-A+i\tau$ on the shifted contour; the variable is first translated by the imaginary twist when shifting from the former convention. The Mellin denominator is $\asymp|\tau|$ at a saddle because $\sqrt{nD}\gg Kt^{2\eta}$. Away from $|\tau|\asymp\sqrt{nD}$ repeated integrations give negligible contributions also after one scaled $n$ derivative; all multipliers have polynomial bounds, and the small conductor range is treated as in the earlier note. On each stationary dyad Stirling splits the dual gamma quotient into a smooth symbol and a unit-modulus phase, with phase derivative
$$
          \log(Cnu/|\tau^2-r_f^2|)+O_A(1/|\tau|)
$$
and second derivative $-2\tau/(\tau^2-r_f^2)+O_A(|\tau|^{-2})$. The constant $C>0$ depends only on the level and Fourier convention. Uniformity of the error under differentiation follows from differentiated Stirling on $|\tau|\gg K$. Equivalently, the $O(1/|\tau|)$ remainder can be included in a scaled symbol after retaining its fixed constant phases; the unsigned saddle estimates do not require that refinement. For either stationary point $\tau_*$ this implies
$$
          \tau_* = \pm\sqrt{Cnu}+O_A(1+K^2/\sqrt{nD}).
$$
The derivative of the phase at the saddle with respect to $\log n$ equals $\tau_*$, since differentiation in the stationary integration variable gives zero there. Remove the common phase $\pm2\sqrt{Cnu}$ (angles are in radians). The remaining logarithmic derivative obeys (1). In the parameter $\tau/\sqrt{nD}$ the critical Hessian is uniformly nondegenerate after dividing the phase by $\sqrt{nD}$, with bounded scaled derivatives of the phase, amplitude and stationary root. The one-dimensional stationary-phase expansion with parameters supplies amplitudes of bounded normalized first derivative after the *full* critical phase is removed. One can differentiate the truncated expansion once, choosing the order high enough to make the remainder negligible after the derivative; $\sqrt{nD}\gg t^{2\eta}$ absorbs fixed polynomial losses. A bounded number of smooth dyads cover the critical scales for each $N$. Thus integration back against the bounded endpoint measure preserves the subsequent estimates, with no new $K$-dependent phase in $n$ from the external $u^{\pm ir_f}$.

Split $[N,2N]$ into $O(1+K^2/\sqrt{ND})$ equal intervals so that the normalized residual weight on each has bounded variation. Common phases are fixed coefficient weights of modulus one. The maximal large sieve and Cauchy--Schwarz over forms and then over interval lengths bound the contribution by
$$
 t^{O(\eta)+\varepsilon}K D^{1/4}N^{-1/4}
          \sqrt{(K^2+N)(1+K^2/\sqrt{ND})}.                           \tag{2}
$$
When the number of suggested intervals exceeds $N$, use the trivial estimate $t^\varepsilon K^2D^{1/4}N^{1/4}$ coming directly from coefficient absolute means; in general take the better bound. For $N\ge K^2$, the last square-root factor from the residual phase is bounded and (2) is $\ll t^{O(\eta)+\varepsilon}K D^{1/2}$. For $N\le K^2$, write the large-sieve expression as at most a constant times $K^2D^{1/4}N^{-1/4}+K^3N^{-1/2}$. Balancing the latter term against the trivial bound at $N=K^{4/3}D^{-1/3}$ shows that the entire region costs at most
$$
         t^{O(\eta)+\varepsilon}(K^2D^{1/4}+K^{7/3}D^{1/6}).
$$
If the balancing point lies below one the same displayed upper bound follows from (2) directly. Since $D\ll t$, this region is within $t^{1+\varepsilon}$ for $K\le t^{5/14}$. The smaller-determinant range restricts the final conclusion to $K\le t^{10/29}$. As in the shorter argument, take $\eta$ small in terms of the requested $\varepsilon$ and sum the dyads.
