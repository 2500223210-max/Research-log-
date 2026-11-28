# The continuous spectrum of the Gaussian Hermitian thin-determinant count

For the notation and the equivalence to the pointwise sphere bound see `thin-determinant-criterion.md`. Put \(\chi=\chi_{-4}\), \(\pi_2=1+i\), \(o=I\), and \(P_d(f)=\sum_{[H]}f(H/\sqrt d)/|\Gamma_H|\) for the positive even-trace determinant-\(d\) Hermitian packet in that note. Write \(d=2^v u\), \(u\) odd. All the estimates below are unconditional.

## An exact pair of Eisenstein packet transforms

Use the unscaled height \(y\), and \(E_\infty(z,w)=\sum_{\Gamma_\infty\backslash\Gamma^+}y(\gamma z)^w\). For the other cusp, represented by 1, use the height after applying \(g=\left(\begin{smallmatrix}0&-1\\1&-1\end{smallmatrix}\right)\). For both conventions the stabilizer includes its order-two rotation quotient. Then
\[
 P_d(E_\infty(\cdot,w))=
 \tfrac12 d^{w/2}\frac{\zeta(w-1)}{L(w,\chi)}
 \left(1-\chi(u)2^{(1-w)(v+1)}\right)
 \sum_{a\mid u}\chi(a)a^{1-w},\qquad
 P_d(E_1(\cdot,w))=2^{1-w}P_d(E_\infty(\cdot,w)).
 \tag{1}
\]
In particular \(E_\infty(o,w)=4P_1(E_\infty)=2\zeta(w-1)(1-2^{1-w})/L(w,\chi)\), and \(E_1(o,w)=2^{1-w}E_\infty(o,w)\).

In fact the reduction of \(\Gamma^+\) on \(\mathbf P^1(\mathbf F_2)\) has orbits \(\{0,\infty\}\) and \(\{1\}\); the full Picard group is transitive on rational cusps by Gaussian Bezout. Write the lower diagonal entry of \(H\) as \(a\), its upper-right entry as \(b\). At infinity the height is \(\sqrt d/a\). For \(\Re w>2\), unfold the packet against the stabilizer of infinity by the orbit-stabilizer formula. Translation by \(\lambda\in\pi_2\mathbb Z[i]\) changes \(b\) by \(a\lambda\); the residual rotation acts by sign. Summing reciprocal stabilizers of its orbits gives half the original cardinality, including fixed points. The other diagonal entry is \((d+|b|^2)/a\), so its parity condition is \(|b|^2\equiv a^2-d\pmod{2a}\). In the other cusp the lower diagonal entry after applying \(g\) equals the old trace minus \(2\Re b\), and is therefore even. This single condition is equivalent to the original restriction. Its translation lattice after conjugation is the full Gaussian ring, and the rotation quotient still has order two.

