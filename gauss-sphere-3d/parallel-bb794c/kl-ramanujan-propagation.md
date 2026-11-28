# Opposite-sign propagation for all three basepoint cusps

This calculation uses the three scaling matrices, seeds, and the exact basepoint Fourier expansion from the root group's [basepoint theta calculation](../root_notes/basepoint-theta-unfolding.md). The spectral group established the reverse-lift adjunction. The spherical transform of the physical height uses the multiplier \(\sin(\rho u)/\rho\), where \(\rho=2r\) and \(u=\operatorname{arcosh}(s/\sqrt d)\). All identities below concern the archimedean wave and its finite geometric sums. Equating the whole geometric side to the discrete cusp subspace alone would omit the signed continuous contribution.

## Exact wave

For \(L=-(x\partial_x)^2+x^2\) on \(L^2(dx/x)\), the integral kernel relative to \(dY/Y\) is
\[
 \frac{\sin(u\sqrt L)}{\sqrt L}(x,Y)
 =\tfrac12\mathbf1_{u>|\log(x/Y)|} J_0(\sqrt{2xY\cosh u-x^2-Y^2}),\quad u>0.
\]
Indeed for \(D=2xY\cosh u-x^2-Y^2\), the wave operator without potential sends \(D\) to \(4x^2\), and \(D_u^2-(xD_x)^2=4x^2D\). Use the Bessel equation inside the cone. The multiplier of the cone indicator has boundary value one before multiplying by \(1/2\), so its tangential boundary derivative vanishes and the free initial velocity is the delta mass in log coordinates. Equivalently its Laplace transform in \(u\) is \(I_a(\min(x,Y))K_a(\max(x,Y))\), the resolvent kernel for \(L+a^2\). Kontorovich–Lebedev inversion uses \((2/\pi^2)\rho\sinh(\pi\rho)d\rho\).

With \(x=4\pi\sqrt{dn}/c\), \(Y=2\pi g\sqrt n\), its Bessel argument is \(2\pi\sqrt n L_0/c\) where
\[
 L_0^2=4sgc-(gc)^2-4d .
\]
The cone condition is \(L_0^2\ge0\). In particular the interior remains even when \(gc/(2\sqrt d)\) is far from one. The usual opposite-sign Kuznetsov geometric-to-spectral transform has a \(\cosh\pi r\) factor multiplying the integral of \(K_{2ir}\), cancelled by the spectral multiplier denominator in raw Whittaker normalization. Overall constants independent of the cusp are suppressed in the following finite sums.

## An identity with a common frequency cutoff

Let \(c=2q\), \(F_N(v)=W(|v|^2/N)\), where \(W\) is smooth and compactly supported, and start with \(W(0)=0\). Write \(e_q(a)=e^{2\pi ia/q}\), \(C_q(z)=\sum_{a\bmod q}^* e_q(az)\), and
\[
 U_{q,N}(j)=\int_{S^1}\widehat F_N((j-L_0\omega/2)/q)\,d\omega
\]
with probability measure on the circle. Use the conjugate of the conventional geometric Kloosterman sum with top index \(d\) and bottom index \(-n\), since the spectral row is \(c_{f,\infty}(d)\overline{c_{f,b}(-n)}\). Let \(z=d+|j|^2\). Including \(\overline{b_b(n)}\) and the seed sign, the sum of the three cusp rows at this \(c,g\), before the Kuznetsov denominator \(1/c\), is exactly
\[
 \frac{i}{q}\sum_{j\in\mathbb Z^2}U_{q,N}(j)
 \begin{cases} C_{2q}(z),&2\mid q,\\
 [1+(-1)^{g+z}] C_q(z),&2\nmid q.\end{cases}                                  \tag{1}
\]

For \(q\) even only the infinity row occurs. In the nonconjugated sum write \(b\) for the top-left unit; the two completed Gauss sums with coefficient \(a=-\bar b\) vanish unless the dual vector is \(2j\). For an even dual vector the square of the zero-frequency Gauss factor is \(2ic\chi_4(a)\) and the residual phase is \(e_c(b|j|^2)\). The original character times \(\chi_4(a)\) is \(-1\). Conjugation reverses the sign of this imaginary constant, and the resulting Ramanujan sum is real.

At cusp zero, \(\gamma=(a,b;4k,h)\) gives \(\gamma\sigma_0=(2b,-a/2;2h,-2k)\), so \(q=h\) is odd. The unconjugated finite sum is \(\chi_4(q)\sum_b^*e_q(db-n\overline4\bar b)\). Complete both Gaussian coordinates modulo \(q\). Their product gives \(q\chi_4(q)e_q(b|j|^2)\), and the resulting finite coefficient is real. The conjugated theta coefficient at zero is \(+i r_2(n)\), giving the first term in the odd row.

At cusp one-half write \(\gamma\sigma=(A,b;2q,h)\). Here \(q\) is odd, \(Ah\equiv1\pmod{2q}\), and the original character is \(\chi_4(h)\). Write \(n=m/2\) with \(m=|v|^2\) odd. Then \(m\equiv1\pmod4\); CRT gives
\[
 e_{4q}(-mh)\chi_4(h)=-i\chi_4(q)e_q(-m\overline4\bar A),\quad
 e_{2q}(dA)=(-1)^d e_q(d\overline2 A).
\]
Open \(\mathbf1_{m\ {\rm odd}}=(1-(-1)^{v_1+v_2})/2\) before two-dimensional Poisson. Completing the two odd-modulus Gauss sums leaves \(C_q(d\bar2+|k|^2)\) in both terms. The dual vectors are \(k\) and \(k-q(1,1)/2\). The linear map \((a,b)\mapsto(a+b,a-b)\) sends them bijectively to integer \(j\) of even and odd norm respectively. In both cases \(C_q(d\bar2+|k|^2)=C_q(d+|j|^2)\). The change from \(F_N\) to \(F_{2N}\) exactly doubles its two-dimensional transform at the rotated, rescaled frequency. This cancels the parity projector factor one-half. Conjugation changes \(-i\) to \(+i\), and the seed contributes \((-1)^g\).

