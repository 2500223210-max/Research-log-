# A second arithmetic completion on the returned positive packet

Use the notation and hypotheses of the [positive returned pretrace](returned-positive-pretrace.md). Write \(N\asymp n\ge1/4\) for a dual-index dyad, \(A=t\sqrt{N/D}\), \(P=(ND)^{1/4}\), \(b=1/K+K/P^2\), \(M=\min(K,P)\). The following is uniform when \(N\ll t^2/D\) and \(K\ll A\). In particular these hold for low dual indices \(N\ll D\ll t\) in the applications. Shifted factors 4 from the half lattice are retained below. Fix the physical Mellin endpoint, the original trace variable, and one saddle sign. Absolute values may be taken in the dual index after completing the trace sum. In addition to the continuous subtraction of size \(t^\epsilon KD^{1/4}N^{1/4}\), the returned cuspidal dyad is bounded by \(t^{O(\eta)+\epsilon}\) times
\[
 \begin{cases}
 t^{5/8}D^{-1/8}N^{3/8}K^{7/8},&K\ge P,\\
 t^{5/8}D^{-1/16}N^{7/16}K^{5/8},&K\le P,
 \end{cases}                                                        \tag{1}
\]
in the range where the balancing cutoff below is at least one. More generally use the explicit two-term estimate (2).

The time-coordinate sum runs over integers \(a\asymp A\), with \(j=a^2-4n\), \(r_a=\operatorname{arcosh}(a/(2\sqrt n))\). Put \(b_3(j)=r_3(j)/(2\pi\sqrt j)\). Exactly \(\sqrt j/\sinh r_a=2\sqrt n\), which reduces the signed sum, up to scalar constants and the prefactor \(D^{1/4}n^{-3/4}\), to
\[
  \sum_a b_3(a^2-4n)
  \int a_0(\rho)\exp\{i[\rho(\ell-r_a)+\psi(\rho)]\}\,d\rho .
\]
The primitive of the compact Paley–Wiener truncation in the preceding note has derivative supported in \(|r_a-|\ell||\asymp1\) with arbitrary inverse-power amplitude. The main term can consequently use the full smooth spectral dyad integral times a smooth cutoff in \(a/A\), equal to one near the retained phase region. The other reflected wave is treated in the same coordinates, with corresponding sign changes. All cutoffs in \(a/A\) have bounded scaled derivatives. The integral is negligible except on an interval \(|r_a-|\ell||\ll t^\eta b\), and has size \(O(M)\) there.

Smoothly truncate the rational densities of \(b_3(j)\) at \(q\ll C\) as in the [sparse near-square estimate](radial-square-offset-band.md). The fourth moment of quadratic Dirichlet values over all \(j\ll A^2\) at the critical line shifted slightly right is \(\ll A^{2+\epsilon}\) with a fixed polynomial factor in Mellin height. The error at each \(j\) is bounded by \(C^{-1/2+\epsilon}\) times a rapidly weighted integral of these values. Each fixed \(j\) has \(O(1+N/A)=O(1)\) representations in our set because consecutive squares \(a^2\) are separated by order \(A\), and \(4n\) runs through distinct integers. The retained set has \(O(t^{O(\eta)}NAb)\) elements, using \(A/K\gg1\). Hölder thus bounds the total error by \(t^{O(\eta)+\epsilon}D^{1/4}M A^{5/4} b^{3/4}/\sqrt C\). Off the central interval arbitrary power decay absorbs the polynomially bounded truncated weights and local character error majorants.

