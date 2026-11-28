# The sharp integer-radius signed mean on polynomially short intervals

Let \(W\) be smooth with compact support in \((0,1)\), \(\int W=1\), and put \(D(r)=N(r^2)-4\pi r^3/3\) with the usual closed-ball convention. Unconditionally, for all fixed \(\epsilon>0\),
\[
 \frac1H\sum_{k\in\mathbb Z} W((k-T)/H)\frac{D(k)}k
       =-\frac{\pi}{2L(2,\chi_{-4})}\log T+O_{\epsilon,W}(1),
 \qquad T^{2/3+\epsilon}\le H\le T.                         \tag{1}
\]
All radii on the left are the exact integers. This gives a signed average for a full sharp ball, including general nonsquare frequencies. The proof couples one-sided radius mollification with the timelike determinant packet of the removed boundary layer.

### One-sided smoothing and the actual sharp correction

Fix nonnegative \(\phi\in C_c^\infty((1,2))\), \(\int\phi=1\), and set \(\Phi(x)=\int_x^\infty\phi(y)dy\). The mean with \(D(k)\) replaced by \(\int\phi(y)D(k-y/H)\,dy\) is
\[
 -C_1\log H+O_{W,\phi}(1),\qquad C_1=\pi/(2L(2,\chi_{-4})).
\]
Indeed in the distributional wave formula use normalization \(1/(k-y/H)\); restoring \(1/k\) costs \(O(1/H)\) by the elementary boundary-cell bound \(|D(r)|\ll r^2\). The cosine wave is multiplied by a Schwartz transform \(\widehat\phi(\pm\sqrt n/H)\); summing \(k\) gives a further factor bounded by \(O_B((1+H\|\sqrt n\|)^{-B})\), uniformly in the translate \(T\). The nonsquare sum is \(O(1)\) by the same two-sided dyadic calculation as in the uniform-radius profile, using \(\sum_{z\asymp Z}r_3(z^2+b)\ll Z^2(1+|b|)^3\). For squares remove the smooth cutoff at \(z\le H\) at bounded cost, since \(\hat\phi(0)=1\), \(\hat\phi(u)=1+O(|u|)\), and \(\sum_{z\le Y}r_3(z^2)\ll Y^2\). The sine term is \(O(\log(2H)/T)\), by repeated integration in \(y\). The explicit square sum gives the displayed coefficient.

For integer \(k\), subtracting the mollified count from the sharper count gives exactly
\[
 \sum_{d\ge0}r_3(k^2-d)\Phi\big(H(k-\sqrt{k^2-d})\big)
\]
where only \(d\ll K=T/H\) contribute and negative square-root arguments are omitted. The isolated \(d=0\) contribution to the normalized mean is \(O(1)\). In fact \(r_3(k^2)/k\ll\sum_{a\mid k}\tau(a)/a\) by the primitive square formula; averaging over a length \(H\) bounds it by \(O(1+\log^2(2T)/H)\). The matching correction in the normalized volume is the average of \(4\pi k H^{-1}\int y\phi(y)dy+O(H^{-2})\).

### A spectral estimate for the positive-determinant layer

Use the finite-volume hyperbolic quotient and the even-trace Hermitian packet \(P_d\) of the thin-determinant note. Let \(o=I\) and \(\mathcal M(d)\) be its stabilizer-weighted mass. For each \(d\), the radial test for the normalized mean is
\[
 f_d(s)=\frac1{Hs}W((s-T)/H)\Phi(H(s-\sqrt{s^2-d})),\qquad
 s=\sqrt d\cosh r .
\]
Its radial kernel sums the exact trace values using the integral Hermitian lattice. For each fixed order \(b\), \(f_d^{(b)}(s)\ll_b (HT)^{-1}H^{-b}\) on its support, uniformly in \(d\ll K\), by differentiating \(s-\sqrt{s^2-d}=d/(s+\sqrt{s^2-d})\). For real \(U\le|\rho|\le2U\), \(U\ge1\), its spherical multiplier has bound
\[
 |h_d(\rho)|=\left|\frac{4\pi}{\rho\sqrt d}
     \int f_d(s)\sin(\rho\operatorname{arcosh}(s/\sqrt d))\,ds\right|
 \ll_B\frac{(1+U/K)^{-B}}{T\sqrt d\,U}.
\]
For \(|\rho|\le1\) use \(O(\log(2T)/(T\sqrt d))\). The complementary spectrum can be controlled directly by the unconditional congruence spectral gap below.

The squared spectral evaluation of \(P_d\) on the real parameters \(|\rho|\le2U\) is bounded by
\[
 \ll \mathcal M(d)(U+\sqrt d)^3.                                 \tag{2}
\]
For a direct proof, convolve a nonnegative real radial bump of total mass one, supported in a hyperbolic ball of radius \(c/U\), with itself. Its spherical multiplier is everywhere nonnegative on real or imaginary spectral parameters, and is bounded below by a positive absolute constant on \(|\rho|\le2U\), by the formula \(\sin(\rho r)/(\rho\sinh r)\) and a sufficiently small \(c\). Its physical kernel is supported within \(2c/U\) with supremum \(O(U^3)\). The pretrace expansion evaluated against the packet twice is therefore a positive spectral majorant. Distinct integral Hermitian points of the same determinant in the universal hyperbolic space have separation \(\gg1/\sqrt d\), because \(\cosh\operatorname{dist}(A/\sqrt d,B/\sqrt d)=\operatorname{tr}(\operatorname{adj}(A)B)/(2d)\) with integral numerator. Hyperbolic volume packing in a ball of bounded radius allows at most \(O((1+\sqrt d/U)^3)\) such points. Unfolding the inner orbital kernel with reciprocal stabilizer weights counts each actual integral point once. The outer packet has total mass \(\mathcal M(d)\). These bounds prove (2). The same argument at the fixed point \(o\), using its discrete orbit and finite stabilizer, gives \(O(U^3)\). The pretrace formula here includes the noncompact continuous spectrum with its positive Plancherel measure.

