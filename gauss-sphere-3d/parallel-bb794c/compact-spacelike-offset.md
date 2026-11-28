# Positive offsets whose associated hyperbolic planes are compact

Use the \(t,T,H,U,L=HU,R,W\) of the companion [timelike wave argument](timelike-radial-offset.md), with \(R\) within \(O(T^{-1})\) of an integer or half-integer and \(HU^2/T^2\le1\). For positive \(d\) that are **not** norms from \(\mathbb Q(i)\), the following gives the other sign of that argument:
\[
 \sum_{\substack{U\le d\le2U\\ d\notin N(\mathbb Q(i)^\times)}}
 \left|\sum_{n\ge1}\frac{r_3(n^2+d)}{2\pi(n^2+d)}
       W(\sqrt{n^2+d}/T)e(R\sqrt{n^2+d})\right|
 \ll_{\epsilon,b}t^\epsilon\left(1+\frac{\sqrt U\,L^{3/2}}T\right).
\]
Equivalently some prime congruent to 3 modulo 4 divides \(d\) to odd order. For the excluded norm values the associated surfaces have cusps, and the period calculation below does not remove their regularization terms.

### The plane periods

In the even-trace integral Lorentz lattice, \(d=|x|^2-n^2>0\) corresponds to an indefinite binary Hermitian matrix \(A\) with \(\det A=-d\). Its normalized spacelike vector defines the plane \(Y_A\) in hyperbolic three-space perpendicular to it. The signed distance \(r\) from the basepoint satisfies \(\sqrt d\sinh r=n\), with an inessential orientation choice. The plane may equivalently be viewed as the hemisphere above the boundary circle defined by \(A\). A rational boundary point on it would yield a rational Gaussian isotropic vector for \(A\), and completing the square in \(A\) would express \(d\) as a Gaussian rational norm. This equivalence also follows directly in the reverse direction. Thus in the specified family all rational cusps are avoided.

In more detail, in the upper half-space model in each Picard fundamental cusp coordinate, write \(A\) with diagonal entries \(a,c\) and off-diagonal \(z,\bar z\). Here \(a\ne0\) for every integral conjugate. The hyperbolic plane is a Euclidean hemisphere of radius \(\sqrt d/|a|\) and horizontal center given by \(-z/a\) up to conjugation. In particular its height never exceeds \(\sqrt d\). In a fundamental vertical strip with height \(y\ge c_0>0\), there are only finitely many hemispheres for a given \(d\), since \(|a|\le\sqrt d/c_0\) and their centers must be within the hemisphere radius of the horizontal fundamental cell. The standard Picard domain lies in such a strip. This also proves that the projected planes, counted as immersed surfaces with their stabilizers, are compact. For fixed congruence subgroups take finitely many translates of the ambient fundamental domain.

Let \(P_d\) be the sum of their hyperbolic area periods, indexed by the integral normal vectors up to the arithmetic group, retaining both orientations when they are inequivalent. One may pass once to a fixed torsion-free principal subgroup to avoid orbifold notation. Orbit weights of modulus at most one are allowed, including the fixed-denominator trace character from the timelike note. Their total areas before weights satisfy
\[
 \mathcal A(d)\ll_\epsilon d^{1+\epsilon}.
\]
For the full Picard translates enlarge the fundamental domain to the entire horizontal strip \(y\ge c_0\) modulo Gaussian integer translations. Parabolic translation changes \(z\) by a multiple of \(a\), while \(|z|^2=d\bmod |a|\) determines \(c\). The number of possible \(z\bmod |a|\) is \(O_\epsilon(|a|^{1+\epsilon})\), uniformly in \(d\): for split primes use \(xy=d\bmod p^v\) with \(O((v+1)p^v)\) solutions; at inert primes use the valuation of the norm and the surjectivity of the unit norm map of the unramified quadratic extension, giving \(O(p^v)\); at 2, the norm of a Gaussian integer has valuation its \(1+i\) valuation, and the norm on units modulo \(2^v\) has index at most four since it contains all odd squares. This gives \(O(2^v)\) as well by valuation splitting. For each resulting class, unfold all its horizontal translates to the portion of one hemisphere above \(y\ge c_0\). Its area is \(2\pi(\sqrt d/(c_0|a|)-1)_+\), by polar coordinates on the plane at its apex. Summing over \(|a|\le\sqrt d/c_0\) proves the estimate. For the original lattice one can majorize by the full integral Hermitian lattice in each of the finitely many translated strips.

