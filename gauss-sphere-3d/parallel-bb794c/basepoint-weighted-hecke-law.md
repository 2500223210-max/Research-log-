# The basepoint weight has a square bias of known size

Let \(b_f=c_f(1)G_f(I)/r_f\) on the real classical cuspidal spectrum with \(r_f>0\), in the [weight-one lift conventions](theta-projection-and-half-cusp.md). All measures below are the unnormalized invariant hyperbolic volumes of that calculation. For a fixed \(W\in C_c^\infty((1,2))\) and \(K\to\infty\), the signed first moment is
\[
 \sum_f b_f\lambda_f(d)W(r_f/K)=
 \frac{2K^2}{\pi^{3/2}}\left(\int_0^\infty v W(v)\,dv\right)
     \frac{1_{d=\square}}{\sqrt d}
 +O_{\varepsilon,\delta,W}\left(K^{1+\varepsilon}d^\varepsilon+
                   \frac{d^{1/2+\varepsilon}}K\right).                 \tag{1}
\]
This holds uniformly for \(d\le K^{2-\delta}\). For a square \(d=n^2\) it holds in the substantially larger range \(n\le K^{2-\delta}\), for each fixed \(\delta>0\). Selberg and Dirichlet GRH are not needed.

## Geometry and spectral cutoff

The per-eigenspace adjunction identifies the left side with \(\sqrt\pi/(2\sqrt d)\) times the Bianchi cuspidal point-packet sum with multiplier \(h_K(\rho)=2W(\rho/(2K))/\rho\), extended evenly on the real line. The full geometric side at \(I\) is a sum over the actual integral positive time \(a\), weighted by \(r_3(a^2-d)\) and by the radial kernel at \(w=\operatorname{arcosh}(a/\sqrt d)\). In particular a center orbit occurs once when \(d=n^2\), from \(nI\), and its multiplicity in the unrolled geometric sum is one. For nonsquare \(d\) every nonempty term has \(\sinh w\ge d^{-1/2}\), since its spatial length is at least one. For \(d=n^2\), every other nonempty term has \(a\ge n+1\), hence \(w\gg n^{-1/2}\).

To use an arbitrarily smooth spectral dyad, write \(h_K=K^{-1}F(\rho/K)\) on the real axis with \(F\) an even bump supported away from zero. Truncate its inverse ordinary Fourier transform in the scaled variable to time \(|u|\le K^\gamma\), smoothly, with \(0<\gamma<\delta/3\). Schwartz decay gives difference \(O_{A,B}(K^{-A}(1+|\rho|/K)^{-B})\) on the real spectrum for all \(A,B\). On \(\mathbb H^3\) the radial inverse at \(w>0\) is the sine integral of \(\rho h_K(\rho)\) divided by \(2\pi^2\sinh w\). Hence the kernel of the truncated multiplier vanishes for \(w>C K^{-1+\gamma}\). The above spacing now excludes all but the listed central orbit. This spectral approximation may be made before taking the geometric side: on the scalar cuspidal side the known individual bound \(b_f\ll_\varepsilon(1+r_f)^\varepsilon\), fixed polynomial coefficient bounds and the two-dimensional Weyl upper bound absorb the error for polynomial \(d\). The identities on nonzero real eigenspaces permit this comparison directly even with multiplicities.

At zero geometric distance the inverse radial transform gives \((2\pi^2)^{-1}\int_0^\infty h_K(\rho)\rho^2d\rho\), equal to \(4K^2\int v W(v)dv/\pi^2\) up to arbitrary power errors after truncation. The Bianchi constant and bounded exceptional projections removed in taking the cuspidal part cost at most \(O(d^{1/2+\varepsilon}/K)\) after normalizing. Indeed the finite packet has mass \(O(d^{1+\varepsilon})\) and each fixed cuspidal exceptional form is bounded; the constant is bounded as well. For these parameters the truncated multiplier is \(O(1/K)\), by its compactly truncated Fourier integral at bounded imaginary argument. Any residual term at this point is covered by the explicit Eisenstein residues. On the two continuous cusp series, the [exact point and packet formulas](continuous-spectrum.md) bound the product after division by \(\sqrt d\) by \(O_\varepsilon(d^\varepsilon(1+|\rho|)^{1+\varepsilon})\). This uses the fixed-character classical bound on \(1/L(1+i\rho,\chi_{-4})\) and the ordinary functional equation of \(\zeta\). Integration against the multiplier costs \(O_\varepsilon(d^\varepsilon K^{1+\varepsilon})\). These estimates prove (1).

## Consequences for a proposed mean-square saving

At \(d=1\) every real eigenspace separately satisfies
\[
 \sum_{f:r_f=r} b_f=
       \frac{\sqrt\pi}{8r}\sum_{u:\rho_u=2r}|u(I)|^2\ \ge0 .
\]
Here the packet \(P_1\) is precisely the point mass at \(I\) divided by four: Gaussian reduction gives one orbit and its projective stabilizer has four elements. The dyadic smooth main term in (1), for any nonzero nonnegative bump, and the \(O(K^2)\) classical level-four Weyl upper bound imply
\[
                \sum_{K<r_f<2K}|b_f|^2\gg K^2 .
\]
This directly rules out a factor \(K\) saving in the second moment. It is sufficient to use the smooth test as in (1). For the sharp first moment the point heat kernel also gives
\[
 \sum_{K<r_f\le2K}b_f\sim 3\pi^{-3/2}K^2 .
\]
Indeed the Bianchi heat kernel diagonal has leading term \(4(4\pi t)^{-3/2}\) at this orbifold point, and the two continuous contributions to spectral mass up to \(T\) are \(O_\varepsilon(T^{2+\varepsilon})\). The positive heat Tauberian theorem and partial summation give the displayed normalization.

## Square-index Dirichlet polynomials retain an explicit main term

For \(n l^2\le K^{1+\eta}\) with small \(\eta>0\), apply (1) to \(d=n^2\). Even the longest indices here are well inside its enlarged range. For example for coefficients \(|a_{n,l}|\le (nlK)^\varepsilon/(l\sqrt n)\) and uniformly smooth bumps \(W_{n,l}\) in the same compact interval, one obtains
\[
 \sum_f b_f\sum_{n l^2\le K^{1+\eta}}a_{n,l}\lambda_f(n^2)W_{n,l}(r_f/K)
 =
 \frac{2K^2}{\pi^{3/2}}\sum_{n,l}\frac{a_{n,l}}{n}
           \int v W_{n,l}(v)\,dv
 +O(K^{3/2+O(\eta)+O(\varepsilon)}).
\]
The error follows by absolute summation since \(\sum_{nl^2\le L}1/(l\sqrt n)\ll\sqrt L\). Slight symbol-derivative losses \(K^{O_j(\eta)}\) are admissible by using a sufficiently wider time cutoff and then choosing \(\eta\) small. The sum has the square-index shape of a symmetric-square approximate functional equation, including the local character on the square divisor inside its coefficients. The [high Hermite reduction](quadratic-anchor-hermite-pair.md) gives just such an Eisenstein component. To use this result in the full shell one must still insert the actual archimedean weights and both sides of that functional equation, combine any main terms with the other spectra, and control the bounded-parameter metaplectic cusp coefficients. The signed polynomial calculation alone makes no assertion about the size of the original sphere remainder.
