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
