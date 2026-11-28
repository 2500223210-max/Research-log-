# A positive smooth identity over Gaussian directions for every Hermitian form

Let \(A\) be any positive definite two-by-two complex Hermitian matrix, \(d=\det A\), and \(\mathcal O=\mathbb Z[i]\). For \(u>0\) let
\[
 W(u)=1-\vartheta_4(0,e^{-\pi u/\sqrt2})^2 .
\]
There is an exact, positive partition of unity
\[
 \boxed{\displaystyle\sum_{w\in \mathcal O_{\rm prim}^2/\mathcal O^\times}
         W\!\left(\frac{w^*Aw}{\sqrt d}\right)=1.} \tag{1}
\]
Here primitive means that the two coordinates generate the unit ideal. The quotient is by the four common unit factors. No integrality is required of \(A\). The function is flat with value one at zero and decays exponentially at infinity. In particular it replaces a sharp Gaussian reduction or a choice between tied shortest vectors on the entire set of forms in a [single trace shell](thin-determinant-criterion.md).

## Proof

Put \(B=A/\sqrt d\). For the real inner product \(\Re(x^*y)\), \(\mathcal O^2\) is self-dual. The Fourier transform of \(\exp(-\pi s\,x^*Bx)\) on \(\mathbb R^4\) is \(s^{-2}\exp(-\pi y^*B^{-1}y/s)\). The Gaussian integer preserving map \(j(z_1,z_2)=(-\bar z_2,\bar z_1)\) satisfies \((jz)^* B(jz)=z^* B^{-1}z\), by the adjugate formula and \(\det B=1\). Thus the Gaussian theta sum \(Z_B(s)\) satisfies \(Z_B(s)=s^{-2}Z_B(1/s)\). For \(s=\sqrt2\), the sum over all \(z\in\mathcal O^2\) of
\[
 e^{-\pi\sqrt2\, z^*Bz}-\tfrac12 e^{-\pi z^*Bz/\sqrt2}
\]
vanishes. Its zero-vector contribution is \(1/2\). Every remaining vector belongs to exactly one Gaussian primitive line and has the form \(\alpha w\) with \(0\ne\alpha\in\mathcal O\). If \(\Theta_2(y)=\sum_{\alpha\in\mathcal O}e^{-\pi y|\alpha|^2}\), the negative of twice the nonzero-vector contribution from that line is
\[
 1+\Theta_2(v)-2\Theta_2(2v),\qquad v=w^*Bw/\sqrt2 .
\]
Multiplication by \(1+i\) identifies the Gaussian lattice with the sublattice of pairs \(a,b\) for which \(a+b\) is even. Hence \(2\Theta_2(2v)-\Theta_2(v)=\sum_{a,b}(-1)^{a+b}e^{-\pi v(a^2+b^2)}=\vartheta_4(0,e^{-\pi v})^2\), establishing (1). All regroupings are absolutely convergent. The Jacobi product shows \(0<\vartheta_4(0,e^{-\pi v})<1\) and it increases with \(v\). One-dimensional Poisson at a half-integer twist gives the flatness at zero.

The idea of using duality for a primitive-line partition in two real dimensions was already used by the other group in its [Hurwitz mass identity](../working/circle-method.md). Formula (1) uses four real dimensions and Gaussian primitivity. The dual isometry here is antilinear.

## Consequence for the sharp shell

The [short-vector parametrization](short-hermitian-vector.md) applies to every marked primitive direction, with \(m=w^*Aw,\ h=\|w\|^2\); no uniqueness of the minimum is then needed. On \((h,m)=1\) the exact contribution to \(r_3(t^2-d)\) is
\[
 2\sum_{h,m\ge1,\ (h,m)=1}W(m/\sqrt d)\,
     r_2(2thm-m^2-h^2d).
 \tag{2}
\]
Each term includes the units and stabilizers exactly once with its weight. To obtain the full representation number, add the terms with \((h,m)>1\) with their actual congruence multiplicities. An exact formula for that multiplicity is as follows. Write \(g=(h,m)\), \(H=h/g,\ M=m/g\) and sum over all \(y\in\mathcal O\) satisfying \(N(y)=2tHM-M^2-H^2d\). Let
\[
 L_{h,m}(y;d)=\#\{c\bmod h\mathcal O:\
  Mc\equiv y\bmod H,\quad N(c)\equiv-1\bmod h,\quad
  N((y-Mc)/H)\equiv-d\bmod m\}.
\]
The last test is independent of the chosen lift of \(c\), because adding \(hz\) to it subtracts \(mz\) from \((y-Mc)/H\). Then, for \(0<d<t^2\),
\[
 r_3(t^2-d)=
 2\sum_{h,m\ge1} W(m/\sqrt d)
 \sum_{N(y)=2tHM-M^2-H^2d} L_{h,m}(y;d). \tag{3}
\]
Indeed the representative \(c\) determines eight primitive basis columns as in the short-vector proof. Set \(b=(y-Mc)/H\), \(a=(d+N(b))/m\), \(k=(1+N(c))/h\). These are integral by the displayed conditions. Equation (2) of the companion note then forces the trace to be \(2t\); the determinant is \(d\) and positivity follows. The reverse map and division by the four units give (3) from (1). For \((h,m)=1\) the multiplicity equals one for every eligible \(y\). The sum per \(d\) is effectively \(m\ll_\epsilon \sqrt d\, t^\epsilon\), since \(h\le2tm/d\) and the original unsmoothed bound on the number of marked directions grows polynomially. This formula still requires cancellation against the volume term after summation over \(d\le4t\).
