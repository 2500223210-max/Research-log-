# A single fixed relative spectral band for the sharp shell

Let the squared spatial indices run over any consecutive interval
\(I\subset[R^2,(R+1)^2]\). Put \(S=R^2\). Choose an even real source
\(\psi\) as in [the quadratic time anchor](quadratic-time-anchor.md)
and any nonzero nonnegative \(\beta\in C_c^\infty((1,2))\). For every
sufficiently small *fixed* \(\kappa>0\) there is a fixed signed
\(W_\kappa\in C_c^\infty((1,2))\) of integral one such that, for
\(K=\kappa R\), the entire real band of its quadratic time anchor satisfies
\[
 \mathcal T_{\kappa R,W_\kappa}(I)=\kappa^3
      \sum_{h\in I}(r_3(h)-2\pi\sqrt h)+O_{\kappa,\epsilon}(R^{1+\epsilon}).
 \tag{1}
\]
Consequently the sharp shell assertion is equivalent to the bound
\(O_{\kappa,\epsilon}(R^{1+\epsilon})\) on this one fixed band, with an
explicitly constructible fixed signed anchor. The original Bianchi
Eisenstein estimate in the quadratic-anchor calculation removes its
continuous spectrum under Dirichlet GRH.

## Limiting kernels

For \(x=a/S,\ u=h/S\), write
\(B_z=\sqrt{u+2xz}/x\) and \(g_v=\psi(v)\sqrt{u/(u+2xv)}\).
The two real functions needed are
\[
 A_\kappa(x,u)=\frac{2\kappa}{\pi\sqrt u}\int g_v
  \int \beta(t)\sin(\kappa t B_v)\sin(\kappa tB_0)\,dt\,dv ,
\]
\[
 E_\kappa(x,u)=4\kappa\sum_{l\ge0}\int g_v
  \int\beta(t)\sin(\kappa tB_v)\sin(\kappa tB_l)\,dt\,dv .
\]
The sum converges absolutely after its displayed integrations and after
fixed \(x,u\) derivatives, by integration in \(t\). Both functions are
smooth on the compact parameters used here. In the notation of
[the discrete-time kernel](quadratic-anchor-time-lattice.md),
the central coefficient is
\(\alpha_{\kappa R}(h)=\int W(x) A_\kappa(x,u)dx+O_\kappa(R^{-2})\).
The total real reference per \(h\) is
\(R\int W(x)E_\kappa(x,u)dx+O_\kappa(R^{-1})\). These formulae
use \(Z=1+O_A(R^{-A})\). To verify them, restrict first to
\(l\le R^\eta\), losing arbitrarily small powers of \(1/R\) in the
sum outside, by Schwartz integration of the two sine factors against
the original compact time cutoff as in the previous note. Uniformly at
bounded \(x,u\),
\[
 Rw_z=B_z+O(R^{-2}(1+|z|)^C)\quad(z=v,0,l).
\]
This follows either from \(w_z=\operatorname{asinh}(\sqrt{h+2az+z^2}/\sqrt d)\)
or its Taylor expansion. Interpolate the exact and limiting phases in
the product-to-sum formula. When \(l\) is large its derivative in
\(t\) is \(\gg_\kappa\sqrt l\) throughout this interpolation, even after
subtracting the source phase. Integration by parts thus makes the
Taylor error \(O_{\kappa,B}(R^{-2}(1+l)^{-B})\) for every fixed \(B\),
including fixed parameter derivatives. This proves the stated errors.

For each \(l\ge1\) the local spatial Poisson calculation of the previous
note gives \(C_l(h)\int2\pi\sqrt j\,k\,da\) to arbitrary power accuracy
after summation. All nonzero modes are negligible since \(l\ll R^{O(\eta)}\).
Replacing \(C_l(h)\) by its mean one now costs just \(O_\kappa(R)\)
over all \(h,l\): the sup norm and the total variation in \(h\) of the
integrated test are \(O_{\kappa,B}(R(1+l)^{-B})\), whereas every
interval sum of \(C_l-1\) is \(O(l)\). Therefore
\[
 \mathcal T_{\kappa R,W}(I)=
 \left(\int W A_\kappa(x,1)dx\right)
  \sum_I(r_3(h)-2\pi\sqrt h)
 + R |I|\int W E_\kappa(x,1)dx + O_{\kappa,W,\epsilon}(R^{1+\epsilon}).
 \tag{2}
\]
For freezing the central factor use \(|u-1|\ll R^{-1}\) and
\(r_3(h)\ll_\epsilon R^{1+\epsilon}\). Freezing the other factor costs
\(O_\kappa(R)\) over the whole interval.

## A fixed choice of the signed test

Set \(B=\int t^2\beta(t)dt>0\). Uniformly for \(x\) in compact subsets
of \((1,2)\),
\[
 A_\kappa(x,1)=\frac{2B}{\pi}\kappa^3x^{-2}+O(\kappa^5),\qquad
 E_\kappa(x,1)=4\sqrt2 B\kappa^3 x^{-3/2}
     \zeta(-1/2,1/(2x))+O(\kappa^5).
\]
For the second expansion put \(c=1/(2x),\ L=x/\kappa^2\) and use
\(\kappa B_l=\sqrt{2(l+c)/L}\). The continuous part of the resulting
Mellin sum vanishes exactly: after integrating in \(t\), substituting
\(z=\sqrt{2s}\) reduces its integral to a constant multiple of the
first moment of the odd Schwartz sine transform of a compactly supported
smooth function vanishing near frequency zero. The Mellin coefficient
at \(-1/2\) gives the displayed term; the next is \(O(\kappa^5)\)
by shifting past \(-3/2\), and the bounded source power series in
\(\kappa\) is uniform. Equivalently, apply the time-lattice note's
real Mellin argument directly to these limiting kernels.

On \((1,2)\) the functions \(1,x^{-2},x^{-3/2}\zeta(-1/2,1/(2x))\)
are linearly independent. Analytic continuation in real \(x>0\) of a
putative dependence and \(x\to\infty\) show this from
\(\zeta(-1/2,1/(2x))=\zeta(-1/2)+O(x^{-1/2})\), since
\(\zeta(-1/2)\ne0\). Choose three distinct interior points with
invertible evaluation matrix, then three integral-one bumps about
them sufficiently narrow to preserve this determinant. For small
fixed \(\kappa\), their integrals against
\((1,\kappa^{-3}A_\kappa(\cdot,1),\kappa^{-3}E_\kappa(\cdot,1))\)
again form an invertible matrix. Take the fixed linear combination
with these three prescribed integrals \((1,1,0)\). Its coefficients
remain bounded as \(\kappa\downarrow0\). Substitution into (2) gives
(1). The band still contains \(\asymp R^2\) source forms, and (1)
by itself supplies no bound on their signed sum.
