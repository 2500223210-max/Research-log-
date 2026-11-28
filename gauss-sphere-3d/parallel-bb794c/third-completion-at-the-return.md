# Joint completion of the returned determinant and its rational denominator

In the large returned stationary range of the geometric team's second denominator Kuznetsov, write
\[
 Z=\sqrt{ND},\quad P=\sqrt Z,\quad A=t\sqrt{N/D},\quad
 q\asymp Q,\quad 0<|k|\asymp V=QK/A,\quad B=QZ/N .
\]
Here \(m=4n\in\mathbb N,\ n\asymp N\), \(u\asymp D\ll t\) is the smooth or sharply localized physical determinant endpoint, \(s_0=t+O(1)\) the original physical trace variable, and \(K\) the original smooth real Bianchi spectral scale. Suppose \(Z\gg Kt^{c\eta},\ 1/4\le N\ll D,\ K\ge t^{c\eta}\). Work on a smooth rational denominator dyad, with the two parity classes treated separately, and with the signed \(m\)-sum retained. The finite arithmetic contribution is
\[
 \ll t^{O(\eta)+\epsilon}\ K P\sqrt Q\ \min(1,\sqrt D/N).          \tag{1}
\]
The first alternative is the geometric team's fixed-modulus bound. The second uses Poisson summation in the integer \(m\), exact reciprocity, and completion in \(q\). The integer parameter \(k\) can vary on its entire dyad; the argument does not require primality or a fixed \(k\). It also applies when \(N\) is bounded, though then the first estimate is stronger. Higher Mellin or holomorphic spectrum is not introduced in this third completion.

## Fixing the physical and spectral signs

Set \(w=\operatorname{arcosh}(a/\sqrt m)\), so \(a=\sqrt m\cosh w\). All the stationary terms in question arise from the positive returned point packet; the physical factor \(\sqrt{a^2-m}/\sinh w=\sqrt m\) has already been canceled against the usual determinant normalization. Its \(a\)-measure becomes \(\sqrt m\sinh w\,dw\asymp A\,dw\) on a smooth window \(|w-\ell|\ll1\), \(\ell=\operatorname{arcosh}(s_0/\sqrt u)\). This exact choice of carrier is harmless: changing \(\log(2s_0/\sqrt u)\) to \(\ell\) transfers a function of \(\rho\) of bounded derivatives to the symbol, since \(KD/t^2\ll1\). At fixed \(s_0,u\) this function is independent of the dual variables. Reflecting the physical Fourier sign allows the carrier \(\rho(\ell-w)\); reversing the other exponential changes signs as below, without other arithmetic effects. The branch localized at \(-\ell\) is treated by reflecting \(w\). Cutoffs may be smooth dyads in \(m/N,k/V,q/Q,\rho/K,\tau/Z\).

Before integrating the Mellin variable \(\tau\), the logarithmic gamma phase (in radians) is
\[
 \Phi_0=\tau\log(\pi^2 m u)
 -\sum_{\pm}(\tau\pm\rho/2)\log(|\tau\pm\rho/2|/e)
 +\rho(\ell-w)-2\pi(k/q)\sqrt m\cosh w.                           \tag{2}
\]
Here the coefficient of \(m u\) is precisely \(\pi^2\), from the two real gamma factors of conductor four; equivalently the coefficient of \(n u\) in half-lattice normalization is \(4\pi^2\). All Stirling corrections are smooth symbols on \(|\tau|\asymp Z\gg K\), with remainders to arbitrary order. The Mellin amplitude apart from the \(1/m\) has size \(O(1)\) and all fixed scaled derivatives bounded. Indeed the gamma-pair modulus before the endpoint denominator is \(\asymp Z\) on a small left line, the denominator is \(\asymp Z\), and powers \((Z^2/(mu))^B\) on a fixed left line have bounded derivatives here. The inverse point factor \(1/\rho\) and its inverse-transform density have already canceled. The same check follows by undoing the single \(\tau\)-saddle of size \(P=\sqrt Z\) from the previous weight \(P/N\). The sum carries its actual smooth coefficient as a function of \(m\); no absolute values were taken index by index.

