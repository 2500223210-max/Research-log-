# A diagonal short spectral window and the cusp range through the three-eighths power

Use the pointwise single-trace kernel with \(1\le d\le J\le4t\). By [the exact cusp projection and its Rankin bound](theta-projection-and-half-cusp.md), the contribution of a dyad \(K\le r_f\le2K\), after the spherical \(1/r_f\) multiplier, is bounded by \(t^\epsilon\) times a sum over primitive classical weight \(-1\), character \(\chi_{-4}\), level-four forms of absolute *inner* sums
\[
 \left|\sum_{d\asymp D,\ d\le J}\lambda_f(d)d^{\pm ir_f}a(d/D,r_f)\right|.
                                                                    \tag{1}
\]
The weights include smooth dyadic cutoffs, and have bounded derivatives of every fixed order in \(d/D\). Indeed the nonlinear part of the true spherical distance after subtracting \(\log(2t)-\tfrac12\log d\) has size and all such scaled derivatives \(O(D/t^2)\). This remains true uniformly in the bounded trace-test shift around \(t\). The scalar basepoint weight is \(O_\epsilon(K^{1+\epsilon})\) before its spherical \(1/r_f\). It may depend freely on the form after this pointwise bound. The same argument applies to the conjugate sign. No bounds involving an arbitrarily chosen sequence of signs in the determinant variable are asserted.

For \(K\ll t^{3/8}\) the whole range (1), with the dyads summed, contributes \(O_\epsilon(t^{1+\epsilon})\). More precisely, for an arbitrarily small fixed \(\eta>0\), the low determinant case \(D\le K^2t^{10\eta}\) costs \(t^{O(\eta)+\epsilon}K^{5/2}\) per dyad. Above that range the cost is
\[
 t^{O(\eta)+\epsilon}(K^2 D^{1/4}+K\sqrt D).
                                                                    \tag{2}
\]
The constants in fixed-order estimates may depend on \(\eta\). It can be taken sufficiently small relative to the prescribed epsilon. The finite bounded spectral range has its usual separate limiting interpretation; the \(r=0\) cusp transfer vanishes.

## Short windows where the diagonal dominates

