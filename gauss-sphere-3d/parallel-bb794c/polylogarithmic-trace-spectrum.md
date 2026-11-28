# A polylogarithmic upper cutoff for the long-time reconstruction

Let $R$ grow, $h$ be any integer in $[R^2,(R+1)^2]$, $A=R^M$ and $T=(\log R)^5$. The chordal trace test of the arithmetic team, combined with a quantitative choice of smoothness, has a real spectral cutoff
$$
                         0\le \rho\le (\log R)^{10}.
$$
More precisely, for each fixed $B>0$ one can choose a fixed $M=M(B)$ for which the whole nonconstant spectral sum restricted to these real parameters, together with any nonconstant complementary or threshold terms of the same test, recovers $r_3(h)$ with absolute error $O_B(R^{-B})$. The constant projection is zero, pair by pair. The result is uniform in $h$ and uses no GRH. The spectral coefficients and the time-polynomial Hecke arguments depend on $A$; large powers of $A$ are present before cancellation. This is an approximation to the entire count, including its main term.

## Gevrey tests with the two moments

Use an integral-one $W$ supported inside $(1,2)$ and an annular seed $\phi$ supported inside $(b,c)\subset(0,\infty)$, both of Gevrey order two. Here this means bounds $\|f^{(j)}\|_\infty\le C^{j+1}(j!)^2$. The ordinary bump $\exp(-1/(1-x^2))$ on $|x|<1$, zero elsewhere, and its affine images suffice. These derivative bounds follow from the Cauchy estimate in complex discs of radii proportional to the real distance to the endpoints and optimization of $d^{-j}\exp(-c/d)$. Require
$$
                 \int\phi(u)\,du/u=1,\qquad \int u^2\phi(u)\,du=0 .
$$
Two distinct positive dilates of the same positive bump give a nonsingular linear system: the first moment is unchanged under dilation of its argument while the second scales as the cube of the dilation length. Put $F(z)=\sum_{n\ge1}\phi(nz)/n$ for $z>0$, and $P(z)=2F(z)-F(2z)$. Then $P(0)=1$, $P$ is compactly supported, flat to positive derivative orders at 0, and $\int z^2 P(z)\,dz=2\zeta^{(2)}(4)\int u^2\phi(u)\,du=0$ on the positive half-line.

The even extension of $P$ has Gevrey order at most four. To prove this without treating harmonic dilations as a band-limited function, differentiate $m\ge1$ times, set $g_m(u)=u^{m-1}\phi^{(m)}(u)$, and note $\int g_m=0$ by integration by parts. Then
$$
              z^m F^{(m)}(z)=z\sum_{n\in\mathbb Z} g_m(nz).
$$
Poisson summation and $m+2$ integrations by parts bound the right side by $C^{m+1} z^{m+2}\|g_m^{(m+2)}\|_1$ on the fixed support range. The Leibniz formula gives $\|g_m^{(m+2)}\|_1\le C^{m+1}((2m+2)!)^2\le C_1^{m+1}(m!)^4$: the $j$ derivatives falling on the polynomial cost at most $C^m m^j$, absorbed when the remaining derivative factorial is compared with $(2m+2)!$. Consequently all the uniform derivative bounds hold. The value at zero follows by ordinary Riemann summation. Smoothness and flatness of the even extension follow by Poisson with any additional fixed number of integrations by parts.

## Geometry and its quantitative tails

Write $d=a^2-h$, $a\asymp A$, $s=\sqrt d\cosh w$, and $b=2\sinh(w/2)$. Before the outer $W(a/A)/(AZ_A)$ the test is
$$
               k=\frac a{\sqrt d}\frac{b}{\sinh w}P(Tb).
$$
Since $\sinh w\,dw=b\,db$, its volume integral $\int \sqrt{s^2-d}\,k\,ds$
equals $a\sqrt d\,T^{-3}\int z^2P(z)\,dz=0$ exactly. At the only central integer time $s=a$, the test equals $1+O(h/A^2)+O_N((T\sqrt h/A)^N)$, uniformly. Its other integer times have $s=a+j$, $1\le j\ll A/T^2$.

