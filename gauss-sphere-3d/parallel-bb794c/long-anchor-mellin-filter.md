# Removing discrete Mellin frequencies by averaging the trace length

The chordal radial profile in the arithmetic group's long-anchor test is
independent of the trace scale \(A\). Its scalar transform after
adjunction is, up to the fixed trace normalization,
\[
 \frac1{T^2}\sum_f b_f H_T(2r_f)
  \sum_{h\in I}\sum_a (a/A)W(a/A)\lambda_f(a^2-h).
\]
Here \(T=R^\eta\); the smooth output \(H_T\) is bounded on the main
band \(|2r_f|\asymp T\), and \(|b_f|\ll T^\epsilon\). This has no
additional \(1/A\) in the inner quadratic sum. In particular even a
hypothetical square-root estimate for each \(a\)-sum followed by
square-root cancellation across the spectral family and the shifts
would yield a size scale \(\sqrt{AR}/T\), above \(R\) when
\(A>RT^2\). This comparison describes available size savings, not a
lower bound on the signed arithmetic expression.

## A filter of bounded total variation

Fix \(M_0>0\) and \(C>0\). Suppose the possible frequency exponents
are \(z=\sigma+i\omega\), with \(\sigma\) in a bounded interval and
with only finitely many prescribed exponents for bounded \(|\omega|\).
Assume none of the prescribed exponents is zero. For any fixed
integer \(B\) one can construct probability-normalized real signed
measures \(\mu_R\), with total variations bounded independently of
\(R\), supported on \(R^{M_0}\le A\le R^{M_1}\) for a fixed
\(M_1>M_0\), such that
\[
  \left|\int A^{\sigma+i\omega}d\mu_R(A)\right|
   \ll_{B,C}(1+|\omega|)^{-B} R^{-C}
\]
at all the indicated exponents. At any prescribed bounded frequencies
the moments actually vanish, and finitely many derivatives in \(z\)
may be required to vanish there as well. Include conjugate exponents
whenever real coefficients are required.

To prove this take a real nonnegative \(p\in C_c^\infty((0,1))\)
of integral one, \(P(z)=\int p(u)e^{zu}du\). For
\(\sigma\) in the compact interval, integration by parts gives
\(|P(\sigma+i\omega)|\le C_b(1+|\omega|)^{-b}\). Choose fixed
\(U\) so that this is at most \(e^{-1}\) for \(|\omega|\ge U\).
In \(\log A\), start with a translation by \(M_0\log R\) of
the convolution power \(p^{*m}\), where
\(m=\lceil(C+2+M_0\max(0,\sup\sigma))\log R\rceil\).
Its moment is \(R^{M_0z}P(z)^m\). Use one factor for the rapid
\(\omega\)-decay and the other \(m-1\) factors for the claimed
power saving. Finally convolve on the log scale with a fixed smooth
compact real signed kernel \(q\) of integral one. Choose it to have
the required finite zeros by applying the constant-coefficient
differential operator with multiplier
\(\prod_{z_j}(1-z/z_j)^{e_j}\) to another compact smooth
probability bump in \((0,1)\). Such a multiplier is obtained with
\(-d/du\) on the bump. This proves the assertion including support
and variation. The latter is at most \(\|q\|_1\), since the long
convolution has unit positive mass. The assertion holds also with
polynomial factors in \(\log A\), by taking the specified multiplicities
at bounded exponents and allowing a slightly larger \(m\) at high
frequencies.

## Its role in the quadratic lift