At any fixed comparison constants and at polynomially bounded scales, if
\[
 t^{2\eta}\le\delta\le Kt^{-\eta},\qquad N\le K\delta t^{-2\eta},
\]
the fixed level-four Hecke basis satisfies, uniformly on a window of length \(O(\delta)\) at parameter \(K_0\asymp K\),
\[
 \sum_{|r_f-K_0|\le\delta}
       \left|\sum_{n\asymp N}a_n\lambda_f(n)\right|^2
       \ll_\epsilon t^\epsilon K\delta\sum|a_n|^2.                 \tag{3}
\]
For longer windows \(\delta\ge Kt^{-\eta}\) use instead the ordinary full spectral large sieve \(O_\epsilon(t^\epsilon(K^2+N)\sum|a_n|^2)\), which costs \(O(t^{\eta+\epsilon}K\delta\sum|a_n|^2)\) when \(N\ll K\delta\). The full inequality, including odd weight and nebentypus, is [Drappeau, Proposition 4.7](https://drappeau.perso.math.cnrs.fr/documents/divtm-siegel.pdf).

For (3), use [Humphries, Theorem 2.2 and Proposition 3.17](https://msp.org/ant/2018/12-7/ant-v12-n7-p02-s.pdf), at \(\kappa=1\) and the singular cusp infinity. Reflection \(f(z)\mapsto f(-\bar z)\) carries each original weight \(-1\) form to weight \(+1\) without changing its Hecke eigenvalues. At positive frequencies of the latter the first Whittaker index is \(+1/2\), the smaller coefficient row. Its squared first coefficient equals \(|c_{-1}(f)|^2\) in the original weight convention. On \(r_f\asymp K\),
\[
 K e^{-\pi r_f}|c_{-1}(f)|^2\asymp
 e^{-\pi r_f}|c_f(1)c_f(-1)|\asymp(\operatorname{Res}D_f)^{-1}
          \gg_\epsilon t^{-\epsilon},
\]
using the exact companion Rankin norm and its *upper* residue bound. This checks the side of the reflection and the power of \(K\) in (3). Humphries's Theorem 2.2 permits all positive indices. Alternatively, in applying the explicit newform version (3.18) at odd indices, split \(n=2^a n_0\); \(\lambda_f(2)^a\) is unitary and there are only logarithmically many such groups. Cauchy recovers the same inequality with a logarithmic loss.

Divide the pre-Kuznetsov formula by \(|\Gamma(1/2-iv)|^2=\pi/\cosh(\pi v)\) and integrate in \(v\) with nonnegative weight
\[
 q(v)=\frac{v^2}{K}\left(e^{-((v-K_0)/\delta)^2}
                               +e^{-((v+K_0)/\delta)^2}\right).
\]
On \(|v-r_f|\le1\) the positive spectral coefficient is at least a constant times \(K e^{-\pi r_f}|c_{-1}(f)|^2\) throughout the target window. The continuous spectrum is nonnegative when the coefficient sequence is inserted. For weight one the raising/lowering norm bound excludes complementary parameters. The diagonal on the arithmetic side costs \(O(K\delta\sum|a_n|^2)\). Its Bessel kernel satisfies
\[
 I_1(x,v)=-2x\int_{-i}^iK_{2iv}(x\zeta)d\zeta
     =-4i\int_0^\infty\frac{\sin(x\cosh u)}{\cosh u}\cos(2vu)\,du .
\]
Integrate first over a contour with endpoints of positive real part in the ordinary integral representation of \(K\), then take the limit. The endpoint-integrated expression has integrable majorant \(O(1/\cosh u)\), also for endpoints shifted together by the same positive real part.

The cosine transform of \(q\) is a sum of \(e^{\pm2iK_0u}\) times Gaussians in \(\delta u\) and fixed polynomials with polynomially bounded coefficients. Factor
\(\sin(x\cosh u)/\cosh u=x\int_0^1\cos(bx\cosh u)\,db\), preserving a factor \(x\) down to arbitrarily large arithmetic moduli. On \(|u|\le t^\eta/\delta\), \(x\ll N\) gives \(|bx\sinh u|\ll Kt^{-\eta}\), whereas the carrier derivative is \(2K_0\). Extending to the full real line by evenness removes the endpoint at zero. In \(v'=\delta u\) the first derivative is \(\gg K/\delta\), and each higher scaled derivative has magnitude \(O(K/\delta)\) (in particular \(x/\delta^2\ll K/\delta\)). Repeated integration by parts gives arbitrary power savings, since \(K/\delta\ge t^\eta\). The Gaussian tail beyond this interval has the same savings. Thus the integrated off-diagonal kernel is \(O_A(x t^{-A})\), uniformly down to zero. The Weil bound for the fixed-character Kloosterman sums makes \(\sum_c c^{-1}|S_\chi(m,n;c)|\sqrt{mn}/c\) polynomially bounded in \(N\), since the modulus sum now has exponent \(-3/2+\epsilon\). All off-diagonals are negligible. This proves (3).

The same bound controls maximal prefixes on any fixed integer interval in \([N,2N]\), with another factor \(O(\log^2(2N))\), by decomposing every prefix into disjoint binary intervals. At each binary scale their squared sequence norms sum to the total squared norm. Consequently normalized amplitudes of total variation \(t^{O(\eta)}\) in \(n\) can vary from one form to another after first removing a modulation in \(n\) common to the whole spectral window.

## The smaller determinants

For \(D\le Kt^{20\eta}\) apply (3) to the whole sharp prefix, using spectral windows of length
\(\delta=\min(K,t^{4\eta}\max(1,D/K))\).
If necessary use the full large sieve on near-full windows, as above. Remove the common phase \(d^{\pm i r_0}\) at the center \(r_0\) of each window. The residual phase has total variation \(O(1+\delta)\ll t^{O(\eta)}\) over the dyad (also if the full window was selected). The product of the number of windows and their sieve constant is \(\ll t^{O(\eta)} K^2\); the case \(D>K^2\) here can only occur for small \(K\), and then the entire assertion follows by the trivial bound with a small power loss. Cauchy over the \(O(K^2)\) forms now gives \(O(t^{O(\eta)+\epsilon}K^2\sqrt D)\), as required.

For \(Kt^{20\eta}<D\le K^2t^{10\eta}\), smooth the endpoints at width \(\Delta=Kt^{15\eta}\). Its Mellin frequency is effectively \(|v|\le Dt^\eta/\Delta\). Since the polynomial carries \(d^{\pm ir_f}\), its classical functional equation at that edge has conductor \(O((1+|v|)(1+|v\pm2r_f|))\). This is \(\ll Dt^{-c\eta}\) for some fixed \(c>0\): both \(KDt^\eta/\Delta\) and \(D^2t^{2\eta}/\Delta^2\) have this property. Shifting to any fixed left line and expanding the *absolutely convergent* dual Dirichlet series there makes the smoothed term negligible. To justify shifting before frequency cutoff, shift on the full vertical integral and truncate on that line using arbitrary scaled derivative bounds \(O_j((D/\Delta)^j)\). The tail is rapidly decreasing on the enlarged effective band for each chosen left line.

The remaining intervals have total length \(O(\Delta)\). Choose the same \(\delta=\min(K,t^{4\eta}\max(1,D/K))\). The residual twist relative to a window center has variation \(O(1+\delta\Delta/D)\ll t^{O(\eta)}\) on each endpoint interval. The summed sieve constants are \(O(t^{O(\eta)}K^2)\). Indeed either \(D\ll K\delta t^{-2\eta}\) and (3) applies, or \(\delta\) is near full length and \(D\le K^2 t^{10\eta}\). Cauchy and the maximal-prefix version now give \(O(t^{O(\eta)+\epsilon}K^2\sqrt\Delta)=O(t^{O(\eta)+\epsilon}K^{5/2})\). If \(K\le t^{30\eta}\), the same small-determinant conclusion follows from the trivial estimate and \(D\ll K^2t^{10\eta}\).

## The larger determinants and the shared dual phase

Assume \(D>K^2t^{10\eta}\) and smooth each hard edge at width one. The \(O(1)\) remaining integers cost \(O_\epsilon(t^\epsilon K\sqrt{K^2+D})\) by Cauchy and the full sieve. Shift the smoothed integral to a line \(\Re s=-A\), \(A>1\) fixed and generic, using the functional equation for the *unshifted* \(L(s,f)\). The determinant twist appears in the Mellin weight. After one integration by parts this is an endpoint measure bounded in total variation, times \(u^{s\pm ir_f}/(s\pm ir_f)\) with \(u\asymp D\) the physical determinant test variable. More precisely its absolute density is dominated pointwise by a positive measure independent of the form, of total mass \(O(1)\), since only the fixed edge smoothing has derivative above the dyad scale. This allows the endpoint integration to be put outside the spectral *absolute* sum. Truncate \(v=\Im s\) smoothly at \(Dt^\eta\) using the original differentiated Mellin weight before this integration by parts. For each sufficiently large fixed \(A\), the original scale-one smoothing permits the arbitrary power saving needed on that line.

On a dual dyad \(n\asymp N\) the resulting usual conductor-four gamma ratio has phase, for \(|v|\gg K\), given up to a constant on each sign and a smooth symbol of modulus \(1+O(1/|v|)\) by
\[
 g(v,r)=-\sum_{\pm}(v\pm r)\log(|v\pm r|/e)+v\log c_* ,
\]
where \(c_*>0\) is a fixed constant (including the factors of \(\pi\) and the conductor). Fixed logarithmic derivatives of the error satisfy the corresponding Stirling symbol bounds. This follows by applying Stirling to the two \(\Gamma_{\mathbb R}\) numerator-denominator quotients on \(\Re s=-A\). The parity shifts alter a constant depending on the archimedean type and sign of \(v\) only, with at most two such types. The full phase is \(g(v,r)+v\log(nu)\). Thus its two critical points are
\[
                         v_\pm=\pm\sqrt{r^2+c_*nu}.
\]
For \(|v|\ll Kt^\eta\), or for \(n\gg Dt^{O(\eta)}\) with the cutoff in place, the conductor divided by \(nu\) gives a negative power of \(t\); increasing \(A\) makes the total negligible. Outside the dyads \(|v|\asymp\sqrt{ND}\), nonstationary integration on each enlarged dyadic support is permissible where \(|v|\gg Kt^\eta\): the derivative size in \(v/|v|_{\rm dyad}\) is \(\gg|v|_{\rm dyad}\), while the amplitudes have polynomial growth on this fixed left line. A sufficiently small \(|v|\) relative to \(\sqrt{ND}\) can alternatively be treated with the negative-power bound as above. In the large-determinant range each retained stationary dyad has size \(V\asymp\sqrt{ND}\gg Kt^{5\eta}\). Its second derivative in \(v\) is \(-1/(v-r)-1/(v+r)\asymp V^{-1}\). The gamma amplitude, including \(n^{-1}(nu)^{-A}\) and the Mellin denominator of size \(V^{-1}\), costs \(O(N^{-1})\) before the stationary integral; multiplying by \(\sqrt V\) gives
\[
 D^{1/4}N^{-3/4}e^{i\Psi_\pm(n,r,u)} b_\pm(n,r,u),
 \quad \Psi_\pm=g(v_\pm,r)+v_\pm\log(nu).
\]
Here \(b_\pm\) and every fixed normalized logarithmic derivative in \(n\) are bounded independently of the parameters. An arbitrary-order remainder with arbitrary power saving is allowed. To see the uniformity, set \(v=v_\pm z\) near the critical point. After extracting the critical value the scaled phase divided by \(|v_\pm|\) has critical point \(z=1\), uniformly nondegenerate second derivative, and bounded derivatives in \(z\), \(\log n\), and \(r/v_\pm\). The same is true of the symbol after taking out its displayed size and the harmless \(u^{\pm ir}\) factor independent of \(n\). Parameter-dependent stationary phase with expansion to sufficiently high fixed order gives the claimed symbol. The complement of a fixed neighborhood of \(z=1\) is nonstationary. The enlarged frequency-cutoff transition at \(Dt^\eta\) is smooth on its dyadic scale and has the same symbol estimates. If \(K\) is subpower-sized relative to this proof, use the full sieve whenever the prescribed window requirements are empty, at a \(t^{O(\eta)}\) cost; equivalently one can bound the surviving individual dual coefficients absolutely and take a width-\(K\) smoothing, giving \(O(t^{O(\eta)}\sqrt D)\) there.

Take spectral windows at \(r_0\asymp K\) of length
\[
 \delta=\min\left(K,\ t^{4\eta}\max(1,N/K,\sqrt{ND}/K)\right).
\]
The derivative of the critical phase with respect to \(\log n\) is exactly \(v_\pm\), by stationarity. Removing the common numeric phase \(e^{i\Psi_\pm(n,r_0,u)}\) leaves logarithmic derivative
\[
 |v_\pm(r)-v_\pm(r_0)|\ll K\delta/\sqrt{ND}\ll t^{O(\eta)} ,
\]
using \(D>K^2t^{10\eta}\) and \(N\ll Dt^{O(\eta)}\). Consequently the remaining weight of each form has total variation \(t^{O(\eta)}\) on the whole dual dyad, including the Stirling and stationary symbols. The dual eigenvalues may be those of the contragredient form, which is the same orthonormal Hecke family up to conjugation. For \(\delta\) below the near-full threshold, (3) applies with \(N\le K\delta t^{-2\eta}\). Summed over all windows its constant is \(O(t^\epsilon K^2)\). When \(\delta\) is near full, using the ordinary full large sieve costs at most \(t^{O(\eta)}(K^2+N)\) in total. Cauchy over the \(O(K^2)\) forms, the maximal-prefix bound, the length \(N\), and the factor \(D^{1/4}N^{-3/4}\) now cost per dual dyad
\[
 t^{O(\eta)+\epsilon} K D^{1/4}N^{-1/4}\sqrt{K^2+N}.
\]
For \(N\le K^2\) this is dominated by \(K^2D^{1/4}\), and above that range the maximum is \(t^{O(\eta)}K\sqrt D\). The endpoint and frequency tails discussed above are within this bound. This proves (2) and the asserted \(r\ll t^{3/8}\) cusp range. Frequencies above this range remain in the original pointwise problem.
