# The paired symmetric-square first moment, including its dual term

Use the positive weight \(\mu_{\mathcal P}=b_f+b_{Cf}\) of [the ramified basepoint measure](ramified-basepoint-measure.md), with \(b_f=c_f(1)G_f(I)/r_f\), and the [spectral first moment of the Hecke coefficients](basepoint-weighted-hecke-law.md). Let \(W\in C^\infty_c((1,2))\), \(K\ge 3\), \(s=1/2+i\tau\) and \(|\tau|\le K^\eta\), with \(\eta\) sufficiently small. Put \(\zeta^{(2)}(u)=(1-2^{-u})\zeta(u)\) and \(\Gamma_{\mathbb R}(u)=\pi^{-u/2}\Gamma(u/2)\). Define
\[
 B(s)=\frac{\zeta(1+s)\zeta^{(2)}(2s)}{1+2^{-s}},\quad
 g_r(s)=4^{s/2}\Gamma_{\mathbb R}(s+2ir)\Gamma_{\mathbb R}(s-2ir)
                           \Gamma_{\mathbb R}(s+1),\quad
 X_r(s)=g_r(1-s)/g_r(s).
\]
Then the unconditional signed moment, summing once per split packet, is
\[
 \sum_{\mathcal P}\mu_{\mathcal P} W(r/K)L(s,\operatorname{Sym}^2 f)
 =\frac{2}{\pi^{3/2}}\int_0^\infty rW(r/K)
            \{B(s)+X_r(s)B(1-s)\}\,dr
        +O_{\epsilon,W}(K^{3/2+O(\eta)+\epsilon}).                 \tag{1}
\]
At \(\tau=0\), the bracket denotes its regular limit. The same estimate for fixed \(\tau\) has error \(O_{\epsilon,W,\tau}(K^{3/2+\epsilon})\). The sum over all classical \(f\) with weights \(b_f\) has exactly the displayed left side because the two symmetric-square lifts agree.

For the *actual* infinity-cusp square sequence \(D_f(s)=\sum_{n\ge1}\lambda_f(n^2)n^{-s}\), continued from its half-plane of convergence, one obtains
\[
 \sum_f b_f W(r_f/K)D_f(s)
 =\frac{2}{\pi^{3/2}}\int_0^\infty rW(r/K)
 \left\{\zeta(1+s)+X_r(s)
      \frac{1+2^{-s}}{1+2^{s-1}}
      \frac{\zeta^{(2)}(2-2s)}{\zeta^{(2)}(2s)}
      \zeta(2-s)\right\}dr
       +O_{\epsilon,W}(K^{3/2+O(\eta)+\epsilon}).                  \tag{2}
\]
Here each \(D_f(1/2)=0\), and the continuous limiting bracket in (2) also vanishes. In (1), by contrast, the true central \(L\)-value has a logarithmic mean.

## Local normalization and holomorphy

