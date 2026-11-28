# A long time average at scale \(R^2\) for a sharp spatial shell

Let \(R\ge10\) and \(I\subset [R^2,(R+1)^2]\) be any interval of consecutive positive integers. The shell target is
\[
 \sum_{h\in I} r_3(h)=2\pi\sum_{h\in I}\sqrt h+O_\varepsilon(R^{1+\varepsilon}).
\]
As in the [unit radial smoothing argument](thin-determinant-criterion.md), a uniform bound for these intervals gives the sharp sphere conjecture. The main term here differs from the volume between the squared-radius endpoints by \(O(R)\).

Put \(S=R^2\). Choose real \(W\in C_c^\infty((1,2))\) of integral one and \(Z=S^{-1}\sum_a W(a/S)\). Choose \(\psi\in C_c^\infty((-1/100,1/100))\) with \(\psi(0)=1\) and \(\int\psi=1\). For example, first take a smooth function equal to one near zero and then add a multiple of a bump supported inside that interval away from zero. Give a pair \(a,h\), \(a\in\mathbf Z,\ h\in I\), determinant \(d=a^2-h>0\) and the point-pair kernel
\[
 k_{a,h}(w)=\frac{W(a/S)}{SZ}\,
 \psi(s-a)\frac{\sqrt h}{\sqrt{s^2-d}},\qquad s=\sqrt d\cosh w .
\]
The fraction is used only on the compact support of the bump. There \(s^2-d=h+2av+v^2\asymp R^2\) with \(v=s-a\). Thus the extension by zero near the identity is smooth. Since the time of every actual even-trace vector is an integer and \(k_{a,h}\) at time \(a\) has value \(W(a/S)/(SZ)\), its orbital sum over the positive \(d\)-packet counts exactly \(W(a/S)r_3(h)/(SZ)\). Summing over \(a,h\) recovers the original shell. Its spatial endpoint is sharp.

The volume term is exactly
\[
 \frac{2\pi}{SZ}\sum_a W(a/S)\sum_{h\in I}\sqrt h\,\mathfrak S(a^2-h).
\]
The factor \(\sqrt h/\sqrt{s^2-d}\) makes this true for each pair before averaging. The known [elementary mass identity](thin-determinant-criterion.md) gives \(\sum_{d\le M}\mathfrak S(d)=M+O(\log(2M))\). Subtract it at both ends of any subinterval of the shifted determinants \(a^2-I\) and apply partial summation in \(h\). The constant term therefore equals \(2\pi\sum_{h\in I}\sqrt h+O(R\log R)\) unconditionally.

## The remaining discrete sum has a quadratic argument of the correct sign

The spherical transform after stripping \(4\pi W(a/S)/(SZ\rho\sqrt d)\) is
\[
 \int \psi(v)\frac{\sqrt h}{\sqrt{h+2av+v^2}}\,
 \sin\!\left(\rho\,\operatorname{arcosh}\frac{a+v}{\sqrt{a^2-h}}\right)\,dv .
\]
The distance on this support is comparable with \(1/R\). Its \(v\)-derivative equals \(1/\sqrt{h+2av+v^2}\asymp1/R\); every fixed derivative in \(v,a/S,h/R^2\) of the scaled distance \(Rw\) is bounded. Repeated integration by parts gives rapid decay in \(|\rho|/R\) and smooth symbols in the other variables. Polynomial multiplicity and coefficient costs thus allow truncation at \(R^{1+\eta}\) for any fixed \(\eta>0\). In particular the determinant summation length is \(R^4\) while the relevant original Bianchi spectral parameter has length \(R\).

