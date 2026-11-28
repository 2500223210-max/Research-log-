# A secondary term from all marked directions of reduced height one

Write \(h=gH,m=gM\) in the [positive Gaussian direction partition](gaussian-direction-partition.md). Here \(h\) is the Euclidean squared norm, \(m\) is the norm for the Hermitian form, and \((H,M)=1\). For \(V\in C_c^\infty((0,4))\) let \(\mathcal C_1(t;V)\) denote the **whole** contribution with \(H=1\), summed over all determinants with the weight \(V(d/t)\). The indices \(g,M\) both vary without an imposed bound. This is a weighted marked contribution to the exact count. It need not be an integer.

Define
\[
 C(s)=\frac{(1-2^{-s})(1+2^{1-s})}{L(s+1,\chi_{-4})},
 \quad A_1=\frac{\sqrt2\log2}{L(2,\chi_{-4})},\qquad
 A_0=(\widehat W C)'(1)+2\gamma A_1
\]
with \(W\) the positive partition weight, \(\widehat W(s)=\int_0^\infty W(u)u^{s-1}\,du\). Unconditionally, uniformly for integers \(t\to\infty\),
\[
\begin{split}
 \mathcal C_1(t;V)={}&2\pi\int_{0}^{4t} V(d/t)\sqrt d
 \left[A_1\log\sqrt d+A_0-
    A_1\sum_{M=1}^{2}\frac{\mathbf1_{d>2tM-M^2}}{M}\right]\,dd\\
 &\hspace{25mm}+O_{V,\epsilon}(t^{1+\epsilon}). \tag{1}
\end{split}
\]
Thus this family alone has a \(t^{3/2}\log t\) leading term for nonnegative nonzero \(V\), and its deviation from the displayed expression is within the desired scale. The calculation does not rely on GRH. Sharp cutoff in the determinant and the remaining reduced heights are outside (1).

### Fourier coefficients of the lift multiplicities

Here \(d=2tM-M^2-N(y)\), \(y\in\mathbb Z[i]\). For odd \(l\), the [local formulas](gcd-euler-factors.md) give
\[
 L_l(y)=\sum_{\substack{c\bmod l\mathbb Z[i]\\N(c)=-1\bmod l}}
           \mathbf 1_{\Re(\bar y c)=t-M\bmod l}.
\]
For \(g=2l\) the multiplicity is \(2L_l(y)\); multiples of 4 give zero. Thus it suffices to Poisson-sum over \(y\) using odd moduli. With the Fourier sign chosen positive, for any integer vector \(k\in\mathbb Z^2\),
\[
 \widehat L_l(k)=\frac1l
 \sum_{\substack{b\bmod l,\ c\bmod l\mathbb Z[i]\\
 N(c)=-1,\ bc=k\bmod l}}e_l\bigl(b(t-M)\bigr).
 \tag{2}
\]
This follows by expanding the linear constraint and summing over the two coordinates of \(y\); switching the sign of \(b\) gives the opposite Fourier convention. Put \(\delta=(k_1,k_2,l)\), \(q=l/\delta\). Since in every prime component at least one coordinate of \(c\) is a unit, only \((b,l)=\delta\) is possible. If \(q>1\), \(v=b/\delta\) is a unit modulo \(q\) with \(v^2\equiv-N(k/\delta)\bmod q\). There are at most \(2^{\omega(q)}\) such roots. For each, \(c\bmod q\) is fixed and its norm \(-1\) lifts to modulo \(l\) in \(\delta\prod_{p\mid l,\,p\nmid q}(1-\chi_{-4}(p)/p)\) ways. Hence
\[
 |\widehat L_l(k)|\ll_\epsilon l^\epsilon \frac{(k_1,k_2,l)}l,\qquad
 \widehat L_l(0)=\eta(l):=\prod_{p\mid l}(1-\chi_{-4}(p)/p).
\]
For \(g=2l\) set \(\eta(2l)=2\eta(l)\), and for \(4\mid g\) set \(\eta(g)=0\).

