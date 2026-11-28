# A single-trace criterion for the sharp sphere error

Write \(N(X)=\#\{v\in\mathbb Z^3:|v|^2\le X\}\), \(r_3(0)=1\), and set \(r_3(n)=0\) for \(n<0\). For each positive integer \(t\) and integer \(0\le J\le4t\) put
\[
 C_t(J)=\sum_{0\le d\le J}r_3(t^2-d).
\]
Then the following statements are equivalent (with every \(\varepsilon>0\) in both).

1. \(N(X)=4\pi X^{3/2}/3+O_\varepsilon(X^{1/2+\varepsilon})\), uniformly for \(X\ge1\).
2. \(C_t(J)=2\pi t J+O_\varepsilon(t^{1+\varepsilon})\), uniformly in the specified integers \(t,J\).

The normalization of the epsilon is arbitrary. The same statements hold if \(J\) in the second assertion is real and the sum includes only integral \(d\), since the main term changes by \(O(t)\).

**Necessity.** For \(t\) large, \(t^2-4t-1>0\). At integer endpoints,
\[
 C_t(J)=N(t^2)-N(t^2-J-1).
\]
Subtract the two main terms. Taylor's theorem uniformly gives
\[
 \frac{4\pi}{3}\big(t^3-(t^2-J-1)^{3/2}\big)
 =2\pi t(J+1)+O((J+1)^2/t)
 =2\pi tJ+O(t).
\]
This proves 2, including \(J=0\). Bounded \(t\) are harmless.

**Sufficiency.** Put \(P(r)=N(r^2)-4\pi r^3/3\). Given \(R\ge 4\), take the single integer \(t=\lceil R+1\rceil\); for every \(0\le u\le1\), \(R\le R+u\le t\) and \(t-R<2\) or \(t-R=1\). Put \(a_U=t^2-\lfloor U^2\rfloor\) for \(R\le U\le R+1\). Then \(0\le a_U\le4t\) and
\[
 N(U^2)=N(t^2)-C_t(a_U-1)
\]
if \(a_U\ge1\), with the convention \(C_t(-1)=0\) when \(a_U=0\). Hence assertion 2 gives, uniformly,
\[
 N((R+u)^2)-N(R^2)
 =2\pi t((R+u)^2-R^2)+O_\varepsilon(t^{1+\varepsilon}).
\]
The floor operations and the \(-1\) convention cost \(O(t)\). Replacing the explicit main term by \(4\pi((R+u)^3-R^3)/3\) costs \(O(t)\), because throughout that squared-radius interval its derivative \(2\pi\sqrt x\) differs from \(2\pi t\) by \(O(1)\). Thus \(P(R+u)-P(R)=O_\varepsilon(R^{1+\varepsilon})\).

For any fixed integral-one \(W\in C_c^\infty((0,1))\),
\[
 \int_0^1 W(u)P(R+u)\,du=O_W(R).
\]
Indeed \(x\mapsto\int_0^1W(u)1_{B_{R+u}}(x)du\) is smooth and compactly supported. Its three-dimensional ball transform has terms proportional to \((R+u)\cos(2\pi (R+u)|m|)/|m|^2\) and \(\sin(2\pi(R+u)|m|)/|m|^3\). Integrating by parts arbitrarily many times in \(u\) makes their sum over all nonzero \(m\in\mathbb Z^3\) absolutely \(O_W(R)\). The zero frequency is exactly the averaged volume. Integration of the preceding oscillation estimate proves assertion 1.

## The Lorentz form and its arithmetic test

\[
 H=\begin{pmatrix} t+z&x+iy\\x-iy&t-z\end{pmatrix},\qquad
 \operatorname{tr}H=2t,\qquad\det H=t^2-x^2-y^2-z^2.
\]
Thus the full obstruction in this criterion is the range \(0\le\det H\le 4t\) at one fixed even trace. The rank-one term \(d=0\) is controlled by the elementary bound \(r_3(t^2)\ll_\varepsilon t^{1+\varepsilon}\). For \(d>0\), \(H/\sqrt d\) belongs to hyperbolic three-space and \(\cosh d_{\mathbb H}(I,H/\sqrt d)=t/\sqrt d\). The Siegel theta majorant at \(I\), in the convention \(e(v)=e^{2\pi i v}\), is
\[
 y^{1/2}\sum_{v\in\mathbb Z^3,\,m\in\mathbb Z}
 e(x(|v|^2-m^2))e^{-2\pi y(|v|^2+m^2)}
 =y^{1/2}\theta(x+iy)^3\overline{\theta(x+iy)}.
\]
Its coefficient of \(e(-dx)\) averages \(r_3(m^2-d)\) in \(m\). Adding a second Fourier variable to select \(m=t\) eliminates this average.

For a fixed determinant there is a concrete geometric normalization. Let \(\Gamma^+\) be the subgroup of \(\mathrm{PSL}_2(\mathbb Z[i])\) whose reduction modulo \(1+i\) lies in the subgroup of the two permutation matrices of \(\mathrm{SL}_2(\mathbb F_2)\). It has index three. Then
\[
 \sum_{1\le t\le T}r_3(t^2-1)
 =\frac14\#\{\gamma\in\Gamma^+:\cosh d(I,\gamma I)\le T\}
 \sim \frac{\pi}{2L(2,\chi_{-4})}T^2 .
\]
To see the identity, reduce any positive unimodular integral Hermitian binary form over the Gaussian integers. Its first vector can have minimal positive norm \(a\), and extend to a basis since it is primitive. Change the second basis element so that the off-diagonal entry \(b\) satisfies \(|b|^2\le a^2/2\). Minimality of \(a\) gives \(1=ac-|b|^2\ge a^2/2\), hence \(a=1\). Orthogonalization gives the identity form. The change of basis can have determinant one by a unitary adjustment. Thus every such \(H\) is \(gg^*\). Its trace is even exactly when the matrix mod \(1+i\) has an even number of nonzero entries, so it lies in the specified subgroup. The projective stabilizer of \(I\) has order four (the special unitary group before projectivization has order eight). The hyperbolic lattice point theorem gives ball volume divided by covolume to leading order. The ball at our cosine threshold has volume \(\pi(2T\sqrt{T^2-1}-2\operatorname{arcosh} T)\); the subgroup covolume is \(L(2,\chi_{-4})\), by Humbert's covolume formula. Keeping the factor of two between the cosine threshold and the exponential distance parameter is necessary. Direct integer enumeration gives \(7{,}202{,}881\) for \(T=2048\), with ratio \(1.71730065\) to \(T^2\); the constant is \(1.71490757\).

Sources relevant to this group interpretation are [Yasaki, hyperbolic tessellations and Hermitian forms](https://math-sites.uncg.edu/sites/yasaki/publications/bianchipolytope.pdf), [Cherubini–Katsivelos, local average in the hyperbolic sphere problem](https://arxiv.org/abs/2503.20455), and [Humbert's covolume formula as recalled by Ruth Kellerhals](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/86B0CEF17F5E3146F719DE1022EA61B5/S0008414X20000036a.pdf/ideal_uniform_polyhedra_in_mathbbhn_and_covolumes_of_higher_dimensional_modular_groups.pdf). A fixed determinant count averaged in the time coordinate does not imply the single-time criterion.

## A simultaneous congruence sum

For \(m\ge0\) write \(r_2(m)=\#\{(x,y):x^2+y^2=m\}\), with \(r_2(m)=0\) when \(m<0\). The substitution \(u=t-z\) gives exactly
\[
 C_t(J)=\sum_{u=0}^{2t}\sum_{d=0}^J r_2(u(2t-u)-d).
\]
For small moduli in the divisor identity \(r_2(m)=4\sum_{a\mid m}\chi_{-4}(a)\) (\(m>0\)), one encounters
\[
 B_a=\sum_{u=0}^{2t}\sum_{d=0}^J 1_{d\equiv u(2t-u)\ (a)} .
\]
The nonzero frequencies in its exact expansion are
\[
 B_a-\frac{(2t+1)(J+1)}a
 =\frac1a\sum_{1\le h<a}
 \left(\sum_{d=0}^J e(-hd/a)\right)e(ht^2/a)
 \sum_{z=-t}^t e(-h z^2/a).
\]
Since the spatial and time parameters are linked by a square, the complete Gauss factor and the external phase merge into \(\sum_z e_a(h(t-z)(t+z))\). The common interval Dirichlet kernel in \(h\), along with the remaining sum in \(a\), must retain its sign. For a full application of the divisor identity one must subtract contributions with \(u(2t-u)-d\le0\) and handle complementary divisor blocks; \(B_a\) is an individual congruence sum and does not replace those steps.