For the \(\tau,\rho\) critical equations at fixed \(w,m\), put \(\sigma=\operatorname{sgn}(\tau)\). Both gamma coordinates have sign \(\sigma\). The two equations state
\[
 |\tau+\rho/2|=\pi\sqrt{mu}\,e^{\ell-w},\qquad
 |\tau-\rho/2|=\pi\sqrt{mu}\,e^{-\ell+w}.
\]
Their stationary value in the first three terms of (2) is \(2\tau=2\pi\sigma\sqrt{mu}\cosh(\ell-w)\). Include the last term and set the \(w\) derivative to zero. Because \(|k|s_0/(qu)\asymp K/Z\ll1\), the stationary value is
\[
 2\pi\sigma\sqrt{m H(q)},\qquad
 H(q)=u-2\sigma s_0 k/q+k^2/q^2\asymp D .                         \tag{3}
\]
For example, the remaining hyperbolic combination is proportional to
\((\sqrt u\cosh\ell-\sigma k/q)\cosh w-\sqrt u\sinh\ell\,\sinh w\).
The first coefficient exceeds the second and their squared difference is \(H(q)\). This evaluates the critical *value*, regardless of the order used to prove uniform stationary phase. The exact \(k^2/q^2\) term is essential.

## Determinant Poisson summation and joint stationary integration

At odd \(q\), expand \(S(-m,-\bar4k^2;q)\) and Poisson sum in the integer \(m\). The contribution at \(b\in\mathbb Z,\ (b,q)=1\) has arithmetic weight \(e_q(-k^2\overline{4b})\), with the external \(\chi_{-4}(q)\), and its real phase is (2) minus \(2\pi bm/q\). There is no extra \(q\) or \(q^{-1}\) in this step: expansion in additive units gives Poisson at all labels \(b\) in their unit residue classes. At \(4\mid q,\ k=2k_0\) the corresponding coefficient is \(\chi_{-4}(b)e_q(-k_0^2\bar b)\). The exterior \(q^{-2}\) is the one already present after the first physical completion. The vanishing even classes are omitted.

The real \(m\) derivative first restricts \(|b|\asymp B\) on the contributing joint support; in \(\log m\) it is \(\tau-\pi(k/q)\sqrt m\cosh w-2\pi bm/q\), with the middle term \(O(K)\). For \(|b|/B\) sufficiently large or small relative to the stationary intervals this gives arbitrarily many inverse powers of \(Z+|b|N/Q\). In particular \(b=0\) is absent. The full joint stationary equations using (3) now give
\[
 \operatorname{sgn}b=\sigma,\qquad m=q^2H(q)/(4b^2),\qquad
 \Phi_{\rm crit}= 2\pi\,q H(q)/(4b).                              \tag{4}
\]

For precision, obtain uniform stationary expansions in the following order. In \(w,\rho/K\) at fixed \(m,\tau\) the normalized phase Hessian divided by \(K\) has off-diagonal \(-1\), \(ww\)-entry \(O(1)\), and \(\rho/K,\rho/K\)-entry \(O(K/Z)\). All higher derivatives on these scales are bounded after division by \(K\); the location is inside a fixed compact window in \(w-\ell,\rho/K\). On separated nonstationary patches one can integrate by parts, and on a finite enlarged stationary cover use parameter-dependent stationary phase. The compact normalized parameters \(m/(4N),q/Q,k/V,\tau/Z\) enter the \(w,\rho\)-dependent part with uniformly bounded derivatives after the division by \(K\); any terms of size \(Z\) independent of this pair are kept in the second phase. This integral costs \(K^{-1}\) in the scaled pair.

Write \(z=\tau/Z,\ p=\log(m/(4N))\) in the remaining two integrals. The Hessian divided by \(Z\) at a critical point is
\[
 \begin{pmatrix}
 -2 Z/\tau+O(K/Z) &1+O(K/Z)\\
 1+O(K/Z)&-\tau/Z+O(K/Z)
 \end{pmatrix}.
\]
The correction from the first pair is \(O(K/Z)\) on every entry by its inverse Hessian and the \(O(K)\) mixed derivatives. The determinant is \(1+O(K/Z)\), bounded away from zero, including at either sign of \(\tau\). The \(\log m\) second derivative uses its first-derivative critical equation from above. Fixed scaled derivatives of order at least two are bounded. Linear first-derivative constants from logarithms of the large scales combine into a bounded number since \(Z^2=ND\); for \(w,\rho\) use \(\ell-w\) as above. There is a unique possible full critical point on each choice of signs by (3)--(4) and the equations preceding (3). Smooth zero extensions on slightly enlarged compact covers give the same bounds if the stationary point approaches a cutoff. A second stationary integration costs \(Z^{-1}\). The measures before these normalized integrations contribute \(A K Z N\), and the initial Mellin amplitude has size \(1/N\). Consequently the whole real integral, including both return integrations and the new determinant Fourier integral, is \(A\,e(qH(q)/(4b))\) times a smooth bounded symbol on the normalized \(q/Q,b/B,k/V\) scales. Increasing both expansion orders gives arbitrary inverse powers of \(t\), including after any fixed number of those parameter derivatives. The real kernel itself can therefore be completed in \(q\).

