# The positive returned packet after the large-determinant functional equation

Consider the cuspidal contribution to the single trace at an integer of size \(t\), on a positive determinant dyad \(d\asymp D\le 4t\) and a real Bianchi spectral dyad \(|\rho|\asymp K\). Assume \(K\ge t^{\eta}\), \(D\ge K^2t^{4\eta}\), with \(\eta>0\) fixed and small. All implied powers \(t^{O(\eta)+\epsilon}\) below can be made arbitrarily small in the final exponent by choosing \(\eta\) sufficiently small. The coefficients entering the trace are the original timelike positive packets \(P_d(u)\) of the lattice \(L=(\mathbb Z^4,Q),\ Q(a,x)=a^2-|x|^2\). The estimates here apply to the low dual indices of the large-\(D\) stationary range. They do not estimate all Bianchi parameters.

## Signed functional equation and the dual lattice

Set \(r=\rho/2\), \(A_d=\sqrt\pi P_d(u)/(i\rho\sqrt d)\), \(B_d=\Pi_d^-(u)/(4\sqrt{\pi d})\). The [two-row functional equation](two-sign-packet-functional-equation.md) gives the dual coefficient multiplying the unshifted Mellin transform of \(A\) as a fixed phase times
\[
 \tfrac12\mathcal S\big[(\Phi_+-\Phi_-)B-(\Phi_++\Phi_-)A\big],\qquad
 \frac{\Phi_+-\Phi_-}{\Phi_++\Phi_-}=-\frac{i\sinh(\pi r)}{\sin(\pi s)}.
\]
On the line \(s=-a+i\tau\) with fixed admissible \(a>0\), both stationary ranges satisfy \(|\tau|\asymp\sqrt{nu}\gg Kt^\eta\), where \(u\asymp D\) denotes the physical endpoint variable produced by integrating the Mellin test once by parts and \(n>0\) is the dual index. The spacelike multiplier has arbitrary power decay there by the displayed identity. At \(|\tau|\ll Kt^\eta\), including neighborhoods of \(\pm r\), the two separate ratios, together with the Mellin power, give a factor of order \((C K^2t^{2\eta}/(nu))^a\) times fixed polynomial factors by Stirling. Here the minimum possible \(n\) is \(1/4\). Thus this low region also has arbitrary decay on shifting far enough. For intermediate frequencies away from the saddle use the nonstationary Mellin integrations in the [large-determinant analysis](refined-low-spectrum.md). The polynomial weights of the finitely many positive and negative packet components cause no difficulty for these arbitrary power errors. For the negative packet the [hemisphere and vertical-plane count](truncated-spacelike-offset.md) gives total area \(O_\epsilon((4n)^{1+\epsilon})\). A normalized cusp form has global sup norm polynomial in \(K\): on height \(y\ge1\) the local lifted unit-ball Sobolev inequality costs \(O(1+y)\) from horizontal overlap. All derivatives in the invariant cusp frame have horizontal constant term zero. Torus Poincaré applied twice gives a compensating factor \(O(y^{-2})\) at the cost of two more derivatives, and global fixed-order Sobolev norms of the cusp eigenfunction are polynomial by elliptic estimates. The positive packet has polynomial mass by its Eisenstein residue. These bounds persist for all returned cosets by majorizing on a fixed finite cover. The argument applies to both exponential signs of the original sine transform.

The zero row of the finite Weil matrix \(\mathcal S\) has equal entries, each a fixed phase times \(|L'/L|^{-1/2}\). The union of all its positive packets is the positive packet of \(L'=\tfrac12 L\). Multiplication of every vector by 2 leaves its normalized point and its stabilizer unchanged, so the whole returned packet of index \(n\in\tfrac14\mathbb Z_{>0}\) equals a fixed scalar times \(P_{4n}\). If component packets are defined on the kernel of the discriminant action, pass to this common finite cover first and descend the invariant sum by orbit-stabilizer. The index of this cover is fixed. No dual index is required to be integral before the change \(n\mapsto4n\).

## Residual multiplier

Up to common scalar phases of modulus one, a single positive stationary term for fixed \(u\asymp D\), fixed \(s_0\in(t-1,t+1)\), and fixed \(n\) has the form
\[
 D^{1/4}n^{-5/4}\sum_{u_j\ {\rm cusp}} \overline{u_j(o)} P_{4n}(u_j)
 \frac{a(\rho_j)}{\rho_j}\exp\{i(\rho_j\ell+\psi(\rho_j))\},\qquad
 \ell=\pm\log(2s_0/\sqrt u).
\]
One can also absorb a linear perturbation \(O(D/t^2)\rho\) into \(\ell\). The weight \(a\) has bounded derivatives on scale \(K\) after restriction to \(K\le |\rho|\le 2K\) by a fixed smooth cutoff. There are finitely many leading terms and an arbitrarily small error when enough terms in stationary phase are kept. The determinant weight differentiated in the first partial integration is bounded in total mass, uniformly in \(s_0\); the small nonlinear phase and its fixed-order differentiated amplitudes obey the same conclusion. These statements use the smooth approximation to the hard edge in the original Mellin calculation. The difference between that approximation and the original hard edge is estimated on the original side.

