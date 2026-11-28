# Chordal trace with zero volume and a low spectral annulus

This independently verifies the geometric and archimedean estimates in [the polylogarithmic reconstruction](polylogarithmic-trace-spectrum.md). Write \(a\asymp A=R^M,\ h\in[R^2,(R+1)^2],\ d=a^2-h,\ s=\sqrt d\cosh w\), and \(b=2\sinh(w/2)\). Use the [fixed odd-prime filter](uniform-odd-filter-cubic-trace.md) \(P(x)=2\sum_{n\,{\rm odd}} \phi(nx)/n\), where the smooth annular seed satisfies \(\int\phi(x)\,dx/x=1\). Require \(\int x^2\phi(x)\,dx=0\); additional moments are specified below. In particular \(P(0)=1\), with all positive-order derivatives zero there. Give the physical test
\[
 k_{a,h}(w)=\frac a{\sqrt d}\frac b{\sinh w}P(Tb)
\]
the outer factor \(W(a/A)/(AZ_A)\). Its total radial volume is identically zero because \(\sinh w\,dw=b\,db\), leaving \(a\sqrt d\,T^{-3}\int x^2P(x)\,dx=0\). The integral time \(s=a\) receives weight \(1+O(h/A^2)+O_N((T\sqrt h/A)^N)\); after multiplying by \(r_3(h)\) the total error per \(h\) is \(O_\epsilon(R^{1+\epsilon})\) times these errors. Negative integral displacements are impossible for \(A>2h\).

## Positive times, including the small missing interval

For each \(j=s-a\ge1\), by smooth spatial Poisson in three variables modulo \(2j\) the zero mode is the \(a\)-integral with density \(D_{2j}(h)\) and radial integrand \(a bP(Tb)\); see the [many-trace calculation](multiple-time-dilation-filter.md). Put \(b_0=(2j/a)^{1/2}\), \(D_0=a/\sqrt d=1+O(h/a^2)\) and \(e=a(D_0-1)=O(h/a)\). The following identity is exact:
\[
 b^2=b_0^2(D_0+e/j).
\]
For \(1\le j\le V=C A/T^2\) and \(A\gg h\), \(b/b_0-1\) and its first derivative under \(j\partial_j\) are \(O(h/a^2+h/(aj))\) uniformly; both follow by differentiating the square root above. The scaled derivative of \(Tb_0\) is \(Tb_0/2\), and both arguments of \(P\) are bounded on this interval. On a dyad \(j\asymp J\), the supremum and total variation of
\[
      f(j)= a[bP(Tb)-b_0P(Tb_0)]
\]
are thus \(O(h/\sqrt{aJ}+h\sqrt{J}/a^{3/2})\). Summing dyads costs \(O(h/\sqrt a)\), since \(\sqrt V\ll\sqrt a/T\). The contribution of this error to the difference between the discrete sum and its continuous mean is \(O_\epsilon((Ah)^\epsilon h/\sqrt a)\) by the partial-sum bound for \(D_{2j}(h)-\bar D_h\), using Stieltjes partial summation with the continuous measure \(\bar D_h\,dj\).

For \(0<j<1\) the function \(xP(Tx)\) has Lipschitz constant \(\ll1\), also for \(T\ge1\). The square-root inequality \(|b-b_0|\le |b^2-b_0^2|/b_0\) therefore gives \(|f(j)|\ll h/\sqrt{aj}+h\sqrt j/a^{3/2}\). Its integral on this interval is \(O(h/\sqrt a)\). Exactly on the full previously omitted segment \(\sqrt d\le s\le a\), the endpoint \(b_a^2=2(a/\sqrt d-1)\ll h/a^2\) and \(ds=\sqrt d\,b\,db\). Thus
\[
 \left|\int_{\sqrt d}^{a}a bP(Tb)\,ds\right|
 \le a\sqrt d\,\|P\|_\infty b_a^3/3 \ll h^{3/2}/a .
\]
The two full continuous integrals, one in the true coordinate and one for \(b_0\) on the whole positive \(j\) half-line, both vanish by the same moment. There is consequently no term of size \(A/T^3\) from replacing a large nonzero volume by its \(a\)-average.

For the discrete leading \(ab_0P(Tb_0)\), the [uniform primitive character factorization](uniform-odd-filter-cubic-trace.md) cancels \(\zeta^{(2)}(2s+2)\) exactly. Its residue at \(s=1\) is zero by the second moment. Its remaining contour is \(O_{B,\epsilon}(\sqrt A(hT^2/A)^{B-1/2}(Ah)^\epsilon)\) for arbitrarily large fixed \(B\). The nonzero spatial Poisson modes have normalized frequency \(\gg\sqrt{A/j}|\nu|\gg T|\nu|\); for \(T=R^\eta\) any fixed \(\eta>0\) absorbs every polynomial prefactor by repeated differentiation. This does not prove an upper spectral cutoff independent of \(R\). The worst spatial ratio for fixed \(T\) stays bounded.

