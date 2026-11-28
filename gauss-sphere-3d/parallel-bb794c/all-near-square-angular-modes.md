# Absolute sum of the angular packets at every fixed square offset

Fix a signed integer \(\nu\) and a constant \(C>0\). In the all-height Fourier model use \(d\asymp D\), \(m\asymp M\), \(h\asymp A\), and radial index \(j=z^2+\nu\ge1\), \(z\asymp Z\). Keep all heights, all common divisors and every nonzero transverse \(k\in\mathbb Z^2\) admitted by the specified dyads. For polynomially bounded \(Z,A,D,M\) as in the sharp model, the sum of the absolute values of the individual integrated arithmetic packets is \(O_{\nu,C,\epsilon}(t^{1+\epsilon})\) on each such block. This also holds after summing logarithmically many blocks. The radial frequency must be truncated at a fixed polynomial scale in this statement. At a sharp sphere boundary an unbounded sum of absolute square waves generally diverges.

## The angular bound including the small-cap regime

Let \(\delta^2=M/(At)\), \(\lambda\asymp tZ\), and write
\[
 U=MZ/A,\qquad V=DZ/t,\qquad
 P_0=Z\sqrt{AM/t}+A^{3/2}/\sqrt{tM}.
\]
On the rhomboid of physical parameters \(A D\ll t M\) we have \(V\ll U\). Neglecting rapidly decaying tails, \(M\le t^\eta\sqrt D\). The cap proof in the all-fixed-angular draft actually bounds each packet by
\[
 \frac{t}{Z^2}\min(1,U)\min(1,V)
       (1+|k|/P_0)^{-N}.                                      \tag{1}
\]
Constants depend on \(N\). On the polar portion, where the dot product of the frequency direction and the position on the unit sphere exceeds \(1/4\) in magnitude, use either trivial determinant integration or one integration by parts, and apply either the area bound or the uniform angular Hessian estimate. This gives both minima independently. On the complementary portion the nonvanishing tangential derivative yields arbitrary decay in \(\lambda\delta\), which dominates both \(U=\lambda\delta^2\) and \(V\ll U\); hence the same minima apply. For \(|k|>C_0 P_0\) the rescaled gradient throughout the cap is \(\gg |k|\sqrt{tM/A^3}\). Indeed the horizontal component of the frequency dominates the variation of the vertical component in cap coordinates, since \(|k|\gg Z\sqrt{AM/t}\). This rescaled gradient dominates both \(U\) and \(|k|/P_0\). Its higher rescaled derivatives are bounded by fixed multiples of its size; repeated integration by parts against the original cap area bound retains both minima and any requested additional power of \(|k|/P_0\). If \(P_0<1\), the dyadic sum starts only at \(|k|\ge1\), and the same tail bound gains powers of \(P_0\).

In the next count assume \(P\ge1, |k|\le P\) and polynomially bounded parameters. For fixed \(h,w,k\) the multiplicity at a root is at most \(t^\epsilon(h,w)\) and \((h,w)\mid k_1,k_2\). These follow from the retained-class formulas in the all-height model. The radial relation is
\[
 |k|^2+w^2=jh^2.                                               \tag{2}
\]

## Genuine squares

If \(j=z^2\), set \(l=hz-|w|\ge1\). Then \(|k|^2=l(2hz-l)\ge lhz\). Thus \(h\le P^2/z\), \(l\le P^2/(hz)\), and the number of possible \(k\) for each \(h,l,z\) costs a divisor factor. The multiplicity is bounded by \(t^\epsilon(h,l)\). Since \(\sum_{1\le l\le L}(h,l)\le L\tau(h)\), the count with multiplicity for each \(z\) is \(O_\epsilon(t^\epsilon P^2/z)\). Summing over \(z\asymp Z\) costs \(O_\epsilon(t^\epsilon P^2)\).

## Shifted squares and rational Pell reduction

