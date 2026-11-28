# A polar cap at the pointwise sphere error scale

For real \(D\) with \(|D|\le Ct\), and \(1\le K\le t/4\), consider integer plane heights \(h\) below the north pole of the sphere of radius \(\sqrt{t^2-D}\). At height \(t-h\) its transverse squared radius is \(x_h=h(2t-h)-D\). Write \(P(x)=\#\{v\in\mathbb Z^2:|v|^2\le x\}-\pi x_+\), with \(P(x)=0\) for \(x<0\). Then
\[
 \sup_{K'\le K}\left|\sum_{1\le h\le K'}P(x_h)\right|
 \ll_{C,\epsilon} t^{2/5+\epsilon}K^{11/10}.                    \tag{1}
\]
In particular both opposite caps with \(K\le t^{6/11}\) satisfy the original \(O_\epsilon(t^{1+\epsilon})\) error in their sharp transverse circle counts. This includes every sharp inward determinant offset \(0\le D\le4t\). Taking the difference of two such estimates gives the two caps in a sharp interval of determinants. The statement refers to errors against the sum of the transverse areas at the actual integer heights.

To prove it, first remove \(h\le C_1(C)\); individually each gives \(O_C(1+t^{1/3})\) by the elementary circle bound. One proof of the latter is to convolve the disks of radii \(r\pm\delta\) with a positive smooth bump of mass one supported in a disk of radius \(\delta\). They sandwich the original disk, and Poisson summation, the Bessel \(J_1\) bound, and absolute summation of planar frequencies give \(O(r\delta+r^{1/2}\delta^{-1/2}+1)\). Use \(\delta=r^{-1/3}\) for \(r\ge2\).

For each remaining possibly incomplete block \(h\asymp B\), \(h\le t/4\), we have \(x_h\asymp tB\). Smooth by the same positive disks with \(N=t^{1/5}B^{4/5}\) and \(\delta=N^{-1/2}\). The cost in zero-frequency areas over the block is \(O(t^{1/2}B^{3/2}N^{-1/2})\). Poisson summation for the smoothed disk uses the radial Fourier transform \(rJ_1(2\pi r|\xi|)/|\xi|\), taking \(r=\sqrt{x_h}\pm\delta\). Its leading oscillations have amplitude \(O((tB)^{1/4}n^{-3/4})\) at \(n=|\xi|^2\). Their normalized amplitude as a function of \(h/B\) has bounded total variation, and the extra phase from \(\pm\delta\) is independent of height. The absolute total from the asymptotic remainder is \(O(B(tB)^{-1/4})\), since \(\sum_{\xi\ne0}|\xi|^{-5/2}\) converges. The smoothing factor is \(O_A((1+\sqrt{n/N})^{-A})\).

For \(f_n(h)=\sqrt{n x_h}\) put \(F=\sqrt{ntB}\). The third derivative has magnitude \(\asymp_C F/B^3\), by the explicit expression \(3\sqrt n\,(t^2-D)(t-h)/x_h^{5/2}\). The usual one-step differencing followed by the second derivative test gives
\[
 \sum_{h\asymp B}e(f_n(h))\ll F^{1/6}B^{1/2}+BF^{-1/6},
\]
uniformly for subintervals. For clarity, writing \(\lambda=F/B^3\), if \(B^{-3}\ll\lambda\ll1\) take a differencing length \(H\asymp\lambda^{-1/3}\). The differenced second derivatives are \(\asymp j\lambda\), so the squared bound is \(O(B^2/H+B^2\sqrt{H\lambda}+B(H\lambda)^{-1/2})\). If \(\lambda\gg1\) the first term of the asserted bound exceeds the trivial estimate.

Sum radially, using \(r_2(n)\ll_\epsilon n^\epsilon\), and the two derivative-test terms cost
\[
 \ll_\epsilon t^\epsilon
 [ t^{1/3}B^{5/6}N^{1/3}+t^{1/6}B^{7/6}N^{1/6} ].
\]
With the chosen \(N\) these bounds are \(t^{2/5}B^{11/10}\) and \(t^{1/5}B^{13/10}\). The zero-frequency area error equals the first bound and \(B\le t\) absorbs the second. Summing the dyadic blocks proves (1). This controls an edge sector of the full projector in [the propagation calculation](kl-ramanujan-propagation.md); the central range of heights requires additional cancellation.
