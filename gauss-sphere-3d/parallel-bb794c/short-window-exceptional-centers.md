# Sharp integer-radius means off a local exceptional set of centers

Put \(F_H(x)=H^{-1}\sum_{k\in\mathbb Z}W((k-x)/H)D(k)/k\) with the same fixed smooth normalized weight as in the sharp short-mean papers. For \(H\le J\le T\), assume
\[
 H^7J^3\ge T^{6+\epsilon}.
\]
Then, unconditionally,
\[
 \frac1J\sum_{T\le x\le T+J,\ x\in\mathbb Z}
      |F_H(x)+C_1\log T|^2\ll_{\epsilon,W}1,
 \qquad C_1=\pi/(2L(2,\chi_{-4})).                                  \tag{1}
\]
The same statement holds with a continuous integral over the centers. For \(J=T\), it suffices that \(H\ge T^{3/7+\epsilon}\). If \(W\ge0\), all but \(O_{\epsilon,W}(J/(\log T)^2)\) of the indicated integer centers have some integer \(k\in(x,x+H)\) for which \(D(k)/k\le-\tfrac12C_1\log T\) for large \(T\). No estimate for an arbitrary selected integer radius follows from (1).

Set \(U=T/H, A=T/J, L=T^{-\eta}\sqrt{JH}, K=T/L\) with sufficiently small fixed \(\eta>0\). Thus \(1\le A\le U\), \(K=T^\eta\sqrt{UA}\ll T^\eta U\). The hypothesis also implies \(H\gg T^{3/7+\epsilon/7}\) and \(HJ\ge T^{6/5+\epsilon/5}\), the latter by \(H^7J^3\le(HJ)^5\). Therefore \(K\le T^{2/5-\epsilon/10+\eta}\). For bounded \(U\) and extremely long windows one can directly use the unconditional pointwise short-mean theorem for \(H\ge T^{3/5+\eta}\).

## The nonsquare radial frequencies