For completeness let \(Z=\sqrt{Cnu}\), with a fixed \(C>0\) determined by the Mellin convention. Keeping only the homogeneous Stirling phase, the critical roots are \(\tau_*=\pm\sqrt{Z^2+r^2}\), since the characteristic equation is \(|\tau^2-r^2|=Z^2\) in the region \(|\tau|\gg |r|\). Differentiating the critical value in \(\rho\) differentiates only the phase, as its \(\tau\) derivative vanishes. The result, up to an overall sign, is \(\tfrac12\log| (\tau_* -r)/(\tau_*+r)|=\mp\operatorname{arsinh}(r/Z)\). Hence
\[
 |\psi'|\ll K/Z,\quad |\psi''|\asymp 1/Z,\quad
 |\partial_\rho^j\psi|\ll_j Z^{1-j}\quad(j\ge2).
\]
Fixed gamma shifts affect a constant phase and a smooth symbol with these same scaled amplitude bounds by differentiated Stirling. The original denominator from Mellin partial integration is \(\asymp Z\); its phase and derivative factors can be retained in the symbol. Parameter-dependent stationary phase on \(\tau/Z\) has uniformly nonzero scaled Hessian. In particular it gives all fixed scaled \(\rho\) derivatives of the normalized symbol. The weight of the retained coefficient is \(D^{1/4}n^{-3/4}\) from the Mellin saddle, and \((\rho\sqrt n)^{-1}\) from the positive packet. Terms of opposite saddle signs obey identical bounds individually.

## Pretrace, geometric count, and continuous subtraction

Write \(P=(nD)^{1/4}\), \(b=1/K+K/P^2\), \(R_0=|\ell|\), and \(A=2\sqrt n\cosh R_0\asymp t\sqrt{n/D}\). Symmetrize the real spectral test evenly, using independent branches at positive and negative \(\rho\). First compactify its ordinary inverse Fourier transform at distances within one of the two branches \(\pm R_0\). Indeed, the oscillatory transform of the compactly supported real dyad outside these two neighborhoods is Schwartz to arbitrary order in \(t\), including all its fixed derivatives and arbitrary polynomial distance weights. This follows by nonstationary integration since \(K\ge t^\eta\), \(K/P^2\ll t^{-2\eta}\). Smooth excision hence changes the real transform by an arbitrarily small Schwartz function. Its errors, summed against the cuspidal terms at all real parameters, remain negligible by the local spectral upper bounds of polynomial growth in height at the positive packet points (each can be reduced to polynomial height in \(n\)). At imaginary complementary parameters, including the constant, the new compact-wave spectral value is \(O_A(t^{-A})\): Fourier convolution against the fixed smooth spatial cutoff costs at most \(e^{R_0}\ll t^{O(1)}\) and its transform at real separation \(\asymp K\) has arbitrary decay. A compact physical kernel can now be used in the full hyperbolic pretrace. This truncation is essential for interchanging its geometric sums.

In the radial kernel there is a factor \(1/\sinh v\), and one power of \(\rho\) cancels the spectral denominator. For \(|v-R_0|\ll t^\eta b\), the one-dimensional oscillatory integral left after this factor is bounded by \(O(\min(K,P))\), by its length or the nonzero second derivative test. On the complement within the compact support use repeated nonstationary integration; the loss from differentiating the phase is bounded because \(|v-R_0|\gg K/P^2+1/K\). More explicitly for \(d_v=|v-R_0|\gg t^\eta b\) each integration gains \(O(1/(K d_v)+1/(P^2d_v^2))\ll t^{-\eta}\). This allows arbitrary-power tails. On the retained interval \(1/\sinh v\asymp\sqrt D/t\).

Unfold the packet against the point kernel at \(o\). At a physical distance \(v\), the Lorentz time coordinate is the integer \(a=2\sqrt n\cosh v\). The effective interval contains \(O(1+t^{O(\eta)} A b)\) integers. Each contributes at most \(r_3(a^2-4n)\ll_\epsilon t^\epsilon A\) lattice vectors, with \(a^2\gg4n\); this also follows from the divisor estimate on sums of two squares. Thus the full pretrace before restoring \(D^{1/4}n^{-5/4}\) costs
\[
 \ll t^{O(\eta)+\epsilon}\sqrt n\min(K,P)(1+A b).
\]
The continuous part subtracted from this pretrace is already within its first-term allowance with \(K\) in place of \(\min(K,P)\). At each of the two fixed Bianchi cusps, the [explicit Eisenstein transforms](continuous-spectrum.md), formulas (1) and (4), imply
\[
 |P_{4n}(E(1+i\rho))\,\overline{E(o,1+i\rho)}|/|\rho|
 \ll \sqrt n\,\tau(4n)\log^{O(1)}(2+|\rho|)\quad(|\rho|\ge1).
\]
This uses the classical fixed-character one-line bounds for \(\zeta\) and \(1/L(\cdot,\chi_{-4})\). Integrating absolutely over length \(K\) costs \(O_\epsilon(t^\epsilon K\sqrt n)\). The real Paley–Wiener approximation error is harmless for these same coefficients. This is subtraction of an explicitly known Bianchi continuous term from the *returned full pretrace*; an identification with a separately truncated scalar Eisenstein trace is not needed when the functional equation is applied directly to each original Bianchi cusp form.

Since \(\min(K,P)b\ll1+K/P\), the resulting cuspidal bound per dual index is
\[
 \boxed{\quad t^{O(\eta)+\epsilon}\big[KD^{1/4}n^{-3/4}
 +tD^{-1/4}n^{-1/4}(1+K/(nD)^{1/4})\big].\quad}
\]
After summing through \(N\), the three terms are \(KD^{1/4}N^{1/4}\), \(tD^{-1/4}N^{3/4}\), and \(tKD^{-1/2}N^{1/2}\). In particular the cost is \(O(t^{1+O(\eta)+\epsilon})\) for \(N\ll\min(D^{1/3},D/K^2)\) within the stated range. The argument here supplies precisely the small returned indices. Other indices and smaller original determinants require distinct estimates.