At 2 the newform has standard local factor \((1-z2^{-s})^{-1}\), where \(z=\lambda_f(2)\) has modulus one. The Weil–Deligne representation is \(\psi\oplus\chi_{-4,2}\psi^{-1}\), where \(\psi\) is unramified and \(\psi(2)=z\). To see this, the degree-one local factor excludes supercuspidals and ramified twists of the special representation, whose local factors are one. An unramified twist of the special representation has unramified central character and conductor exponent one. This leaves the indicated principal series. Its unordered pair of inertia characters is \(\{1,\chi_{-4,2}\}\). The three symmetric-square characters are \(\psi^2,\chi_{-4,2},\psi^{-2}\). Thus the symmetric-square conductor is 4 and the local Euler factor at 2 is \(\big[(1-z^2 2^{-s})(1-z^{-2}2^{-s})\big]^{-1}\). Local newvector conductor and Euler-factor computations are recorded in [Schmidt, §§1–2](https://math.unt.edu/~schmidt/papers/gl2.pdf).

At infinity the two inducing characters have opposite sign parities and exponents \(ir,-ir\). Their symmetric-square characters contribute the three gamma factors of \(g_r\). The factors away from the unique ramified degree-one character are unramified at finite places and even at infinity, hence have trivial root factors for the standard global additive character. The remaining local constants multiply to the global root number of \(\chi_{-4}\), which is \(+1\) by the classical quadratic Gauss sum. Furthermore \(\widetilde\pi=\pi\otimes\chi_{-4}\) and \(\chi_{-4}^2=1\), so \(\operatorname{Sym}^2\pi\) is self-dual and identical for \(f,Cf\). Its completed functional equation uses precisely \(X_r(s)\).

For \(r>0\) the lift is cuspidal and its completed standard \(L\)-function is entire. Indeed a nontrivial Hecke self-twist \(\xi\) would be quadratic by central characters and unramified at every odd prime by the unramified local parameter. The inertia pair at 2 implies that \(\xi|_{I_2}\) is either trivial or \(\chi_{-4,2}|_{I_2}\). Thus its conductor divides 4 and the sole possible nontrivial global character is \(\chi_{-4}\). Its archimedean sign twist changes the sign parity at each of the distinct exponents \(ir,-ir\), so cannot preserve this parameter for \(r>0\). Now apply [Gelbart–Jacquet, Theorem 9.3](https://www.numdam.org/article/ASENS_1978_4_11_4_471_0.pdf), twisting their adjoint normalization by the central character to obtain the ordinary symmetric square. The bounded \(r=0\) spectrum is outside both assertions. This argument rules out poles of the *completed* function, as needed for the approximate functional equation.

## The arithmetic main coefficients at all prime powers

For odd primes the elementary symmetric-square Euler identity gives
\[
 L^{(2)}(s,\operatorname{Sym}^2 f)
     =\zeta^{(2)}(2s)\sum_{n\ {\rm odd}}\lambda_f(n^2)n^{-s}.
\]
At 2, with \(x=2^{-s}\), the ordinary \(D_f\) has factor \((1-z^2x)^{-1}\), so
\[
 D_f(s)=\frac{1-z^{-2}x}{\zeta^{(2)}(2s)}
                  L(s,\operatorname{Sym}^2 f),\qquad
 b_fD_f(s)+b_{Cf}D_{Cf}(s)
  =\mu_{\mathcal P}\frac{1+x}{\zeta^{(2)}(2s)}
                   L(s,\operatorname{Sym}^2 f).
\]
The last identity uses \(b_fz^{-2}=-\overline{b_f}\) and its conjugate. This also gives \(D_f(1/2)=0\) directly. The reciprocal of \(\zeta^{(2)}(1+2i\tau)\) is bounded by \(O_\epsilon((1+|\tau|)^\epsilon)\) on the line by the classical zeta zero-free bound, using its removable zero at \(\tau=0\).

For the genuine symmetric square use \(U_j(\cos\theta)=\sin((j+1)\theta)/\sin\theta\) and \(z=e^{i\theta}\). Its local identity is
\[
 [(1-z^2x)(1-z^{-2}x)]^{-1}=(1+x)^{-1}
                   \sum_{a\ge0}U_{2a}(\cos\theta)x^a.
\]
Here \(\mu_{\mathcal P} U_{2a}(\cos\theta)\lambda_f(k^2)\), at odd \(k\), is precisely the two-line sum of \(b_{f'}\lambda_{f'}((2^ak)^2)\). For a coefficient at \(m=2^j\ell^2 k\) with \(\ell,k\) odd, sum over all such factorizations and \(0\le a\le j\) with coefficients \((-1)^{j-a}\). Each term is one of these paired square rows. Replacing it by its spectral first-moment main coefficient \(1/(2^ak)\) gives the Dirichlet coefficients of \(B(s)\). Indeed the generating series is
\[
 \zeta^{(2)}(2s)\zeta^{(2)}(s+1)
        (1+2^{-s})^{-1}(1-2^{-s-1})^{-1}=B(s).
\]
For a smooth dyadic spectral weight the replacement error per coefficient of \(m\) is
\(O_\epsilon(m^\epsilon K^\epsilon(K+m/K))\), since \(2^ak\le m\). If the fixed derivatives of the weight on \(r/K\) cost \(K^{O(j\eta)}\) at order \(j\), the time cutoff \(K^{O(\eta)+\epsilon}/K\) in the weighted first-moment proof contributes at most \(K^{O(\eta)+\epsilon}\) to this error. This uniform version follows from truncating the ordinary Fourier inverse at that width and using the polynomial geometric count there.

## Both halves of the functional equation

Use \(e^{w^2}\) as the even Mellin test in the two-piece approximate functional equation. The first weight has integral
\[
 \frac1{2\pi i}\int_{(2)}
     \frac{e^{w^2}}{w}\frac{g_r(s+w)}{g_r(s)}m^{-w}\,dw ,
\]
and the second is the same expression at \(1-s\), multiplied by \(X_r(s)\). By Stirling their common length is \(K(1+|\tau|)^{1/2}\) up to small powers. More precisely both may be cut at \(m\le K^{1+O(\eta)+\epsilon}\) with arbitrary polynomial precision by shifting right and using the elementary polynomial local coefficient bounds. The Gaussian controls the vertical tails. On that length, shift the weight integral to \(\Re w=1/\log K\) to bound any fixed number of normalized spectral derivatives by \(K^{O(j\eta)+\epsilon}\). For instance the logarithmic \(r\)-derivatives of the gamma ratio in the first weight cost at most a fixed polynomial in \(1+|w|\) for \(|\Im w|\ll K^{o(1)}\), while derivatives of \(X_r(s)\) cost \(O_j((1+|\tau|)^j)\). The dyadic test \(W\) remains supported away from the archimedean gamma transitions since \(|\tau|\ll K^\eta\).

Use the coefficient formula inside these two sums. The sum of the replacement errors, weighted by \(m^{-1/2}\), is \(O_{\epsilon,W}(K^{3/2+O(\eta)+\epsilon})\). In the main expression the coefficient tails for \(B\) can be restored at the same negligible cost. Thus it is the integral against \(2rW(r/K)\,dr/\pi^{3/2}\) of
\[
 \int_{(2)} \frac{e^{w^2}}{w}
  \left\{B(s+w)\frac{g_r(s+w)}{g_r(s)}
        +B(1-s+w)\frac{g_r(1-s+w)}{g_r(s)}\right\}
               \frac{dw}{2\pi i}.
\]
Shift both integrals to \(\Re w=-1/2+\epsilon\). On this line the possible zeros of \(1+2^{-s-w}\) and the pole of \(\zeta(s+w+1)\) are still to the left. The gamma ratios cost \(K^{-1/2+O(\eta)+\epsilon}\) after integration by Stirling and the Gaussian, while the zeta factors cost \(K^{O(\eta)+\epsilon}\) by polynomial vertical bounds. Both remainders are therefore within the error of (1) after integrating \(r\). For nonzero \(\tau\), the two poles at \(w=-i\tau,i\tau\) from \(B\) have opposite residues in the sum: the numerator gamma factor is \(g_r(1/2)\) in both cases, the test is even, and the \(1/w\) values have opposite signs. The \(w=0\) residues give exactly (1). At \(\tau=0\) continue by the common regular limit, permissible also in the uniform error estimate. Formula (2) follows from the exact paired identity above.

## Central logarithm with its normalization

Set \(s_0=1/2\), \(A(s)=\zeta(1+s)/(1+2^{-s})\), and write \(B(s)=b_{-1}/(s-s_0)+b_0+O(s-s_0)\). Then
\[
 b_{-1}=\frac{\zeta(3/2)}{4(1+1/\sqrt2)},\qquad
 b_0=\frac{\gamma_{\rm E}+\log2}{2}\,A(1/2)
                                  +\frac14 A'(1/2).
\]
Since \(X_r'(1/2)=-2g_r'(1/2)/g_r(1/2)\), the limiting bracket in (1) is
\[
 2b_0+2b_{-1}\frac{g_r'(1/2)}{g_r(1/2)},\qquad
 \frac{g_r'(1/2)}{g_r(1/2)}=\log r+
 \log 2-\tfrac32\log\pi+\tfrac12\frac{\Gamma'(3/4)}{\Gamma(3/4)}
                                  +O(r^{-2}).
\]
In particular the normalized coefficient of \(\log K\) in the genuine central moment equals
\[
                 \frac{\zeta(3/2)}{2(1+1/\sqrt2)} .
\]
The full \(K^2\log K\) coefficient is this constant times \(2\pi^{-3/2}\int_0^\infty vW(v)\,dv\). The coefficient of \(K^2\) is also determined by the preceding formula, retaining the integral of \(vW(v)\log v\). These are statements about the classical weighted family and the infinity-cusp square sequence. The other cusps and the full metaplectic continuous spectral weight of the integral sphere require their own archimedean and arithmetic multipliers.
