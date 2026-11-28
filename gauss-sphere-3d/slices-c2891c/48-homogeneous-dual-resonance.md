# The degree-one four-variable phase and its exact integer dual resonances

This note isolates the fully resonant component of a different Poisson transform at the contact of [the second-family shift](45-second-family-shift.md). It applies before the one-axis Legendre transform, in a signed four-variable block on which all amplitudes are smooth. The resulting arithmetic equation has coefficient exactly \(8N\), where \(N\) is the original *integer squared radius*. The true near-resonant contribution is still open.

The [first centered Poisson integral](../parallel-bb794c/joint-difference-bound.md) has leading phase \(8Nh a^2/z^2+mz\). Its positive critical point has \(z^3=16Nh a^2/m\), so its action is \((3/2)16^{1/3}N^{1/3}h^{1/3}(am)^{2/3}\). Put \(C=(54N)^{1/3}\). Following two signed differences on different axes, the principal four-variable phase is exactly
\[
 \Phi=C(h_1^{1/3}-h_0^{1/3})(j_1^{2/3}-j_0^{2/3}),
 \qquad h_0=h,\ h_1=h+t,\ j_0=j,\ j_1=j+r .
\]
Both changes of the two integer variables are unimodular. The dyadic scales of \((h,t,j,r)\) are \((H,T,B,U)\). For \(T\ll H,\ U\ll B\), the normalized phase size is \(Z\asymp C T U H^{-2/3} B^{-1/3}\). The full mixed difference differs from this principal phase by a smooth phase of normalized derivative size \(O(Z(HA/Q)^2)\). Thus whenever \(Z(HA/Q)^2\lesssim1\), its exponential may be included in the amplitude with bounded derivatives without estimating an additive truncation error. This condition holds by a power at the contact computed below. Restrict here to smooth compactly supported pieces of the terminal block; the arithmetic count below is independent of their envelopes.

Use positive differences \(t,r>0\). A positive stationary point of the four-dimensional Fourier transform must have, up to the fixed signs of the two differences, positive dual frequencies \(m_i,\ell_i\) at \(h_i,j_i\) satisfying
\[
 m_i=(C/3)(j_1^{2/3}-j_0^{2/3})h_i^{-2/3},\qquad
 \ell_i=(2C/3)(h_1^{1/3}-h_0^{1/3})j_i^{-1/3}.
\]
Their order is \(m_1<m_0,\ \ell_1<\ell_0\). Eliminating the two positive differences, using the exact homogeneity of \(\Phi\), gives
\[
 \boxed{8N\,(m_1^{-1/2}-m_0^{-1/2})^2
           (\ell_1^{-2}-\ell_0^{-2})=1.}                       \tag{1}
\]
For example \(N=6,\ (m_1,m_0)=(1,4),\ (\ell_1,\ell_0)=(3,6)\) satisfy (1). The off-surface integrals with an angular stationary point need not be negligible, since the radial Fourier transform has a finite width.

**Two divisor bounds on exact solutions.** Each fixed ordered \(m\)-pair occurs with at most \(O_\epsilon(R^\epsilon)\) ordered \(\ell\)-pairs, and each fixed ordered \(\ell\)-pair occurs with at most \(O_\epsilon(R^\epsilon)\) ordered \(m\)-pairs, for positive distinct indices polynomially bounded in \(R=\sqrt N\) (with a fixed exponent). Indeed (1) implies that \(m_0m_1\) is a square, since \(m_1^{-1/2}-m_0^{-1/2}\) has rational square exactly under this condition. Write \(m_i=d u_i^2\) with a common positive squarefree \(d\).

For fixed \(m_i\), the required \(\ell_1^{-2}-\ell_0^{-2}=s/v>0\) is rational of polynomial height in reduced form. If \(x=\ell_0^2,\ y=\ell_1^2\), then \((s x+v)(s y-v)=-v^2\). The divisor bound applies. Conversely fixing \(\ell_i\) fixes the positive rational value \(s/v=(m_1^{-1/2}-m_0^{-1/2})^2\) in lowest terms. The squarefree part of \(s v\) determines \(d\), because \(d\,s/v\) is a rational square. Thus \(\alpha/\beta=1/u_1-1/u_0>0\) in lowest terms is also determined. The factorization \((\alpha u_0+\beta)(\alpha u_1-\beta)=-\beta^2\) proves the second assertion. These counts do not assume coprimality of the original indices and allow every square factor.

The dual localization at an exact stationary point gives \(m_i\asymp Z/T,\ m_0-m_1\asymp Z/H,\ \ell_i\asymp Z/U,\ \ell_0-\ell_1\asymp Z/B\). Accordingly the number of exactly resonant frequencies is at most \(R^\epsilon\) times
\[
 \min\big\{(1+Z/T)(1+Z/H),\ (1+Z/U)(1+Z/B)\big\}.
\]
Each integral normalized by the initial volume \(HTBU\) is \(O(Z^{-3/2})\). To verify this, fix the radial coordinate \(r/U\asymp1\); in the three remaining scaled variables \(h/H,t/T,j/B\), the phase divided by \(Z\) is uniformly close with every fixed derivative to a constant times \(h_{\rm sc}^{-2/3}t_{\rm sc} j_{\rm sc}^{-1/3} r_{\rm sc}\) as \(T/H,U/B\to0\). Its three-variable Hessian is nonsingular: the determinant for a monomial with nonzero exponents \(a_i\) is a nonzero multiple of \(1-\sum_i a_i\), and the three exponents sum to zero. Subtracting the linear dual phase leaves that Hessian unchanged. Compact partition, stationary phase in three variables, and absolute integration in the last variable give the bound. Equivalently the full Hessian has radial null direction. Frequencies with no stationary point in the chosen support are not being classified here as exact stationary frequencies.

At the maximal dyads at \(\rho=41/172,\ (u,v)=(55/86,7/86)\) the exponents of \((H,T,B,U,Z)\) are \((7,4,21,8,29)/43\); \(Z(HA/Q)^2=R^{-5/43}\). The number of exact stationary frequencies is \(O_\epsilon(R^{29/43+\epsilon})\), by fixing the \(\ell\)-pair. Their normalized total contribution is therefore
\[
 O_\epsilon\big(R^{-29/86+\epsilon}\big).
\]
The required saving at this pre-Legendre stage is \(R^{-4g}=R^{-8/43}\), so exact equality is harmless at the active contact. The dyadic continuous volume of an approximate stationary band of relative thickness \(1/Z\) is much larger; this calculation supplies no count or signed estimate for that band. In particular no additional global exponent follows from (1).