We have \(\mathcal M(d)\ll_\eta d^{1+\eta}\). Cauchy–Schwarz over the spectral resolution, (2) and the multiplier bound give on each dyad an error
\[
 \ll_{B,\eta} \frac{d^\eta}{T}U^{1/2}(U+\sqrt d)^{3/2}
                         (1+U/K)^{-B}.
\]
The low spectral interval has the same bound with \(U=1\) times \(\log(2T)\). Summing \(d\ll K\) and all dyads, the total nonconstant contribution is \(O_\eta(T^{-1+\eta}(1+K)^3)\). In particular it is bounded on the range of (1) by taking \(\eta\) small enough.

For completeness the argument need not use theta lifting or residual vanishing for an exceptional eigenfunction. The congruence subgroup in the even-trace model contains the principal level \((1+i)\) subgroup of the Picard group. The [Vignéras congruence three-orbifold gap, stated by Agol](https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM2006.2/ICM2006.2.ocr.pdf) gives every nonconstant eigenvalue at least \(3/4\), hence every exceptional parameter satisfies \(\rho=i\sigma,\ 0<\sigma\le1/2\). Its multiplier is at most \(O(\log(2T)T^{-1/2}d^{-3/4})\), since \(|\sinh(\sigma r)/\sigma|\le r e^{r/2}\). The kernel used for (2) at \(U=1\) has its multiplier bounded below on all these imaginary parameters as well. With the same two spectral masses at \(U=1\), summing all exceptional contributions and all \(d\ll K\) thus costs \(O_\eta(T^{-1/2+\eta}(1+K)^{3/2})\), bounded in the stated window. This controls any nonconstant residual modes simultaneously and does not require a conjecture on complementary series.

### The arithmetic constant creates the missing logarithm

The precise mass ratio is \(\mathcal M(d)/\operatorname{vol}=d\mathfrak S(d)/2\). Writing \(d=2^v u\) with \(u\) odd, its local-density formula gives
\[
 \mathfrak S(d)=\frac{1-2^{-v-1}\chi(u)}{L(2,\chi)}
            \sum_{a\mid u}\frac{\chi(a)}a,\qquad \chi=\chi_{-4}.
\]
Its Dirichlet series on \(\Re s>1\) is consequently
\[
 \sum_d\mathfrak S(d)d^{-s}
  =\frac{\zeta(s)L(s+1,\chi)-\tfrac12 L(s,\chi)\zeta(s+1)}
         {L(2,\chi)}.                                             \tag{3}
\]
The odd-part restrictions cancel the two geometric series in \(v\) separately. At 1 the residue is 1. At 0 the residue is \(-1/(4L(2,\chi))\), since \(L(0,\chi)=1/2\). The Mellin transform of \(\Phi\), identical to one near zero and smooth of compact support on the right, has residue 1 at zero and rapid decay on vertical lines. Shifting the Mellin integral to \(\Re s=-1/2\) using elementary vertical polynomial bounds on zeta and the fixed Dirichlet \(L\)-function gives, uniformly for \(K'\ge1\),
\[
 \sum_{d\ge1}\mathfrak S(d)\Phi(d/K')
       = K'\int_0^\infty\Phi(y)\,dy
          -\frac{\log K'}{4L(2,\chi)}+O_\phi(1).                \tag{4}
\]
The true constant term in the normalized mean is
\[
 \frac{2\pi}{H}\int W((s-T)/H)
  \sum_{d\ge1}\mathfrak S(d)\frac{\sqrt{s^2-d}}s
      \Phi(H(s-\sqrt{s^2-d}))\,ds .
\]
For fixed \(s\asymp T\) replace the square-root factor by one and the argument of \(\Phi\) by \(Hd/(2s)\). This costs \(O(1)\), since the pointwise errors in the contributing range \(d\ll K\) are \(O(K/T^2+HK^2/T^3)\), and \(\sum_{d\ll K}\mathfrak S(d)\ll K\). Formula (4) applies with \(K'=2s/H\); its linear term, using \(\int\Phi=\int y\phi(y)dy\), cancels the normalized Euclidean volume correction up to \(O(1)\). Indeed the only difference is a smooth sum over integers in place of its real integral, with arbitrarily small error by Poisson summation on the length \(H\) interval, including the smooth factor \(k/H\). The logarithm remaining is \(-C_1\log(T/H)+O(1)\), since \(s\asymp T\). Adding the mollified mean proves (1).

For nonnegative \(W\), (1) yields an exact integer \(k\) in each such interval with \(D(k)/k\le-C_1\log T+O(1)\). This one-sided large-value conclusion and the signed average do not control an arbitrary chosen integer radius.