Consider the automorphic function which sums a compact smooth \(f(\sqrt d|\sinh r|)\) over the normal vectors. At the basepoint it counts twice the desired positive \(n\) sum if \(f\) vanishes at zero, from the full lattice symmetry; for a non-real trace character use the positive and negative sides separately as described below. In Fermi coordinates the volume measure is \(\cosh^2 r\,dr\,dA\). For an eigenfunction of eigenvalue \(1+\rho^2\), its area integral over the parallels of each compact plane, pulled back using normal displacement, solves the ordinary differential equation
\[
 I''+2\tanh r\,I'+(1+\rho^2)I=0 .
\]
This follows by integrating the Laplacian over the compact plane. The even part is \(I(0)\cos(\rho r)/\cosh r\). Consequently an even radial test has spherical multiplier proportional to
\[
 d^{-1/2}\int_0^\infty f(s)\cos(\rho\operatorname{asinh}(s/\sqrt d))\,ds .
\]
No factor \(1/\rho\) occurs. For a **real integer radius** the trace weight is one, so the even test recovers the desired positive \(n\) sum by symmetry. For a general fixed-denominator time it is enough to restrict to positive \(n\) after splitting signed trace congruences. This requires odd normal-derivative periods, which are not estimated here. The present assertion uses half-integral radii (and \(O(T^{-1})\) perturbations), whose trace characters are invariant under sign. For these perturbations incorporate \(e(\eta |n|)\) in the even archimedean test.

### A bandpass large sieve for plane periods

