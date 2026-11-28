# Conjectural sharp scale for all heights at each nonzero angular Fourier vector

Let \(t\) be a sufficiently large integer and \(1\le J\le4t\) an integer. Use the unrestricted odd ordinary heights \(h\), the weight \(\mathcal W\), and the [finite Fourier formula](unreduced-height.md). After Poisson summation in the Gaussian plane retain a given \(k=(k_1,k_2)\ne0\), then sum **all** ordinary heights and all marked values \(m\), including their common divisors. Use the original sharp spatial determinant integral \(0<d\le J\). No interpolation cutoff in the marked value is necessary. The [zero spatial frequency](full-spatial-mean.md) refers to the same sharp determinant integral.

Denoting the resulting component by \(T_t(k;J)\), for each fixed \(C>0\), uniformly for \(0<|k|\le t^C\),
\[
 |T_t(k;J)|\ll_{\epsilon,C}
        t^{1+\epsilon}\gcd(|k_1|,|k_2|). \tag{1}
\]
Consequently all \(0<|k|\le K\le t^C\) together cost \(O_{\epsilon,C}(t^{1+\epsilon}K^{2+\epsilon})\) even after individual absolute values. In particular every subpower set cut out by \(|k|\le t^{o(1)}\) is admissible, for the full sharp array at each integer \(t\). The proof uses neither GRH nor any spectral hypothesis. No conclusion for the unrestricted sum over angular frequencies follows from absolute summation of (1).

### From the whole marked-value sum to a spherical integral

At odd \(h\), the retained finite classes \(c\) in the preceding formula give roots \(\omega\bmod h^2,\ \omega^2=-|k|^2\bmod h^2\). Their multiplicity at any one root is
\[
 \ll_\epsilon h^\epsilon\gcd(k_1,k_2,h). \tag{2}
\]
Indeed the possible \(v\) in \(k=vc\bmod h\) have \((v,h)=\delta=(k_1,k_2,h)\), and \(v/\delta\bmod h/\delta\) is a unit whose square is \(-N(k/\delta)\) there. There are \(O_\epsilon(h^\epsilon)\) choices, also when \(h/\delta=1\). Each fixes \(c\bmod h/\delta\), and the norm conic has \(O_\epsilon(\delta h^\epsilon)\) lifts modulo \(h\). This even bounds the total number of retained classes.

The part \(d<t^{-3}\) is negligible for each fixed \(k\) in the spatial formula before \(m\)-Poisson, by integral \(m\ge1\), the exponential decay and \(h\le 2tm/d\); summing over \(m,h\) leaves an arbitrarily small power of \(t\). For the remaining integral dyadically localize \(d\asymp D\gg t^{-3},\ m\asymp M\) smoothly, keeping the sharp upper edge. On its real support \(m\ge h(t-\sqrt n)\gg t^{-4}\), so the small real marked values require only logarithmically many extra dyads. This allows exact Poisson summation with the original marked weight all the way down to zero. Terms with \(M\gg\sqrt D\,t^\eta\) are negligible by the exponential decay of \(\mathcal W\), for any small fixed \(\eta>0\); equivalently retain arbitrary power decay in \(1+M/\sqrt D\). The physical support imposes \(h\ll tM/D\). In particular all effective \(h,M\) are polynomial in \(t\). For a rigorous finite truncation one may first insert a cutoff at \(m\le t^3\) and later remove it: the omitted marked masses in physical variables are exponentially small, and the estimates below, with the rapidly decreasing \(M/\sqrt D\)-factor, also bound the omitted Fourier terms.

