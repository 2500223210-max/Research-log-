# Exact integer-time Poisson formula and bounded square offsets

Fix the normalized [thin trace block](low-time-frequency.md) with odd denominators \(q\asymp Q\le t\), positive reduced additive numerators \(a\asymp A\ll Q\), and an endpoint \(d\) with \(0\le d\le4t+1\). Require a smooth cutoff in \(a/q\) a fixed distance from 1. Negative numerators follow by conjugation and reversing the time frequency. Write \(B_0=At/Q\ge c>0\). Choose a compact smooth \(w\) supported in \((-1,1)\) with \(\sum_{j\in\mathbb Z}w(x+j)=1\). The analytic weight before summing the integer-time frequency is \(u(a,q)/(aQ)\), with \(u\) smooth in \(q/Q\) with bounded derivatives. It includes the endpoint denominator \(1/(1-e(a/q))\) after rescaling and the smooth shell weight. The fixed \(d\) here is the endpoint of a geometric progression. The original slowly varying weight in the determinant is restored by Abel summation as in the preceding note.

After two exact Poisson summations the unrestricted block has a dissection by integer offsets \(k\). If \(\mathcal K\) is any nonempty finite set of offsets of polynomial size in \(t\), the sum of the absolute magnitudes of the individual \((a,k,j)\) terms with \(k\in\mathcal K\) is
\[
 \ll_\epsilon |\mathcal K|\,t^\epsilon . \tag{1}
\]
In each nonnegligible term the dual radial index is \(m=j^2+k\asymp B_0^2\). Therefore the entire family of subpower distances from integer squares in this dissection is within the target. This also covers moving centers induced by the endpoint \(d\). No divisibility or squarefreeness condition on \(a\) is imposed. Multiplying by \(t\) restores the original count.

Here is the dissection. Set \(L=4a\) and \(e_L(s)=\exp(2\pi i s/L)\). The periodic factor in \((q,b)\), after additive reciprocity, is
\[
 M_a(q,b)=1_{(q,L)=1}\chi_{-4}(q)e_L(-\bar q b^2).
\]
A positive-sign finite Fourier coefficient is \(L^{-2}\sum M_a(u,v)e_L(ku+\ell v)\), with real Fourier integral of negative sign. Its value vanishes for odd \(\ell\), by translating \(v\) by \(L/2\). At \(\ell=2j\), the value depends on \(j,k\) only through \(m=j^2+k\):
\[
 F_a(m)=L^{-2}\sum_{u(L)}^*\chi_{-4}(u)G(-\bar u;L)e_L(mu),\qquad
 |F_a(m)|\ll_\epsilon a^{-1+\epsilon}(a,m)^{1/2}
 \quad(m\ne0). \tag{2}
\]
Indeed the standard even-modulus quadratic Gauss evaluation makes \(\chi_{-4}(u)G(-\bar u;4a)/\sqrt{4a}\) a bounded linear combination of at most two Dirichlet characters modulo \(4a\): the quadratic character \((a/u)\) times a function of \(u\bmod4\). Replacing \(u\) by its inverse leaves each quadratic character unchanged. For a character induced from conductor \(f\mid L\), expansion of coprimality at the extra primes and evaluation of its primitive Gauss sum bound \(\left|\sum_{u(L)}\chi(u)e_L(mu)\right|\) by \(\tau(L)\sqrt{L(L,m)}\). Explicitly a summand indexed by \(s\mid L/f\) in the coprimality expansion vanishes unless \(L/(sf)\mid m\), and otherwise has magnitude at most \((L/(sf))\sqrt f\le\sqrt{L(L,m)}\). This proves (2), with a fixed factor at 2.

The summand of the dissection is \(F_a(j^2+k)\) times
\[
 \frac1{aQ}\iint u(a,q)\,w(b/q)\,
 e\left(\frac{tb+b^2/(4a)+da}{q}-\frac{kq+2jb}{4a}\right)\,db\,dq. \tag{3}
\]
The phase is exactly
\[
 \frac{(b+2at-jq)^2}{4a q}
 -\frac{a(t^2-d)}q-\frac{(j^2+k)q}{4a}+t j. \tag{4}
\]
The stationary conditions give
\[
 j=(2at+b)/q,\qquad j^2+k=4a^2(t^2-d)/q^2 .
\]
In particular \(j\asymp B_0,\ |k|\ll B_0,\ m\asymp B_0^2\) at a critical point. The second estimate uses \(b=O(Q),\, d=O(t),\,A\ll Q\). Constants depend on the supports. After writing \(q=Qx,b=Qy\), the nonlinear phase has every fixed derivative of positive order \(O(t)\), and its Hessian determinant is \(-Q^4(t^2-d)/q^4\asymp-t^2\). Thus the normalized double integral after removing \(Q/a\) is \(O(t^{-1})\), uniformly in the two added linear frequencies. One proves this by a fixed finite smooth partition into patches with invertible, quantitatively one-to-one gradient, followed by two-dimensional stationary phase there. Outside an enlargement of the range \(|j|,|k|\ll B_0\) the larger-coordinate derivative permits arbitrary power saving in \(t(1+(|k|+|j|)/B_0)\). Within the enlarged box, modes with \(m\) outside fixed upper and lower multiples of \(B_0^2\) and no near-critical point have arbitrary saving by the gradient bound. For clarity on the lower bound, if both scaled first derivatives are at most \(\delta t\), the first gives \(j=(2at+b)/q+O(\delta B_0)\), and the second gives \(k=-4a(tb+b^2/(4a)+da)/q^2+O(\delta B_0)\). Hence \(m=4a^2(t^2-d)/q^2+O(\delta(B_0+B_0^2))\), positive and comparable with \(B_0^2\) for small fixed \(\delta\). This prunes \(m=0\), including when \(B_0\) is bounded. Throughout \(t\) is sufficiently large, so \(t^2-d\asymp t^2\).

Bound (3) by \(Q/(at)\ll1/B_0\). For each relevant \((k,j)\) with \(m\ne0\),
\[
 \sum_{a\asymp A}a^{-1+\epsilon}(a,m)^{1/2}
 \ll_\epsilon t^\epsilon
\]
by splitting at a divisor \(s\mid m,\ s\le O(A)\) and counting multiples of \(s\) in the dyad. The \(O(1+B_0)\) integers \(j\) are thereby absorbed. The nonstationary terms are negligible even with the trivial coefficient bound. This proves (1). Summing all \(k\) by (1) costs \(O_\epsilon((1+B_0)t^\epsilon)\); when \(B_0\) is a fixed power of \(t\) the remaining signed sum over offsets matters.

An exact consistency check is possible before stationary phase. At fixed \(m\), insert \(k=m-j^2\) in (4), translate \(b\) to \(b+2at-jq\), and sum over \(j\). Since \(t\) is an integer and \(\sum_j w(\,\cdot+j)=1\), this restores the ordinary quadratic Fresnel transform and the one-variable reciprocal Poisson phase \(-a(t^2-d)/q-mq/(4a)\). This identity can be read after Gaussian regularization of the translated Fresnel integral, then passage to its oscillatory limit. It explains precisely which subdivision of the ordinary radial dual is being estimated.
