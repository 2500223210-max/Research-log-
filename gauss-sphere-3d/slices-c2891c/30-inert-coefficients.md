# The inert determinant coefficient as a quotient of Dirichlet L-functions

Write $\chi=\chi_{-4}$. This calculation identifies the good finite places in the weight-one Hecke spectral model of [the ordinary hyperbolic correspondence](29-inert-trace-draft.md). Its periodic-weight corollary uses Dirichlet GRH. The transformation to the sharp sphere also has real and bad-prime factors.

## Exact local Hecke expansion

At an odd good prime $p$ let $\alpha\beta=\chi(p)$ in unitary Hecke normalization, $A=\alpha^2,B=\beta^2$. At a split prime the local quotient of the symmetric-square and adjoint L-functions is one. At an inert prime take $z=1/p$ for evaluation at $s=1$, initially using formal power series. Then
$$
 Q_p(z)=\frac{(1+Az)(1-z)(1+Bz)}{(1-Az)(1+z)(1-Bz)},\qquad
 G_p(z)=\sum_{j\ge0}\lambda_f(p^{2j})z^j
        =\frac{1-z}{(1-Az)(1-Bz)} .
$$
The identity
$$
 Q_p(z)=\frac{2(1+z^2)}{1+z}G_p(z)-\frac{1-z}{1+z}
 = C_p(z)\left[1+\kappa_p(z)\sum_{j\ge1}\lambda_f(p^{2j})z^j\right]
$$
holds with
$$
 C_p(z)=1+\frac{2z^2}{1+z},\qquad
 \kappa_p(z)=\frac{2(1+z^2)}{1+z+2z^2}.
$$
Multiplication by the common denominator verifies the identity. On any finite set of good primes the ratio factors as a scalar independent of $f$ times a Hecke series with coefficients $c(b)/b$, where $c$ is multiplicative, $c(1)=1$, $c(2^j)=0$ and, for $j\ge1$,
$$
 c(p^j)=0\quad(p\equiv1\bmod4),\qquad c(p^j)=\kappa_p(1/p)\quad(p\equiv3\bmod4).
$$
The scalar product of $C_p(1/p)$ converges absolutely. Passing an infinite Hecke sum through a spectral trace at the edge $s=1$ requires the model's own truncation or a separate limiting argument.

## Uniform factorization in Dirichlet twists

Use a new Dirichlet variable $w$ for the coefficients extracted at $z=1/p$. For any character $\psi$ mod $q$ and $\Re w>1$,
$$
 \sum_{b\ge1}\frac{c(b)\psi(b)}{b^w}
 =\frac{L^{(2)}(w,\psi)}{L^{(2)}(w,\psi\chi)} H_\psi(w),\qquad
 H_\psi(w)=\prod_{p\equiv3\bmod4}
 \frac{1+(\kappa_p(1/p)-1)\psi(p)p^{-w}}{1+\psi(p)p^{-w}} .
$$
The superscript deletes the Euler factor at 2, including for odd $q$. At an inert prime the quotient of the L-factors is $(1+u)/(1-u)$ with $u=\psi(p)p^{-w}$. Since $\kappa_p(1/p)=2+O(1/p)$, each correction is $1+O_\sigma(p^{-1-\sigma})$ on $\Re w\ge\sigma>0$. The product converges absolutely and uniformly in $\psi$. Expanding $(1+u)^{-1}$ also gives
$$
 c={\bf1}_{\rm odd}*(\mu\chi)*g,\qquad \sum_{a\ge1}|g(a)|a^{-\sigma}<\infty\quad(\sigma>0).
$$

For $W$ smooth supported in a compact subinterval of $(0,\infty)$ and $B\ge2$, Dirichlet GRH and Mellin inversion imply, uniformly in $q$ and $\psi$,
$$
 \sum_b c(b)\psi(b)W(b/B)=
 {\bf 1}_{\psi=\psi_0}\rho_q B\int_0^\infty W(v)\,dv+
 O_{\epsilon,W}((Bq)^\epsilon\sqrt B).
$$
The constant $\rho_q$ is the residue of the displayed series at $w=1$ for $\psi$ principal. Move the contour to $\Re w=1/2+\epsilon$ and use the GRH bounds on a Dirichlet L-function and its reciprocal there. The missing Euler factors for an imprimitive character cost at most $q^\epsilon$. When $\psi\chi$ is principal its pole produces a zero of the quotient. In particular,
$$
 \rho_q=\rho_1\prod_{\substack{p\mid q\\p\equiv3\bmod4}}
 \left(1+\frac{\kappa_p(1/p)}{p-1}\right)^{-1},
 \qquad \rho_1=\frac{H_{\bf1}(1)}{2L(1,\chi)} .
$$
For $F$ on the units mod $q$ put $\widehat F(\psi)=\varphi(q)^{-1}\sum_u^*F(u)\overline{\psi(u)}$. The sum weighted by $F(b)$ over $(b,q)=1$ has main term $\widehat F(\psi_0)\rho_q B\int W$ and error
$$
 O_{\epsilon,W}\left((Bq)^\epsilon\sqrt B\sum_{\psi\bmod q}|\widehat F(\psi)|\right).
$$
A $\chi$ twist of the coefficients for odd $q$ removes all poles from individual twists mod $q$, since the primitive conductor of $\chi$ is 4. A general $F$ of unit RMS has only the bound $\sum|\widehat F|\le\sqrt{\varphi(q)}$, so this last approach loses its power saving near $B=q$.

## The trace function at a good prime

For an odd $p\nmid n$, nonzero $\ell\bmod p$ and $p\nmid b$, put $m=u+2Jb$ with arbitrary integer center $J$. Counting the solutions $y^2=m^2-4nb^2$ and setting $x=(m+y)/2$ gives the exact identity
$$
 p^{-1/2}\sum_{u\bmod p}\left(\frac{(u+2Jb)^2-4nb^2}{p}\right)e_p(\ell u)
 =e_p(-2J\ell b)\,\mathrm{Kl}_2(n\ell^2 b^2;p),\qquad
 \mathrm{Kl}_2(z;p)=p^{-1/2}\sum_{x\bmod p}^*e_p(x+z/x).
$$
The constant 1 in the solution count vanishes at nonzero frequency. The sign convention is the positive additive Fourier transform. Both the genuine determinant coefficient and the oscillatory kernel are now explicit. Comparing unrestricted completion with a $c$-weighted sum requires estimating their correlation, including composite moduli and the bad local factors.
