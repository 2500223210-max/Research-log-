# A direct conditional five-quarters bound via transverse Poisson, the additive large sieve, and a periodic van der Corput shift

Under Dirichlet GRH the reductions here give \(D(R)\ll_\varepsilon R^{5/4+\varepsilon}\), equivalently \(N(X)-4\pi X^{3/2}/3\ll_\varepsilon X^{5/8+\varepsilon}\). This is an independent derivation of an intermediate exponent, below the requested strength. It is not the strongest candidate recorded by the wider project. The nonzero transverse estimate in this note is unconditional; the zero-frequency and high-frequency short-shell estimates use only Dirichlet GRH. All frequency signs are the real-variable signs in `full-transverse-poisson.md`.

Use that note's exact two-position double Poisson reduction, cyclic coordinate weights, and axial cutoff. Thus \(R^2=X\) is an integer, \(Y=R/\sqrt M\), \(P=A/M\), \(D\ll\sqrt{PM}\), \(V=D/(P\sqrt M)\), \(H=DY\). Small \(A\ll M^{3/4}\) contributes \(O_\varepsilon(M^\varepsilon)\) by an absolute bound. For all remaining blocks \(P\gg M^{-1/4}\). After removing \(g=(d,h)\) the dyadic variables are \(d'\asymp D'=D/g\), \(h'\asymp D'Y\), with \((h',d')=1\). The primitive quadratic Gauss factor after its magnitude is removed has absolute value at most a fixed constant. As a function of \(h'\) it is periodic modulo \(8d'\). For the short position this follows from \((h'/d')\) and the inverse of \(4h'\bmod d'\). For the long position use quadratic reciprocity, the odd-argument restriction and \(\epsilon_{h'}\), with the inverse of \(h'\bmod4d'\). These statements hold before performing reciprocal inversion on that inverse phase, which we do not perform in this note.

## Farey large sieve

Write \(h'=8d'(\ell+\alpha)\), where \(\alpha=a/(8d')\), \((a,d')=1\). Distinct rational residues at \(d'\asymp D'\) have circular spacing \(\gg(D')^{-2}\). Each reduced denominator occurs with bounded multiplicity since \((a,8d')\mid8\); in fact for each rational value there are at most eight contributing unreduced denominators. For fixed residue, the primitive Gauss multiplier is constant. The principal reciprocal phase becomes \(e(cX/(\ell+\alpha))\) for one fixed positive rational \(c\) per divisor position. Write \(u=\ell+\alpha\asymp Y\).

After stationary phase, normalized amplitude dependence on \(d'/D',u/Y\) can be separated by Mellin inversion on a fixed compact box; its transform is rapidly decreasing with bounds from finitely many normalized derivatives. The factors \((1+|v|/V)^{-B}\) are available to every order as shown in the preceding note. On axial blocks also separate the factor \(e(\mp Rv/(2h))\), which is \(e(\pm c'K/((d'/D')(u/Y)))\) with \(K=R|v|/H\) and fixed \(c'\). It only requires one Mellin variable since it depends on the product. With a compact cutoff on that product the Mellin transform has \(L^1\) norm \(O((1+K)^{1/2})\): Plancherel and Cauchy–Schwarz over \(|t|\ll1+K\) give this estimate, and integration by parts outside a sufficiently large multiple of \(1+K\) gives an integrable tail to arbitrary order. The quadratic correction \(v^2/(4hq)\) in the saddle phase is \(O((v/V)^2/(P^2MY))\). Here \(P^2MY\gg1\), so fixed-order derivatives are absorbed by the smooth transverse decay. These separations retain the periodic arithmetic Gauss factor intact. For the zero mode take \(K=0\).

It remains to bound the periodic function of \(\alpha\)
\[
 F(\alpha)=\sum_{\ell\in\mathbb Z} b((\ell+\alpha)/Y)
 ((\ell+\alpha)/Y)^{it}\ e(cX/(\ell+\alpha))
\]
with a fixed smooth compact positive cutoff \(b\). Discard Mellin tails at negligible cost. In the effective range \(|t|\ll (1+K)R^\eta\) one has \(|t|=o(MY)\). Indeed \(|v|/V\le R^\eta\) after harmless tails, \(K\ll R^\eta/P\ll R^\eta M^{1/4}\), and \(MY=R\sqrt M\). Choose \(\eta\) sufficiently small. Poisson periodization yields Fourier coefficients
\[
 c_k=\int b(u/Y)(u/Y)^{it}e(cX/u-ku)\,du .
\]
Outside a fixed dyadic range \(|k|\asymp M\) derivative tests give arbitrary savings in \(Y(M+|k|)\). Inside it the second derivative of the total phase has size \(\asymp M/Y\), since the log twist is lower order. Thus \(|c_k|\ll\sqrt{Y/M}\), and \(\sum |c_k|^2\ll Y\) on the effective interval. The additive large sieve and Cauchy–Schwarz, summing over all the rational residues with coefficients bounded by one, give
\[
 \left|\sum_{d'\asymp D'}\sum_{a\bmod 8d'}^{(a,d')=1}
 \beta_{a,d'}F(a/(8d'))\right|
 \ll R^\varepsilon D'\sqrt{((D')^2+M)Y}.
