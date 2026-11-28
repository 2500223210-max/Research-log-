# The discrete-time correction in a low spectral band of the quadratic anchor

Let \(S=R^2,\ a\asymp S,\ h\in I\subset[R^2,(R+1)^2]\) and \(d=a^2-h\), with \(W,\psi,Z\) as in the [quadratic time anchor](quadratic-time-anchor.md). Denote by \(\mathcal T_K(I)\) the full real spectral contribution for a smooth fixed nonnegative band \(\beta(\rho/K)\) supported in \((1,2)\), using the positive hyperbolic spectral parameter \(\rho\) and its even extension. Let \(K=R^{1-\delta}\) for sufficiently small fixed \(\delta>0\). There is a deterministic correction of order \(K^3/R\) for \(|I|\asymp R\) and suitable nonnegative \(W\). Subtracting an explicitly computable reference term leaves a small multiple of the original **sharp shell discrepancy**. Here all orbital sums count the actual integral vectors using the positive packet's reciprocal stabilizer weights.

Use the band-limited physical kernel at integer time \(b=a+l\), \(j=b^2-d=h+2al+l^2\):
\[
 k(a,h,l)=\frac{2W(a/S)}{\pi SZ\sqrt j}
 \int\psi(v)\frac{\sqrt h}{\sqrt{h+2av+v^2}}
 \int_0^\infty\beta(\rho/K)\sin(\rho w_v)\sin(\rho w_b)\,d\rho\,dv ,
\]
where \(w_v=\operatorname{arcosh}((a+v)/\sqrt d)\) and \(w_b=\operatorname{arcosh}(b/\sqrt d)\). It is interpreted by continuity at \(w_b=0\). This follows from the ordinary \(H^3\) radial inversion with Plancherel density \(\rho^2/(2\pi^2)\). Since \(0<a-\sqrt d<1\) uniformly, the only integral times with \(b\ge\sqrt d\) have \(l\ge0\).

For a rigorous full pretrace multiply the physical inverse by an even smooth cutoff equal to one at \(|w_b|\le R^\eta/K\) and zero for \(|w_b|>2R^\eta/K\), where \(0<\eta\ll\delta\). The ordinary sine Fourier kernel away from this interval (including all its derivatives and distance moments after restoring the \(\sinh w_b\) factor) is \(O_A(R^{-A})\) by integration in \(\rho/K\), since \(w_v\ll1/R\). The resulting error on the real spectral side is Schwartz to arbitrary order and tolerates the polynomial spectral masses. At each imaginary parameter, including the constant, the modified transform is negligible: integrate its original \(K\)-band against the Fourier transform of the smooth compactly cut-off odd test \(\sinh(\sigma w_b)/\sigma\) for \(0\le\sigma\le1\). Its derivatives cost \(O_i((K/R^\eta)^i)\) and the original frequencies have size \(K\), permitting arbitrary savings. Below incorporate this cutoff into \(k\). Thus \(\mathcal T_K(I)=\sum_{a,h,l\ge0}k(a,h,l)r_3(j)\) to negligible error, and \(l\ll L_0 R^{2\eta}\), \(L_0=S/K^2\).

## Averaging the noncentral integral times

