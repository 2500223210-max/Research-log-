# Critical fractional numerical completion and the actual half-order partner

Let \(0<\sigma<1\), \(d=|\alpha|\ge1\), \(u\in H^\sigma_{\rm loc}\), \(a\in H^{d-\sigma}_{\rm loc}\). The vector distribution \(aD^\alpha u\) is canonically defined by pairing \(D^\alpha u\) against \(a\cdot\psi\) for smooth compactly supported vector tests. The local pairing is continuous in the two stated Sobolev norms. For finitely many such columns, allow their \(\sigma_j,d_j\) to differ and also allow the integer case \(\sigma_j=0\). A finite system
$$
 b=\sum_j a_j D^{\alpha_j}u_j,\qquad b\in L^1_{\rm loc},
$$
has \(b(x)\in\operatorname{span}\{a_j(x)\}\) almost everywhere. Known order-zero products can first be subtracted from b when locally integrable. There is no source dimension restriction.

## Mean-square Taylor remainder with its fractional seminorm

For \(a\in H^{k+\tau}_{\rm loc}\), \(k\ge0,\ 0<\tau<1\), at almost every x its polynomial \(T_x^k a\) using the precise values of all derivatives through k satisfies
$$
 \|(a-T_x^k a)(x+\epsilon\,\cdot)\|_{H^{k+\tau}(B_2)}
      =o(\epsilon^{k+\tau}).
$$
Use the equivalent integer-derivative and Slobodeckij norm on the fixed ball. For each top derivative z consider its local density
$$
 E_\delta(y)=\int_{|v-y|<\delta}
        \frac{|z(v)-z(y)|^2}{|v-y|^{n+2\tau}}\,dv
$$
after local cutoff. At a common Lebesgue point for every positive rational \(\delta\), the upper limit of the normalized double integral over \(B_{2\epsilon}(x)^2\) (divide by the volume of one ball) is at most \(E_\delta(x)\) once \(4\epsilon<\delta\). This tends to zero as \(\delta\downarrow0\) almost everywhere by integrability of the energy density. Scaling gives \(o(\epsilon^\tau)\) for the fractional seminorm of z on the unit-scale ball. Fractional Poincaré gives the same bound for the mean-square oscillation. Telescoping means on nested dyadic balls to \(z(x)\) gives \(\|z(x+\epsilon\cdot)-z(x)\|_{L^2(B_2)}=o(\epsilon^\tau)\). Each lower derivative of the Taylor error gains a full power of \(\epsilon\) by ordinary Poincaré and the same dyadic argument; lower derivatives of the residual have value zero at x. Multiplying by the dilation factors \(\epsilon^i\) for derivatives of order i yields the stated full rescaled norm. For \(\tau=0\) use the usual integer result, beginning with the \(L^2\)-Lebesgue property at the top derivative.

## Pointwise rows and localization of the dual pairing

Order the columns by decreasing \(\beta_j=d_j-\sigma_j\), and measurably stratify by the greedy independent pivot columns, with bounds on the columns and on the reciprocals of their prefix pivot minors. On its stratum each nonpivot is a bounded linear combination of earlier pivots. At a common density and differentiation point x replace every pivot by its degree \(\lfloor\beta_j\rfloor\) Taylor polynomial and select smooth rows \(\theta(y)\) annihilating this one matrix of polynomial pivots, spanning the true numerical left kernel at x. A fixed nonzero pivot minor supplies these rows near x. On the stratum the restricted normalized \(L^2\) norm of \(\theta a_j\) on \(B_{2\epsilon}(x)\) is \(o(\epsilon^{\beta_j})\) by the earlier pivots' Taylor remainders. Meanwhile the individual smooth product has a usual Taylor polynomial through \(\lfloor\beta_j\rfloor\) with this same rescaled remainder order in \(H^{\beta_j}(B_2)\). This follows directly for the fixed x by multiplying the column remainder by the smooth row and Taylor-expanding the polynomial part; no new exceptional set depending on \(\theta\) is discarded. The Taylor polynomial must vanish: its lowest nonzero homogeneous term would have positive normalized mean square on a density-one subset after dividing by its leading power. Therefore
$$
 \|(\theta a_j)(x+\epsilon\,\cdot)\|_{H^{d_j-\sigma_j}(B_2)}
 =o(\epsilon^{d_j-\sigma_j}).