For a retained denominator \(q\), complete the integer \(a\) by ordinary Poisson summation modulo \(q\) at fixed \(n\). The normalized complete coefficient at \(k\) is bounded by \(q^{-3/2+\epsilon}(q,4n)^{1/2}\), for all parity classes; this is the four Gauss-factor calculation in the same near-square note with integer offset \(-4n\). The scaled phase in \(v=a/A, z=\rho/K\) is, in radians,
\[
 K\{z[\ell-\operatorname{arcosh}(Av/(2\sqrt n))]+\psi(Kz)/K\}
                   -2\pi k A v/q .
\]
The mixed second derivative divided by \(K\) has magnitude bounded below since \(A/(2\sqrt n)\asymp t/\sqrt D\gg1\). The second \(v\) derivative is \(O(K)\); the second \(z\) derivative is \(O(K^2/P^2)=o(K)\). Thus the scaled Hessian determinant after removal of \(K^2\) is bounded away from zero, with uniformly bounded higher scaled derivatives. Stationary phase on a finite compact cover costs \(O(K^{-1})\) in \(v,z\), hence \(O(A)\) after restoring both measures. The \(v\) derivative requires \(|k|\asymp qK/A\), since \(|z|\asymp1\). In particular \(k=0\) is nonstationary, no nonzero mode survives below a small constant times \(A/K\), and the total relevant label count per remaining denominator is \(O(qK/A)\). The complementary tail has any desired power of \(K+|k|A/q\). This argument keeps the large chirp \(\psi\) inside the phase throughout rather than partially summing its derivative.

Summation using \(\sum_{q\ll C}q^{-1/2}(q,4n)^{1/2}\ll_\epsilon t^\epsilon\sqrt C\) now gives the pair of bounds
\[
  t^{O(\eta)+\epsilon}\left\{
  KD^{1/4}N^{1/4}\sqrt C+
  D^{1/4} M A^{5/4} b^{3/4}/\sqrt C\right\}.                    \tag{2}
\]
The continuous subtraction fits in the first term even at \(C=1\). Optimizing gives (1) when the two terms cross at \(C\ge1\). If the crossing is below one even the arithmetic error at \(C=1\) is bounded by the first term, so (2) with \(C=1\) suffices. This minor endpoint does not affect the following consequence.

For example, at the lower edge \(N_*=K^8D/t^4\ge1/4\) of the independently controlled short-window spectral range, \(K\ge P\) up to constants because \(K\sqrt D\ll t\). By monotonicity the first line of (1) controls every \(N\le N_*\); it is \(\ll t\) if \(K^{31}D^2\ll t^{15}\). The \(C=1\) endpoint first term \(KD^{1/4}N_*^{1/4}=K^3\sqrt D/t\) is also admissible throughout \(K\le\sqrt D\), \(D\ll t\). Thus the entire large-\(D\) subrange would permit \(K\le t^{13/31}\) when combined with that separate dual spectral estimate. The smaller original determinants have a different archimedean transition and this statement makes no corresponding claim about them.

## Dirichlet GRH

Under Dirichlet GRH the pointwise truncation error of \(b_3(j)\) is \(O_\epsilon(t^\epsilon/\sqrt{C_0})\), with \(C_0\) denoting the finite rational cutoff. Thus the pair of costs per dyad is now
\[
  KP\sqrt{C_0}+P A b M/\sqrt{C_0}.
\]
The second follows just by multiplying the bound for one real integral by \(O(t^{O(\eta)}NAb)\) integer pairs and its prefactor \(D^{1/4}N^{-3/4}\). In particular the balanced alternatives, up to \(t^{O(\eta)+\epsilon}\) and the harmless endpoint term \(KP\), are
\[
 \begin{cases}
 t^{1/2} K N^{3/8}D^{-1/8},&K\ge P,\\
 t^{1/2} K^{1/2}N^{1/2},&K\le P .
 \end{cases}
\]
At \(N_*=K^8D/t^4\) the first expression is \(K^4D^{1/4}/t\). Thus conditional on Dirichlet GRH the independently covered large-dual range joins this positive-return argument for \(K\le t^{7/16}\) uniformly in the large original determinant range. For application on a single returned dyad, the positive-return arithmetic and pretrace proof only require \(ND\gg K^2t^{O(\eta)}\), not that \(D\) satisfy this condition alone: the latter was imposed initially just to put *every* \(n\ge1/4\) in this regime.