Apply ordinary Poisson to \(m\) with all lifts \(w=\omega+h^2 l,\ l\in\mathbb Z\). For each \(w\),
\[
  j=(|k|^2+w^2)/h^2\in\mathbb Z_{\ge1},\qquad
  \hat\xi=(k_1,k_2,-w)/(h\sqrt j).
\]
A change of sign in the first two coordinates has no effect on the argument. The spatial polar integral with the additional continuous integral in \(m\) becomes a spherical integral. Write \(m=h(t+\sqrt n\,\sigma_3)\), \(n=t^2-d\), and use the integral representation of \(J_0\) in the azimuth. The factor \(e(th\omega/h^2)\) cancels the translation of the linear \(m\) phase, since \(t\) is an integer. Including the factor \(1/h\) of the finite transform and the spatial Jacobian, the result up to an absolute constant is
\[
 \int_{d\asymp D}\sqrt n\, \Psi_J(d)
   \int_{S^2} a(d,\sigma)\,
      e\bigl(\sqrt{nj}\,\hat\xi\cdot\sigma\bigr)\,d\sigma\,dd . \tag{3}
\]
Here \(a\) includes \(\mathcal W(m/\sqrt d)\), the smooth dyads. On nonempty support \(hD/t\ll M\). Apart from rapid tails at \(M\gg\sqrt D\), the support is in a cap at the south pole of radius \(O(\delta)\), \(\delta^2=M/(ht)\ll t^{-1/2+\eta}\). In cap coordinates scaled by \(\delta\) and in \(d/D\), the symbol and every fixed-order derivative are uniformly bounded; arbitrary decay in \(M/\sqrt D\) can be retained. To check the derivatives, \(m=h(t-\sqrt n)+h\sqrt n(1+\sigma_3)\) is a sum of nonnegative quantities. The former is \(O(M)\) on the support and its derivatives in \(d/D\) are \(O(M)\); the latter is \(O(ht\delta^2)=O(M)\) together with all fixed scaled angular derivatives. The same estimates hold on slightly enlarged smooth supports. The cutoff \(\Psi_J\) is kept separate. One may discard \(M\gg\sqrt D\,t^\eta\) before this small-cap argument, since for \(M\ge t^\eta\sqrt D\) the original exponential and all its derivatives dominate arbitrary polynomial bounds; if the cap is no longer small use a fixed atlas instead.

### A bound uniform in the Pell solution

Write \(\lambda=\sqrt{nj}\asymp t\sqrt j\). Apply a smooth angular partition according to \(|\hat\xi\cdot\sigma|\ge 1/4\) and \(|\hat\xi\cdot\sigma|\le1/2\). In the first region, the height function on the sphere has covariant Hessian \(-(\hat\xi\cdot\sigma)\) times the metric. In tangent coordinates at the cap center, on a sufficiently small cap the coordinate Hessian stays uniformly definite (the coordinate connection is \(O(\delta)\)). In rescaled coordinates its size is \(\asymp\delta^2\). The normalized angular integral of any of these cap symbols is \(O(\min(\delta^2,\lambda^{-1}))\), by ordinary two-dimensional stationary phase, uniformly in the linear gradient, or by the area bound when \(\lambda\delta^2\le1\).

First integrate by parts once in \(d\) in the *joint* integral on this region. Since \(\partial_d\sqrt{nj}=-\sqrt j/(2\sqrt n)\), this saves \(t/\sqrt j\) times the \(d\)-variation of the remaining amplitude. The endpoint jump of \(\Psi_J\) gives one boundary integral with the same angular bound, or equivalently its total variation is \(O(1)\), and the other derivatives in \(d\) cost \(O(1/D)\) on a length \(O(D)\). The angular symbols after differentiation or division by \(\hat\xi\cdot\sigma\) have the same cap derivative bounds. Apply the angular estimate to the resulting integrals. Including the original prefactor \(O(t)\), (3) costs \(O(t/j)\). A single integration by parts suffices, even at the sharp edge.

In the second angular region the spherical gradient has size bounded below. Partitioning the small cap into a fixed number of charts and integrating along the gradient gives \(O_N(\delta^2(1+\lambda\delta)^{-N})\). Here
\(\lambda\delta\gg\sqrt{Dj}\) since \(hD\ll tM\). Its contribution is \(O_N(tD\delta^2(1+\sqrt{Dj})^{-N})\), bounded by \(O(t/j)\), since \(Dj\le1\) permits the area estimate directly and \(Dj>1\) permits arbitrary decay. The physical trace \(t\) stays fixed.

### Counting the arithmetic solutions

For fixed \(K_0=|k|^2>0\) and \(j\), the remaining pairs solve
\[
 w^2-jh^2=-K_0.
\]
For \(j\) a square, factor the difference of two squares to get \(O_\epsilon(K_0^\epsilon)\) possibilities. Otherwise write \(j=b^2 s\) with \(s>1\) squarefree. The element \(w+bh\sqrt{s}\) is an algebraic integer in the real quadratic field \(\mathbb Q(\sqrt s)\), of norm \(-K_0\). Its principal ideal divides \((K_0)\). In any quadratic field the number of such ideals is \(O_\epsilon(K_0^\epsilon)\), by prime ideal decomposition and the divisor bound. Each ideal's generators differ by units; the absolute value of a positive unit greater than 1 is bounded below by an absolute number greater than 1, uniformly in these fields, by its integral trace and norm. Hence only \(O(\log(2+t j K_0))\) generators are possible when \(h\) is polynomial in \(t\): both conjugates have absolute value bounded above polynomially in these parameters and below by the norm divided by that bound. Signs cost a fixed factor. This also includes \(w=0\) and imprimitive solutions. Combine this count with (2) and \(O(t/j)\) for each frequency pair. For an arbitrarily large fixed \(B\) sum \(j\) harmonically to \(t^B\). Beyond this point discard the congruence and use \(|w|\gg h t^{B/2}\) (take \(B>2C+10\)). Since \(t/j\le th^2/w^2\), summing all such integers \(w\) costs \(O(th t^{-B/2})\) per \(h\), prior to (2). The remaining heights are polynomially bounded, so this tail is negligible for large \(B\). These bounds give absolute convergence of the one-dimensional Poisson series after the sharp \(d\) integral: the function in the real marked value is continuous at the cap endpoints after integrating in \(d\), and one may first use Abel-regularized Fourier inversion. Finally sum the dyads. This proves (1). Finally \(\sum_{0<|k|\le K}(k_1,k_2)\ll K^2\log(2K)\), including the two axes, by division by common positive integers.

