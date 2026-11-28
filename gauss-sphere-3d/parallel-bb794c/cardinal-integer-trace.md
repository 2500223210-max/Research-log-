# An exact integer-trace test below the first temporal alias

Let $e(x)=\exp(2\pi i x)$ and use $\widehat f(\xi)=\int f(x)e(-x\xi)\,dx$. Given $0<\eta<1/8$ there is a real even Schwartz function $f$ with
$$
 f(k)=1_{k=0}\quad(k\in\mathbb Z),\qquad
 \widehat f(\xi)=1\ (|\xi|\le1/2-\eta),\qquad
 \operatorname{supp}\widehat f\subset[-1/2-\eta,1/2+\eta].
$$
Take a real even smooth nonnegative bump $b$, supported in this interval and strictly positive on $[-1/2,1/2]$, and put $\widehat f(\xi)=b(\xi)/\sum_{j\in\mathbb Z}b(\xi+j)$. The denominator is smooth, periodic and positive. Periodizing $\widehat f$ gives the constant one and taking Fourier coefficients proves the assertion. In particular $f(0)=\int f=1$. Uniform any-power decay allows a separate physical cutoff equal to one for $|s-t|<t/4$, zero for $|s-t|>t/2$. For integer $t$ the time test still selects exactly one integer; the alteration of any fixed-order polynomially weighted archimedean integral is smaller than every inverse power of $t$.

## The curved hyperbolic time phase

For $1\le d\le C t$, $|\rho|\le C_1t$ and either sign, put $a_d(s)=\operatorname{arcosh}(s/\sqrt d)$ for $s>\sqrt d$. A smooth factor $b_t(s)$ on $t/2<s<3t/2$ whose $j$-th derivative is $O_j(t^{-j})$ is allowed. Then for any fixed $\delta>0$ and any $A>0$,
$$
 \int f(s-t)b_t(s)e^{\pm i\rho a_d(s)}\,ds=O_{A,\delta}(t^{-A})
 \quad\text{if}\quad
 \frac{|\rho|}{2\pi\sqrt{t^2-d}}>1/2+\eta+\delta .                \tag{1}
$$
Include the physical cutoff just described. All derivatives of $a_d$ of order $j\ge1$ are $O_j(t^{-j})$, uniformly on this support. Write $s=t+v$, subtract the linear part $a'_d(t)v$ with $a'_d(t)=(t^2-d)^{-1/2}$ and expand the remaining exponential and amplitude to arbitrary fixed order. One precise justification is to restrict to $|v|\le t^{1/8}$ using the Schwartz tail; the nonlinear phase is $O(v^2/t)$ there. Its exponential Taylor series has remainder $O_M((v^2/t)^M)$. In each retained term take a sufficiently long ordinary Taylor polynomial of $a_d$ and $b_t$ at $t$, using the scaled derivative bounds. The integrated remainder is $O_A(t^{-A})$ by the finite Schwartz moments. Every resulting integral is a fixed derivative of $\widehat f$ at $\mp\rho/(2\pi\sqrt{t^2-d})$ and vanishes in (1). The same proof works with a bounded number of parameter derivatives and gives the ordinary expansion in derivatives of $\widehat f$ on the passband. For $|\rho|>C_1 t$ with fixed sufficiently large $C_1$, insert the compact Fourier representation of $f(s-t)$ first. For every frequency $\xi$ in its support the combined $s$-phase $\pm\rho a_d(s)+2\pi\xi(s-t)$ has derivative of magnitude $\gg |\rho|/t$ on the enlarged support. Integration by parts on the scale $t$ gives $O_N(t(1+|\rho|)^{-N})$ uniformly. Together the two arguments produce arbitrary-power decay throughout the stopband. This argument also works with $\operatorname{asinh}(s/\sqrt d)$ on replacing $t^2-d$ by $t^2+d$.

## Application to the two signs of the functional equation

In the cusp-form [two-channel weight-one transform](two-sign-packet-functional-equation.md), the transition is at $\rho=2r$ and the large-gamma carrier has phase
$$
 2r\big(1+\log(2\pi t\sqrt n/r)\big).
$$
Here $n$ is the positive magnitude of the dual quadratic index. A dual hyperbolic distance $u$ displaces the stationary value to $r=2\pi t\sqrt n\exp(\pm u)$. These stationary values refer to the leading edge phase in the dyads where the remaining Mellin variable stays bounded; they do not by themselves estimate the whole sharp $d$ transform. For a **zero-distance** orbit one thus obtains time frequency $2\sqrt n\,(1+O(1/t))$. In the dual of the original integral Lorentz lattice, the coordinates are half-integral and $n\in\tfrac14\mathbb Z$. Every $n>0$ consequently has $2\sqrt n\ge1$, outside the cardinal passband by a fixed margin. The potential zero-distance saddles in a fixed compact $r/t$ range all disappear individually. This cancellation precedes any use of Cauchy on the spectral resolution. An arbitrary compactly supported time bump with only $f(0)=1$ has no such Fourier support and can exhibit large sampling aliases in this calculation.

In the point channel, write $\cosh u=s'/\sqrt n$ for its dual trace height. Only the decreasing branch of the leading phase can survive. Its time frequency is
$$
  2\sqrt n e^{-u}=2(s'-\sqrt{(s')^2-n}).
$$
For $s'\ge1/2$ the cutoff at $c=1/2+\eta+\delta<1$ forces $n\le c s'-c^2/4$ up to the transition errors in the leading stationary value. This identifies the residual small determinant-to-trace region. As always, the coupled spacelike channel and the continuous spectrum must also be dealt with in a full use of this functional equation. For integer $t$ and $2s'\in\mathbb Z$, the corresponding phase at stationarity reduces modulo one to the usual square-root spatial wave. The cardinal test supplies an exact single-trace normalization and excludes the specified stationary branches; it does not supply the missing signed sum over the remaining radial frequencies.
