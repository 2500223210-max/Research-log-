# The quarter-parameter Eisenstein resonance on the negative row

Use the unitary Petersson weights and the ordinary theta multiplier
on \(\Gamma_0(4)\), with the singular cusp at infinity normalized to
unit incoming constant term. Let \(E_{\infty,k}(z,s)\) have
constant term \(y^s+\varphi_{\infty\infty,k}(s)y^{1-s}\)
at infinity. Write
\(\xi(s)=\pi^{-s/2}\Gamma(s/2)\zeta(s)\). In this normalization
[Petridis, Raulf and Risager, equations (3-9) and (3-10)](https://msp.org/ant/2014/8-7/ant-v8-n7-p01-s.pdf)
give
\[
 \varphi_{\infty\infty,1/2}(s)
      =\frac{1}{2^{4s-1}-1}\frac{\xi(4s-2)}{\xi(4s-1)} .
\]
The complete two-cusp scattering matrix at weight \(1/2\) is
holomorphic at \(s=1/4\): the common local denominator
\(1-2^{-(4s-1)}\) has a simple zero canceled by the reciprocal of
the simple pole of \(\xi(4s-1)\). In particular the displayed
diagonal value is
\[
 \varphi_{\infty\infty,1/2}(1/4)=-\pi/(6\log2),
\]
since \(\operatorname{res}_{0}\xi=-1\) and
\(\xi(-1)=\xi(2)=\pi/6\).

The raising operator takes the incoming coefficient \(y^s\) to
\((s+k/2)y^s\) and the outgoing coefficient \(y^{1-s}\) to
\((1-s+k/2)y^{1-s}\). Initially intertwine the absolutely
convergent Eisenstein series for \(\Re s>1\), and then continue:
\[
 R_kE_{\infty,k}(s)=(s+k/2) E_{\infty,k+2}(s),\qquad
 \varphi_{\infty\infty,-3/2}(s)=
   \frac{s-3/4}{1/4-s}\varphi_{\infty\infty,1/2}(s).
\]
Thus \(\varphi_{\infty\infty,-3/2}\) has the genuine simple
residue \(-\pi/(12\log2)\) at \(s=1/4\). The entire scattering
row at that weight has at most a simple pole there by the same
intertwining.

For completeness, the weight \(1/2\) Eisenstein series itself
is regular at \(1/4\). A hypothetical leading polar coefficient
would have zero constant terms by the holomorphy of its scattering
row, and would be a cusp eigenfunction at eigenvalue \(3/16\).
Taking the Petersson norm of the lowering operator at this
eigenvalue forces it to be a holomorphic weight \(1/2\) cusp
form. There is no such form by division by theta, whose orders are
\(0,0,1/4\) and which is nonvanishing in the upper half plane.
A pole of order two or more at weight \(-3/2\) similarly would
have a top coefficient with zero constant terms, raised to zero
by regularity at weight \(1/2\). Its conjugate would be a
holomorphic weight \(3/2\) cusp form, also absent by division by
\(\theta^3\). The meromorphic Fourier expansions have the usual
exponentially decreasing nonconstant terms at each cusp, so these
zero-constant-term coefficients are indeed cuspidal.

It follows that the residue of the series at weight \(-3/2\) is
anti-holomorphic in unitary weight (its raising is zero) and grows
at cusps by at most \(y^{3/4}\). Its conjugate corresponds to
an element of \(M_{3/2}(\Gamma_0(4),\nu_\theta^3)\), which is
one-dimensional by division by \(\theta^3\), as shown in the
[long-anchor filter](long-anchor-mellin-filter.md). Comparison of
its constant term at infinity proves the explicit identity
\[
 \boxed{\displaystyle
  \operatorname*{res}_{s=1/4} E_{\infty,-3/2}(z,s)=
  -\frac{\pi}{12\log 2}\,y^{3/4}\overline{\theta(z)}^{\,3}.}
\]
This is a scattering resonance on the left of the unitary axis;
its constant term grows as \(y^{3/4}\) so it is not square
integrable. It survives the removal of all square-integrable
metaplectic cusp forms. At index \(-h\), its row is a nonzero
constant times \(r_3(h)y^{3/4}e^{-2\pi hy}\). At the TT height
\(y=A^{-2}\) the normalization \(A^{3/2}\) leaves the trace
length power zero, unchanged by any unit-mass log-scale filter.

There is a direct input pairing on this minimal weight. Put
\(\theta_u=y^{1/4}\theta\), \(V=y^{3/4}\overline\theta^3\).
For every weight \(-1\) source cusp form, with the Petersson
inner product linear in its first argument,
\[
   \langle f\overline{\theta_u},V\rangle
      =\langle f,\theta_u V\rangle
      =\langle f,K_o\rangle=\overline{G_f(o)} .
\]
All integrals converge absolutely by cuspidality. For a free
Kirillov input \(\phi_f\), its projection onto the weight
\(-1\) line is \(\alpha_f f\) in the chosen copy of the
representation, so the same pairing on that line acquires precisely
the scalar \(\alpha_f\). This explains the possibility of the
original three-square coefficients and the same basepoint
period recurring in the continuous output. Establishing the full
residue of the spectral **projection operator** still requires
both cusp channels, the pairing in the analytic dual factor,
the choice of each incoming Whittaker branch, and all output
weights in the mixed Kirillov vector. The nonzero Eisenstein
residue and the pairing identity alone do not establish a
nonzero (or a vanishing) contribution of their aggregate to the
long-averaged trace.