### Summing a polynomial range of angular vectors at high radial frequency

On dyads \(h\asymp A,\ j\asymp V,\ 0<|k|\le P\), the same argument bounds the whole block, with absolute values over the frequency solutions, by
\[
 O_{\epsilon,C}\left(t^{1+\epsilon}P^2
          \left(\frac{A}{V}+\frac1{\sqrt V}\right)\right),
 \qquad A,V,P\le t^C. \tag{4}
\]
Indeed, each retained class prescribes \(w\) modulo \(h^2\), with \(|w|\le h\sqrt{2V}\), hence has at most \(O(1+\sqrt V/h)\) eligible lifts. For fixed \(h\), summing the bound (2) for the number of classes over \(0<|k|\le P\) costs \(O_{\epsilon,C}(t^\epsilon P^2)\). To see this, expand \((k_1,k_2,h)\le\sum_{b\mid h,\ b\mid k_1,k_2}b\), and bound the count of nonzero vectors divisible by \(b\) in the ball by \(O((P/b)^2)\) for \(b\le P\); larger \(b\) do not occur. Summing heights and multiplying by the per-solution estimate \(t/V\) proves (4). In particular \(P\le\min(V^{1/4},(V/A)^{1/2})\) is admissible at the full target scale for this block. For example \(h\asymp\sqrt t,\ j\asymp t^2\) allows every \(0<|k|\le\sqrt t\) jointly. The bounds retain the angular and determinant integrals before taking absolute values; they do not control the unrestricted growing-frequency remainder.

For primitive directions in the sense \((k_1,k_2,h)=1\), the restriction \(P\le\sqrt{V/A}\) can be removed. Here the retained root \(w\bmod h\) is a unit and corresponds to a unique \(c\). Thus \(|w|/h\) is reduced. For each fixed \(j\asymp V\) every possible fraction with \(h\asymp A,\ |k|\le P\) lies within \(O(P^2/(A^2\sqrt V))\) below \(\sqrt j\), by the exact identity
\[
 \sqrt j-|w|/h=
       \frac{N(k)}{h^2(\sqrt j+|w|/h)} .
\]
Distinct reduced fractions with denominator in this dyad are separated by \(\gg A^{-2}\), including across unit intervals. Hence at most \(O(1+P^2/\sqrt V)\) choices occur. For each, \(k\) represents the positive integer \(jh^2-w^2\) as a sum of two squares, giving \(O_{\epsilon,C}(t^\epsilon)\) possibilities. Combining with the uniform \(O(t/j)\) integral proves that **all** primitive \(k\) with \(0<|k|\le V^{1/4}\), across **every** ordinary height, have combined cost \(O_{\epsilon,C}(t^{1+\epsilon})\) on this spectral dyad. Summing polynomially many dyadic ranges costs logarithms. The repeated reduced fractions at large common divisor and the complementary angular frequencies still matter.

**Sharp-boundary convention.** A spatial Fourier coefficient is an ordinary integral and does not decide whether points on a circular boundary are included. For an exactly inclusive integer count through \(J\), one can apply the entire expansion with the real upper endpoint \(U=J+1/2\), since every occupied marked determinant is integral. No weighted lattice point then lies on the upper integration boundary. All estimates above hold for the original real indicator \(0<d\le U\), uniformly for \(1\le U\le4t+1\), by the same integration by parts. Its main term differs from \(2\pi tJ\) by \(O(t)\). Alternatively use the symmetric value at the integer boundary and add the resulting fraction of \(r_3(t^2-J)\ll_\epsilon t^{1+\epsilon}\); this is admissible at the target. At the lower edge the positive direction weight is flat with value zero when \(d\downarrow0\) at fixed positive \(m\). The separate null determinant in the original shell also costs \(O_\epsilon(t^{1+\epsilon})\).