For each such $j$, spatial Poisson in classes modulo $2j$ uses $y=v/\sqrt{Aj}$ and $a/A=(|y|^2-h/(Aj)-j/A)/2$. On the support this belongs to a fixed compact subset of $(1,2)$. The amplitude as a function of $y$ has Gevrey-four constants independent of the indices after removing the displayed normalization. Indeed $b/\sinh w=(1+b^2/4)^{-1/2}$, and $Tb$ is $T\sqrt{2j/A}$ times the square root of an analytic function bounded above and away from zero, with uniform holomorphic bounds on a fixed neighborhood of this compact annulus. This follows by rationalizing $(a+j)/\sqrt{a^2-h}-1$; $h/(Aj)=o(1)$ and $j/A\ll1$. The prefactor $T\sqrt{2j/A}$ is bounded on all contributing $j$. Composition with a function having uniform analytic bounds preserves a derivative budget $C^{m+1}(m!)^4$ by the ordinary chain rule. The compact support is supplied by $W$.

The nonzero spatial dual frequencies therefore give an error bounded by a fixed polynomial in $A,R$ times $\exp(-cT^{1/4})$. In fact their normalized sizes are $\sqrt{A/j}\,|\ell|/2\gg T|\ell|$. Fourier transforming in a coordinate of maximal frequency, $m$ integrations by parts cost $(C/|\xi|)^m(m!)^4$; taking $m$ proportional to $|\xi|^{1/4}$ gives the stated exponential also after summing $\ell\ne0$. The number of residue classes and the volume of the shell incur only fixed polynomial factors. At our choice of $T$ the exponential beats every fixed power of $R$.

The spatial zero frequency can be checked per $h$. With $D_{2j}(h)$ as in [the variable-shift Euler factors](uniform-odd-filter-cubic-trace.md), its radial integrand is $abP(Tb)$. Set $b_0=(2j/a)^{1/2}$. On $j\ge1$, $b/b_0-1$ and its first logarithmic $j$ derivative are $O(h/(aj)+h/a^2)$. Thus the supremum and total variation cost of the difference $abP(Tb)-ab_0P(Tb_0)$ on $1\le j\ll A/T^2$ is $O(h/\sqrt A)$, by summation on doubling intervals. Summation against $D_{2j}(h)-\bar D_h$ costs $O_\epsilon((Ah)^\epsilon h/\sqrt A)$ by its partial-sum bound. For $0<j<1$ the absolute integral of the difference has the same bound, using $|\sqrt{j+e}-\sqrt j|\ll e/\sqrt j$, $e\ll h/a$. The full continuous integral of the true radial integrand on $s\ge\sqrt d$ vanishes exactly; the missing segment $\sqrt d\le s<a$ costs $O(h^{3/2}/A)$. The continuous $b_0$ integrand has zero integral as well by the moment condition. Finally the filtered Euler factorization gives for the leading $b_0$ *discrete* sum the bound
$$
       O_{D,\epsilon}\big(\sqrt A\,(h/(A/T^2))^{D-1/2}(Ah)^\epsilon\big)
$$
on moving its Mellin line to $-D$, since its residue at 1 is zero. These arguments are for the normalized outer $a$ average. The zero mode after spatial Poisson contains an integral in $a$, whereas the constant kernel vanishes for every $a$. Hence there is no cost of discretizing a large mass. The central mass and all listed errors are $O_B(R^{-B})$ after subtracting $r_3(h)$ if $M$ is sufficiently large, $\epsilon$ sufficiently small for this fixed $M,B$, and $D$ sufficiently large.

## Upper cutoff and the remaining difficulty

On changing from $w$ to $t=Tw$, the compactly supported odd integrand in the radial sine transform is, up to polynomial prefactors, $2T\sinh(t/(2T))P(2T\sinh(t/(2T)))$. It has uniform Gevrey-four bounds in $t$ for $T\ge2$ and a fixed compact support. Its sine transform decays as $\exp[-c(|\rho|/T)^{1/4}]$. The geometric support, determinant multiplicity, and spectral masses in the [quadratic trace expansion](quadratic-time-anchor.md) grow at most by fixed powers of $A,R,1+|\rho|$. For example after the scalar lift there are $O(U^2)$ classical source forms of parameter at most $U$ by Weyl's law; Hecke coefficients, the normalized basepoint spectral weights, and the corresponding explicit continuous divisor factors have polynomial bounds. These suffice for the discarded tail because at $\rho=(\log R)^{10}$ the exponential is $\exp[-c(\log R)^{5/4}]$. Retain any exceptional terms for which the real-parameter argument is inapplicable. This proves the stated upper cutoff, including uniformity in the short shell.

