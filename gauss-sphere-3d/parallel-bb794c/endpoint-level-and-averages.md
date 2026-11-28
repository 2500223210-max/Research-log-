# Endpoint denominator, aggregation over numerators, and shifted square centers

Use the complete signed-offset-wave estimates in the [finite cusp note](truncated-spacelike-offset.md), with \(H=t/T\), \(L=HU\), \(K=HU^2/T^2\le1\). Write \(E_d^\pm(R)\) for its inner sum in \(n\) at a single offset. If \(|R-p/b|\ll1/T\), \(b\le t^{C_0}\), the uniform level version on either sign is
\[
 \sum_{d\asymp U}|E_d^\pm(R)|\ll_{\epsilon,C_0}
  t^\epsilon\left(1+\frac{b^{3/2}\sqrt U\, L^{3/2}}T\right).
 \tag{1}
\]
The target width is \(U\le T^{1/2}H^{-3/4}b^{-3/4}\). For a typical badly approximable shift reaching accuracy \(1/T\) requires \(b\gg\sqrt T\); (1) then allows at most \(T^{1/8}H^{-3/4}\), smaller than the unrestricted-endpoint window in the near-square note. Dirichlet approximation on its own consequently gives no uniform improvement by this calculation.

### The subgroup index

Inside a fixed torsion-free subgroup preserving the even-trace lattice use the preimage \(\Gamma_b\) of \(\gamma^*\gamma=I\bmod 2b\). This is a subgroup: its reduction is the unitary subgroup. It preserves the integral trace modulo \(2b\) under \(A\mapsto\gamma A\gamma^*\). Its left cosets inject into the set of Hermitian \(H=\gamma^*\gamma\bmod 2b\) with determinant one. For a modulus \(q\) there are \(q^2\) possible off-diagonals \(z\). For fixed \(z\), \(xy=1+|z|^2\bmod q\) has at most \(q\tau(q)\) solutions, by grouping \(x\) by its gcd with \(q\). Thus \(I=[\Gamma:\Gamma_b]\ll_\epsilon b^{3+\epsilon}\).

Every paired geometric orbital integral of the fixed group, including the coincident case, splits under the subgroup with total multiplicity or total covering degree at most \(I\). In the formulas which vanish exactly, its new bounded orbit weights are constant on the new orbits, so each split complete integral still vanishes. For the remaining estimates use the absolute bounds from the original calculation, summed over at most \(I\) cosets, with common-cusp cutoffs pulled back from the original quotient. At the basepoint the local spectral bound is independent of level because the subgroup deck transformations form a subset of the fixed deck transformations in the positive smoothing proof. For arbitrarily large heights \(y\ll Y\), and for bounded spectral parameters, the polynomial area and local evaluation bounds acquire at most a polynomial in \(b\) in the packet mass. When \(L\ge t^{\eta_0}\), for a fixed arbitrarily small \(\eta_0>0\), these powers are absorbed by the arbitrarily high zero in the test and nonstationary integration by parts. When \(L<t^{\eta_0}\) the original trivial bound \(O_\epsilon(t^\epsilon U)\) suffices; choose the internal losses to fit the prescribed exponent. This proves (1) after square-rooting the single orbital index. The same device covers the small or exceptional part on the timelike side with its subgroup-dependent packet masses.

### A finite fibers estimate for an odd denominator

For odd \(b\), let \(g=(\operatorname{cont}(A),b)\), where content is the gcd of the real integral matrix coordinates. For each \(r\bmod b\) the number of cosets \(x\in\Gamma_b\backslash\Gamma\) with
\[
 n(xA x^*)=\tfrac12\operatorname{tr}(xAx^*)=r\bmod b
\]
is \(O_\epsilon(b^{2+\epsilon}g)\). Indeed bound it by the number of determinant-one Hermitian \(H\bmod 2b\) satisfying the linear condition on \(\operatorname{tr}(AH)\) modulo \(b\). The extra level at 2 is fixed. For \(p^v\Vert b\), first suppose \(A\) primitive at \(p\). At a nonsingular point of the intersection of \(\det H=1,\ \operatorname{tr}(AH)=2r\), Hensel lifting gives \(p^{2(v-1)}\) choices per residue; the affine intersection mod \(p\) has \(O(p^2)\) points as it is a nonzero quadratic equation on a three-dimensional affine space. The quadratic cannot vanish identically there since the determinant is a nondegenerate four-variable form in odd characteristic and has no three-dimensional totally isotropic subspace.

