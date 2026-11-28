# Total absolute contribution of all marked directions at one original dual vector

Let \(t\) be a sufficiently large integer, \(0<U\le4t+1\), and \(\ell\in\mathbb Z^3\setminus\{0\}\). Write \(j=|\ell|^2\). For a primitive Gaussian line \(v\) in \(\mathbb Z[i]^2\) modulo units, put \(h=|v|^2\), and let \(s_v\) be its unit Hopf direction, with sign chosen so that \(m=h(t-rs_v\cdot\sigma)\) at \(x=r\sigma\). With the positive weight \(W\) of the [direction identity](gaussian-direction-partition.md), define
\[
 I_v(\ell)=\tfrac12\int_0^U r\int_{S^2} W\left(\frac{h(t-rs_v\cdot\sigma)}{\sqrt d}\right)
       e(r\ell\cdot\sigma)\,d\sigma\,dd,\qquad r=\sqrt{t^2-d}.
\]
For every fixed \(C>0\), uniformly for \(1\le j\le t^C\) and all such \(U\),
\[
 \boxed{\sum_v|I_v(\ell)|\ll_{\varepsilon,C} t^{1+\varepsilon}/j.} \tag{1}
\]
This estimate precedes any change of lattice coordinates or folding of heights. One can also take absolute values after the smooth dyadic subdivisions below. If \(2V\le t^C\) and \(S\subseteq[V,2V]\) is an **arbitrary** set of integers, it follows that
\[
 \sum_{j\in S}\sum_{|\ell|^2=j}\sum_v|I_v(\ell)|
 \ll_{\varepsilon,C}t^{1+\varepsilon}|S|/\sqrt V. \tag{2}
\]
Here \(r_3(j)\ll_\eta j^{1/2+\eta}\) by fixing one coordinate and applying the divisor bound for \(r_2\) to the positive remainders. Thus every sparse radial family of \(O(t^{o(1)}\sqrt V)\) integers per dyad is admissible across all primitive marks, heights, common factors, and angular frequencies, unconditionally. This includes \(j=z^2+b\) for subpower many small offsets \(b\). The full dyad still costs \(t^{1+\varepsilon}\sqrt V\). With signs restored at fixed \(\ell\), the sum over marks is exactly the unmarked radial integral by the Gaussian partition. Estimate (1) bounds the additional cost of taking absolute values inside that partition.

## Uniform overlap

For any determinant-one positive binary Hermitian form \(B\), the number of primitive Gaussian lines satisfying \(B[v]\le L\) is \(O(1+L^2)\), uniformly over the noncompact space of these forms. Indeed choose a primitive shortest vector and extend it to a Gaussian unimodular basis. The shortest value \(\mu\) is bounded above by an absolute constant by reduction. In this basis \(B=\mu|a+\beta b|^2+\mu^{-1}|b|^2\). If \(b=0\) there is one primitive line. If \(b\ne0\) then \(\mu L\ge1\), there are \(O(\mu L)\) choices of \(b\), and every corresponding disk contains \(O(1+L/\mu)\) choices of \(a\). This proves the bound.

Localize \(d\asymp D,\ h\asymp A,\ m\asymp M\) dyadically with smooth cutoffs in \(d,m\), keeping the upper endpoint sharp. Choose a small fixed \(\eta>0\). It suffices to take \(D\gg t^{-C-3}\) and \(M\ll t^\eta\sqrt D\). For omitted tiny \(d\), positivity and \(\sum_vW=1\) bound the sum of the absolute integrals by \(O(t^{-C-2})\). For \(m/\sqrt d>t^\eta\), apply the primitive count at each real point to its determinant-normalized Hermitian form and use the exponential decay of \(W\), giving \(O_{B_0}(t^{-B_0})\) for arbitrary fixed \(B_0\). Positive dyadic cutoffs with bounded overlap give the same estimate. On the remaining nonempty support \(AD\ll tM\), so \(A,M,M^{-1},D^{-1}\) are polynomially bounded. The integrand for a mark is supported in a cap about \(s_v\) of radius \(O(\delta)\), with \(\delta^2=M/(At)\ll t^{-1/2+\eta}\).