For \(\nu\ne0\) the corresponding count on the same dyad is
\[
 O_{\nu,C,\epsilon}(t^\epsilon(P^2+PZ)).                       \tag{3}
\]
For \(Z\) sufficiently large in terms of \(\nu\), the integer \(z^2+\nu\) is positive and nonsquare. Put
\[
 \varepsilon_z=(z+\sqrt j)^2/|\nu| .
\]
This is a positive element of norm 1 in \(\mathbb Q(\sqrt j)\), and is \(\asymp_\nu Z^2\). It has rational coefficients in the basis \(1,\sqrt j\); both it and its inverse have denominators dividing \(|\nu|\). In particular it is integral in that basis if \(\nu\mid2z\). For
\(\alpha=|w|+h\sqrt j>0\) choose an integer \(n\) so that
\[
 |k|/\sqrt{\varepsilon_z}\le\alpha\varepsilon_z^n<
        |k|\sqrt{\varepsilon_z}.
\]
Write \(B=|\nu|^{|n|}\) and \(B\alpha\varepsilon_z^n=W'+H'\sqrt j\) with integral coordinates. The conjugate of \(\alpha\varepsilon_z^n\) is \(-|k|^2/(\alpha\varepsilon_z^n)\). It follows that \(1\le H'\ll_\nu BP\), and the new norm is \(-B^2 |k|^2\). Since \(\alpha,h,j,|k|\) have polynomial size and \(|k|\ge1\), \(|n|\ll_{\nu,C}\log(2t)/\log(2+z)\). For any \(\eta>0\) there is a fixed \(Z_0(\nu,C,\eta)\) above which \(B\le t^\eta\). The integer matrix of this map has determinant \(B^2\), so
\[
 g=(h,w)\mid (H',W')\mid B^2 g.
\]
For each choice of \(n\) and reduced pair there is at most one original pair with \(w\ge0\); the other sign costs a factor two.

If \(l=zH'-|W'|\ne0\), the new norm equation gives
\[
 |l|\ll_\nu B^2P^2/(zH').
\]
For each \((l,H')\), the number of \(k\) is bounded by a divisor factor, and the multiplicity by \(t^\epsilon(H',l)\). The argument for squares, with \(BP\) replacing \(P\), gives an upper bound \(O(t^\epsilon B^2P^2/z)\) per \(z,n\).

The collinear case \(l=0\) can occur only for \(\nu>0\). Write \(h=gH,w=gW,k=gk_0\). Put \(b_0=H'/g\); it divides \(B^2\), and \(N(k_0)=\nu b_0^2/B^2\le\nu B^2\). For each possible \(k_0\) the following root multiplicity bound is useful:
\[
 \ll_\epsilon t^\epsilon N(k_0)^2\,(g,s(j)),\qquad
 s(j)=\prod_{p^v\parallel j}p^{\lfloor v/2\rfloor}.
\]
In fact a norm \(-1\) conic lift \(C\) satisfies \(k_0=W C\bmod H\), \(k_0\cdot C=-W\bmod gH^2\), and \(N(C)=-1\bmod h^2\). Consequently \(a=\det(k_0,C)/H\bmod g\) is well-defined and obeys \(a^2=-j\bmod g\) by the dot product and determinant identity. For the same value of \(a\) the difference of two conic classes has both its dot product and determinant against \(k_0\) zero modulo \(h\). The matrix of these two linear forms has determinant \(N(k_0)\) up to sign, and its kernel modulo \(h\) has size at most \(N(k_0)^2\) by multiplying by its adjugate. The number of roots of \(a^2=-j\bmod g\) is \(O_\epsilon(t^\epsilon(g,s(j)))\) by elementary prime-power counting. The height is odd. For each \(b_0\mid B^2\), \(g\le BP, k_0\) is restricted to a circle with \(O_\epsilon(t^\epsilon)\) lattice points. Specifying \(g,b_0\) fixes \(H'\) and \(|W'|\). Now \(\sum_{g\le BP}(g,s(j))\le BP\tau(s(j))\). The whole collinear contribution costs \(O_{\nu,\epsilon}(t^\epsilon B^{O(1)}P)\) for fixed \(z,n\).

Below \(Z_0\) there are finitely many nonsquare \(j\); choose an actual positive norm-one unit in \(\mathbb Z[\sqrt j]\) for each of them. This gives \(B=1,H'\ll_{\nu,C,\eta}P\). The same noncollinear argument applies even with this fixed large implied constant. The finitely many \(j\) which are squares use the preceding square argument, with the actual square root substituted for \(z\). Summing over \(n\), taking \(\eta\) sufficiently small relative to \(\epsilon\), and summing over \(z\asymp Z\) proves (3). One may start at \(z\ge1\); any isolated radial index labeled by \(z=0\) may be handled with the same fixed-unit argument after choosing the nearest positive square as center, or with the square argument.

## Completion of the angular sum

Apply (3) and (1), allowing dyadic tails above \(P_0\) by increasing \(N\). It suffices to bound
\[
 \left(\frac{P_0^2}{Z^2}+\frac{P_0}{Z}\right)\min(1,U)\min(1,V).
\]
The first summand in \(P_0\) contributes at most \(AM/t\ll M^2/D\) to the quadratic expression. For the second use both minima without the truncations at 1, obtaining
\[
 \frac{A^3}{tMZ^2}\frac{MZ}{A}\frac{DZ}{t}
       =\frac{DA^2}{t^2}\ll M^2/D.
\]
This is \(O(t^{2\eta})\) on the retained marked values. For the linear expression use \(x\le 1+x^2\) and the fact both minima are at most one. The decay for larger marked values absorbs all remaining polynomial factors. Thus each full transverse block has the claimed bound. For signed sums over fixed near-square families, an alternative is to reconstruct the radial wave and use an average of \(r_3(z^2+\nu)\); here the absolute values are taken before reconstructing any original angular packet.

## All offsets in a subpower window

Let a given positive envelope satisfy \(L_0(Z)=Z^{o(1)}\) as \(Z\to\infty\). One may retain all \(|\nu|\le L_0(Z)\) simultaneously with the same \(O_{\epsilon,C,L_0}(t^{1+\epsilon})\) conclusion. For large \(Z\) and \(1\le|\nu|\le L_0(Z)\), we have uniformly \(\varepsilon_z\asymp Z^2/|\nu|\ge cZ\). Therefore \(|n|\ll_C\log(2t)/\log Z\) and \(\log B\ll_C\log(2t)\log L_0(Z)/\log Z\). The norm identity even gives \(H'\ll BP/\sqrt{|\nu|}\) uniformly, so that the noncollinear gap bound only costs \(O(B^2)\). The collinear argument's dependence on \(\nu\) beyond \(B\) is polynomial by the displayed \(N(k_0)^2\) bound. The number of offsets and all these factors are absorbed in \(t^\epsilon\), choosing the lower cutoff for large \(Z\) from the given envelope and \(\epsilon\). Below the cutoff only finitely many \(z,\nu\) occur. No uniformity in arbitrary choices of the envelope is asserted.

The same argument permits rational centers. If \(j\asymp Z^2\), we may include every \(j\) for which there are integers \(1\le q\le Z^{o(1)}\), \(p\asymp qZ\) with \(|q^2 j-p^2|\le (qZ)^{o(1)}\), where both subpower envelopes are fixed. For one denominator apply the count to
\[
 (qw)^2+N(qk)=(p^2+\nu)h^2.
\]
The replacements \(P\mapsto qP\), \(Z\mapsto qZ\) lose at most \(q^2\) in (3). To check multiplicity, put \(g=(h,w)\), \(G=(h,qw)\), so \(g\mid G\mid qg\). In the reduced collinear case the same argument gives \(d_0=H'/g\mid B^2q\), now with \(N(k/g)=\nu d_0^2/(q^2B^2)\le\nu B^2\). The original local root bound with \(j,g,k/g\) is valid verbatim. The noncollinear case uses \(g\le (H',W')\). Summing the subpower denominators and offsets yields only another \(t^\epsilon\) factor, while the angular estimate (1) still uses the original \(Z\). A zero offset in these rational centers forces \(q\mid p\) and \(j\) to be square.
