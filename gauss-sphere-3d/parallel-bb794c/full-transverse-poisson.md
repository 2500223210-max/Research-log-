# The two divisor positions after double Poisson

Let \(X\) be a positive integer, \(R=\sqrt X\), \(1\le M\le R^2\), \(Y=R/\sqrt M\), and
\[
 V_M=\sum_{n\ge1} r_3(n)W(n/M)e(R\sqrt n).
\]
Smooth dyadic weights in what follows have bounded derivatives on fixed compact subsets of the positive half-line. All conclusions concern the actual dyadic angular/divisor decomposition described below. In particular the zero transverse part and the nonzero part are estimates after Poisson, not separate signs or subfamilies of the original lattice points.

## Exact blocks and archimedean scales

For each ordered nonzero vector with squared norm \(n\), sum the three weights \((n-z_i^2)/(2n)\) over the coordinate choices \(i\); their sum is one. By symmetry it is enough to use the last coordinate \(z\) and multiply by three. The case \(a=n-z^2=0\) then has zero weight. Use \(r_2(a)=4\sum_{d\mid a}\chi_4(d)\) and smooth dyadic partitions on the two factors. Write the shorter factor as \(d\asymp D\), the other as \(k\asymp K\), and \(A=DK\asymp a\), \(P=A/M\ll1\), \(D\ll\sqrt A\). One may assign overlapping dyadic factors by their indices, so there is no sharp boundary at \(d=k\). The combined absolute contribution of all \(a\ll M^{3/4}\) to \(V_M/M\) is \(O_\varepsilon(M^\varepsilon)\), since \(r_2(a)\ll_\varepsilon a^\varepsilon\), there are \(O(\sqrt M)\) choices of \(z\), and the additional weight is \(O(A/M)\). In the rest one has \(P\gg M^{-1/4}\).

For the short-character position the amplitude is \(\chi_4(d)/d^2\) times \(G(h,v;d)\), with \(G(h,v;q)=\sum_{b\bmod q}e_q(hb^2+vb)\). It multiplies the two-dimensional integral with phase \(R\sqrt x-hx/d-vz/d\); see `spectral-audit.md` for its exact form. For the long-character position, split \(n,z\) modulo \(4d\). The finite sum with \(n-z^2=dk\pmod{4d}\) is
\[
 \sum_{k\bmod4}\chi_4(k)e_4(hk)G(h,v;4d)=2i\chi_4(h)G(h,v;4d).
\]
The denominator in the Poisson factor is \((4d)^2\) and the integral phase is \(R\sqrt x-(hx+vz)/(4d)\). Thus \(h\) is odd in this position. The integral sees the smooth weights at \(x/M,d/D,(x-z^2)/(dK)\) and the factor \((x-z^2)/(2x)\).

The stationary range is \(h\asymp H=DY\), up to fixed constants, and the effective transverse range is \(|v|\ll V=D/(P\sqrt M)\) with rapid tails. Write \(q=d\) or \(4d\), respectively. For \(P\asymp1\) use direct integration in \(z/\sqrt M\); its Fourier transform and normalized parameter derivatives decrease rapidly in \(|v|/V\). At an axial block \(P\ll1\), resolve the sign of \(z\) and change variables to \((x-z^2)/A\). The Jacobian is \(\asymp A/\sqrt M=P\sqrt M\) and the cyclic coordinate weight is \(O(P)\) with the same bounds after scaled derivatives. Factor out \(e(\mp v\sqrt x/q)\); the remaining smooth phase has size \(O(|v|/V)\), and its integral and any fixed normalized derivatives have arbitrary decay in \(|v|/V\), by integration by parts in the auxiliary variable (its phase derivative is comparable to \(|v|/V\)). In the equatorial case one may leave this factor unextracted.

