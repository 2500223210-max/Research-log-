# The metaplectic Eisenstein denominators on the negative output row

Normalize \(e(z)=\exp(2\pi i z)\) and
\[
 g_q(b)=\sum_{v\bmod q}e(bv^2/q),\qquad
 S_q(h)=q^{-3}\sum_{b\bmod q}^*g_q(-b)^3e(bh/q).
\]
These are precisely the denominators in the [time-lattice reference](quadratic-anchor-time-lattice.md). They also occur at the two cusps of the metaplectic output, individually and at every denominator. The output has ordinary theta multiplier and weight \(k\in 1/2+2\mathbb Z\). See [Petridis, Raulf and Risager, §3A](https://msp.org/ant/2014/8-7/ant-v8-n7-p01-s.pdf) for the open cusps, scalings and the Fourier expansion at infinity.

Write \(\sigma_0=\left(\begin{smallmatrix}0&-1/2\\2&0\end{smallmatrix}\right)\).
The rationals \(b/q\) in lowest terms with \(q\) odd belong to cusp zero and have scaled lower-left entry \(2q\) in the Poincaré sum. Indeed
\(\sigma_0^{-1}\left(\begin{smallmatrix}a&b'\\4c&d\end{smallmatrix}\right)
 =\left(\begin{smallmatrix}2c&d/2\\-2a&-2b'\end{smallmatrix}\right)\).
The rationals with \(4\mid q\) belong to infinity and have scaled lower-left entry \(q\). Those with \(2\Vert q\) belong to the closed cusp \(1/2\), with stabilizer eigenvalue \(i\), and have \(g_q(b)=0\). All denominators displayed below have one summand for each reduced \(b\bmod q\) in the corresponding double coset.

Put
\[
 B(q,b)=
 \begin{cases}
  g_q(b)/\sqrt q,&q\text{ odd},\\
  g_q(b)/\sqrt{2q},&4\mid q .
 \end{cases}
\]
Choose the cusp phase so that at weight \(1/2\) the incoming section has the phase of the theta constant Fourier coefficient at that cusp. At infinity this is the usual unit incoming normalization. The phase of an individual rational term of the Eisenstein series at \(z=b/q+iy\) is then exactly \(B(q,b)\). To check this without a half-integral cocycle calculation, apply one-dimensional Poisson in each residue class to
\(y^{1/4}\sum_n e(bn^2/q)\exp(-2\pi n^2 y)\).
As \(y\downarrow0\) its leading term is \(g_q(b)y^{-1/4}/(q\sqrt2)\).
The scaled incoming theta height is \((c_q^2y)^{-1/4}\), with
\(c_q=2q\) or \(q\) as above. Dividing gives \(B(q,b)\). The same weight and multiplier give exactly the same phase for the incoming Eisenstein term. Raising the weight by \(2j\) while retaining the cusp scalings changes this phase by \((-1)^j\), up to a unit scalar depending only on the incoming cusp trivialization. Indeed the lower-left entry can be chosen positive, and at the vertical line the argument of \(c_q z+d\) is \(\pi/2\). All such cusp scalars are independent of \(s,h,q,b\).

For odd \(q\), the elementary normalized quadratic Gauss sum is a fourth root of unity. For \(4\mid q\) it is a primitive eighth root. Hence
\[
 q^{-3}g_q(-b)^3=
 \begin{cases}
    q^{-3/2}B(q,b),&q\text{ odd},\\
   -2^{3/2}q^{-3/2}B(q,b),&4\mid q .
 \end{cases}
\]
This also covers \(q=1\). No squarefreeness is required.

For \(h>0\), define the common real-place factor
\[
 J_{k,h}(y,s)=
 \int_{\mathbb R}\frac{y^s}{(v^2+y^2)^s}
 e^{ik(\pi/2-\arg(v+iy))}\,e(hv)\,dv .
\]
Unwrapping the rational summands first in \(\Re s>1\) gives the exact two identities
\[
 [E_{0,k}]_{-h}(y,s)=u_{0,k}\,2^{-2s}J_{k,h}(y,s)
       \sum_{q\ {\rm odd}}q^{3/2-2s}S_q(h),\qquad
 [E_{\infty,k}]_{-h}(y,s)=-u_{\infty,k}\,2^{-3/2}J_{k,h}(y,s)
       \sum_{4\mid q}q^{3/2-2s}S_q(h).
\]
Here \(u_{\mathfrak a,k}\) is the fixed unit coming from the already specified convention. At \(k=1/2\) with theta-aligned incoming phases both are one. In fact without choosing the phases one can use the formulas to define phase-aligned Eisenstein series at all weights, with \(u_{\mathfrak a,k}=1\) identically. The shift by \(b/q\) supplies \(e(bh/q)\) at the *negative* Fourier index. The incoming term at infinity has no such coefficient. Meromorphic continuation recovers the two sums at the unitary axis; separate absolute convergence there is not asserted. For any fixed \(q>1\), \(S_q(h)\) has mean zero in \(h\bmod q\); the unique denominator of nonzero complete mean is \(q=1\), coming from cusp zero. A sharp interval mean still requires estimates for the incomplete sums and tails in the continued series. The Euler factors here identify the finite arithmetic part of the output exactly. The archimedean Mellin inversion, pairing against the input and the cuspidal remainder of the output require separate estimates.