The omitted steps of Poisson use \(J_0(2\pi r)=\int_{S^1}e(r\omega_1)d\omega\) and the planar Fourier convention with exponent \(-2\pi i x\cdot\xi\). For each \(A>0\),
\[
 |U_{q,N}(j)|\ll_{W,A}
 \frac{N(1+\sqrt N\,||j|-L_0/2|/q)^{-A}}
 {1+\sqrt{N|j|L_0}/q}.
\]
This follows using \(|j-r\omega|^2=(|j|-r)^2+4r|j|\sin^2(\theta/2)\) with \(r=L_0/2\) and a sufficiently large Schwartz exponent.

## The complete geometric divisor projector

For a low-pass family with \(W(0)=1\), delta convergence of \(\widehat F_N\) gives the uncut kernel in distributions. The previous whole-lattice Poisson formulas then include the \(n=0\) term in the infinity and zero cusp only. The uncut **positive-index** spectral expression therefore requires subtracting these explicit terms; the atom is not negligible. They are independent of \(s\) before multiplication by the propagation cone. The following identity describes the delta portion. The common scaling factor of the delta is \(q^2\), cancelling the denominators in (1) and the Kuznetsov \(1/(2q)\) up to a fixed constant. Put \(H=qg\). Then
\[
 \sum_{q\mid H}\begin{cases}
 C_{2q}(z),&2\mid q,\\
 [1+(-1)^{H/q+z}] C_q(z),&2\nmid q
 \end{cases}
 =2H\mathbf1_{H\mid z,\ z/H\equiv H\bmod2}.                       \tag{2}
\]
To verify this put \(H=2^h b\), \(b\) odd. The odd component is \(\sum_{a\mid b}C_a(z)=b\mathbf1_{b\mid z}\). When \(h\ge1\) the remaining factor is \(1+(-1)^z+\sum_{i=1}^h C_{2^{i+1}}(z)=2^{h+1}\mathbf1_{2^{h+1}\mid z}\); for \(h=0\) it is \(1-(-1)^z\).

The delta forces \(z=H(2s-H)\), so (2) says exactly that \(s\) is integral. At an integer height \(t\), the residual condition is \(|j|^2+(t-H)^2=t^2-d\). For \(d>0\), every such vector has \(1\le H\le2t-1\). This is an exact reconstruction of the original positive-determinant shell. A reduction in its pointwise error requires estimating a proper piece with its sign or a different spectral projection. In taking the delta on a smooth height interval, the identity \(\int_{S^1}\delta^{(2)}(j-r\omega)d\omega=\delta(r^2-|j|^2)/\pi\) holds for nonzero \(j\); at the origin/propagation endpoint the limiting half-mass needs its regularization specified separately.

## Positive-index correction and its pointwise main term

In the low-pass identity the positive-frequency rows omit the planar lattice origin at infinity and zero. Its kernel is the indicator of the propagation cone times a constant independent of height. Before the overall wave and spectral constants, but including the geometric denominator, at fixed \(H=qg\) the origin terms sum to \(i B_d(H)/2\), where for \(d=2^v d_0\) with \(d_0\) odd,
\[
 B_d(H)=(1-\chi_4(d_0)\mathbf1_{2^{v+1}\mid H})
 \sum_{\ell\mid H,\,2\nmid\ell}\frac{\chi_4(\ell)C_\ell(d)}{\ell}.
\]
Indeed the \(q=\ell\) odd zero cusp yields \(i\chi_4(\ell)C_\ell(d)/(2\ell)\). For \(q=2^j\ell\) with \(j\ge1\), infinity gives zero unless \(j=v+1\). In this case it gives the negative of that odd-cusp expression times \(\chi_4(d_0)\). This is the primitive Gauss sum at 4, lifted by \(2^{j-1}\), and the odd unit factor \(\chi_4(\ell)\) from CRT. The one-half cusp has no zero index.

For any \(0\le U\le V\le2T\) the elementary estimate is
\[
 \sum_{U<H\le V} B_d(H)=(V-U)\frac{1-2^{-v-1}\chi_4(d_0)}{L(2,\chi_4)}
 \sum_{a\mid d}\frac{\chi_4(a)}a+O(\tau(d)\log(2T)).
\]
Interchange the divisor sum and count multiples of \(\ell\) or \(2^{v+1}\ell\) with bounded endpoint error. The sum of these errors and the cost of extending the main term is bounded by
\[
 \sum_{\ell\le2T}|C_\ell(d)|/\ell
 +2T\sum_{\ell>2T}|C_\ell(d)|/\ell^2 \ll \tau(d)\log(2T)
\]
by \( |C_\ell(d)|\le\sum_{a\mid(d,\ell)}a\). The Euler factorization comes directly from \(C_\ell(d)=\sum_{a\mid(d,\ell)}a\mu(\ell/a)\). Taking \(U,V=s\mp\sqrt{s^2-d}\) and summing over \(d\le D\ll T\) thus costs \(O_\epsilon(DT^\epsilon)\) besides the explicit main term. An endpoint exactly on the cone makes only \(O_\epsilon((dT)^\epsilon)\) difference per \(d\) by the same divisor bound.
