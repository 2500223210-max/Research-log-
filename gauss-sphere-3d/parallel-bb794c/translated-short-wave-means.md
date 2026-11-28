# Translation-uniform signed means of the sharp ball

Let \(D(r)=N(r^2)-4\pi r^3/3\), \(W\) be smooth with compact support in \((0,1)\), and \(0\le s\le1\). In particular \(s\) may depend on the large real \(T\) without any Diophantine restriction. The [signed near-square wave estimate](radial-square-offset-band.md) gives, for fixed \(\delta>0\) and \(T^\delta\le H\le T\),
\[
 \left|\frac1H\sum_k W((k-T)/H)\frac{D(k+s)}{k+s}\right|
 \ll_{\varepsilon,\delta,W}T^\varepsilon
 \begin{cases}
  1+T^{3/4}H^{-9/8},&\text{unconditionally},\\
  1+T^{3/4}H^{-5/4},&\text{assuming Dirichlet GRH}.
 \end{cases}                                                    \tag{1}
\]
Thus in this averaged problem the target scale holds for every real translate starting at window length \(T^{2/3}\) unconditionally or \(T^{3/5}\) conditionally. The stronger fixed-rational [logarithmic profile](rational-short-window.md) determines a sign and coefficient at those shifts in its own range. Formula (1) is a signed average and does not control \(|D|\) averaged inside the sum.

For a direct proof, convolve the ball in Euclidean space with a radial Schwartz probability density whose Fourier transform \(F\) is smooth and supported in the unit ball, at scale \(1/T\); a squared Schwartz inverse transform of a real radial frequency bump gives such a density. For \(r\asymp T\) the pointwise normalized error is
\[
 \ll_B T^{-1}\sum_{v\in\mathbb Z^3}(1+T||v|-r|)^{-B}
 \ll_\varepsilon T^\varepsilon ,
\]
by \(r_3(n)\ll_\eta n^{1/2+\eta}\) and annular summation. At lengths comparable to \(r\) one has \(T|\sqrt n-r|\asymp |n-r^2|\), uniformly in the fractional part of \(r^2\). This includes points precisely on the surface under either endpoint convention. Poisson therefore leaves the usual cosine waves with \(j\le T^2\), weight \(F(\sqrt j/T)\), and a total normalized sine term \(O(T^{-1}\log(2T))\).

Write \(T_0=\lfloor T\rfloor\) and absorb the bounded change of center into a uniformly smooth testing family at scale \(H\). Summing the positive wave over \(k\) by Poisson yields
\[
 \sum_{n\in\mathbb Z}e((T_0+s)\sqrt j)\,
          \widehat W_H(H(n-\sqrt j)),
\]
up to the immaterial choice of sign in the Fourier transform. Here \(\widehat W_H\) and all its derivatives are uniformly Schwartz; the usually present factor \(e(-T_0 n)\) is identically one. The other wave is its sign-reversed counterpart (apply the estimate also to conjugated weights). The square frequencies cost \(O_\varepsilon(T^\varepsilon)\) absolutely. For \(\sqrt j\asymp M\le T\), all but the unique integer \(n\) within \(1/2\), and the range \(|u|=|j-n^2|>M/4\), cost \(O(T^{-A})\) by the arbitrary decay in \(H\ge T^\delta\), enlarging the decay order depending on \(\delta,A\).

Put \(U\asymp |u|\ge1\). In normalized coordinates \(n/M,u/U\) the extra factor and all its rescaled derivatives are \(O_N((1+HU/M)^{-N})\). Indeed \(\sqrt{n^2+u}-n=u/(\sqrt{n^2+u}+n)\); differentiating the fixed smooth weights preserves arbitrary decay after lowering \(N\) by a fixed amount. Smooth separation on a compact enlarged box, equivalently Fourier expansion or partial summation, allows the near-square estimate with the same decaying factor. The proof there works directly with this bounded smooth amplitude. The real endpoint \(T_0+s\) is within one of a sufficiently large integer and is in its admitted endpoint range. The differences between dyadic scales comparable to \(T\) and the nearest integer in that estimate affect only constants, and the argument applies on \(M\ll T\).

For the unconditional line the nonconstant part on this dyad is at most \(T^\varepsilon (T/M)^{1/4}U^{9/8}M^{-3/8}(1+HU/M)^{-N}\). On summing the \(U\)'s this costs \(T^\varepsilon T^{1/4}M^{1/2}H^{-9/8}\). For the conditional line replace \(9/8,3/8\) by \(5/4,1/2\), giving \(T^\varepsilon T^{1/4}M^{1/2}H^{-5/4}\). Summing the \(M\)-dyads proves (1).
