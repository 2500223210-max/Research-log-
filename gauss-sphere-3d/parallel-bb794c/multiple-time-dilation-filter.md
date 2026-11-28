# Many integer traces and an exact dilation filter for their local densities

Fix \(A\gg h\), put \(d=a^2-h,\ a\asymp A,\ T>1,\ V=A/T^2\), and let \(W(a/A)/(AZ_A)\) give the same compact smooth average as for the [long trace](superquadratic-trace-anchor.md). We give the calculation first for fixed \(h\), then specify which costs are uniform. Write \(v=s-a\), where \(s=\sqrt d\cosh w\). A radial test can be taken as
\[
         k(w)=(1+v/(2a))^{-1/2}\Phi_h(T\sqrt{v_+/a}) .
\tag{1}
\]
Here \(\Phi_h(0)=1\) and all its derivatives of positive order at zero vanish; the extension by the constant one for \(v<0\) is smooth. For \(A\gg h\), time \(s=a\) is the only integral time \(s\le a\) in the physical range; it gives the unweighted \(r_3(h)\).

At \(s=a+j,\ j\ge1\), the norm is \(m=h+2aj+j^2\). For fixed \(j,h\), summation in \(a\) is the count of \(y\in\mathbb Z^3\) with \( |y|^2\equiv h+j^2\bmod 2j\), with a smooth spatial weight at scale \(\sqrt{Aj}\). The possible \(j\) satisfy \(j\ll V\); the ratio of this spatial scale to the modulus is \(\gg T\). For fixed \(h\), three-dimensional Poisson summation in the residue classes modulo \(2j\) thus replaces the weighted count by its spatial integral times the congruence density, with total error \(O_{h,N}(A^C T^{-N})\) for any \(N\), for \(T\) a positive fixed power of \(A\). The differentiated amplitudes on the scaled spatial support are bounded independently of \(j\), since \(a=(|y|^2-h-j^2)/(2j)\asymp A\), and \(T\sqrt{j/a}\) stays bounded. For variable \(h\), the inclusion-exclusion decomposition in (3) below proves the same result after summing the \(O_\epsilon(h^\epsilon)\) total absolute coefficients: in each constituent the spatial derivative estimates hold at its effective scale \(gT\) because \(gT\sqrt{j/a}\) lies in fixed compact support. The errors have an absolute fixed polynomial prefactor in \(A,h\).

