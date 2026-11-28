# The archimedean transform for a single Lorentz trace

Let \(t>\sqrt d>0\), \(\eta=\operatorname{arcosh}(t/\sqrt d)\), and \(x=4\pi m\sqrt d/q\). The point of these two parameters is the exact cancellation
\[
 x\cosh\eta=4\pi mt/q,\qquad x\sinh\eta=(4\pi m/q)\sqrt{t^2-d}.
\]
The following transform computation explains how this cancellation enters a weight-one Kuznetsov approach. It is an archimedean identity, independently of any identification or summability of the discrete automorphic spectrum.

In the normalization of [Balkanova, equations (2.41)–(2.45)](https://www.mathnet.ru/php/archive.phtml?jrnid=im&option_lang=eng&paperid=9330&wshow=paper), put
\[
 \mathcal B_r\psi=\frac{2\pi ir}{\sinh\pi r}
   \int_0^\infty (J_{2ir}(x)+J_{-2ir}(x))\psi(x)\,\frac{dx}{x}.
\]
Then for any \(\eta>0\),
\[
 \mathcal B_r[\sin(x\cosh\eta)]=2\pi i\cos(2r\eta),\qquad
 \mathcal B_r[x\sinh\eta\cos(x\cosh\eta)]
       =-4\pi ir\sin(2r\eta). \tag{1}
\]
One can take the derivative in the second formula in distributions in \(\eta\). After integration against a compact smooth test in \(\eta>0\) the geometric kernel decays rapidly at infinity and the identities hold in the ordinary sense. Both geometric tests have zero transform against \(J_{k-1}\) for every odd \(k>1\). The primitive test \(\int_0^\eta\sin(x\cosh u)\,du\) has transform \(\pi i\sin(2r\eta)/r\). For an application of an inverse spectral formula one must still verify which normalization of the negative-index Whittaker coefficients is present.

Indeed for \(w=\cosh\eta>1\),
\[
 \int_0^\infty J_\nu(x)\sin(wx)\,\frac{dx}{x}
       =\frac{\sin(\pi\nu/2)}{\nu}e^{-\nu\eta}.
\]
For \(\Re\nu>0\) this follows by taking boundary values of
\(\int e^{-p x}J_\nu(x)dx/x=(p+\sqrt{1+p^2})^{-\nu}/\nu\), initially for \(p>0\); take the difference of the values at \(p=0^+\mp iw\). The sine integral is analytic for \(\Re\nu>-1\) by the behavior at zero, local uniformity in order, and integrable \(x^{-3/2}\) tails. This gives the stated formula by continuation. Substitution of \(\nu=\pm2ir\) proves (1); the apparent singularity at \(r=0\) has a limit. For even positive integral \(\nu\) the sine factor is zero.

The transform also matches the fixed trace on the Whittaker side. For \(z>0\) and real \(r\ne0\),
\[
 W_{-1/2,ir}(2z)=
 \frac{z}{ir\sqrt\pi}\{K_{1/2+ir}(z)-K_{1/2-ir}(z)\}.
\]
This identity follows from the differential equations and the decaying large-\(z\) asymptotic, or from the standard Whittaker recurrences. The integral formula for \(K\) gives
\[
 \int_{\sqrt d}^{\infty}
    e^{-2\pi y(2s^2-d)}\sin(2r\,\operatorname{arcosh}(s/\sqrt d))\,ds
 =\frac{\sqrt d}{4i}\{K_{1/2+ir}(2\pi d y)-K_{1/2-ir}(2\pi d y)\}.
\]
A substitution \(s=\sqrt d\cosh u\) and the product identity for \(\sinh u\sin(2ru)\) give this last formula. Thus the fixed-trace sine and the negative-index Fourier coefficient of the weight-one theta kernel refer to the same archimedean operation.

On the finite arithmetic side the linear phase by itself does not solve the problem. For the classical Kloosterman sign convention,
\[
 e(2mt/q)S(-d,-m^2;q)=
 \sum_{z\bmod q}^{*} e\big(((t^2-d)z-\bar z(m-tz)^2)/q\big).
\]
The identity remains true in the presence of a character on \(z\). It shows where the original discriminant can reappear if the square variable is prematurely completed. No bound for the full cuspidal contribution follows from (1).

## An exact finite Fourier expansion in the integer time first

There is an elementary version of this geometric branch, avoiding the analytic continuation at the unfolding point. Use the exact smooth rational formula for \(r_3(n)\) from the [neighboring research group](../working/circle-method.md). For \(q>1\) write
\[
 A_q(n)=q^{-3}\sum_{a\bmod q}^{*}G(a,q)^3 e(-an/q),\qquad
 G(a,q)=\sum_{v\bmod q}e(av^2/q).
\]
For odd \(q\), taking the finite Fourier transform of \(t\mapsto A_q(t^2-d)\) gives the exact identity
\[
 A_q(t^2-d)=\frac{\chi_{-4}(q)}{q^2}
  \sum_{b\bmod q}e(bt/q)\,S(d,\overline4 b^2;q),\qquad
 S(d,v;q)=\sum_{a\bmod q}^{*} e((da+v\bar a)/q).
 \tag{2}
\]
Indeed the \(b\)-th coefficient of \(e(-at^2/q)\) is
\(q^{-1}G(-a,q)e(\overline{4a}b^2/q)\), and the product
\(G(a,q)^3G(-a,q)=q^2\chi_{-4}(q)\) is independent of \(a\).
For \(4\mid q\) the odd \(b\) coefficients vanish by translation \(t\mapsto t+q/2\). For \(b=2j\bmod q\), completing the square replaces \(\overline4 b^2\) by \(j^2\); the extra multiplier inside \(S\) is \(q^{-2}G(a,q)^3G(-a,q)\), which is bounded by 4. It is independent of \(d,b\), sufficient for the counting bound below. The case \(q=2\bmod4\) is absent.

With any unit-modulus multiplier on \(a\) one has, uniformly for real endpoints, the consecutive integer interval estimate
\[
 \left|\sum_{d\in I}S(d,v;q)\right|\ll q\log(2q).
\]
This follows by taking the geometric sum in \(d\) for each reduced residue \(a\), then summing \(\|\frac aq\|^{-1}\). Partial summation gives the same bound times the supremum and total variation of any scalar weight in \(d\).

For odd \(q\) retain every \(b\) for which \(q/(q,b^2)\le D\). All these terms together, summed over \(1\le d\le J\le4t\) with the true weights \(\sqrt{t^2-d}/t\) and \(V_q(q/\sqrt{t^2-d})\), have absolute size \(O_\epsilon(Dt^\epsilon)\) in the normalized count. Here the absolute values are taken **after** the \(d\) sum and before summing over \(q,b\). It includes all \(b\) satisfying \(q\mid b^2\), even if \(b/q\) is far from zero. For \(4\mid q\), the same result holds for \(q/(q,j^2)\le D,\ b=2j\); choosing either lift of \(j\bmod q/2\) gives the same square class. To prove the bound, the smooth weights have supremum plus \(d\)-variation \(O_B((1+q/t)^{-B})\) on this whole interval by their differentiated decay. Overcount the retained modes by summing \(k\mid q,\ k\le D,\ q/k\mid b^2\) (use \(j\) at even \(q\)). For \(q=k l\), the number of such modes is at most \(k h(l)\), where \(h(l)=\prod_{p^e\parallel l}p^{\lfloor e/2\rfloor}\). Hence, for \(q\le Y\),
\[
 \sum_{q\le Y}\frac1q\#\{b\bmod q:q/(q,b^2)\le D\}
 \le D\sum_{l\le Y}\frac{h(l)}l
 \le D(1+\log(2Y))^2 .
\]
The last inequality uses \(l=a b^2\) with \(a\) squarefree. Summing the geometric estimate with \(q^{-2}\) and the rapidly decreasing tail proves the assertion. Multiplication by \(t\) restores the original thin-shell normalization. Thus every subpower residual modulus is admissible pointwise, leaving incomplete Kloosterman sums with larger residual modulus.