## Completing the denominator

For signed \(b\) odd or even as allowed, expand the phase in (4) as
\[
                 \frac{q u}{4b}-\frac{\sigma s_0 k}{2b}
                         +\frac{k^2}{4bq}.
\]
The middle term is constant throughout the denominator summation. In the odd \(q\) case, the exact modular identity
\(\overline{4b}/q+\bar q/(4b)\equiv1/(4bq)\pmod1\) changes the combination with the completed coefficient to \(+k^2\bar q/(4b)\). The numerator of the linear term may be replaced by its nearest integer \(U\) with a bounded smooth symbol, since \(Q/B=N/Z\ll1\). Completion modulo \(4|b|\), including the fixed \(\chi_{-4}(q)\), now costs
\[
              O_\epsilon(t^\epsilon\sqrt B\,(b,k^2)^{1/2}).          \tag{5}
\]
Represent the character modulo four as a finite additive Fourier series and apply the ordinary Weil bound at each Poisson label. The common gcd of the two resultant indices and modulus is bounded by \((4b,k^2)\). Since \(Q\ll B\), the normalized Fourier weights for a length-\(Q\) test have bounded summed absolute value. For \(q=4q_0,\ k=2k_0\), \(b\) is odd. Reciprocity combines the quadratic inverse with the last real term as \(+k_0^2\bar 4\,\bar q_0/b\), and the linear term is \(Uq_0/b\). This obeys (5) with \(k_0\) in place of \(k\). These conventions also work when \(b<0\), by conjugation. For fixed \(k\ne0\), summing \((|b|,k^2)^{1/2}\) over the dyad costs \(O_\epsilon(Bt^\epsilon)\), by splitting over divisors \(h\mid k^2,\ h\ll B\) and bounding \(B/h+1\ll B/h\) there.

Restore \(A/Q^2\) and sum over the \(O(V)\) signed labels \(k\). Equations (4)--(5) give
\[
            \frac{A}{Q^2}V B^{3/2}
               =K B^{3/2}/Q
               = K P\sqrt Q\,\frac{\sqrt D}{N}.
\]
This proves (1). The technique saves a power precisely for returned indices \(N>\sqrt D\); in particular it saves \(t^{1/18}\) at \(D=t,\ K=t^{4/9},\ N=t^{5/9}\). It estimates every nonzero \(k\), including the first positive and negative labels at that point.

## Range consequence

Intersect the increasing estimate (1) and the decreasing second-Kuznetsov bound \(\sqrt A P K^{3/2}/\sqrt{NQ}\) when \(Q\ll A\). The common upper bound for their minimum is
\[
 t^{1/4}K^{5/4}(ND)^{1/8}\min(1,D^{1/4}N^{-1/2})
       \ \le\ t^{1/4}K^{5/4}D^{3/16}.
\]
The last expression is attained by these majorants at \(N=\sqrt D\). It is \(O(t)\) for \(D\ll t,\ K\le t^{9/20}\). For \(N\le N_*=K^8D/t^4\) the upstream sparse fourth-moment cutoff satisfies \(C_0\ll A\) provided \(K^{11}\le t^5\), which includes \(9/20\). The low-index geometric and large-index scalar branches of that large-\(ND\) argument retain their other inequalities there. The low-\(ND\) denominator method also retains \(N_c=K^5/t^2\le K^{2/3}\), \(C_0\ll A_\pm\), \(K^2/t\ll t^{-c}\), \(t^{1/4}K^{3/2}\ll t\) in this range. Thus with those independently formulated upstream results, the smooth real cuspidal **single-trace spectral subrange** extends through \(t^{9/20}\), unconditionally. The remaining spectrum is needed for the pointwise three-dimensional sphere conjecture.