Let \(D_{p^k}(h)=p^{-2k}\#\{y\bmod p^k:|y|^2\equiv h\}\), \(D_1=1\), \(A_{p^k}=D_{p^k}-D_{p^{k-1}}\), and extend \(D_q\) multiplicatively. The shift \(j^2\) may be omitted in the local density at modulus \(2j\): for even \(j\) it is zero, while for odd \(j\) only the residue modulo two changes, and \(D_2=1\) for either parity. Since \(dm=2j\,da\), the exact continuous contribution of the positive times becomes
\[
 \frac{2\pi}{A Z_A}\int W(a/A)
 \sum_{j\ge1}D_{2j}(h)
 \sqrt{h+2aj+j^2}\,(1+j/(2a))^{-1/2}\Phi_h(T\sqrt{j/a})\,da . \tag{2}
\]

## The Dirichlet factor and the bounded radial filter

Write \(q_0=2h\). Let \(\chi\) be the quadratic symbol for \(-h\), with the primes of \(q_0\) omitted. For \(\Re s>1\),
\[
 {\cal D}_h(s)=\sum_{j\ge1} D_{2j}(h)j^{-s}
 = \zeta(s)\,\frac{L^{(q_0)}(s+1,\chi)}{\zeta^{(q_0)}(2s+2)}\,P_h(s) .
\]
Here \(P_h\) is a product of finitely many polynomials in \(p^{-s},\ p\mid q_0\), with no other denominators. Indeed at good odd \(p\) the density is \(1+\chi(p)/p\) at every positive \(k\); at bad \(p\), \(D_{p^k}\) is constant for \(k>v_p(h)+3\). To see the last assertion divide all coordinates by their common \(p\)-power until a primitive vector remains. For odd \(p\) an invertible coordinate derivative gives constant normalized lifting. For primitive 2-adic vectors and \(k\ge3\), adding \(2^{k-1}\) to the least odd coordinate pairs residues modulo \(2^k\) with opposite possible next norm bits. Half of the current classes give eight lifts, preserving the normalized density. At \(2\) the local series uses \(D_{2^{k+1}}\) instead of \(D_{2^k}\).

Choose \(\phi_0\in C_c^\infty((b,B))\) for fixed \(0<b<B\), with \(\int\phi_0(x)\,dx/x=1\), and put
\[
 \Phi(x)=\sum_{n\ge1}\phi_0(nx)/n,\qquad
 \Phi_h(x)=\frac{q_0}{\varphi(q_0)}\sum_{(n,q_0)=1}\phi_0(nx)/n
 =\frac{q_0}{\varphi(q_0)}
    \sum_{g\mid\operatorname{rad}(q_0)}\frac{\mu(g)}g\Phi(gx).       \tag{3}
\]
The sums are locally finite for \(x>0\). The first is the Riemann sum with step \(x\) of the compact smooth function \(\phi_0(t)/t\) supported away from zero. Poisson summation yields \(\Phi(0)=1,\ \Phi(x)-1=O_N(x^N)\) with the corresponding differentiated estimates of arbitrary order. By (3) the same holds for fixed \(h\) for \(\Phi_h\), and both are smooth compactly supported when extended evenly. The total absolute coefficients on the right side of (3) are \(O_\epsilon(h^\epsilon)\), though the finest individual radial scale can be \(O(hT)\). For \(\Re u>0\),
\[
        \widetilde{\Phi_h}(u)=\frac{q_0}{\varphi(q_0)}
                     \zeta^{(q_0)}(1+u)\widetilde{\phi_0}(u).
\]
Opening by \(n^2\) thus restores exactly the imprimitive square factors at the good primes; the annular seed keeps the physical profile bounded at zero despite the harmonic dilation weights.

The leading summand \(\sqrt{2aj}\Phi_h(T\sqrt{j/a})\) in (2), summed over \(j\), is
\[
 \frac{2\sqrt{2a}}{2\pi i}\frac{q_0}{\varphi(q_0)}
 \int_{(2)}(a/T^2)^{s+1/2}\widetilde{\phi_0}(2s+1)\,
 \zeta(s)L^{(q_0)}(s+1,\chi)P_h(s)\,ds .
\]
In particular the denominator that would have poles at \(s=-3/4+i\gamma/2\) on RH has cancelled exactly. No zero-free estimate is necessary here. The character is nonprincipal because its primitive discriminant is negative. Moving the contour to \(\Re s=-B_1\) leaves only the usual integral with the mean \(\bar D_h=\operatorname{res}_{s=1}{\cal D}_h(s)\) replacing \(D_{2j}(h)\), and an error \(O_{B_1}(\sqrt a V^{1/2-B_1} h^{C_{B_1}})\). Such a bound follows directly from the functional equations and the fixed-prime polynomials; \(V\) can be taken an arbitrarily large power of \(h\).

For the exact radicand in (2), expand as
\[
 \sqrt{2aj}+\frac{h}{2\sqrt{2aj}(1+j/(2a))}
            +O(h^2(aj)^{-3/2}).
\]
The last term over \(j\ge1\) costs \(O_\epsilon(h^{2+\epsilon}/a^{3/2})\). For the middle term one has \(\sum_{j\le Y}D_{2j}(h)=\bar D_h Y+O_\epsilon((hY)^\epsilon)\). Indeed, the normalized additive Gauss factors at prime powers have \(|A_{p^k}|\ll p^{-k/2}\) (absolute constant at 2), and at good primes just \(A_p=\chi(p)/p\) occurs. Thus the absolute Dirichlet series of the coefficients of \({\cal D}_h/\zeta\) at any fixed positive real part is \(O_\epsilon(h^\epsilon)\). Count multiples with bounded endpoint error and bound the tail of the residue series. The total variation of the smooth factor in the middle term is \(O_\epsilon(h^\epsilon)\) by (3), and ordinary partial summation costs \(O_\epsilon((ah)^\epsilon h/\sqrt a)\). For the continuous integral one may start this expansion at \(j=1\); on \(0<j<1\) the difference from the leading term is \(O(h/\sqrt{aj})\), which is integrable with the same cost. Consequently (2) equals the continuous integral obtained by replacing the positive \(j\) by real \(v>0\) at density \(\bar D_h\), with only the stated errors.

## Comparison with the basepoint volume at every prime

The parent [mass formula](kl-ramanujan-propagation.md) is
\[
 \mathfrak S(d)=L(2,\chi_4)^{-1}
 (1-2^{-v-1}\chi_4(d_0))\sum_{\ell\mid d,\ \ell\ {\rm odd}}\chi_4(\ell)/\ell,
 \quad d=2^v d_0 .
\]
Its normalized \(a\)-mean at \(d=a^2-h\) equals \(\bar D_h\). In the odd local calculation, write \(\rho_h(p^k)=\#\{x\bmod p^k:x^2=h\bmod p^k\}\), with \(\rho_h(1)=1\). For a primitive unit \(u\), the quadratic Gauss sum satisfies \(G(u;p^k)^2=\chi_4(p)^k p^k\). Opening the additive definition of \(A_{p^k}\) and the one remaining Gauss sum, then using the Ramanujan formula, gives
\[
 A_{p^k}(h)=\frac{\chi_4(p)^k}{p^k}
                 [\rho_h(p^k)-\rho_h(p^{k-1})].
\]
Therefore \(1+\sum_{k\ge1}A_{p^k}(h)/p^k\) is
\((1-\chi_4(p)/p^2)\sum_{k\ge0}\rho_h(p^k)\chi_4(p)^k/p^{2k}\), exactly the density from the \(a\)-average of the given mass, at good and bad odd primes alike.

At two, \(A_2=0\). For \(k\ge2\) and odd \(u\) one has \(G(u;2^k)^2=2i\,2^k\chi_4(u)\). The remaining twisted Ramanujan sum over \(u\) vanishes unless \(v_2(x^2-h)=k-2\), and in this last case is \(2^{k-1}i\chi_4((x^2-h)/2^{k-2})\). It follows that
\[
 A_{2^k}(h)=-\mathbb E_{x\in\mathbb Z_2}
     [\mathbf1_{v_2(x^2-h)=k-2}\chi_4((x^2-h)/2^{k-2})] .
\]
The factor in \(\bar D_h\) at two is \(1+\sum_{k\ge2}2^{1-k}A_{2^k}\), precisely the \(a\)-average of \(1-2^{-v-1}\chi_4(d_0)\). Measure-zero \(x\) with \(x^2=h\) do not affect this identity.

For each fixed \(h\) and any interval \(J\subset[A,2A]\),
\[
 \sum_{a\in J}\mathfrak S(a^2-h)=|J|\bar D_h+O_{h,\epsilon}(A^\epsilon).
\]
Indeed truncate \(\ell\) at \(4A^2\), open \(v\le\log_2(4A^2)\), and count the permitted \(a\) in residue classes modulo \(2^{v+2}\ell\), with error bounded by the number of classes. At odd \(\ell\) this costs \(\sum_{\ell\le4A^2}\rho_h(\ell)/\ell\ll_{h,\epsilon}A^\epsilon\), by the local root counts of the quadratic polynomial. The 2-adic expansion costs \(O_h(1)\), since the number of relevant classes is \(O_h(1)\) for large \(v\) and the coefficients have geometric decay. Extending the odd main term beyond \(4A^2\) costs \(O_{h,\epsilon}(A^{-1+\epsilon})\), and the dyadic tail is smaller. This gives the displayed estimate for sharp subintervals, hence also for compact weights of bounded variation.

The full radial volume \(\int\sqrt{s^2-d}\,k(w)\,ds\) is \(O_h(\sqrt A V^{3/2})\) with bounded variation after this normalization as \(a/A\) varies in the fixed support. For its positive-\(v\) part scale by \(v=a x/T^2\) in (1); the test becomes independent of \(a\) and the positive square root has bounded scaled derivatives after factoring its size. For the short negative-\(v\) part use \(s=\sqrt d+u(a-\sqrt d)\); its entire integral is \(O_h(A^{-1})\) with the same scaled derivatives. The preceding mean estimate thus replaces \(\mathfrak S(a^2-h)\) by \(\bar D_h\) at cost \(O_{h,\epsilon}(A^{1+\epsilon}/T^3)\), including the exterior \(1/A\). In supplying the corresponding smooth integral over \(a\), bounded variation or the same scaled derivative estimates suffice for this error. The bulk positive-\(v\) part after the replacement is exactly the bulk from (2).

## A fixed-shift diagnostic

Choose \(T=A^\kappa,\ 1/3<\kappa<1/2\). For each fixed positive \(h\), the previous results leave an error \(o_h(1)\) between the entire constant-spectral contribution and the contribution of all positive integral trace displacements \(j\). Consequently the sum of the remaining nonconstant spectral terms in this test tends to \(r_3(h)\), with inherited trace normalization. In particular the difference for \(h=6\) and \(h=7\) tends to \(24\). Every bounded continuous spectral interval is \(o_h(1)\): in the bounded-parameter estimate its sine quotient is \(O(1/T)\), its \(s\)-integration has length \(O(V)\), and \(A^\epsilon\) absorbs the divisor factor. Each fixed scalar cusp form is also \(o_h(1)\): by Templier--Tsimerman its smooth fixed-shift Hecke sum has size \(O_{h,f,\epsilon}(A^{1/2+\theta+\epsilon})\), while \(A^{-1}\) times its normalized sine integration is \(O_h(T^{-3})\) with bounded symbol derivatives. Thus this fixed-shift mass difference comes from *growing* nonconstant spectral parameters. The argument does not identify how much comes from the growing continuous spectrum and how much from cusp forms. In this wide physical test the earlier short-support continuous bound has an additional possible factor \(V\), so it cannot be used to discard the former.
