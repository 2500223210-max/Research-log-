# Conjectural-order discrete RMS at integer and fixed rational radii under GRH

Let $D(s)=\#\{v\in\mathbb Z^3:|v|\le s\}-4\pi s^3/3$. Under GRH for Dirichlet $L$-functions, for every fixed rational $\tau$ and $R\ge2$,
\[
 \left(\frac1R\sum_{R\le j\le2R}
       \left|\frac{D(j+\tau)}{j+\tau}\right|^2\right)^{1/2}
 \ll_{\epsilon,\tau} R^\epsilon .
\]
It suffices to take $0\le\tau\le1$. This is a second moment along discrete radii. The argument does not yield a worst-radius bound. It uses the proved singular-series truncation and direct spacing estimate in [the base calculation](12-integer-radius-rms.md) and the finite linearization lemma in [the quadratic-sampling calculation](14-square-sampling-large-sieve.md). The truncation is applied to the coefficients on the original Fourier side, before the scalar Poisson transform.

### Original dyadic bands and a GRH residual

As in those notes, sandwich the sharp ball using spatial smoothing width $1/R$. Absorb its two radius changes $\pm1/R$ into the dyadic symbols by multiplication by $e(\pm Mv/R)$. After $O(1)$ normalized errors it is enough to bound in discrete RMS the two sums of
\[
 F_M(s)=\sum_{n\ge1}\frac{a(n)}{\sqrt n}\,W_M(\sqrt n/M)e(s\sqrt n),
 \quad a(n)=r_3(n)/\sqrt n,\quad s=j+\tau.
\]
The symbols are smooth on a common compact subinterval of $(0,\infty)$ with all seminorms bounded for $M\le R$, and decay to arbitrary powers in $M/R$ for larger $M$. The first dyadic bands are innocuous; the direct spacing estimate handles $M\le\sqrt R$. For $M\ge R$, the reverse three-dimensional Poisson formula and absolute summation over a shell of squared-width $R/M\le1$ give $O_{\epsilon,B}(R^\epsilon(1+M/R)^{-B})$. It remains to consider $\sqrt R\le M\le R$.

Set
\[
 H=R/M,\qquad Y=M^2/R,\qquad HY=M.
\]
Both parameters are at least one. Smooth truncation of the three-square singular series under GRH gives, on $n\asymp M^2$,
\[
 a(n)=\sum_{q\le2Y}w(q/Y)\sum_{a\bmod q}^{*}\gamma_{a/q}e(an/q)
       +O_\epsilon(R^\epsilon/\sqrt Y).
\]
On the right the symbol $a$ denotes a centered reduced numerator, and $q=1,a=0$ is included. The remainder contributes $O_\epsilon(R^\epsilon)$ in discrete RMS: the pair-spacing proof applies unchanged to any coefficients bounded by $R^\epsilon/(M\sqrt Y)$, giving
\[
 \ll_\epsilon R^\epsilon\frac{1+M/\sqrt R}{\sqrt Y}\ll_\epsilon R^\epsilon .
\]
No independence of the arithmetic errors is used.

### Scalar Poisson transform with an exact quadratic phase

For $t=a/q$, apply Poisson summation in the integer $n$ to the smooth compactly supported weight times $e(tn+s\sqrt n)$. With $y=\sqrt x$, its $k$th integral is exactly
\[
 I_{k,t}(s)=2\int W_M(y/M)e(sy-(k-t)y^2)\,dy.
\]
Choose fixed $0<c_1<C_1$ such that the stationary points for all $s\asymp R$ in the sampled interval and all possible symbol supports satisfy $c_1 H<k-t<C_1H$, with a fixed margin. Outside that range, after scaling $y=Mv$, the phase derivative has magnitude $\gg RM+M^2|k-t|$. Repeated integration by parts bounds the integral by $O_B(M(1+RM+M^2|k-t|)^{-B})$, uniformly in $t$. After summing $k$ and the $O(Y^2)$ original frequencies with bounded coefficients, this contribution is $O_A(R^{-A})$.

For $z=k-t\asymp H>0$, Fourier-invert $W_M(y/M)$ and evaluate the quadratic Fresnel integral. The result is
\[
 I_{k,t}(s)= e(s^2/(4z))\,B_z(s),\qquad
 B_z(s)=\sqrt2 e(-1/8) z^{-1/2}
 \int\widehat W_M(v)e\left(\frac{sv}{2Mz}+\frac{v^2}{4M^2z}\right)\,dv .
\]
The identity may also be obtained by Gaussian damping and passage to the limit under the Schwartz integral. Since $Mz\asymp R$,
\[
 |\partial_s^mB_z(s)|\ll_m H^{-1/2}R^{-m}.
\]
On a smooth enlargement of the temporal interval, Fourier inversion in $s/R$ therefore allows one to treat the $B_z$ as arbitrary coefficients of magnitude $O(H^{-1/2})$, with a common integrable majorant over the separating Fourier variable. Indeed the modulation $e(\xi s/R)$ has unit magnitude and the triangle inequality applies to the sample norm.

### The new numerator and denominator

Decompose the original $q$ dyadically, $q\asymp P\le2Y$, and separate $g=(q,4)\in\{1,2,4\}$. The new rational coefficient of $s^2$ in the stationary phase is in lowest terms:
\[
 \frac{1}{4(k-a/q)}=\frac{h}{d},\qquad
 h=q/g,\quad d=4(kq-a)/g .
\]
In fact $(q,kq-a)=1$, also at $q=1$. For fixed $g,h,d$ the old $q$ is fixed, the identity $kq-a=gd/4$ determines the centered representative $a$ uniquely, and hence also $k$. Consequently each $d\asymp N=HP$ has a numerator interval $h\asymp P$ of length $O(P)$ with bounded multiplicity modulo $d$. The bounded multiplicity follows from $P\ll N$ even for $H=1$. The original coefficient bound $|\gamma_{a/q}|\ll q^{-3/2}$ and the transformed amplitude give the combined bound
\[
 P^{-3/2}H^{-1/2}\asymp H N^{-3/2}.
\]
After the smooth temporal separation the stationary polynomial is therefore of the precise type in the finite linearization lemma, with parameters $N\asymp HP$, $B\asymp P$ and envelope $H$. For clarity the ordinary linear large sieve in that lemma proves the squared bound
\[
 \ll_\epsilon R^\epsilon H^2
 \max_{1\le D\ll N}(1+D^2/R)
   \left(P/N^2+P^2/(N^2D)\right).
\]
Using $N\asymp HP$, the four terms are bounded respectively by constants times $1/P$, $1/D$, $NH/R$, and $N/R$. Here $P\ll Y$ implies $NH/R\ll H^2Y/R=1$ by the chosen $Y=M^2/R$. All four terms are $O(1)$. This proves $\|F_M\|_R\ll_\epsilon R^\epsilon$ upon summing the finitely many dyadic blocks and absorbing logarithms.

For $\tau=b/c$ fixed, use the integer $s'=cj+b$ and the nonnegative-square majorization by all integers in a dyadic interval at scale $cR$. After cancellation of $g'=(h,c^2)$ the stationary frequency $h/(c^2d)$ has denominator comparable to $N$ and numerator interval of length $O(P)$, with constants depending only on $c$. Separate the finitely many $g'|c^2$ before applying the lemma. The smooth functions of $s/R=s'/(cR)$ extend without change to the unrestricted sample. This proves the same RMS bound for each fixed rational shift.

Finally sum the dyadic band norms and use both pointwise smoothing inequalities. This gives the stated sharp-ball estimate.