At a singular point modulo \(p\), the adjugate of \(H\) is proportional to \(A\), so \(\det A\) is a unit. Translate \(H\) by \(r\,\operatorname{adj}(A)/\det A\) to the space \(\operatorname{tr}(AX)=0\). There the new equation is one ternary nondegenerate quadratic form of prescribed value. The ternary form is nondegenerate modulo \(p\), since the normal under the determinant polarization has unit norm. Its primitive solutions cost \(O(p^{2v})\) by nonsingular lifting; the wholly divisible ones satisfy the recursion \(N_v\le C p^{2v}+p^3 N_{v-2}\), so the same bound follows, with an absolute local constant. If the content has valuation \(w<v\), the primitive linear condition is at depth \(v-w\); lifting the fixed determinant-one surface from that depth to \(v\) costs \(p^{3w}\). Thus the bound is \(O(p^{2v+w})\). When \(w\ge v\) simply use \(O(p^{3v})\) for the smooth determinant-one surface. CRT proves the fibers estimate.

If \(\Phi_A(n)=\sum_{p\bmod b} c_{A,p}e(pn/b)\) with a vector depending only on the determinant \(d\) and on designated common smooth Fourier labels, finite Parseval gives
\[
 \sum_{x\in\Gamma_b\backslash\Gamma}|\Phi_A(n(xAx^*))|^2
 \ll_\epsilon b^{3+\epsilon}g\sum_p|c_{A,p}|^2 .
 \tag{2}
\]
In the orbital sum for a pair \(A,A'\), coset Cauchy gives this common \(b^{3+\epsilon}\) times
\((g_Ag_{A'})^{1/2}\sup_d\sum_p|c_{d,p}|^2\).
The statement includes pairs with infinite stabilizer: unfold against the original common stabilizer first, and sum the level coset weights there. On a representative original pair the area Jacobians and the pulled-back cutoff are the same for each coset. Equivalently each new orbit contributes its common stabilizer index, so the total is exactly the indicated original coset sum. The weights are constant on the new pair orbits, hence the signed zero integrals are unchanged.

The residual content factors do not raise the exponent in \(U\):
* For a coincident pair, write normals \(kA_0,k'A_0\) with \(A_0\) primitive. Then \((g_Ag_{A'})^{1/2}\le\sqrt{kk'}\). The earlier area sum is now bounded by \(O_\epsilon(\sum_{d_0\le C U}d_0^\epsilon(\sum_{k\asymp\sqrt{U/d_0}} k^{-1/2})^2)\ll_\epsilon U^{1+\epsilon}\). The identical grouping applies to a coincident timelike point; the single timelike packet mass is \(O_\epsilon(d_0^{1+\epsilon})\).
* For any nondiagonal rank-one pair first move its common primitive null line to \(e_1\) as in the spacelike proof. The unchanged diagonal entry \(h\ne0\) is divisible by both contents, so the factor is at most \((h,b)\). In the original bound \(\sum_{l\le C U}l^{-1}\sum_{0<|h|\ll U/l}1\), replace 1 by \((h,b)\); the result still costs \(O_\epsilon(Ub^\epsilon)\) since \(\sum_{h\le X}(h,b)\le X\tau(b)\). This same parametrization is valid for the timelike cross-determinant kernel: its radial point-pair bound, after the determinant weights, is \(O(B^2/(l|h|))\), and the number of intercepts modulo \(|h|\) is \(O_\epsilon(|h|^{1+\epsilon})\).
* At a common cusp each content divides the gcd of the real coordinates of its vertical normal \(z\). For transverse directions, \(\sum_{|z|\asymp\sqrt U}(\gcd(\Re z,\Im z,b))^{1/2}\ll_\epsilon U b^\epsilon\), by summing over divisors \(e\mid b,\ e\ll\sqrt U\) and counting nonzero points of \(e\mathbb Z^2\) in the disk. For parallel directions \(z=k\xi,\ z'=k'\xi\), simply use \(\sum_{k\asymp K}(k,b)^{1/2}\ll_\epsilon Kb^\epsilon\), valid on every nonempty such range. Thus the two previous common-cusp estimates still apply.

### Simultaneous shifts

Fix an integer \(t\), let \(R_p=t+p/b+\eta_p\) with \(|\eta_p|\le C/T\), using representatives \(0\le p<b\). If \(c_{d,p}\) are arbitrary coefficients satisfying \(\sup_{d}\sum_p|c_{d,p}|^2\le V^2\), then for odd polynomially bounded \(b\), on the main range \(L\ge t^{\eta_0}\),
\[
 \left|\sum_{d\asymp U}\sum_{0\le p<b} c_{d,p}\,E_d^\pm(R_p)\right|
 \ll_{\epsilon,C_0,\eta_0} t^\epsilon V
       \left(1+\frac{b^{3/2}\sqrt U\,L^{3/2}}T\right).             \tag{3}
\]
The common nonlinear phase is obtained using \(t\) in its principal term: replacing \(R_p\) there and in the remainder changes it by \(O(U/T)\), with bounded derivatives in \(p/b\), \(d/U\), and the scaled integration variable. The possible \(e(\eta_p n)\) is also uniformly smooth as a function of \(\eta_p T\) and the scaled variables. Fourier-expand in these compact scaled variables besides \(d/U\); the resulting summable Fourier coefficients introduce only unit multipliers depending on \(p\), preserving \(V\). Apply (2) before spectral Cauchy to the weighted orbit sums. Suppress nonstationary and low spectral pieces with sufficiently many integrations or zeros; their crude coset and level losses are polynomial and \(L\ge t^{\eta_0}\). One may take \(c_{d,p}\) to select the phases of the individual wave sums, so (3) really supplies a square-root aggregate over any chosen set of numerators compared to adding (1) for each of them.

Without the lower bound on \(L\), (3) with its additive constant independent of \(b\) would generally be unjustified. A direct real-variable Parseval bound costs at most \(O_\epsilon(t^\epsilon UV(1+b/T)^{1/2})\) for all \(L\): expand the smooth \(p/b,\eta_p T\) factors as above, and apply the finite Fourier transform in \(n\) and the Cauchy bound for the \(O(T/b+1)\) repeated classes; use \(r_3(n^2\pm d)/(n^2\pm d)\ll_\epsilon t^\epsilon/T\). This recovers the small-\(L\) constant of (3) as well when \(b\ll T\), after relabeling \(\eta_0\).

### Translating both square centers and times

A fixed reduced rational square center \(a/q\) also permits both complete spectral signs. Write \(z=qn+a,\ y=qx\) and \(D=z^2-|y|^2=q^2u\), where \(j=(n+a/q)^2-u\) is integral. Then \(D\) is integral even though \(u\) need not be. Restrict \(y=0\bmod q,\ z=a\bmod q\) on a fixed congruence quotient, and use radius \(R/q\) in the scaled trace. Hyperbolic scales are \(T'=qT,\ U'=q^2U,\ H'=H/q^2\), giving \(H'U'=HU\) and the same quadratic Taylor parameter up to a fixed factor. The physical coefficients contribute a fixed factor \(q^2\). The large-sieve cutoff must be \(\gg U'\); since \(L\ge U\) and \(q\) is fixed, choose the propagation constant depending on \(q\), exactly as in the original \(B\asymp L\) proof. The phase factors are trace characters of fixed denominator if \(R\) is within \(O(1/T)\) of a fixed-denominator rational. This supplies the same \(U\le T^{1/2}H^{-3/4}\) target width for either sign with a fixed translated center; this paragraph makes no uniform-level claim in the square-center denominator \(q\).

### The missing dyadic fiber, giving all denominators in the aggregate

The odd-denominator hypothesis in (2) and (3) can be removed. At modulus \(2^v\) write the two unknown diagonal entries of \(H\) as \(x,y\) and its off-diagonal as \(z+iw\). The determinant condition is \(xy-z^2-w^2=1\); the trace condition for primitive \(A\) is \(a x+c y+2u z+2v' w=r\), with integral coefficients of which \(a,c,u,v'\) have gcd odd. If \(a\) is odd (or after swapping the diagonals), solve for \(x\). The invertible substitution \(Z_1=a z+uy,\ Z_2=a w+v' y\) makes the remaining equation a Gaussian norm \(Z_1^2+Z_2^2=F(y)\), at each fixed \(y\). The number of roots is \(O(2^v)\) uniformly in its value as in the compact-plane area calculation. In detail for value of valuation \(j<v\), strip the Gaussian factor \((1+i)^j\); the unit norm modulo \(2^{v-j}\) has index at most four in the odd units (its image contains the odd squares), and the original Gaussian coordinate multiplicities give \(O(2^v)\) solutions. For zero value, membership in \((1+i)^v\) gives exactly \(2^v\). Summing over \(y\) yields \(O(2^{2v})\).

If both diagonal coefficients are even, some off-diagonal coefficient, say \(u\), is odd. The prescribed trace must be even. Divide by two and take the at most two lifts of the resulting linear condition to full depth. Solve this primitive condition for \(z\). With \(a_0=a/2,\ c_0=c/2\), at fixed \(w\) the remaining equation in \(x,y\) has quadratic part
\[
 -a_0^2x^2+(u^2-2a_0c_0)xy-c_0^2 y^2 .
\]
The mixed coefficient is odd. Its Hessian is invertible over \(\mathbb Z_2\), so translation removes the two linear terms. For an arbitrary right side a solution with at least one odd coordinate is nonsingular modulo 2, giving \(O(2^v)\) such solutions by Hensel. If both coordinates are even, the count is at most \(4N_{v-2}\) after stripping their common factor and reducing the prescribed value by four. Induction gives \(N_v\ll (v+1)2^v\), with absolute constants. Summing over \(w\) proves the \(O((v+1)2^{2v})\) primitive trace-fiber bound.

If the content is divisible by \(2^e\) with \(e<v\), a compatible trace condition just allows \(2^e\) full-depth primitive trace values, so acquires the required content factor. Larger content can be treated by dropping the trace condition. For \(2^v\Vert b\), apply the result at \(2^{v+1}\) to \(\operatorname{tr}(AH)=2r\bmod2^{v+1}\); this only changes absolute constants after factoring the content gcd. Thus the finite Parseval aggregate (3) is valid with arbitrary polynomial \(b\).