Writing \(R'=R\mp v/q\) on the axial pieces and \(R'=R\) otherwise, stationary phase in \(x\asymp M\) has large parameter \(R\sqrt M=MY\) and main amplitude \(M/\sqrt{MY}\). Uniformity with a full finite symbol expansion follows by the exact change \(b=\sqrt x\), for which \(R'b-hb^2/q\) is quadratic and its critical point is \(b_*=R'q/(2h)\). For \(|v|\le V R^\eta\) and small \(\eta>0\), \(|v|/q\ll R^\eta/(P\sqrt M)\ll R/2\) in the large-parameter range; the complementary tails have arbitrary power savings. Fixed-order normalized derivatives of the stationary amplitude in \(d,h\) are bounded by powers of \(1+|v|/V\), which its rapidly decreasing transverse transform can absorb. The remaining phase is
\[
 e((R')^2q/(4h))=
 e(Xq/(4h))e(\mp Rv/(2h))e(v^2/(4hq))
\]
in the axial case, and just \(e(Xq/(4h))\) on equatorial pieces. Nonstationary \(h\) is negligible to any order. Relative to \(V_M/M\), before the reduced arithmetic summation the archimedean normalization after evaluating the quadratic Gauss sum is
\[
 O\bigl(P^2 D^{-3/2}Y^{-1/2}\bigr)
 \tag{1}
\]
times the square-root gcd factor specified below. Indeed the integral is \(O(P^2M/\sqrt Y)\), the Poisson denominator is \(\asymp D^2\), and the primitive Gauss size is \(\asymp\sqrt D\).

## Positive nonzero transverse frequency

For the short-character position take \(g=(d,h)\); \(d\) is odd. The Gauss sum vanishes unless \(g\mid v\), in which case it is \(gG(h',v';d')\), where primes on variables denote division by \(g\). The square-root gcd factor in (1) is \(\sqrt g\). The primitive Gauss factor is \(\epsilon_{d'}(h'/d')\sqrt{d'}e_{d'}(-\overline{4h'}v'^2)\). Additive reciprocity changes the last factor to \(e_{4h'}(\bar d'v'^2)e(-v'^2/(4h'd'))\); the real small phase cancels the final axial saddle factor (and is a bounded smooth symbol in the equatorial case). The large phase is \(e(Xd'/(4h'))\). Completing the smooth \(d'\) sum modulo \(4h'\) has prefactor \(D/g\), modulus denominator \(1/(4h')\), and indices \(N=X+j\), \(|j|\ll Y\) with arbitrary rapid tails in \(|j|/Y\). The complete sum is exactly
\[
 C_h(N,v)=\sum_{a\bmod4h}^*\chi_4(a)\epsilon_a(h/a)e_{4h}(Na+\bar a v^2)
 = S(v^2,N;4h,\overline{\nu_\theta})
 \tag{2}
\]
for every positive integer \(h\). Here on the left the new \(h,v\) denote reduced variables. This uses \(\chi_4(a)\epsilon_a=\epsilon_a^{-1}\), \((h/a)=(4h/a)\), and the convention that the summand in the generalized Kloosterman sum uses the conjugate of the indicated multiplier. The translation shift at infinity is zero. In particular its multiplier has weight \(-1/2\). Both indices are positive once \(v\ne0\) and \(|j|\ll X/2\). Outside this range the smooth Fourier tail gives arbitrary savings since \(Y\le R\).

For the long-character position \(g=(d,h)\) is odd. After division of \(d,h,v\) by \(g\), \(v/g=2w\) must be even. In the following reduced formula again suppress primes on \(h,d\). For \((h,d)=1\) and odd \(h\) the complete Gauss factor is
\[
 G(h,2w;4d)=(1+i)\epsilon_h^{-1}(d/h)\sqrt{4d}\, e_{4d}(-\bar h w^2).
\]
After including \(\chi_4(h)\), reciprocal inversion, and completing \(d\) modulo \(h\), the relevant coefficient is
\[
 K'_h(N,w)=\epsilon_h\sum_{a\bmod h}^*(a/h)e_h(Na+\overline{4a}w^2),
 \qquad h\text{ odd}.
\]
For every odd \(h\), including \((h,w)>1\), one has \(C_h(N,2w)=c_N K'_h(N,w)\), where \(c_N\) equals \(1-i\) if \(N\equiv0,3\pmod4\) and its negative otherwise. To see this split (2) by CRT into moduli 4 and \(h\), use quadratic reciprocity, then substitute \(a=4b\) in the odd part. The mod-4 sum divided by \(\epsilon_h\) equals \(c_N\), as also checked in `salie-genus.md`. Thus the odd-\(h\) restriction in the long position is the difference between all moduli \(4\mid c\) and all moduli \(8\mid c\) in (2). On level 8 the multiplier is just the restriction of the same theta multiplier. No squarefree restriction occurs.

For either level \(L=4,8\), [Sun, JNT 2025, Lemma 1.2 and Theorem 1.3](https://arxiv.org/pdf/2309.05233) apply with \(B=1,M_0=L\) in the notation of the source (here \(M_0\) is a modular level). The multiplier and its conjugate are admissible, the identity provides the required level embedding and the average Weil bound is the theta-multiplier case. The coefficient at exceptional parameter \(i/4\) vanishes for positive indices in weight \(-1/2\), by the remark following Theorem 1.3 and (2.24)–(2.25). For \(0<\Im r<1/4\), the proof of [Sun, previous paper, Proposition 5.7 and Theorem 5.6](https://arxiv.org/pdf/2305.19651) sends any such parameter to a weight-zero eigenparameter \(2r\) with trivial character on \(\Gamma_0(M_0/2)\). These are levels 2 and 4; the small-level Selberg theorem excludes both cases. See [Booker–Lee–Strömbergsson, Theorem 1.1](https://uu.diva-portal.org/smash/get/diva2%3A1544083/FULLTEXT01.pdf), which includes the principal subgroups at these levels and recalls Huxley's earlier bound. It follows that uniformly for smooth dyadic \(h\asymp L_0\),
\[
 \sum_{h\asymp L_0}\frac{C_h(N,v')}{4h}\,w_0(h/L_0)
 \ll_\varepsilon(\|w_0\|_\infty+\|w_0'\|_1)
 (NL_0(1+|v'|))^\varepsilon\bigl(L_0^{1/6}+A_u(v'^2,N)\bigr).
 \tag{3}
\]
The same holds over odd \(h\). Here
\[
 A_u(v'^2,N)\ll |v'|^{1/2}N^{3/16}\left(N^{131/294}+2^{v_2(N)/2}\right)^{1/8}.
\]
This follows directly from the theorem's factorization \(n=t_n u_n^2w_n^2\), \(u_n\) supported on primes of the level. In any interval of \(O(Z)\) integers \(N\asymp R^2\),
\[
 \sum_N 2^{v_2(N)/16}\ll Z+R^{1/8}
\]
by counting multiples of each power of two. Thus, summing the rapid \(j\)-weights at length \(Y\ge1\) in (3) costs at most
\[
 \ll R^\varepsilon |v'|^{1/2}
 \left[Y(H^{1/6}+R^{143/294})+R^{1/2}\right].
 \tag{4}
\]
The tails with \(|j|\gg Y\) are summed dyadically. The \(h\)-variation of the remaining axial phase is \(O(1+R|v|/H)=O(1+|v|/(PV))\). All other normalized variation in (3) is absorbed in the arbitrary smooth \(j,v\)-decay. The small reciprocal real phase mentioned above is constant along the common divisor and smooth in the reduced variables whenever unextracted.

Combine (1)–(4). The prefactor of the completed \(d'\) sum changes \(D\) to \(D/g\); together with \(\sqrt g\) this gives \(D/\sqrt g\). Since \(g\mid v\ne0\), summation costs \(O_\varepsilon(|v|^\varepsilon)\). For \(V\ge1\), summing \(v\) costs \(O_\varepsilon(V^{3/2+\varepsilon}/P)\) including axial variation. For \(V<1\), rapid decay justifies the same bound or an arbitrarily high extra power of \(V\). Now \(D=VP R/Y\), \(V\ll P^{-1/2}\), and \(H\ll R\). Consequently the entire nonzero transverse contribution, from both character positions and every axial block, satisfies
\[
 \boxed{\quad |V_M^{(v\ne0)}|/M\ll_{W,\varepsilon}
 R^\varepsilon\left(1+Y R^{-2/147}\right).\quad}
 \tag{5}
\]
Here axial blocks discarded trivially before Poisson contribute \(O(R^\varepsilon)\) to the full wave. Explicitly the prefactor after (4) is at most \(R^\varepsilon P V^{3/2}/\sqrt{DY}\), leading to \(\sqrt P V(1+Y R^{-2/147})\), and \(\sqrt P V\ll1\). The dyadic decompositions cost logarithms. In particular (5) reaches the conjectured scale throughout \(Y\le R^{2/147}\) for this entire transverse component.

## The zero transverse frequency

For \(N>0\) and odd \(l\), put
\[
 G_l(N)=\sum_{a\bmod l} (a/l)e_l(Na),\qquad
 F_N(l)=\epsilon_l^{-1}l^{-1/2}G_l(N).
\]
The normalized function \(F_N\) is multiplicative by CRT and quadratic reciprocity. At odd \(p\), the unit-level residues give \(F_N(p^{2b})=p^{-b}c_{p^{2b}}(N)\) for \(b\ge1\) (\(c_m\) is the Ramanujan sum); and
\[
 F_N(p^{2b+1})=
 1_{v_p(N)=2b}\ p^b\left(\frac{N/p^{2b}}p\right).
\]
In particular \(F_N(p)=(N/p)\) at \(p\nmid2N\), with all higher powers zero there. For \(p\mid N\), the only nonzero even exponents satisfy \(2b\le v_p(N)+1\), and \(|F_N(p^{2b})|\le p^b\).

For the full short-position coefficient, write \(h=2^a l\) with \(l\) odd. Direct CRT gives
\[
 C_{2^a l}(N,0)=U_a(N)\epsilon_lG_l(N),\qquad
 U_a(N)=\sum_{b\bmod 2^{a+2}}^{*}\epsilon_b^{-1}(2/b)^a e_{2^{a+2}}(Nb).
 \tag{6}
\]
To verify it, the odd Gauss factor is \((2/l)^aG_l(N)\). In the local 2-sum, quadratic reciprocity contributes \(\chi_4(b)^{(l-1)/2}\) before changing variables. Replacing its former argument by \(lb\) cancels this factor against the product rule \(\epsilon_{lb}^{-1}=\epsilon_l^{-1}\epsilon_b^{-1}\chi_4(b)^{(l-1)/2}\), leaving \(\epsilon_l(2/l)^a U_a(N)\). The two quadratic symbols at 2 cancel. The elementary bound \(|U_a|\le2^{a+1}\) is enough. This formula also covers \(a=0\). In the long position the coefficient at odd \(l\) is simply \(\epsilon_lG_l(N)\).

Since \(\epsilon_lG_l(N)=\chi_4(l)\sqrt l F_N(l)\), the essential odd part of the Dirichlet series is
\[
 \sum_{l\ {\rm odd}}\frac{\chi_4(l)F_N(l)}{l^s}
 =\frac{L^{(2N)}(s,\chi_{-N})}{\zeta^{(2N)}(2s)}
 \prod_{p\mid N,\ p>2}\left(\sum_{k\ge0}
 \frac{\chi_4(p)^kF_N(p^k)}{p^{ks}}\right).
 \tag{7}
\]
Here the superscript omits primes dividing \(2N\) and \(\chi_{-N}\) denotes the quadratic Kronecker character on the good odd primes. The equality follows from \(1+\chi_{-N}(p)p^{-s}=(1-p^{-2s})/(1-\chi_{-N}(p)p^{-s})\). On \(\Re s=1/2+\eta\), the finite local product and the factors removed from either full primitive Euler product are \(O_\eta(N^\eta)\), after reducing intermediate exponents in terms of the final \(\eta\); this follows from the displayed prime-power formulas, each summand at a bad prime having size at most one, with at most \(O(1+v_p(N))\) such terms. Crucially the character of negative parameter \(-N\) is nonprincipal for every positive \(N\), including when \(N\) is a square. Under Dirichlet GRH the usual Lindelöf consequence for the primitive quadratic character on the shifted line gives \(O_\eta((N(2+|\Im s|))^\eta)\) for (7), with the same convention on exponents. Mellin inversion gives, for smooth compact \(w_0\) and \(L_0\ge1\),
\[
 \sum_{l\ {\rm odd}}\frac{\epsilon_lG_l(N)}{l}w_0(l/L_0)
 \ll_{w_0,\eta}(NL_0)^\eta .
\]
The same bound holds with (2) summed over all \(h\) after its modulus denominator: by (6) sum over \(a\ll\log(2H)\) with factors \(|U_a|/2^a\le2\) and rescale the odd modulus. The long position only uses the odd estimate. Because the sign of the quadratic parameter in (7) is fixed, splitting \(l\bmod8\) first would create unnecessary principal-character bounds on separate pieces.

For \(v=0\) the reduction by the common divisor \(g=(h,d)\) is unrestricted. In the short position its standalone factor is \(\chi_4(g)\) from \(\chi_4(d)\), and in the long position it is \(\chi_4(g)\) from \(\chi_4(h)\); only odd \(g\) can occur in either. Prior to completing the reduced shorter factor, fix \(d',h'\) and dyadically localize \(g\asymp G\). The large stationary phase \(e(Xd'/(4h'))\) or \(e(Xd'/h')\) is independent of \(g\). All its remaining weights, including the gcd power, are smooth on scale \(G\), with arbitrary fixed-order derivative bounds after extracting their natural powers; this follows from the stationary-phase normalization above, or directly from the ratio \(h/d=h'/d'\). Poisson or repeated summation by parts against \(\chi_4(g)\) makes each \(G\ge R^\eta\) negligible by an arbitrary power of \(R\). The number and size of the unreduced terms there are polynomial in \(R\). For \(G\le R^\eta\) use (7) separately per \(g\), with the harmless loss \(\sum_{g\le R^\eta}g^{-1/2}\ll R^\eta\). Summing the \(j\)-weights costs \(O(Y)\). Thus for every \(P,D\) block and either character position,
\[
 \boxed{\quad |V_{M,P,D}^{(v=0)}|/M
 \ll_\varepsilon R^\varepsilon P^2\sqrt{Y/D}\quad}
 \tag{8}
\]
under Dirichlet GRH. In particular the zero-frequency blocks with \(D\gg P^4Y\) are also covered at conjectured size. Equations (5) and (8) leave the genuinely short divisors and the high-\(Y\) nonzero modes; neither yields the full pointwise sphere bound. Already the \(d=1\), \(P\asymp1\) zero-mode block leads after its one-dimensional stationary transform to sums \(\sum_{h\asymp Y} e(X/(4h)) w(h/Y)\). A square-root bound uniform in \(X\) does not follow from the absolute-value estimates used here.