\]
The displayed estimate holds for every choice of bounded residue coefficients, absorbing the bounded repeated fractions. The large-sieve constant is the usual interval length plus inverse spacing.

Returning the original factor \(P^2\sqrt g\,D^{-3/2}Y^{-1/2}\) and using \(D^2\ll M\), this is \(O(R^\varepsilon P^2 g^{-1/2}\sqrt{M/D})\), prior to the axial Mellin cost. For \(v\ne0\), \(g\mid v\); summing the transverse decay and \((1+K)^{1/2}\) costs \(O_\varepsilon(V^{1+\varepsilon}/\sqrt P)\) for \(V\ge1\), with arbitrary extra powers of \(V\) for \(V<1\). Therefore
\[
 \frac{|V_M^{(v\ne0)}|}{M}\ll_\varepsilon R^\varepsilon
 P^{3/2}V\sqrt{M/D}
 = R^\varepsilon P\sqrt V\,M^{1/4}\ll R^\varepsilon M^{1/4},
 \tag{1}
\]
where \(D=VP\sqrt M\), \(V\ll P^{-1/2}\). Sum the dyadic blocks at logarithmic cost. The leftmost displayed bound involving \(P,D,V\) is per block.

For \(v=0\), large \(g\) is negligible by the independent smoothing against \(\chi_4(g)\) proved in `full-transverse-poisson.md`; hence the geometric sum over the remaining \(g\le R^\eta\) only changes the epsilon. Combining this unconditional large-sieve estimate with (8) of that note gives the conditional bound
\[
 B_0(P,D):=|V_{M,P,D}^{(v=0)}|/M
 \ll_\varepsilon R^\varepsilon P^2\sqrt{\min(M,Y)/D}.
 \tag{2}
\]

## A periodic shift for the zero transverse mode