For each source representation use the unrestricted fixed test
Kirillov vector described in [Templier and Tsimerman, §§2.4,
6.1–6.4](https://arxiv.org/pdf/1106.1139).
At height \(y=A^{-2}\) its product with the conjugate ground
theta isolates the negative Fourier row \(-h\).
The individual coefficient identity has prefactor \(A^{3/2}\):
the input Fourier coefficient has \(d^{-1/2}\asymp A^{-1}\) and
the theta gives \(y^{1/4}=A^{-1/2}\).
More precisely, if \(V(x)=xW(x)\), in the positive Kirillov
coordinate \(x=d/A^2\) choose
\(\sqrt{x}V(\sqrt{x+h/A^2})\exp(2\pi(x+h/A^2))\), up to the
fixed source normalization and the two signs of the theta index.
Then its smooth compact-shape dependence on \(h/A^2\) can be
expanded in powers of that parameter; the supports remain in one
fixed compact positive interval.

A tempered output Whittaker at \(4\pi hy\) has leading powers
\(y^{1/2\pm i\tau}\); at \(\tau=0\) there may be a logarithm.
Its leading trace powers are consequently \(A^{1/2\pm2i\tau}\) and
are admissible for the preceding filter. For an exceptional fixed
output parameter \(\tau=i\nu\), they are \(A^{1/2\pm2\nu}\).
When an exponent is zero its associated term must be dealt with
separately, as every unit-mass average preserves it. The discrete
series of large holomorphic weight starts in the positive power of
\(y\) and therefore already decays. The usual weight-one-half theta
residue has no negative coefficient; the conjugate and any
weight-three-halves endpoint representation must retain the actual
Fourier sign. In a genuine discrete series at weight \(3/2\) the
nonzero Whittaker branch is \(y^{3/4}\), which would produce a
constant in \(A\). Absence or presence of a **negative-index
anti-holomorphic weight \(3/2\)** vector for the specified multiplier
is a specific check, not an automatic consequence of omitting
positive-index holomorphic forms.

For any finite list of output weights and representations, with the
above zero-exponent cases omitted, the conclusion for the leading
powers is rigorous and uniform in \(A\), by the elementary
Whittaker expansion, including repeated exponents. At general source
and output parameters the argument additionally needs polynomial
Sobolev bounds in the source parameter for the mixed-weight vector,
summability or explicit truncation of the full weight and Casimir
expansion, and a uniform first omitted small-argument Whittaker
bound. The small parameter \(h/A^2\) is exceptionally favorable
when \(M_0\) is large; the mixed weights and multiplicities still
have to be summed before promoting finite truncation to a complete
discrete projection. Formulae with implied constant depending on
the source representation in the fixed-form TT theorem alone do
not perform this step. The scalar continuous Eisenstein parameter
is unrestricted and can be arbitrarily close to zero, so its
remaining finite real interval is a different problem. Indeed the
Poisson kernel on the real Mellin line gives
\[
 \int_{\mathbb R}
 \frac{(1/2)A_0^{-iv}}{\pi(1/4+v^2)}
       \left(\int A^{1/2+iv}d\mu_R(A)\right)dv=\sqrt{A_0},
 \qquad A_0=R^{M_0}.
\]
This identity holds for every finite unit-mass measure supported at
\(A\ge A_0\), signed or positive. It excludes an argument relying
only on absolute uniform smallness of the complete real-frequency
average.

## The zero exponent for the actual multiplier

The anti-holomorphic cusp possibility just identified is absent here.
Conjugation would give a holomorphic cusp form \(g\) of weight
\(3/2\) with multiplier \(\overline{\nu_\theta}=\nu_\theta^3\)
on \(\Gamma_0(4)\). The ordinary holomorphic theta function has
no zero in the upper half-plane by its Jacobi product. Its cusp
orders at infinity and zero are zero (Poisson for the latter).
Its order at \(1/2\) is \(1/4\): with the width-one scaling
\(z\mapsto z/(2z+1)=1/2-1/(4(z+1/2))\), Poisson on
\(\sum_m(-1)^m\exp[-\pi i m^2/(2(z+1/2))]\) gives a nonzero
constant times a shifted theta with indices \((n+1/2)^2\); the two
minimal terms have the same phase. Therefore \(\theta^3\) has order
\(3/4\) there. The multiplier prescribes exponents in
\(3/4+\mathbb Z\) for every such \(g\) in that trivialization.
Consequently \(g/\theta^3\) is holomorphic at all cusps and in the
interior, so is constant on the compact modular curve. Vanishing
at infinity forces it to vanish identically. This proves that
\(S_{3/2}(\Gamma_0(4),\nu_\theta^3)=0\). The endpoint parameter
\(\tau=i/4\) splits at adjacent weights \(-3/2,1/2\), by the
weight raising/lowering norm \(\tau^2+(k-1)^2/4\) at \(k=1/2\).
Its positive holomorphic constituent has no negative Fourier mode
even after weight differentiation, leaving no discrete
zero-exponent term in the specified output row.

## Uniform extension to the full metaplectic cuspidal output

Here the flexibility to choose \(M_0\) arbitrarily large is important.
The following truncation and ODE argument supplies the uniform step
referred to earlier for the polynomial-size range \(r_f\le R^b\),
where \(b>0\) is any fixed exponent. It concerns the **metaplectic
cuspidal output** of the scalar family. It makes no estimate for
either continuous component from its absolute spectral mass.

Use the theta product and Kirillov vector described above. Expand
the latter twice in \(h/A^2\), using the finite Taylor terms as
separate vectors independent of \(A\), with prefactors
\((h/A^2)^j\). All orders of the compact-shape Kirillov norms of
the remainder divided by \((h/A^2)^2\) are bounded in the same way
as those of the original fixed shape. For a source representation
of Casimir \(1/4+r_f^2\), the three Lie operators in its unitary
Kirillov realization are, up to numerical constants, multiplication
by the coordinate, its logarithmic derivative, and a second-order
operator with coefficients combinations of the coordinate, its
inverse and \((1/4+r_f^2)/x\). On a fixed compact subset of the
positive axis one therefore has derivative bounds of order \(j\)
of size \(O_j((1+|r_f|)^{2j+C_0})\). If converting from the
isometric Kirillov normalization to Hecke eigenvalues a polynomial
Rankin factor suffices, as in the project's initial adjunction.
These estimates pass to the product with the fixed theta vector:
every fixed Lie derivative of the ground theta has cusp growth at
most height to the power \(1/4\), since its zero row is the value of
a fixed Schwartz function at zero and its nonzero rows decay.
The source vector and its Lie derivatives have zero constant term
at each cusp. Horizontal Poincaré on each closed cusp horocycle
therefore absorbs a factor of height using one more right Lie
derivative; the unipotent derivative in these coordinates equals
height times the coordinate \(x\)-derivative, up to bounded rotation
of the Lie generator. Integrating proves the required ordinary
inhomogeneous product Sobolev bounds
\[
   \|F\|_{H^j}\ll_j R^{b(2j+C_1)} .
\]
For a nonsingular source cusp use Poincaré with its fixed nontrivial
translation phase. The same proof handles each of the Taylor
vectors and its uniformly bounded rescaled remainder.

On the fixed metaplectic quotient let \(\mathcal C\) be the
Casimir and \(\partial_K\) its right rotation generator. A positive
elliptic second-order operator may be chosen as
\(c_0+c_1\mathcal C-c_2\partial_K^2\), with sufficiently large
positive rotation coefficient and Casimir sign giving the
positive horizontal symbol. Its eigenvalue on each unitary
\((p,\tau)\)-line is comparable with
\(1+p^2+|\tau|^2\), also on discrete-series constituents where
\(|\operatorname{Im}\tau|\ll |p|+1\). These commuting spectral
projectors preserve cuspidal and continuous Hilbert subspaces.
At height \(y=A^{-2}\) a Sobolev point bound is
\(|F(g)|\ll A^{C}\|F\|_{H^{j_0}}\) for fixed \(C,j_0\).
For example the greatest cusp height of its reduction is
\(O(1/y)\); local Sobolev on a fixed hyperbolic group ball incurs
at most a fixed power of this height from its overlap with a
fundamental domain. This bound also holds for the Fourier row and
for a fixed right derivative. Thus with \(J>2b+2\), the
projection to \(|p|+|\tau|>R^J\) of the cuspidal part is
negligible to any prescribed power of \(R^{-1}\), even after
multiplication by any fixed power of \(A\le R^{M_1}\). Increase
the order of the Sobolev bound after fixing \(M_1\); every extra
derivative saves \(R^J\) and costs at most \(R^{2b}\).
For negligibility of the Taylor remainder on the *lower* part one
uses its factor \((h/A^2)^2\) and the sharper uniform mode bounds
in the following paragraphs, avoiding any need to make a crude
Sobolev exponent smaller than its Taylor gain. Equivalently expand
to a fixed order greater than \((C+3)/2\) in the crude point bound;
all additional retained powers are easier than the leading one.

It remains to work on modes \(|p|+|\tau|\le R^J\). At fixed
level their number with multiplicities and weights is polynomial in
\(R^J\). This follows from the fixed weight principal-series Weyl
upper bound, the dimension bound in holomorphic weight, and the
single K-type multiplicity in each representation. Evaluate a
unit vector's \(-h\) Fourier row and its logarithmic derivative at
\(x_0=R^{-2J-4}\), or height \(y_0=x_0/(4\pi h)\).
By the same Sobolev bound for a joint eigenvector both values are
\(O(R^{C_J})\) for some constant independent of the eventual
choice of \(M_0,M_1\). The log derivative on this horocycle is a
right diagonal derivative at angle zero. This point bound on the
entire normalized row includes its unknown arithmetic Fourier
coefficient.

For the real principal series at \(x=4\pi h/A^2\) the Frobenius
solutions of the signed Whittaker ODE are
\[
 x^{1/2\pm i\tau}e^{-x/2}\,
 {}_1F_1(1/2\pm i\tau-p';1\pm2i\tau;x),
\]
where the Whittaker index \(p'\) contains the actual sign of the
Fourier mode. On \(0<x\le x_0\) their analytic factors are
\(1+O(R^{C'_J}x)\), with \(x\partial_x\) of the factors bounded
likewise; directly from the power series one may take
\(C'_J=J+O(1)\). Indeed the denominator in its \(n\)-th ratio is
\((n+1)(n+1\pm 2i\tau)\), and the numerator has size
\(O(n+1+R^J)\). Their log-derivative determinant after division by
the powers at \(x_0\) equals \(-2i\tau(1+O(x_0))\), also directly
from Abel's identity for the Whittaker ODE. Real cuspidal
\(\tau\ne0\) have a positive distance from zero since there are
finitely many principal-series representations at bounded Casimir.
Thus their two power coefficients, determined from the two
evaluations at \(x_0\), are \(O(R^{C''_J})\). The repeated root
\(\tau=0\) has the standard logarithmic second solution, obtained
by parameter differentiation, with the same conclusions up to
logarithms. The finitely many complementary parameters have fixed
exponent separation; outside the separately analyzed endpoint
their exponents satisfy \(|\operatorname{Im}\tau|<1/4\) in this
weight class. In all these cases after multiplication by
\(A^{3/2}\) and by the polynomial number and norms of source and
output coefficients, keeping just the two principal powers leaves
\[
    O(R^{C'''_J} A^{-1})
\]
for large enough \(M_0\). Fixed logarithmic factors are absorbed
by increasing \(C'''_J\). The displayed bound also absorbs all
\(j\ge1\) Taylor terms, because the real part of the largest
unfiltered leading exponent is at most one and the factor
\(h/A^2\) is gained. Any chosen target precision follows by a
larger fixed \(M_0\).

For a higher anti-holomorphic discrete series set
\(\nu=(k_{\min}-1)/2\), so \(\nu\ge 5/4\) here. Its nonzero
Fourier solution is the regular branch
\(x^{1/2+\nu}e^{-x/2}{}_1F_1(1/2+\nu-p';1+2\nu;x)\).
The same ratio estimate makes its analytic factor close to one
at all \(x\le x_0\). Bounding its value by \(R^{C_J}\) at \(x_0\)
therefore bounds it at \(x\) by
\(O(R^{C_J}(x/x_0)^{1/2+\nu})\).
Since \(x/x_0\ll R^{2J+6}/A^2\), one can replace this power by
its value at \(\nu=5/4\), and the \(A^{3/2}\) prefactor is
admissible. Positive holomorphic representations have no negative
Fourier row at any of their weights.

All power factors at the leading real and complementary cuspidal
frequencies now have coefficients independent of \(A\) and
bounded in total by a fixed \(R^{C^*_J}\); this includes the
factors from \(h\) and the bounded-variation errors of the
original arithmetic weights. Choose \(M_0\) after \(J\), then
apply the filter with power saving greater than \(C^*_J\) plus
the required final precision. Its ensuing choice of \(M_1\) only
increases the number of derivatives in the high-tail argument.
This proves arbitrary-power suppression of the whole metaplectic
cuspidal Fourier contribution for the source family
\(r_f\le R^b\) in the long-averaged chordal test. Low/very high
source truncation in the original problem and the comparison of
its constant term with noncentral times are the arithmetic
group's independent input. The measure remains bounded in total
variation throughout, so these estimates can be applied uniformly
in the allowed range of \(A\).