Use the physical radius mollifier of one-sided width \(1/L\). After Poisson in the integer radius \(k\) about its center \(x\), a nonsquare \(n=m^2+b\) has phase \(e(x\psi_b(m))\), \(\psi_b(m)=\sqrt{m^2+b}-m\). The other phases are Schwartz weights independent of \(x\). Truncating these gives \(m\asymp M\ll L T^{\eta/4}\) and \(0<|b|\ll T^{\eta/4} M/H\), with arbitrary negative-power error after choosing the Schwartz order. The factors \(T^{\eta/4}\) here may be replaced by any small power needed. On a nonempty dyad one has \(M\gg HT^{-\eta/4}\). The coefficient is bounded by \(O_{\eta'}(T^{\eta'}/M)\) for any \(\eta'>0\), by the elementary \(r_3(n)\ll_{\eta'}n^{1/2+\eta'}\). The sine term of the ball formula costs \(O(\log(2T)/T)\).

For these indices \(J|\psi_b(m)-b/(2m)|\ll T^{3\eta/4}J/H^3=o(1)\). On squaring the sum and averaging over the centers with a fixed smooth majorant at scale \(J\), a pair of frequencies contributes \(O_B((1+J|\psi_b(m)-\psi_{b'}(m')|)^{-B})\); this follows by Fourier inversion, or by Poisson summation for integer centers since the frequencies all have size \(o(1)\). These positive upper bounds are at most a fixed multiple of the same expression at the rational points \(b/(2m)\). Write \(b/m=b'/m'\) in lowest terms. Its aggregate absolute coefficient on the dyad is at most \(O(T^{\eta'}/m')\) because there are \(O(M/m')\) multiples. For fixed \(m'\le2M\) the possible nonzero \(b'\) number \(O(T^{\eta/4}m'/H)\); if this last upper bound is below a sufficiently small constant there are none. Thus the squared coefficient energy is \(O(T^{\eta/4+3\eta'}/H)\). Distinct reduced rationals are separated by \(\gg M^{-2}\). Schur summation for the decaying kernel bounds that dyad's mean square by
\[
 O\!\left(\frac{T^{\eta/4+3\eta'}}H(1+M^2/J)\right).
\]
As \(M\ll T^{-3\eta/4}\sqrt{JH}\), the sum of the dyadic square roots is bounded, and can even be made power small here. This proof retains the actual three-square coefficients as weights. It uses absolute values only after averaging the true frequencies at resolution \(1/J\). The square frequencies in the mollified mean contribute \(-C_1\log L+O(1)\) for each center, as in the earlier proof.

## Spectral averaging of the physical timelike layer

In the boundary comparison keep \(d\asymp D\ll K\), \(|\rho|\asymp V\ge1\) with \(V\le UT^{\eta'}\); larger spectral dyads have arbitrary decay by integration in the length-\(H\) trace window. The small real parameters, exceptional cusp modes, nonconstant residual, and the constant term are already handled pointwise by the previous two notes. In particular the exceptional total is \(O(T^{-1/2+\eta'}K^{5/4})\) and the constant correction is \(-C_1\log(T/L)+O(1)\) after the geometric volume has been subtracted, uniformly in \(x\). Replacing the arcosh phase by \(\log(2s)-\tfrac12\log d\) costs at most \(O(T^{-3+O(\eta')}K^2\max(K,U)^3)\) as before, bounded since \(K\le T^{2/5}\), \(U\le T^{4/7}\).

Use Minkowski to fix \(v\in(0,1)\) in the trace integral \(s=x+Hv\). Except for \(e^{\pm i\rho\log(2s)}\) and \(d^{\mp i\rho/2}\), the remaining normalized coefficient is bounded and independent of \(\rho\), with all fixed scaled derivatives in \((x-T)/J\) uniformly bounded. This follows from \(Ld/T\ll1\), the smooth \(\Phi\) in the boundary cutoff, and \(J\le T\). With a fixed smooth compact extension in that variable, expand this coefficient in ordinary Fourier series. Its scalar Fourier coefficients now depend only on \(d,v\), are bounded by \(O_N((1+|n|)^{-N})\), and the extra center factor has absolute value one. Minkowski reduces to fixed coefficients \(|b_d|\le1\) in the cross-determinant packet bound.

For the residual integral in \(x\), products of phases at \(\rho,\rho'\) receive an absolute bound
\[
 O_B((1+|\rho-\rho'|/A)^{-B})+O_N(T^{-N}).
\]
To see this for continuous centers, change variables to \(\log(x+Hv)\) with a smooth majorant of the original \(x\)-interval. The rescaled amplitude derivatives are bounded. For integer centers, Poisson summation contributes the same term at frequency zero. The nonzero integers are nonstationary because \(|\rho-\rho'|/T\ll UT^{\eta'}/T=o(1)\); integration by parts on the length \(J\) interval controls their total by an arbitrary negative power. All spectral masses in the truncated argument grow polynomially by the positive pretrace bound.

The fixed basepoint \(o\) has real spectral mass on any interval of length 1 in \([V,2V]\) at most \(O(V^2)\). For example choose a nonnegative smooth spectral majorant \(\gamma(\rho-v_0)+\gamma(\rho+v_0)\) with compact Fourier support smaller than the first nonzero orbit distance from \(o\), majorizing the interval centered at \(v_0\). Its diagonal kernel is \(O(1+v_0^2)\) by spherical inversion; only stabilizer images enter. Imaginary-parameter terms can be subtracted with bounded error, since the quotient and point are fixed and the entire Paley–Wiener test is bounded at \(\pm v_0+i\sigma\). Thus a bin of width \(A\) costs \(O(V^2(1+A))\), including if the bin intersects only part of the dyad.

In each such bin let \(E_i\) be the squared spectral mass of \(\sum b_d d^{-1/2\mp i\rho/2}P_d\). Cauchy against the basepoint bounds its original absolute coefficient mass by \(O(V\sqrt{A E_i})\). The average frequency kernel above makes the row sums over these bins bounded. The elementary inequality \(2\sqrt{E_i E_j}\le E_i+E_j\), followed by the cross-determinant estimate, then bounds the squared total by \(O_\eta(V^2 A D^{1+\eta}\max(D,V)^3)\). Restoring the factor \(1/(TV)\) gives a mean-square root bound
\[
 O_{\eta'}(T^{-1+\eta'}\sqrt{DA}\max(D,V)^{3/2}).
\]
Summing the dyads and using \(D\ll T^\eta\sqrt{UA}\), \(V\ll UT^{\eta'}\), costs
\[
 O\!\left(T^{-1+O(\eta+\eta')} U^{7/4} A^{3/4}\right).
\]
It is bounded because \(U^7 A^3=T^{10}/(H^7J^3)\le T^{4-\epsilon}\). Both small auxiliary exponents may be chosen depending on the stated slack. Adding the square and constant logarithms proves (1).