Using the [scalar lift at the basepoint](theta-projection-and-half-cusp.md), each nonzero real cuspidal form \(f\), at \(\rho=2r_f\), has an \(a,h\)-independent scalar times
\[
 \frac1{S\rho}\sum_{h\in I}\sum_{a\asymp S}
    \lambda_f(a^2-h)\,W(a/S)
       \int\psi(v)\frac{\sqrt h}{\sqrt{h+2av+v^2}}\sin(\rho w)\,dv .
\]
The removable limit of the sine divided by \(\rho\) is used at zero. The homogeneous dyadic test in \(a\) has uniformly bounded derivatives for \(|\rho|\le R\); for each fixed form its sine divided by \(\rho\), including all these derivatives, is \(O_f(1/R)\). The resulting sum over \(a\) is a smooth quadratic-polynomial Hecke sum with shift \(-h<0\). Theorem 1 of [Templier and Tsimerman](https://arxiv.org/pdf/1106.1139) applies to every fixed cuspidal representation and all these negative shifts. Its potential main term vanishes for this sign. On splitting compact support into a bounded number of dyads one uses their \(Y\asymp S^2,\ d_{\rm TT}=-h\); a test in \(a/S\) is a smooth test of \((a^2-h)/Y\) with bounded derivatives. The estimate for the unnormalized Hecke sum without the \(O_f(1/R)\) is
\[
 O_{f,\varepsilon}\!\left(S^{1/2+\varepsilon}h^{\delta}
                         (S^2/h)^{\theta/2}\right).
\]
Hence one fixed form contributes \(O_{f,\varepsilon}(R^{-1+2\delta+\theta+\varepsilon})\) to the *entire* shell of length \(O(R)\), with the paper's admissible exponents. The remaining challenge is uniform cancellation in the signed family of forms whose parameter grows to \(R\). The paper’s fixed-representation implied constant and metaplectic exponents cannot be replaced by a Dirichlet-GRH estimate for that signed family. In particular square-root cancellation of the \(a\)-sum even if uniform, followed by absolute summation over \(R^2\) forms, would not by itself suffice.

## Continuous spectrum at the target under Dirichlet GRH

The [explicit two cusp terms](continuous-spectrum.md) supply a paired Dirichlet polynomial from \(|\zeta(1+i\rho)/L(1+i\rho,\chi_{-4})|^2\), bounded dyadic symbols and finitely many divisor branches. For \(|\rho|\le C\log^2 R\), fixed polynomial growth in \(\rho\), \(|\sin(\rho w)/\rho|\ll R^{-1}\), and \(\tau(d)\ll R^\varepsilon\) give an admissible bound directly. Above this range and below \(R^{1+\eta}\), on Dirichlet GRH the smoothed Dirichlet polynomials can be taken of length \(R^{C_1}\) with error \(O(R^{-100})\), or any fixed negative power required. Indeed shift the exponential smoothing Mellin variable to real part \(-1/4\) for the ratio at \(1+i\rho\); the denominator is zero-free there and its reciprocal has polynomial growth. The crossed numerator pole gains the exponential decay of \(\Gamma(-i\rho)\). The constants in the smoothing length can be enlarged before absorbing polynomial costs. Each coefficient has modulus at most \(\tau(n)\).

At spectral dyad \(T\) the integration in \(\rho\) contributes a kernel bounded by \(C_B T(1+T|\log(2S_\pm n/(lm))|)^{-B}\), with \(S_\pm=s\pm\sqrt{s^2-d}\), \(l\mid 4d\), and bounded multiplicity for fixed \(d,l\). If \(l>2\sqrt d\), invert this ratio and interchange \(m,n\); the new integer divisor \(l'=4d/l\) has the same type of kernel with \(S_\mp\). We may therefore assume \(l\ll S\). On the whole \(v\) support \(S_\pm=a+O(R)\). Put \(U=\min(T,R)\). In the comparable range \(lm\asymp Sn\) we may dominate the kernel by
\[
 C_B T\left(1+\frac{U|2an-lm|}{Sn}\right)^{-B}.
\]
Very different ratios cost \(O_B(T U^{-B})\); if \(T\) is only polylogarithmic, the total absolute harmonic weights per \(a,h\) are at most \(\tau(4d)(\log R)^C\), so this range is harmless in all dyads.

Group the central terms by \(k=2an-lm\), initially \(|k|\le M=Sn/U\); enlarged bounds \(2^j M\) cost at most \(2^j\) up to fixed powers and are summed against the preceding kernel. For fixed \(k,n,h\) one has
\[
        l\mid 4(k^2-4n^2h).
\]
When this integer is nonzero its size is polynomial in \(R\), hence only \(O_\varepsilon(R^\varepsilon)\) choices of \(l\) occur. In the congruence \(lm\equiv-k\bmod 2n\) the harmonic sum over \(m\asymp Sn/l\), including its divisor-bounded coefficient, is at most
\[
 R^\varepsilon\left(\frac{(l,2n)}{n}+\frac{l}{Sn}\right)
 \ll R^\varepsilon\frac{(k,2n)+1}{n}.
\]
Each admissible \(m\) fixes \(a\). Since \(M\gg n\), the sum of \((k,2n)+1\) over these \(k\) is \(O_\varepsilon(MR^\varepsilon)\). Counting the \(O(R)\) possible \(h\), summing \(n\) with \(1/n\), and multiplying by the exterior \(T/S\) gives \(O_\varepsilon(R^{1+\varepsilon}T/U)\). If \(k^2=4n^2h\), then \(h\) is a square and there are only \(O(1)\) such \(h\) in the shell. For each \(n\) and either \(k\), summing the preceding bound with \((l,2n)\) retained over all \(l\ll S\) costs \(O_\varepsilon(SR^\varepsilon/n)\). After the same exterior weights this is \(O_\varepsilon(TR^\varepsilon)\). The cutoff \(T\ll R^{1+\eta}\) is sufficient, and \(\eta\) may be made arbitrarily small. This proves the continuous contribution is admissible in this representation. The point residues of possible nonconstant residual eigenfunctions vanish by the explicit two-cusp formulas. The discrete nonconstant family is the outstanding term.

The time averaging and the regulator \(\sqrt h/\sqrt{s^2-d}\) are both internal choices of the test function. They preserve the original sharp count at all lattice points and keep the constant spectrum at the correct normalization.

The numerical choices recorded in §1.3 of Templier–Tsimerman give \(\theta=7/64,\ \delta=1/4-(1-2\theta)/16\); in particular \(2\delta+\theta=131/256\) is an admissible historical choice for the fixed-form calculation. Under these choices the power in the displayed full-shell fixed-form bound is \(-125/256+\varepsilon\). These are precisely the paper's parameters, with no need for a recent update to the numerical inputs. The finite congruence used in the continuous calculation actually gives \(l\mid k^2-4n^2h\) directly since \(l\mid4(a^2-h)\). The weaker displayed divisibility is already sufficient.
