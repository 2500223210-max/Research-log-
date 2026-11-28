# The scalar reverse theta lift at the sphere basepoint, including all three cusps

Write $e(v)=\exp(2\pi i v)$, $z=x+iy$, $\theta(z)=\sum_{j\in\mathbb Z}e(j^2z)$ and $B(z)=\sqrt y\,\theta(z)^2$. Use the time-positive Lorentz form $Q=t^2-|\mathbf x|^2$. The majorant at the original basepoint $o$ is $t^2+|\mathbf x|^2$. Hence the zero-component scalar kernel of the actual integral lattice at this point is exactly
$$
 K_o(z)=y\theta(z)\overline{\theta(z)}^3=A(z)\overline{B(z)},\qquad A=\sqrt y\,|\theta|^2.
$$
Conjugating the hyperbolic quotient takes $o$ to $p$, with the same pointwise kernel if the determinant on the conjugated lattice is divided by two. Thus this calculation concerns the weights in the actual sphere problem. We use the Petersson pairing linear in the first argument and hyperbolic measure $dx\,dy/y^2$ without dividing by volume.

## An elementary expansion of the weight-zero factor

Poisson summation in the second of the difference and sum coordinates of the two unary theta variables gives
$$
 A(z)=\tfrac12\sum_{2\mid c,\ d\in\mathbb Z}
       (-1)^{cd/2}\exp(-\pi|cz+d|^2/(4y)).                    \tag{1}
$$
Indeed set $a=j-k,b=j+k$, so $a\equiv b\pmod2$, and apply Poisson on this $b$ progression. Separate the zero vector (value $1/2$) and split the remaining vectors into a positive multiple $g$ of a primitive row, modulo simultaneous sign. The three cusps of $\Gamma_0(4)$ correspond to primitive bottom rows with $4\mid c$, $c\equiv2\pmod4$, and $c$ odd, respectively. For $4\mid c$ all $g$ occur with sign $+$. For $c\equiv2\pmod4$ all $g$ occur with sign $(-1)^g$. For $c$ odd only even multiples occur with sign $+$. Scaling the width-four cusp $0$ to width one replaces the raw height $y/|cz+d|^2$ by one fourth of this quantity. Writing the even multiple as $2g$ removes the width factor exactly. Thus $A$ equals $1/2$ plus three incomplete Eisenstein series with seeds
$$
 H_b(y)=\sum_{g\ge1}\epsilon_b(g)\exp(-\pi g^2/(4y)),\qquad
 \epsilon_\infty(g)=\epsilon_0(g)=1,\quad \epsilon_{1/2}(g)=(-1)^g. \tag{2}