Writing \(N_a(d)=\#\{b\bmod a\pi_2:\ |b|^2\equiv a^2-d\pmod{2a}\}\) and \(\rho_a(-d)=\#\{b\bmod a:\ |b|^2\equiv-d\pmod a\}\), the first and second unfolded series are, respectively,
\[
 \tfrac12 d^{w/2}\sum_{a\ge1}a^{-w}N_a(d),\qquad
 \tfrac12 d^{w/2}\sum_{2\mid a}a^{-w}\rho_a(-d).
\]
CRT on Gaussian residues gives the ordinary odd-prime norm counts. For odd \(p\) their series is
\[
 \sum_{k\ge0}\rho_{p^k}(-d)p^{-kw}
 =\frac{1-\chi(p)p^{-w}}{1-p^{1-w}}
 \sum_{j=0}^{v_p(d)}\chi(p)^j p^{j(1-w)} .
\]
For split primes, use the norm as \(XY\), grouping according to \(v_p(X)\). For inert primes the valuation of a norm is even, the unit norm map is surjective and every unit class has \(p^{k-1}(p+1)\) preimages (norm surjectivity mod \(p\) and nonsingular lifting). These give the displayed series including all powers dividing \(d\).

At 2 the count is 1 for \(k=0\), then
\[
 N_{2^k}(d)=
 \begin{cases}2^k&k\le v,\\ 2^{k+1}1_{u\equiv3\pmod4}&k>v.\end{cases}
\]
For \(k\ge1\) count \(b\bmod\pi_2^{2k+1}\) with norm \(-d\bmod 2^{k+1}\). For \(k<v\) the class must be divisible by \(\pi_2^{k+1}\). For \(k=v\) its exact valuation is \(v\). For \(k>v\) divide out \(\pi_2^v\); odd Gaussian norms modulo \(2^j\) are precisely the units that equal 1 mod 4, with equal fibers. For \(j\ge3\) surjectivity follows because every residue 1 mod 8 is an odd square, while a residue 5 mod 8 differs from an odd square by 4. Squaring onto the classes 1 mod 8 follows by successive binary lifting. Under CRT for \(a=2^k a'\) odd \(a'\), the 2-part condition is the same as above, except for \(k=0\) where parity always prescribes a single residue. In addition \(\rho_{2^k}(-d)=2N_{2^{k-1}}(d)\) for \(k\ge1\), including \(k=1\). Thus the second series is \(2^{1-w}\) times the first. With \(z=2^{1-w}\), the first 2-series multiplied by \((1-z)\) equals \(1-\chi(u)z^{v+1}\). The odd Euler factors prove (1) on the initial half-plane, and then by meromorphic continuation. The degree-one packet consists of \(o\) with stabilizer order four as proved in the accompanying note. The numerical checks in `check-eisenstein-packet.py` verify the two coefficient identities for every \(a,d\le100\).

## Smooth exact trace extraction and continuous spectrum

Take real \(W\in C_c^\infty((-1,1))\) with \(W(0)=\int W=1\). Such a nonnegative function can be constructed by starting with a narrow central bump attaining 1 at 0, then adding a nonnegative bump away from 0 to normalize its integral. For \(t\) an integer and \(1\le J\le4t\), the radial kernel \(W(\sqrt d\cosh r-t)\) counts exactly trace \(2t\). For \(t\ge10\) its spherical transform is
\[
 h_{t,d}(\rho)=\frac{4\pi}{\rho\sqrt d}\int W(s-t)\sin\left(\rho\,\operatorname{arcosh}(s/\sqrt d)\right)ds.
 \tag{2}
\]
Indeed the H³ radial transform uses \(4\pi\sinh^2r\,dr\) and \(\sin(\rho r)/(\rho\sinh r)\). The value at zero is defined by continuity. The \(s\)-phase derivative is \((s^2-d)^{-1/2}\asymp1/t\), with controlled higher derivatives, so for \(|\rho|\ge1\) the trivial bound \(\ll d^{-1/2}|\rho|^{-1}\) gains \((1+|\rho|/t)^{-B}\) for every fixed \(B\).

For either cusp \(\mathfrak a\) the following uniform bound holds:
\[
 \left|\sum_{d\le J}\int_{\mathbb R}h_{t,d}(\rho)
 P_d(E_{\mathfrak a}(\cdot,1+i\rho))
 \overline{E_{\mathfrak a}(o,1+i\rho)}\,d\rho\right|
 \ll_{W,\varepsilon} Jt^\varepsilon.
 \tag{3}
\]
Fixed normalization of a cusp area in the Plancherel formula only changes the constant: scaling the cusp height multiplies both values of \(E\) by the same scalar \(c^{1+i\rho}\). Formula (1) shows the integrands in (3) are equal for the two unscaled cusps since \(|2^{-i\rho}|=1\). This proves the entire continuous spectrum in the permitted error, uniformly in the sharp determinant cutoff. We give details to track the short intervals occurring in the proof.

Put \(F(z)=\zeta(z)/L(z,\chi)\). The zeta functional equation and the usual absolute values of gamma functions give the exact identity for real \(\rho\ne0\)
\[
 \frac{|\zeta(i\rho)|^2}{\rho |L(1+i\rho,\chi)|^2}
 =\frac{\tanh(\pi\rho/2)}{2\pi}|F(1+i\rho)|^2.
 \tag{4}
\]
For \(|\rho|\le2\log^2(2t)\), use the original left side in (1) and (2), with \(\sin(\rho r)/\rho\ll\log(2t)\) at the origin. Both the zeta function here and the reciprocal Dirichlet function on the one-line have fixed polynomial growth in \(1+|\rho|\). Thus this region costs \(O(J\log^C(2t))\), using \(\sum_{d\le J}\tau(d)\ll J\log(2J)\). For \(|\rho|>t^{1+\delta}\), with any fixed small \(\delta>0\), use the rapid decay of (2) and polynomial growth to bound the integrated tail by \(O(Jt^{-10})\) on taking \(B\) large depending on \(\delta\). Insert smooth partitions at these transitions.

For completeness, on \(\log^2(2t)\le|\rho|\le 2t^{1+\delta}\), \(0<\delta<1/2\), use the unconditional approximation
\[
 F(1+i\rho)=\sum_{n\le X}g(n)n^{-1-i\rho}e^{-n/N}+O(t^{-100}),
 \quad g(n)=\sum_{k\mid n}\mu(k)\chi(k),\quad
 N=\exp(C\log^4(2t)),\quad X=N^2 .
 \tag{5}
\]
One has \(|g(n)|\le\tau(n)\). To verify (5), use Mellin inversion for the exponential weight with original line \(\Re z=1\). Within \(|\Im z|\le t^4\) move to \(\Re z=-c/\log(2t)\), using the classical fixed-character de la Vallée Poussin zero-free region for \(L\). Reduce \(c>0\) at bounded heights, which is possible as \(L(1,\chi)=\pi/4\). The crossed poles are \(z=0,-i\rho\), and the latter has residue \(N^{-i\rho}\Gamma(-i\rho)/L(1,\chi)\), exponentially small in the indicated range. For a direct polynomial bound on \(1/L\) in the reduced strip, center a disk at \(1+1/\log(2t)+i\xi\), \(|\xi|\le2t^4\), with radius \((1+2c)/\log(2t)\). In it \(\log L\) has an analytic branch, \(\Re\log L\ll\log(2t)\) by polynomial growth, and \(|\log L|\ll\log\log(3t)\) at the center from its Euler product. Borel–Carathéodory on radius \((1+c)/\log(2t)\) gives \(|\log L|\ll_c\log(2t)\) there, uniformly. The numerator has polynomial growth away from its explicit simple pole; the shifted vertical line stays at distance at least \(c/\log(2t)\) from that pole. Stirling's estimate handles the horizontal edges and original tails. On the new line the factor \(N^{-c/\log(2t)}\) is smaller than any prescribed inverse power of \(t\). Truncation at \(N^2\) is harmless. The same disk argument gives the polynomial bounds used at low and high frequencies. A source for the classical zero-free region is [Kadiri, introductory theorem](https://www.cs.uleth.ca/~kadiri/articles/these-04-09-07.pdf).

For the middle range use smooth dyadic pieces \(|\rho|\asymp T\), \(T\le 2t^{1+\delta}\), of bounded symbol derivatives after scaling by \(T\); there are \(O(\log(2t))\) pieces. The \(\tanh\) in (4) satisfies the same symbol bounds at such heights. Replacing \(|F|^2\) by the squared polynomial in (5) costs \(O(Jt^{-10})\), since the polynomial is bounded by \(O(\log^2 X)\), and all other factors in (1), after (4), are bounded by \(O(\tau(d))\).

Set \(S_d(s)=s+\sqrt{s^2-d}=2t+O(1)\) uniformly on \(\operatorname{supp}W(s-t)\). After (4), the positive exponential from the sine has phase ratio \(S_d(s)/A\), where
\[
 A=a\,2^{e(v+1)-f},\qquad a\mid u,\quad e,f\in\{0,1\}.
\]
Indeed \(d^{i\rho/2}e^{i\rho\operatorname{arcosh}(s/\sqrt d)}=S_d(s)^{i\rho}\). For the negative exponential, invert the entire phase ratio, interchanging the two Dirichlet variables if necessary; the new positive ratio is \(S_d(s)/(d/A)\). For either branch set \(l=2A\) or \(l=2d/A\), respectively. In both cases \(l\) is a positive integer dividing \(4d\); the factor 2 clears the only possible denominator. For fixed \(d,l,e,f\) and branch there is at most one \(a\), since \(v=v_2(d)\) is fixed. The number of occurrences of a given \(l\), summed over all \(d\le J\), is consequently \(O(J/l)\): use \(d\equiv0\pmod{l/(l,4)}\), so this bound remains valid even if \(l>J\).

On inserting (5), integration in \(\rho\) with \(s\) held fixed gives a kernel bounded in absolute value by
\[
 C_B T\left(1+T\left|\log\frac{2S_d(s)n}{lm}\right|\right)^{-B}.
 \tag{6}
\]
The error in replacing \(\log(2S_d(s))\) by \(\log(4t)\) is \(O(1/t)\). Thus (6) is bounded by \(C'_B T(1+U|\log(4tn/(lm))|)^{-B}\), where \(U=\min(T,t)\); this follows by the triangle inequality, since \(U/t\le1\). This removal of \(d\) holds before the \(W\)-integral, now bounded by \(\|W\|_1\). For \(lm\notin[2tn,8tn]\) the kernel is \(O_B(T U^{-B})\). The total of the other absolute weights for these terms is \(\ll J\log(2J)\log^4X\), enough since \(T/U\ll t^\delta\).

In the remaining central interval put \(k=lm\). For each \(n,k\), the multiplicity estimate just obtained and \(|g(m)|\le\tau(m)\le\tau(k)\) give
\[
 \sum_{l\mid k} O(J/l)\frac{|g(k/l)|}{k/l}
 \ll \frac{J\tau(k)^2}{k}.
\]
The absolute contribution of the dyad is bounded by
\[
 \ll T J\sum_{n\le X}\frac{\tau(n)}{n}\frac1{tn}
 \sum_{2tn\le k\le8tn}\tau(k)^2
 \left(1+\frac{U|k-4tn|}{tn}\right)^{-B}.
 \tag{7}
\]
The natural resolution \(H=tn/U\) is at least \(n\). For \(n\le t^4\), every relevant \(k\) is \(O(t^5)\); its divisor weight is \(O_\eta(t^\eta)\) for any fixed \(\eta>0\). Summing the rapidly decaying weight gives \(O_\eta(Ht^\eta)\). For \(n>t^4\), one has \(n\gg(tn)^{4/5}\). The elementary short-interval estimate, uniformly for \(x\asymp tn\), \(n\le Y\le10tn\), is
\[
 \sum_{x<k\le x+Y}\tau(k)^2\le\sum_{x<k\le x+Y}\tau_4(k)
 \ll Y\log^3(2x)+x^{3/4}\log^C(2x)\ll Y\log^C(2tX).
\]
For the first upper bound on the \(\tau_4\) sum one can directly order the four factors so that the fourth is the largest. Then the product of the first three is \(\le (x+Y)^{3/4}\). Sum \(Y/q+1\) over those triple products \(q\), at a cost of at most 24 for reordering. This gives the stated bound by the elementary harmonic and counting estimates for \(\tau_3\). Dyadic shells in \(|k-4tn|/H\) now give the inner sum in (7) as \(O(H\log^C(2tX))\) for \(B\) large. Finally \(\sum_{n\le X}\tau(n)/n\ll \log^2(2X)\) and \(\log(2tX)\ll\log^4(2t)\). Thus (7) is \(O_\eta(J(T/U)t^\eta\log^C(2t))\). Choosing \(\eta,\delta\) sufficiently small in terms of \(\varepsilon\) and summing the dyads proves (3).

The use of \(d>0\) throughout excludes the null cone; its omitted single determinant coefficient \(r_3(t^2)\ll_\varepsilon t^{1+\varepsilon}\) is already admissible. The constant eigenspace is treated in the accompanying note. Subtracting these contributions isolates the discrete nonconstant spectrum as the remaining part of the thin-determinant criterion.

A residual eigenfunction with spectral parameter \(w\in(1,2)\) is a linear combination of residues of the cusp Eisenstein series. Both explicit values at \(o\) in (1) are holomorphic in that interval since \(L(w,\chi)\ne0\) for \(\Re w>1\). Hence every such residual term vanishes at this basepoint. The constant remains as calculated in `thin-determinant-criterion.md`.

In fact the proof of (3) takes absolute values for each determinant immediately after the frequency integral in (6). It thus proves the stronger bound \(\sum_{d\le J}|\mathcal C_{t,d}|\ll_{W,\varepsilon}Jt^\varepsilon\), where \(\mathcal C_{t,d}\) denotes the individual convergent continuous spectral integral. The bounds on the integral remain valid for real \(t\ge10\). Integer \(t\) is needed for exact trace extraction. A second check on the mass formula is obtained by taking residues at \(w=2\) in (1). The Eisenstein residue is constant, so division by the \(d=1\) formula gives
\[
 \mathcal M(d)=\tfrac12 d\left(1-\chi(u)2^{-v-1}\right)\sum_{a\mid u}\chi(a)/a .
\]
This also simplifies the 2-adic factor in the four-variable density to \(\alpha_2(d)=1-\chi(u)2^{-v-1}\).