Every spherical disk of radius \(C_0\delta\) contains \(O_{C_0}(t^{2\eta})\) mark centers in the given height dyad whenever \(AD\ll tM\). Choose \(d_0\asymp D\) in the physical range, let \(r_0=\sqrt{t^2-d_0}\), and at the disk center \(\sigma_0\) use
\[
 h(t-r_0s_v\cdot\sigma_0)\ll AD/t+At\delta^2\ll M.
\]
Divide by \(\sqrt{d_0}\) and apply the primitive count. Every disk of radius \(L\gtrsim\delta\) consequently contains \(O(t^{2\eta}(1+(L/\delta)^2))\) centers. This counts actual Gaussian lines even when directions coincide. On the rescaled cap and in \(d/D\), the derivatives of the dyadic amplitude are bounded at each fixed order. In \(m=h(t-r)+hr(1-s_v\cdot\sigma)\), both terms are \(O(M)\) on the cap, also after scaled differentiation. All \((u\partial_u)^k W(u)\) are bounded by the theta formula in the direction identity.

## Absolute estimate up to a sharp radial edge

Put \(\lambda=t\sqrt j,\ \hat\ell=\ell/\sqrt j\). Separate smoothly a near-normal region \(|\hat\ell\cdot\sigma|\ge1/4\) and a far region \(|\hat\ell\cdot\sigma|\le1/2\). In the former, the joint integral permits either the \(d\)-length \(O(D)\) or one integration by parts in \(d\), giving \(O(t/\sqrt j)\). The cutoff at \(U\) contributes a single endpoint of the same size. After division by \(\hat\ell\cdot\sigma\) or scaled differentiation, the angular amplitudes retain their uniform bounds.

At each such \(d\), endpoint included, consider cap centers within a sufficiently large fixed multiple of \(\delta\) of either pole \(\pm\hat\ell\). The area bound and definite two-dimensional Hessian give \(O(\min(\delta^2,\lambda^{-1}))\) per cap. At center distance \(\theta\gg\delta\) from both poles, integration by parts on the cap gives \(O_N(\delta^2(1+\lambda\delta\theta)^{-N})\). These estimates are uniform for all the differentiated symbols. A dyadic annulus of radius \(L\gg\delta\) contains \(O(t^{2\eta}(L/\delta)^2)\) centers. For \(\lambda\delta^2\ge1\), summing the annuli and the pole caps gives \(O(t^{2\eta}/\lambda)\). For \(\lambda\delta^2<1\), use area inside the disks of radius \((\lambda\delta)^{-1}\), then sum the decaying annuli. If this radius exceeds a hemisphere use an entire sphere covering. The common upper bound is
\[
 O\left(t^{2\eta}\big(\lambda^{-1}+(\lambda\delta)^{-2}\big)\right).
\]
Multiplying by \(O(t\min(D,t/\sqrt j))\) yields \(O(t^{1+2\eta}/j)\) since \(D\ll t^2\delta^2\). In the far region each cap costs \(O_N(\delta^2(1+\lambda\delta)^{-N})\). Covering the whole sphere bounds the number of centers by \(O(t^{2\eta}\delta^{-2})\). This gives \(O_N(t^{1+2\eta}D(1+\lambda\delta)^{-N})\ll t^{1+2\eta}/j\) by \(\lambda\delta\gg\sqrt{Dj}\). Sum all dyads and choose \(\eta\) small for the prescribed \(\varepsilon\), proving (1) and (2).

An [independent angular audit](cap-overlap-audit.md) checks cap multiplicities, the small \(\lambda\delta^2\) case, the sharp edge and the axial tail. Under the norm-preserving rotations of the unrestricted-height expansion, the whole packet \(|\ell|^2=j\) can be relabeled without changing its radius. The fixed original vector in (1) uses unfolded marks. For an inclusive physical shell shift the integer endpoint by \(1/2\) before Poisson, as explained in the [fixed angular mode note](all-fixed-angular-frequencies.md). No absolute convergence is asserted over unrestricted \(j\).

## Uniformity at every frequency, with a logarithmic loss

In fact (1) can be strengthened to an absolute-constant estimate for **every** nonzero \(\ell\), without a polynomial truncation:
\[
 \sum_v|I_v(\ell)|\ll \frac{t}{j}\bigl(1+\log(2+t j)\bigr)^2.  \tag{3}
\]
This asserts summability over all directions at one frequency; radial summation still requires signs. If \(U\le1/j\), positivity already proves (3). Otherwise omit \(0<d<1/j\) at the absolute cost \(O(t/j)\). There are \(O(1+\log(2+tj))\) dyadic \(D\)'s left.