$$
One can unfold (2) against $\overline{Bf}$ for any scalar weight $-1$, character $\chi_{-4}$ cusp form $f$. The product is level-four weight zero and rapidly decreasing at every cusp. Absolute unfolding follows by comparison with the same three positive Gaussian-series seeds and the polynomial growth of $B$ times cusp decay. The constant term pairs to zero for spectral parameter $r\ne0$, since $\overline{B}$ has weight $-1$ Laplace eigenvalue $1/4$, while $f$ has eigenvalue $1/4+r^2$. Integration by parts is justified by cuspidality. This elementary instance is consistent with [Paul Nelson, The spectral decomposition of the squared absolute value of theta](https://arxiv.org/abs/1601.02529).

## Exact pair of Fourier indices and Bessel weight

Take the identity as scaling at infinity, the determinant-one representative of $W_4$ at zero and $\sigma=\left(\begin{smallmatrix}1&0\\2&1\end{smallmatrix}\right)$ at $1/2$. Write $B|_1\sigma_b=\sqrt y\sum_{n\ge0}b_b(n)e(nz)$ and denote by $c_{f,b}(-n)$ the negative Whittaker coefficient of $f|_{-1}\sigma_b$ at this same cusp. Use the Whittaker function $W_{1/2,ir}(4\pi ny)$ in the negative row. Directly,
$$
 b_\infty(n)=r_2(n),\qquad b_0(n)=-i r_2(n)\quad(n\in\mathbb N),\qquad
 b_{1/2}(m/2)=r_2(m)\quad(m\ge1\text{ odd}).
$$
The zero cusp follows from $\theta(-1/(4z))=(-2iz)^{1/2}\theta(z)$. For the last cusp, Poisson gives $\theta(\sigma z)=(2z+1)^{1/2}\sum_{a\in\mathbb Z}e((a+1/2)^2z)$. The pairs of such shifted squares of sum $m/2$ are precisely the representations of $2m$ by two odd squares, numbering $r_2(2m)=r_2(m)$. The two half-integer Fourier expansions are compatible because the character of the translated cusp stabilizer is $-1$.

For a fixed real $r\ne0$ this gives the exact absolutely convergent formula
$$
 \boxed{\quad \langle K_o,f\rangle =
 4\sqrt\pi\sum_{b}\ \sum_{n>0}\ \sum_{g\ge1}
 \epsilon_b(g)\sqrt n\,\overline{b_b(n)c_{f,b}(-n)}\,
 K_{2ir}(2\pi g\sqrt n).\quad}                                    \tag{3}
$$
The $n$-sum is over the stated index set at that cusp. The constant $4\sqrt{\pi n}$ is important. Indeed the Gaussian/Whittaker integral after the horizontal integration is
$$
 \int_0^\infty e^{-\pi g^2/(4y)-2\pi ny}
 W_{1/2,ir}(4\pi ny)y^{-3/2}\,dy=4\sqrt{\pi n}K_{2ir}(2\pi g\sqrt n).
$$
For example, use Mellin inversion for the reciprocal Gaussian and the Mellin integral of $e^{-v/2}W_{1/2,ir}(v)$. The latter gives $\Gamma(s+ir)\Gamma(s-ir)/\Gamma(s)$ with measure $v^{s-3/2}dv$. The reciprocal Gaussian supplies $\Gamma(s)$; the inverse Mellin transform of the two remaining gamma factors at $\pi^2g^2n$ is $2K_{2ir}(2\pi g\sqrt n)$. All interchanges can initially be made on a line far to the right; for fixed $r$ the final Bessel weight decreases exponentially with $g\sqrt n$. [Finite and numerical cross-checks](check-basepoint-unfolding.py) include the cusp split and archimedean transform.

For example, the infinity row also has an Euler-product interpretation. For a normalized Hecke eigenform, write $\sqrt n c_{f,\infty}(-n)=c_{f,\infty}(-1)\lambda_f(n)$ in the normalization of the Hecke recurrences. Away from 2,
$$
 \sum_{(n,2)=1}\frac{(1*\chi_{-4})(n)\lambda_f(n)}{n^s}=
 \frac{L^{(2)}(s,f)L^{(2)}(s,f\otimes\chi_{-4})}{\zeta^{(2)}(2s)} .
$$
This follows prime by prime from the unramified linear Hecke polynomial of determinant $\chi_{-4}(p)$. The full kernel (3) including its two other cusps requires no Euler-product assumption.

## Consequence for the actual signed spectral row

For an orthonormal scalar cuspidal basis the [reverse-lift adjunction](theta-projection-and-half-cusp.md) identifies, at each fixed real $r\ne0$,
$$
 \sum_{\rho_u=2r} u(o)\overline{P_d(u)}
   =\frac{2d}{\sqrt\pi}\sum_{r_f=r} c_{f,\infty}(+d)\langle K_o,f\rangle .
$$
Substitution of (3) gives **actual** products of scalar Fourier coefficients at the cusps $(\infty,b)$ with opposite indices $(+d,-n)$, a signed $g$ weight and the explicit $K$-Bessel kernel. This resolves the discrete spectral-weight identification at fixed tempered parameter. Orthogonality, rather than division by the squared norm of a theta lift, is what gives this signed sum. A trace formula for these rows has a remaining Eisenstein integral, whose relation to the original continuous spectrum must be retained. The estimates needed to sum the absolute size of errors over spectral windows growing with the trace are not supplied by (3).

For a scalar opposite-sign Bessel kernel with a second argument $x=4\pi\sqrt{dn}/c$, geometric propagation for the operator $-(x\partial_x)^2+x^2$ can now be compared with the second argument $Y=2\pi g\sqrt n$ in (3). Their ratio $x/Y=2\sqrt d/(cg)$ cancels the new index $n$ exactly. The appropriate spectral Plancherel and Whittaker factors and the signed continuous subtraction must accompany any application of this observation.

### Applying a singular-cusp opposite-sign formula at the half cusp

Drappeau's [Section 4, equations (4.11), (4.14)](https://drappeau.perso.math.cnrs.fr/documents/divtm-siegel.pdf) uses the transform of $K_{2ir}(x)$ with a $\cosh(\pi r)$ factor and spectral weight $\sqrt{mn}/\cosh(\pi r)$. These cancel for the pair of actual Whittaker coefficients. The statement there is for singular cusps. There is an exact way to use it also for our shifted half cusp. Set $G'=\Gamma_0(8)\subset G=\Gamma_0(4)$ and restrict $\chi_{-4}$ to $G'$. The index is two, hence $G'$ is normal. Let $\tau=\sigma\left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)\sigma^{-1}=\left(\begin{smallmatrix}-1&1\\-4&3\end{smallmatrix}\right)$. The slash action by $\tau$ is an involution on the level-eight space with restricted character: it preserves that character by normality and $\chi(\tau^2)=1$. Its minus eigenspace is exactly the space satisfying the character of level four. In the $\sigma$ coordinate its action is unit translation, and at level eight that coordinate has period two. Thus odd half-integer coefficients vanish on its plus eigenspace. At infinity the width at level eight remains one, while the half cusp is now singular and its width-one scaling matrix is $\sigma\operatorname{diag}(\sqrt2,1/\sqrt2)$. At that cusp the odd integral Whittaker coefficient $m$ for the rescaled coordinate is exactly the old coefficient at $m/2$. A level-four unit eigenfunction has level-eight unit pullback $f/\sqrt2$. Hence the level-four weight $\sum_f c_{f,\infty}(d)\overline{c_{f,\sigma}(-m/2)}$ is twice its level-eight analogue at indices $(d,-m)$ when $m$ is odd. The projector applies to cuspidal test spaces and to continuous spectral projections, keeping the latter when passing through a full trace formula. Complex conjugating functions takes weight $-1$ to weight $+1$; swapping the roles of the two signed cusps restores the usual convention with the positive index first. The lower-left modulus becomes $\sqrt2$ times the old modulus, preserving the Bessel argument. This removes any need to assume a singular-cusp formula at a nonsingular cusp.