$$

Take \(\rho\in C_c^\infty(B_1)\) of mass one and \(\chi\in C_c^\infty(B_2)\) identically one on an open neighborhood of its support. Put \(u_\epsilon(z)=u(x+\epsilon z)\), \(F_\epsilon(z)=(\theta a)(x+\epsilon z)\), and \(\rho_\epsilon(y)=\epsilon^{-n}\rho(y/\epsilon)\). Pair the original system with \(\theta(y)^{\mathsf T}\rho_\epsilon(y-x)\). For this column its contribution equals the following global inhomogeneous Sobolev dual pairing:
$$
 \epsilon^{-d}\left\langle D^\alpha\!\left(\chi(u_\epsilon-u(x))\right),
                 \rho F_\epsilon\right\rangle_{H^{\sigma-d},H^{d-\sigma}} .
$$
Indeed dilation contributes exactly \(\epsilon^{-d}\). On a neighborhood of the test support the cutoff is constant, so differentiating the subtracted constant gives zero. First use ordinary smooth approximations to \(F_\epsilon\) on the fixed ball and multiply by the same \(\rho\); then take the limit by Sobolev duality. This justifies locality without testing a distribution against an unsupported rough function. Smooth compactly supported cutoff followed by zero extension is bounded \(H^t(B_2)\to H^t(\mathbb R^n)\) for each t used here: the integer product rule and the fractional difference-quotient product bound handle the interior, while the support stays a positive distance from the exterior. Hence the absolute pairing is at most
$$
 C\epsilon^{-d}\,
 \|u_\epsilon-u(x)\|_{H^\sigma(B_2)}
 \|F_\epsilon\|_{H^{d-\sigma}(B_2)}
 =\epsilon^{-d}o(\epsilon^\sigma)o(\epsilon^{d-\sigma})=o(1).
$$
For \(\sigma>0\) the subtraction of the constant is essential to this estimate. For \(\sigma=0\) the \(L^2\) Lebesgue-point estimate suffices. The other side tends to \(\theta(x)b(x)\); all left null rows kill this value, proving the completion.

## Odd total order in the metric system

Suppose \(N+2=2R-1\) and \(g\in H^{R-1/2}_{\rm loc}\). Every component of every derivative of the quadratic metric through order N is a sum of pairings \(D^i g\,D^j g\) with \(i+j\le2R-1\). If a factor is of order \(i\ge R\), the other has \(j\le R-1\); write the former as \(D^{d}u\) with \(d=i-R+1,\ u\) one derivative of order \(R-1\) of g. Then
$$
 u\in H^{1/2},\qquad
 D^j g\in H^{R-1/2-j}\subset H^{d-1/2}.
$$
In particular the central \(D^R g\,D^{R-1}g\) term has the canonical \(H^{-1/2}\)–\(H^{1/2}\) interpretation after smooth localization. No special cancellation or target symmetrization is needed. All terms converge distributionally under localized strong smooth approximation in \(H^{R-1/2}\), by continuity of these dual pairings or \(L^2\)-product convergence at lower order. The left side converges as derivatives of the metric. Combine occurrences of each identical high derivative component into the same unknown vector column. The separate smooth first-end column \(D^{N+1}f\), if retained for \(f\in C^N\), may use \(\sigma=0,u=D^N f\); the pivot ordering above deliberately allows this mixed regularity. Thus the finite numerical matching step applies with the true half-integer partner order. In the all-dimensional odd-N case \(n\ge4\) even and \(N=n^2-1\), \(H^{R-1/2}\) also embeds into \(C^4_{\rm loc}\), as \(R-1/2>4+n/2\). The ordinary low-jet comparison, midpoint bending and smooth-first-end gluing steps of the previously checked theorem have the required classical regularity.

For a general independent product this Hilbert pair is genuinely critical. In one variable take local smooth modes of frequency m, with amplitudes \(m^{-\sigma-\eta/2}\) for u and \(m^{-d+\sigma+\eta/2}\) for a, and phases chosen to match after d derivatives. Both tend to zero in \(H^\sigma\) and \(H^{d-\sigma-\eta}\) respectively for \(0<\eta<d-\sigma\), but \(aD^du\) has nonzero constant weak limit on an interior interval. This rules out the corresponding continuous independent-product argument below the critical sum; it gives no lower bound on actual equal-metric rigidity.