For a fixed reduced denominator \(d'\) write its \(h'\)-sum as
\[
 S_{d'}=\sum_{h'\asymp d'Y}\psi_{d'}(h')\,b(h'/(d'Y))e(f(h')),
 \qquad f(s)=cX d'/s .
\]
The other smooth weights cause no change by the same separation or ordinary partial summation. The periodic multiplier \(\psi_{d'}\) has modulus one on \((h',d')=1\) in the short position, and on \((h',d')=1\) with \(h'\) odd in the long position; elsewhere it is zero. Its period divides \(8d'\). Coefficients depending only on \(d',g\) may be kept outside.

Let \(1\le J\ll Y\); fixed constants in this constraint permit all shifts to have length less than half the lower support endpoint. Apply the elementary van der Corput shift inequality with shifts \(8d'j\) for \(1\le j\le J\). One proof writes \(JS_{d'}\) as the sum over all integral \(n\) of \(\sum_{j\le J}b_{n+8d'j}\), then applies Cauchy–Schwarz in \(n\) on a support of length \(O(d'Y)\). The period removes the multiplier in the correlations, leaving only the coprimality indicator (and possibly oddness). The second derivative of the difference \(f(s+8d'j)-f(s)\) has constant sign and size \(\asymp j M/((d')^2Y^2)\) throughout the overlapping supports. To remove the remaining indicator use Möbius inversion over divisors of \(2d'\) or \(d'\). On multiples of a divisor \(b_0\), the summation length is divided by \(b_0\) while this second derivative is multiplied by \(b_0^2\). The second derivative test thus bounds every correlation by
\[
 \ll_\varepsilon R^\varepsilon\left(\sqrt{jM}+\frac{d'Y}{\sqrt{jM}}\right).
\]
The same holds for the smoothly shifted cutoff, whose supremum and variation on the interval are bounded. Consequently
\[
 |S_{d'}|^2\ll_\varepsilon R^\varepsilon
 \left(\frac{(d'Y)^2}{J}+d'Y\sqrt{JM}
      +\frac{(d'Y)^2}{\sqrt{JM}}\right).
\]
Sum over the \(d'\) dyad, restore the original factor, and absorb \(g\le R^\eta\) into the epsilon. With \(P^2\le O(1)\) this gives
\[
 B_0(P,D)\ll_\varepsilon R^\varepsilon
 \left[\sqrt{DY/J}+(JM)^{1/4}+\frac{\sqrt{DY}}{(JM)^{1/4}}\right].
 \tag{3}
\]
Choose \(J\asymp(D^2Y^2/M)^{1/3}\) when this is at least a fixed constant. It is \(O(Y)\) since \(D^2\ll M\) and \(Y\ge1\); fixed proportional reduction and rounding preserves the bound. If the proposed \(J\) is small then \(DY\ll\sqrt M\), whence \(Y\ll\sqrt M\) and (2) is \(O(R^{1/4+\varepsilon})\). Otherwise (3) gives
\[
 B_0(P,D)\ll_\varepsilon R^\varepsilon
 \left[(DYM)^{1/6}+(DY)^{1/3}M^{-1/6}\right].
 \tag{4}
\]
Combine each summand separately with (2), using \(\min(B,A+C)\le\min(B,A)+\min(B,C)\). For \(U=\min(M,Y)\), the geometric intersection of \(\sqrt{U/D}\) with the first term is at most \((UYM)^{1/8}\le R^{1/4}\), since \(R=Y\sqrt M\). If \(Y\le M\) the second term is at most the first because \(DY\ll M^2\). If \(Y\ge M\) its intersection with \(\sqrt{M/D}\) is at most \(M^{1/10}Y^{1/5}\le R^{1/4}\). This establishes, on summing logarithmically many dyads,
\[
 |V_M^{(v=0)}|/M\ll_\varepsilon R^{1/4+\varepsilon}.
 \tag{5}
\]

## Return to the sharp ball count

The independent short-shell bound under quadratic Dirichlet GRH and the exact three-dimensional wave involution give \(|V_M|/M\ll R^\varepsilon(1+\sqrt Y)\); see `spectral-audit.md` for the Heath-Brown short-interval input, class-number normalizations, and moment cancellation. Equations (1) and (5) already yield the correct intermediate exponent for \(M\le R\). If \(M\ge R\) then \(Y\le\sqrt R\) and the short-shell bound itself yields it. Equivalently, since (2) separately bounds all zero modes by \(R^\varepsilon\sqrt Y\), all nonzero modes satisfy \(\ll R^\varepsilon\min(M^{1/4},1+\sqrt Y)\) after division by \(M\). Thus the complete wave is \(O_\varepsilon(MR^{1/4+\varepsilon})\) at every dyad \(1\le M\le R^2\). The finite wave-to-pointwise reduction in `spectral-audit.md` yields \(D(R)\ll_\varepsilon R^{5/4+\varepsilon}\). For a nonintegral squared radius one may first replace it by its integer part, changing the continuous volume by \(O(R)\).