The high spectral compression incurs an arithmetic cost. The arguments $a^2-h$ reach size $R^{2M}$ and the spherical transform is multiplied by determinant-packet mass. Its coefficient before summing the $A$ individual Hecke values can be of size $T^{-3}$ at $\rho\asymp T$, up to the spectral normalizations. Moreover this test has identically zero volume and recovers the entire $r_3(h)$, so its nonconstant spectra must produce the volume main term after summation over $h$. The cutoff alone supplies no saving on the summed sharp sphere discrepancy.

## Reducing the logarithmic exponent

More generally fix any $\delta>0$ small, set $\sigma=1+\delta$, and choose Gevrey-$\sigma$ seeds. Affine images of $\exp(-(1-x^2)^{-1/\delta})$ on $(-1,1)$ suffice: in a complex disc of radius $c_\delta(1-|x|)$ choose the positive real branch and use $\operatorname{Re}(1-z^2)^{-1/\delta}\gg_\delta(1-|x|)^{-1/\delta}$, then optimize the Cauchy bound. The preceding Poisson proof for the radial derivatives now gives Gevrey order $2\sigma$. In the spatial Poisson step one can retain the better order $\sigma$ itself. At any real point of the scaled spatial annulus write $z_0=Tb>0$. Fixed normalized analytic bounds for $Tb/z_0$ hold on a complex neighborhood of that point of uniformly positive radius, by the same rationalization. Inside $P(Tb)=2\sum_{n\,\mathrm{odd}}\phi(nTb)/n$, only $n z_0\in[b,c]$ can have any nonzero derivative there. Each $nTb$ then has uniform analytic bounds in this neighborhood; summing the resulting Gevrey-$\sigma$ derivative bounds costs only $\sum_{b\le nz_0\le c}1/n=O_{b,c}(1)$. The fixed $W$ also has order $\sigma$. Consequently the spatial and radial tails have exponential factors $\exp(-cT^{1/\sigma})$ and $\exp(-c(U/T)^{1/(2\sigma)})$ respectively, up to fixed polynomial losses. Taking
$$
      T=(\log R)^{\sigma+\delta},\qquad
      U=T(\log R)^{2\sigma+\delta}
        =(\log R)^{3+5\delta}
$$
beats these losses to arbitrary fixed power. In particular, for **each** fixed $\alpha>0$ the upper cutoff may be taken to be $(\log R)^{3+\alpha}$ in the per-$h$ assertion with an $\alpha$-dependent fixed test. This sharper conclusion concerns the upper cutoff only and retains the same polynomial arithmetic cost in $A$.

A direct polynomial bound for the spectral tail needs no uniform bound for individual theta-lift coefficients. Give a smooth nonnegative radial bump of radius $c/(U+1)$ unit mass and convolve it with its adjoint. Its real spherical multiplier is nonnegative everywhere and bounded below by a fixed positive constant on $|\rho|\le U$, since $\sin(\rho w)/(\rho\sinh w)$ is positive and bounded below throughout the original support when $c$ is small. The convolution has supremum $O((1+U)^3)$ and support in distance at most one. The diagonal pretrace at a packet point $P=H/\sqrt d$ bounds its local spectral measure up to $U$ by this supremum times the number of group elements moving it distance at most one. A reduced binary Gaussian form has top entry $a_0\ll\sqrt d$, off-diagonal $|b_0|\ll a_0$ and last entry $(d+|b_0|^2)/a_0\ll 1+d$; passing to the fixed finite-index group requires finitely many fixed coset representatives. Thus there are polynomially many classes and $\|P\|,\|P^{-1}\|\ll 1+\sqrt d$. For any such group element $\gamma$, $P^{-1/2}\gamma P^{1/2}$ has bounded operator norm, so $\gamma$ has Gaussian integer entries of size $O(1+\sqrt d)$. This makes the count polynomial in $d$. Cauchy--Schwarz applied to the cross spectral measure at $P$ and the fixed basepoint proves the requisite polynomial bound simultaneously for all discrete and continuous components. The stated Gevrey tail absorbs it even after summation over $a$.