## Exact Hecke factor and tails

Strip the outer averaging factor for a moment. Using \(ds=\sqrt d\sinh w\,dw\), the sine integral is exactly
\[
 \int k_{a,h}(w)\sin(\rho w)\,ds=\frac a{T^2} H_T(\rho),\quad
 H_T(\rho)=\int_0^\infty
 \frac{x P(x)\sin(2\rho\operatorname{arsinh}(x/(2T)))}
 {\sqrt{1+x^2/(4T^2)}}\,dx .
\]
In the scalar adjunction, the factors \(4\pi/(\rho\sqrt d)\), \(2d/\sqrt\pi\), and \(c_f(d)=c_f(1)\lambda_f(d)/\sqrt d\) cancel the two square roots of \(d\). Hence the full scalar factor multiplying \(\lambda_f(a^2-h)\), before summing in \(a\), is
\[
  8\sqrt\pi\, c_f(1)\langle K_o,f\rangle\,
  \frac{a\,W(a/A)}{A Z_A}\frac{H_T(2r_f)}{T^2(2r_f)} .
\]
In the transition \(\rho\asymp T\) this scales as \(T^{-3}\) per individual Hecke coefficient. The \(A\) coefficients still have to be summed. The full-shell one-form estimate from Templier--Tsimerman would carry the factor \(T^{-3} A^{1/2+\theta+\epsilon}R^{1+2\delta-\theta}\) if applied without additional low-frequency cancellation, for a fixed form with a comparably sized multiplier. In particular increasing \(A\) on its own gives a loss.

If the extra moments \(\int x^{2q+2}\phi(x)\,dx=0,\ 0\le q<D\) are imposed, the same moments vanish for \(P\). This finite system and the normalization at Mellin zero are independent by the Vandermonde matrix of distinct dilations (or by independence of the powers on the seed annulus). Taylor expand \(\sin(2\rho\operatorname{arsinh}(z/2))/\sqrt{1+z^2/4}\) in \(z=x/T\); it is odd. The coefficient of the term of degree \(2q+1\), after multiplying by \(xP(x)\), integrates to zero for \(q<D\). Taylor remainder, also in the removable quotient at \(\rho=0\), gives
\[
       |H_T(\rho)/\rho|\ll_D T^{-2D-1}(1+|\rho|)^{2D},
       \qquad |\rho|\le T .
\]
The bound follows from the ordinary derivative estimate for sine composed with an analytic function on a real interval, factoring one \(\rho\); fixed bounded complementary parameters satisfy the same estimate. Thus for \(T=R^\eta\), every fixed form can be made negligible by taking \(D\) sufficiently large in terms of \(M/\eta\). More generally the entire region \(|\rho|\le T R^{-\gamma}\), where \(0<\gamma<\eta\) is fixed, is negligible at any prescribed negative power after choosing \(D\) large enough, using only polynomial bounds on the total spectral measures. This lower-cutoff statement uses \(T=R^\eta\); it does not assert a comparable fixed-moment saving against \(A^C\) when \(T\) is only a power of \(\log R\).

For the upper tail write \(t=Tw\). The rescaled odd amplitude \(2T\sinh(t/(2T))P(2T\sinh(t/(2T)))\) has fixed support and uniformly bounded derivatives. Its Fourier transform is \(O_N((1+|\rho|/T)^{-N})\) for every fixed \(N\). The geometric diagonal pretrace bound at the determinant packets gives a polynomial bound in \(A,R,1+|\rho|\) for their total cross-spectral mass; a smoothed nonnegative spectral majorant suffices, as in [the polylogarithmic proof](polylogarithmic-trace-spectrum.md). Thus the tail \(|\rho|>T R^\gamma\) is negligible after \(N\) is chosen depending on \(M/\gamma\), including summation over all \(a,h\). The same conclusion at the logarithmic upper cutoff follows from the Gevrey estimates in that proof. It is compatible with appreciable contributions from its retained bounded spectral parameters.

For any \(E>0\), with fixed \(\eta,\gamma>0\), it suffices first to take \(M>\max(4+2E,2+2\eta)+O(1)\), then sufficiently small counting \(\epsilon\) and sufficiently large contour shift, Taylor order, and integration orders to give per-\(h\) error \(O_E(R^{-E})\). The quantity reconstructed by the resulting real annulus, including the retained nonconstant continuous spectrum, is \(r_3(h)\) with its main term. No uniform bound at the sphere-error scale on this signed Hecke family is supplied by the cutoff.