### Controlling the nonzero frequencies without a height or numerator cutoff

Let \(f(y)=V(d(y)/t) W(gM/\sqrt{d(y)})\), extended by zero where \(d\le0\), and take \(M\le t\). Its support has area \(O_V(t)\) because \(d(y)=2tM-M^2-|y|^2\). On this support \(|y|\ll\sqrt{tM}\), \(d\asymp t\). Ordinary differentiation in \(y\) and integration by parts imply for arbitrary fixed \(N\)
\[
 |\widehat f(\xi)|\ll_{V,N} t(1+gM/\sqrt t)^{-N}
           (1+\sqrt{t/M}\,|\xi|)^{-N}.
\]
Indeed the derivative scale of \(d(y)/t\) is at most \(\sqrt{M/t}\); the higher derivatives and the flatness and exponential decay of \(W\) give the same bounds to all orders on that scale. Terms with \(M>t\) are negligible to arbitrary power, since \(gM/\sqrt d\gg\sqrt t\), \(M<2t\) on the lattice support, and all multiplicities grow at most polynomially.

For \(k\ne0\) use \((k_1,k_2,l)\le |k|\), \(\xi=k/l,\ g=l\) or \(2l\). Bound the last decay factor by \((l/(\sqrt{t/M}|k|))^K\), with \(K>4\), and take the first decay exponent \(N>K+4\). The total over nonzero Fourier modes, including the factor two from even \(g\), is bounded by a constant times
\[
 t\sum_{M\le t}\sum_{l\ge1}
 l^{-1+\epsilon}(1+lM/\sqrt t)^{-N}
 \left(\frac{l}{\sqrt{t/M}}\right)^K
 \sum_{k\ne0}|k|^{1-K}
 \ll_{V,\epsilon} t^{1+\epsilon}.
\]
For the last step the sum over \(l\) after removing the displayed denominator is \(O((\sqrt t/M)^{K+\epsilon})\), valid also for \(\sqrt t/M<1\), and \(\sum M^{-K/2}\) converges. Thus both the unrestricted common divisor and all reduced norm indices have been summed.

### Evaluation of the zero spatial frequency

Polar integration gives \(dy_1dy_2=\pi\,|dd|\). Including the factor two in the exact marked formula, the zero frequency is
\[
 2\pi\int V(d/t)\sum_{\substack{g,M\ge1\\2tM-M^2\ge d}}
       \eta(g)W(gM/\sqrt d)\,dd .
\]
For \(M\le t,\ d\le4t\), the only possibly excluded positive \(M\)'s are 1 and 2 (take \(t\) sufficiently large). Terms \(M>t\) in either unrestricted transform have exponential decay. The local product for the mean is \(\sum_g\eta(g)g^{-s}=\zeta(s) C(s)\) for \(\Re s>1\); multiplication by the sum over \(M\) gives \(\zeta(s)^2 C(s)\). On \(\Re s=\epsilon>0\) the inverse of \(L(s+1,\chi_{-4})\) is bounded by its absolute Euler product. Shift Mellin inversion for \(W\) to this line. The double pole at 1 gives \(\sqrt d(A_1\log\sqrt d+A_0)\). For the excluded \(M=1,2\), the single pole gives \(A_1\sqrt d/M\) each. All three line integrals are \(O_\epsilon(t^\epsilon)\) pointwise in \(d\asymp t\), hence admissible after integration.

Finally, the Gaussian theta expansion gives
\[
 \widehat W(s)=4\Gamma(s)\pi^{-s}
   (2^{s/2}-2^{1-s/2})\zeta(s)L(s,\chi_{-4}).
\]
This identity follows by integrating the absolutely convergent series for \(\Re s>1\) and continuation. At 1 the zero in parentheses cancels the pole of \(\zeta\), and \(4L(1,\chi_{-4})=\pi\), so \(\widehat W(1)=\sqrt2\log 2\). This gives the constants in (1).
