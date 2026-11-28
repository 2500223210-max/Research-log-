# Conjectural sharp scale for all heights at each nonzero angular Fourier vector

Let \(t\) be a sufficiently large integer and \(1\le J\le4t\) an integer. Use the unrestricted odd ordinary heights \(h\), the weight \(\mathcal W\), and the [finite Fourier formula](unreduced-height.md). After Poisson summation in the Gaussian plane retain a given \(k=(k_1,k_2)\ne0\), then sum **all** ordinary heights and all marked values \(m\), including their common divisors. Use the original sharp spatial determinant integral \(0<d\le J\) and a smooth \(m>1/2\) cutoff equal to one for \(m\ge1\). This cutoff is needed only for ordinary one-dimensional Poisson on the positive integers. The [zero spatial frequency](full-spatial-mean.md) refers to the same sharp determinant integral.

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

Dyadically localize \(d\asymp D,\ m\asymp M\ge c\) smoothly, keeping the sharp upper edge. The part \(d<t^{-3}\) is negligible even for each fixed \(k\) in the spatial formula before \(m\)-Poisson, by \(m\ge1/2\), the exponential decay and the polynomial bound \(h\le 2tm/d\). Its integral is absorbed. Thus we may take \(D\gg t^{-3}\). Terms with \(M\gg\sqrt D\,t^\eta\) are negligible by the exponential decay of \(\mathcal W\), for any small fixed \(\eta>0\); equivalently retain arbitrary power decay in \(1+M/\sqrt D\). The physical support imposes \(h\ll tM/D\). In particular all effective \(h,M\) are polynomial in \(t\). For a rigorous finite truncation one may first insert a cutoff at \(m\le t^3\) and later remove it: the omitted marked masses in physical variables are exponentially small, and the estimates below, with the rapidly decreasing \(M/\sqrt D\)-factor, also bound the omitted Fourier terms.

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
Here \(a\) includes \(\mathcal W(m/\sqrt d)\), the smooth dyads and the smooth \(m\)-cutoff. On nonempty support \(hD/t\ll M\). Apart from rapid tails at \(M\gg\sqrt D\), the support is in a cap at the south pole of radius \(O(\delta)\), \(\delta^2=M/(ht)\ll t^{-1/2+\eta}\). In cap coordinates scaled by \(\delta\) and in \(d/D\), the symbol and every fixed-order derivative are uniformly bounded; arbitrary decay in \(M/\sqrt D\) can be retained. To check the derivatives, \(m=h(t-\sqrt n)+h\sqrt n(1+\sigma_3)\) is a sum of nonnegative quantities. The former is \(O(M)\) on the support and its derivatives in \(d/D\) are \(O(M)\); the latter is \(O(ht\delta^2)=O(M)\) together with all fixed scaled angular derivatives. The same estimates hold on slightly enlarged smooth supports. The cutoff \(\Psi_J\) is kept separate. One may discard \(M\gg\sqrt D\,t^\eta\) before this small-cap argument, since for \(M\ge t^\eta\sqrt D\) the original exponential and all its derivatives dominate arbitrary polynomial bounds; if the cap is no longer small use a fixed atlas instead.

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