For any \(|b_d|\le1\), either sign, \(B\ge U\), on \(c_1 B\le|\rho|\le c_2 B\) with fixed \(0<c_1<c_2\),
\[
 \int\left|\sum_d b_d\,d^{-1/2\pm i\rho/2}P_d(u_\rho)\right|^2 d\mu
      \ll_{\epsilon,c_1,c_2} U^{1+\epsilon} B . \tag{1}
\]
Here and below \(d\) is restricted to the stated compact family. The basepoint mass is \(O(B^3)\). Choose a nonnegative real even Schwartz function \(\gamma\), majorizing 1 on \([c_1,c_2]\), with ordinary Fourier transform supported in \([-c,c]\) for a sufficiently small fixed \(c\), and with a zero of any prescribed even order at zero. A suitable multiple of \(x^{4m}\) times the square of the Fourier transform of a narrow even smooth bump works. Apply the pretrace formula at a pair of planes with both period measures, after adding the two positive real spectral sums with opposite determinant twists. The pair test is \(2\gamma(\rho/B)\cos(\rho\tau)\), \(\tau=\tfrac12\log(d/d')\). All these surfaces are compact, and the physical pretrace kernel has bounded propagation, so geometrical unfolding is legitimate without regularization.

Write \(\Gamma_B(r)=B\widehat\gamma(Br)\) with Fourier normalization chosen to match the spherical parameter. It is supported in \(|r|\le c/B\), has bounded \(L^1\)-norm, and integral zero. The radial inverse spherical kernel is proportional to
\[
 \frac1{\sinh s}\int_0^\infty \rho\sin(\rho s)\gamma(\rho/B)\cos(\rho\tau)\,d\rho .
\]
If the outer point is at signed distance \(r\) to the inner plane, its integral over the whole inner plane is proportional to
\[
 [\Gamma_B(r-\tau)+\Gamma_B(r+\tau)]/\cosh r .
\]
Indeed polar coordinates on the inner plane centered at the foot of the perpendicular give \(dA=2\pi\sinh s\,ds/\cosh r\), \(s\ge|r|\). One may integrate the decaying kernel, or integrate the derivative of its compactly supported Fourier expression. Unfolding the second area integral subsequently uses the common stabilizer of the pair.

* Intersecting distinct planes of angle \(\theta\) meet along a closed geodesic on the common quotient. Its length is finite: their two-dimensional rational Lorentz orthogonal complement has signature \((1,1)\) and no rational null vector, so its arithmetic orthogonal group contains a positive Pell unit and a finite-index subgroup of that unit's powers fixes both integral normals and the fixed congruence level. Equivalently this is a transverse component of the fiber product of two compact totally geodesic immersed surfaces. Fermi coordinates \(v\) about the common geodesic in the outer plane give \(dA=\cosh v\,dv\,ds_{\rm geo}\), and \(\sinh r=\sin\theta\,\sinh v\). Hence the paired orbital integral is a constant times the geodesic length divided by \(\sin\theta\), multiplied by the integral of \(\Gamma_B(r-\tau)+\Gamma_B(r+\tau)\) over the line. It is zero.
* Distinct asymptotic planes would have a rational shared cusp: the rational span of their two normals has a one-dimensional rational isotropic radical which is perpendicular to both. This is excluded.
* For disjoint ultraparallel planes put \(r_0>0\) for the minimum distance. With polar coordinate \(v\) around the closest outer point one has \(\sinh r=\sinh r_0\cosh v\) and \(dA=2\pi\sinh v\,dv\). The paired integral is therefore bounded by a constant times \(1/\sinh r_0\) and vanishes unless \(|r_0-|\tau||\le c/B\). In fact it contains \(\int_{r_0}^\infty(\Gamma_B(r-\tau)+\Gamma_B(r+\tau))dr\), which vanishes both above and below the indicated interval, by the zero integral and evenness. Finite stabilizers can only reduce its absolute size.
* Coincident planes cost \(O(B)\) times their area. Two different determinants on the dyad have \(|\tau|\gg U^{-1}\), so coincidence contributes only at equal determinants if \(c\) is sufficiently small. At equal determinants the normals agree up to sign. The total diagonal with the determinant weights is therefore \(O_\epsilon(U^{1+\epsilon}B)\).

After reversing one normal when necessary, the remaining ultraparallel pair has Lorentz inner product \(\sqrt{dd'}\cosh r_0\). The integral integer or half-integer polarization of the lattice gives
\[
 |d+d'-2\sqrt{dd'}\cosh r_0|\ll c U/B<1 .
\]
The quantity on the left before absolute values is a signed integral determinant. It vanishes, and \(A'-A=\pm lww^*\) for a primitive Gaussian column \(w\) modulo units and \(l\ge1\). Moreover \(\sinh r_0=|d-d'|/(2\sqrt{dd'})\). To bound the number of pair orbits, first take \(w=e_1\) under the full Picard group. A fixed subgroup splits an orbit into at most its fixed index many orbits in a subset. Then \(A=\left(\begin{smallmatrix}a&z\\\bar z&h\end{smallmatrix}\right)\), \(lh= \pm(d-d')\ne0\), and \(z\bmod |h|\) with \(|z|^2=d\bmod |h|\) suffices to identify the remaining orbit under the cusp stabilizer. Its number of possibilities is \(O_\epsilon(|h|^{1+\epsilon})\) as in the area computation. With both \(d^{-1/2}\) weights a pair's contribution is \(O(1/(l|h|))\). Summing over \(d\asymp U,\ l\le2U,\ 0<|h|\ll U/l\) costs \(O_\epsilon(U^{2+\epsilon})\), within (1) since \(B\ge U\).

For the imaginary parameters and for later low-frequency estimates a crude polynomial upper bound suffices. At height at most \(C\sqrt U\), the local squared spectral evaluation up to fixed real frequency 2, together with all imaginary parameters, is \(O((1+U)^C)\) for an absolute \(C\). One direct proof uses a small positive radial bump convolved with itself, whose spherical multiplier is nonnegative everywhere and bounded below on that bounded spectral range. The kernel's diagonal in the quotient counts deck transformations moving the point a bounded distance. Their number is polynomial in \(1+U\), since on a representative fundamental strip with \(c_0\le y\le C\sqrt U,\ |\Re z|+|\Im z|\ll1\), a bounded displacement implies polynomial bounds on all integral entries of the matrix, by conjugating the fixed precompact set of transformations at the basepoint. Compact plane areas of polynomial total size give the same kind of bound for their spectral periods by Cauchy. Thus the extra imaginary part in evenized pretrace is \(O(U^{O(1)}B^{-4m})\) from the zero of \(\gamma\), uniformly including the constant; \(m\) can be chosen sufficiently large. The bounded determinant ratios keep the cosh factors bounded. This proves (1).

### The wave estimate

We give the stated estimate for integer and half-integer time up to the indicated \(O(T^{-1})\) perturbation. In the dyad \(|\rho|\asymp L\), put \(s=(Td/U)y\). Now
\[
 R(\sqrt{s^2+d}-s)=RU/(2Ty)+O(HU^2/T^2),\qquad
 \operatorname{asinh}(s/\sqrt d)=\log(2Ty/U)+\tfrac12\log d+O(U/T^2).
\]
Exactly as in the timelike proof, expanding the smooth remainder in \(d/U\) gives a common \(y\) integral of size \(O(L^{-1/2})\) with arbitrarily summable Fourier coefficients. The coefficient outside the period sum is \(1/(T\sqrt L)\). Spectral Cauchy with (1) and basepoint mass \(O(L^3)\) yields \(T^{-1}L^{-1/2}L^{3/2}(UL)^{1/2}=T^{-1}\sqrt U L^{3/2}\).

For nonstationary \(1\le J\asymp|\rho|\) the exact radial integral has arbitrary decay in \(J+L\). A polynomial bound for the spectral mass of a single family suffices there: the positive radial bump argument just given at scale \(1/J\) gives pointwise \(O(J^3 (1+U)^{C})\), since the kernel supremum is \(O(J^3)\) and bounded displacement still forces polynomially bounded matrix entries. Multiply by the squared total area to bound the period mass. As \(L\ge U\), repeated integration by parts absorbs these polynomial factors. The same applies to \(|\rho|\le1\), including imaginary parameters and the constant: the cosh multiplier and any fixed number of scaled derivatives are \(O(T/\sqrt U)\), which the original \(T^{-1}\) measure absorbs. Choose each \(b_d\) by duality to sum the individual absolute offset contributions.