For fixed \(l\ge1,h\), Poisson-sum the spatial vectors in each residue class modulo \(2l\) satisfying \(|\mathbf x|^2\equiv h+l^2\bmod 2l\), setting \(a=(|\mathbf x|^2-h-l^2)/(2l)\). Their radii are \(\asymp R\sqrt l\), and the radial test varies on this scale up to \(R^{O(\eta)}\) losses in fixed derivatives. Indeed \(a/S,h/S\) and \(w_bK\ll R^\eta\) have these symbol bounds, with \(w_vK\ll1\); the noncentral radii stay away from zero. Since \((R\sqrt l)/(2l)\gg R^{1-\delta-O(\eta)}\), all nonzero Fourier modes give arbitrary savings, including after the polynomial counts of residue classes and indices. With
\[
 C_l(h)=\frac{\#\{\mathbf x\bmod 2l:|\mathbf x|^2\equiv h+l^2\bmod2l\}}{(2l)^2},
\]
the zero Fourier mode equals \(C_l(h)\int da\,2\pi\sqrt j\,k(a,h,l)\). The normalizing power of \(2l\) includes the Jacobian \(dj/da=2l\). The periodic nonnegative function \(C_l(h)\) has mean one and \(\sum_{h\in I'}(C_l(h)-1)=O(l)\) on *every* sharp interval.

For each \(l\) the integral in \(a\) of \(2\pi\sqrt j\,k\), and its total variation in \(h\in I\), are \(O(R^{O(\eta)}K^2/R)\). For the latter bound differentiate under the normalized integral: \(\partial_h(Kw_b)\ll K/(a\sqrt j)\), the corresponding \(Kw_v\) derivative has the same scale with \(j\asymp h\), and the source prefactors have bounded \(h\partial_h\) derivatives. Consequently partial summation may replace every \(C_l\) by 1 at total cost
\[
         O_\epsilon\big(R^{O(\eta)+\epsilon} (K^2/R) L_0^2\big)
             =O_\epsilon(R^{1+2\delta+O(\eta)+\epsilon}).
\]
For \(l=0\) leave the exact \(r_3(h)\) and replace the smooth integer \(a\) average by its integral, by ordinary Poisson with scale \(S\); the same symbol bounds make all nonzero frequencies negligible.

Define
\[
 E_K^{\rm time}(I)=\sum_{h\in I}\int da\sum_{l\ge0}
              2\pi\sqrt{h+2al+l^2}\,k(a,h,l),\qquad
 \alpha_K(h)=\int k(a,h,0)\,da .
\]
Both quantities involve only explicit real integrals and a short one-dimensional sum. For all such \(I\) we have proved
\[
 \mathcal T_K(I)-E_K^{\rm time}(I)=
 \alpha_K(R^2)\sum_{h\in I}\big(r_3(h)-2\pi\sqrt h\big)
      +O_\epsilon(R^{1+2\delta+O(\eta)+\epsilon}).                  \tag{1}
\]
For nonnegative \(W\) of integral one, \(\alpha_K(R^2)\asymp(K/R)^3\). Expand the two sine factors at \(l=0\) where \(Kw_v,Kw_b\ll K/R\); the nonzero leading coefficient contains \(\int\psi=1\), \(\int v^2\beta(v)\,dv>0\), and \(\int W(x)x^{-2}dx>0\). On the full \(h\)-interval \(|h\partial_h\alpha_K(h)|\ll(K/R)^3\), so freezing \(h\) on the short interval costs \(O_\epsilon((K/R)^3 R^{1+\epsilon})\), using the elementary per-\(h\) bound \(r_3(h)\ll_\epsilon R^{1+\epsilon}\). In particular, proving \(\mathcal T_K-E_K^{\rm time}=O(R^{1+O(\delta)+\epsilon})\) at one such band for every sufficiently small fixed \(\delta\) is already sufficient for the pointwise shell target.

## A Hurwitz zeta coefficient

For fixed \(a,h\) define \(c=a-\sqrt d\), \(L=\sqrt d/K^2\), and \(x=l+c\). The real shell expression \(2\pi\sqrt j\,k(a,h,l)\), viewed continuously from \(x=0\), equals
\[
 \frac{4W(a/S)K^2\sqrt h}{SZ\sqrt d}\,F_{a,h,K}(x/L).
\]
Indeed, writing \(u=\rho/K\), take the source \(u\)-weight
\[
 f_{a,h,K}(u)=\beta(u)\frac{\sqrt d}{K\sqrt h}
      \int\psi(v)\frac{\sqrt h}{\sqrt{h+2av+v^2}}\sin(Ku w_v)\,dv.
\]
It is \(u\beta(u)+O_{C^j}((K/R)^2+R^{-2})\) on its fixed compact support for all fixed \(j\). Integrate it against \(\sin(Ku\operatorname{arcosh}(1+s/K^2))\), with the corresponding physical cutoff, to form \(F(s)\). This is uniformly rapidly decreasing away from \(s=0\) with all fixed scaled derivatives: on \(1\le s\le O(R^{2\eta})\) the frequency is comparable with \(\sqrt{s}\), after which the cutoff vanishes. As \(s\downarrow0\) it has an expansion in odd powers of \(\sqrt s\), starting with
\[
   F(s)=s^{1/2}\left(\sqrt2\int u^2\beta(u)\,du
               +O((K/R)^2+R^{-2})\right)+O(s^{3/2})
\]
with uniform full derivative expansions. Mellin summation of \(F((l+c)/L)\) gives its continuous integral \(L\int F\), followed by the coefficient of \(s^{1/2}\) times \(\zeta(-1/2,c)L^{-1/2}\), and \(O_\epsilon(L^{-3/2+\epsilon})\). For example continue the Mellin transform after subtracting finitely many compactly cut-off Taylor terms and shift past \(-1/2\) to \(-3/2+\epsilon\) in the ordinary Hurwitz-zeta Mellin formula. Here \(c\) is in a fixed compact subinterval of \((0,1)\). The continuous integral term in the original normalization is negligible: under \(b=\sqrt d\cosh w\), its measure is a fixed multiple of \(\sinh^2w\,dw\) against the cut-off radial kernel. This is precisely its constant spherical multiplier, already shown negligible by the spectral gap separating \(\beta(\rho/K)\) from zero.

It follows that, uniformly for \(|I|\ll R\),
\[
 E_K^{\rm time}(I)=\frac{4\sqrt2 K^3}{SZ}
 \left(\int u^2\beta(u)\,du\right)
 \sum_{h\in I}\int W(a/S)\frac{\sqrt h}{d^{3/4}}
          \zeta(-1/2,a-\sqrt d)\,da
 +O_\epsilon\left( \frac{K^3}{R}
 ((K/R)^2+R^{-2}+L_0^{-1+\epsilon})\right).                       \tag{2}
\]
The exact reference in (1), rather than just the first asymptotic term in (2), is appropriate when precision \(O(R^{1+\epsilon})\) is required.

For \(W\) supported sufficiently close to the right of 1 in its normalized argument \(a/S\), the \(c\) values stay close to \(1/2\), where \(\zeta(-1/2,1/2)=(2^{-1/2}-1)\zeta(-1/2)>0\). For \(|I|\asymp R\) the leading term in (2) is then positive and \(\asymp K^3/R\). The elementary sharp sphere discrepancy \(O(R^{3/2+\epsilon})\) on both endpoints gives a contribution from the first term on the right of (1) of size \(O_\epsilon((K/R)^3 R^{3/2+\epsilon})\), smaller by a power. This elementary bound follows by smoothing the spatial ball on radius \(R^{-1/2}\): the volume cost is \(O(R^{3/2})\) and the absolute nonzero dual cosine kernel sums to \(O(R\sum_{|\ell|\lesssim \sqrt R}|\ell|^{-2})=O(R^{3/2})\), including the Schwartz tail and the lower-order sine term. For \(0<\delta<1/5\) and sufficiently small \(\eta,\epsilon\), the other error in (1) is also \(o(K^3/R)\). Thus the real band genuinely has a term of this order. The original quadratic-anchor Bianchi continuous integral on such a band is \(O_\epsilon(R^{1+\epsilon})\) under its Dirichlet-GRH estimate, and the constant and complementary multipliers of this band are negligible. In particular under Dirichlet GRH the cuspidal part of this individual band can substantially exceed the target shell error. Cancellation or subtraction of its explicit deterministic time-lattice term is indispensable.

## Exact rational-density form of the noncentral reference

The arithmetic reference can be retained if finer precision is needed. For every \(l\ge1\), ordinary additive character orthogonality gives
\[
 C_l(h)=\sum_{q\mid 2l} S_q(h+l^2)=\sum_{q\mid 2l}S_q(h),
\qquad S_q(h)=q^{-3}\sum_{b(q)}^*g_q(-b)^3e_q(bh).
\]
If \(l\) is even, \(2l\mid l^2\). If \(l\) is odd, the terms with \(2\mid q\mid2l\) vanish by the quadratic Gauss sum modulo two, and every odd \(q\mid2l\) divides \(l\). Thus the second equality includes the entire two-adic contribution. Without replacing \(C_l(h)\) by its mean, the entire noncentral reference is accurate to an arbitrary negative power, since only spatial Poisson has been used. This part of the statement extends to \(K\ge R^\delta\) for any fixed \(\delta>0\), provided \(K/R\) is still bounded above by a negative power for the small-angle conclusions about \(\alpha_K\).

If one also inserts the three-square singular series \(r_3(h)/(2\pi\sqrt h)=\sum_q S_q(h)\) in its usual smoothed limiting sense, the whole right side has the following denominator filter: at a fixed \(q\), sum the explicit real radial weights only on \(l\in (q/(q,2))\mathbb Z_{\ge0}\). The common term \(l=0\) is always included. For \(v=q/(q,2)\ll L\), its time-lattice expansion contains \(\zeta(-1/2,c/v)(v/L)^{1/2}\) instead of \(\zeta(-1/2,c)L^{-1/2}\); for sufficiently large denominators only the term \(l=0\) remains. No absolute convergence of the singular series is needed to rearrange the finitely many nonzero \(l\)'s. Finally
\[
 \zeta(-1/2,c)=\frac{2\Gamma(3/2)}{(2\pi)^{3/2}}
       \sum_{n\ge1}\frac{\sin(2\pi n c-\pi/4)}{n^{3/2}},
 \qquad 0<c<1,
\]
exhibits the same Dirichlet coefficients as the \(\zeta(3/2-2i\tau)\) emerging from the leading square-Hecke moment of the metaplectic Eisenstein projection. This coefficient comparison alone does not identify all the weighted continuous and cuspidal terms.