For \(d\asymp D\), use **one** smooth low block \(0\le m/\sqrt d\lesssim1\) of scale \(M=\sqrt D\) and higher dyads \(m/\sqrt d\asymp L\ge1\) of scale \(M=L\sqrt D\). No lower positive lower bound on \(m\) is needed in the low block: \(W\) is smooth up to zero with bounded derivatives there, and every occurrence of \(m\) after scaled differentiation is \(O(M)\). Cutoffs in the dimensionless ratio \(m/\sqrt d\) have the same scaled symbol bounds. In the high blocks each of the derivative estimates for the weight has an extra \(O_{N,k}((1+L)^{-N})\) by the theta formula. Keep this factor through integration by parts. The primitive cap-overlap bound is now \(O((1+L)^2)\), where \(L=1\) in the low block. Use \(\delta=\min(c_0,(M/(At))^{1/2})\) for fixed small \(c_0>0\). If it is capped because \(M/(At)\) is large, subdivide the sphere into a fixed atlas of sufficiently small caps, and observe that \(At\ll M\). In this case, at a fixed direction all the marks of the given height dyad have \(h(t-rs_v\cdot\sigma)\ll M\), and the primitive count bounds the number of all the marks by \(O((1+L)^2)\). All fixed chart derivative bounds follow from \(At\ll M\). For the radial arguments we still have \(\lambda\delta\gg\sqrt{Dj}\), since \(D\le4t+1\), and \(D\ll t^2\delta^2\). The near/far argument above now gives
\[
 \ll_N (t/j)(1+L)^{-N}
\]
for each \(D,A,L\), after absorbing the at-most-quadratic growth of overlaps. The number of dyadic \(A\)'s with \(AD\ll tM\) is \(O(1+\log_+(tL/\sqrt D))\). Summing the geometric \(L\)-blocks and then the remaining \(D\)-blocks gives (3). The smooth symbols and primitive count used in this argument have absolute constants independent of \(j\).

The second logarithm can be removed:
\[
      \sum_v|I_v(\ell)|\ll \frac{t}{j}\left(1+\log(2+tj)\right),
                \qquad j=|\ell|^2\ge1.                            \tag{4}
\]
Here is the additional height summation at each \(D,L\). For \(\lambda\delta_A^2\ge1\), count all dyadic heights *together* near a pole of the angular phase. If a center of dyadic height \(A\) has distance \(O(2^p\delta_A)\) from the pole for \(p\ge0\), its determinant-normalized value at that same pole is \(O((1+L)(1+4^p))\). Thus the number of all these marks across every height is \(O((1+L)^2 16^p)\). For the central caps use \(\lambda^{-1}\); for a separated annulus \(p\ge1\) (starting after a fixed large constant) use
\(\delta_A^2(1+c\,2^p\lambda\delta_A^2)^{-N}\ll_N\lambda^{-1}2^{-pN}\).
The whole sum in this regime is \(O((1+L)^2/\lambda)\), with arbitrary extra high-\(L\) decay from the symbol. Heights with \(\lambda\delta_A^2<1\) use their previous separate bound \(O((1+L)^2/(\lambda^2\delta_A^2))\). The geometric sum of \(\delta_A^{-2}=At/M\) over these heights is \(O(t^2/D)\) by \(A\ll tM/D\). This is admissible with the radial length \(D\). In the far-normal region the dyadic parameters \(\lambda\delta_A\) increase geometrically as the heights decrease, and their minimum is \(\gg\sqrt{Dj}\gg1\), since \(d<1/j\) was removed by positivity. Their decaying factors therefore sum to \(O_N((1+\sqrt{Dj})^{-N})\) up to constants. If the cap radius was clamped to a fixed chart radius, all such \(A\) satisfy \(At\ll M\); at one fixed direction all of their normalized values are \(O(1+L)\), so these heights are counted together by \(O((1+L)^2)\). Smooth partitioning among a fixed number of charts is harmless. Summing \(L\) now costs a constant, and only the \(O(1+\log(2+tj))\) determinant dyads remain. The separate angular reviewer also checked this simultaneous height argument.
