# Principal metric conormals have no common extra divisor in maximal codimension

Session 20261129-2050-6f8bf0bb, checked against old remote 016430859ba7373ca09310c2c6687a87ad845f80 and observed subsequent main ac76e62746fae26c31259499d68cde8ceef11b99. Author derivation, unverified. All spaces are complexified fixed-coordinate jets at one marked interior point, n≥3, p=n(n+1)/2, q=p−1, r=q−n. A finite number of generic conditions on the first endpoint is used for the finite gcd bound. The all-order statements can instead be read over the field of generic Taylor coefficients or for compatible infinitely generic formal data. No partner, finite-germ congruence or global mapping-space assertion occurs here. The independent same-team algebra work identified the six-point ternary answer in parallel. Its generic Hilbert function is an input only in the last ternary paragraph and is not used in the gcd bound.

## The polynomial multiplier

Let f be a graph (x,F). Write H for the rank-r row span of its Hessians at the point and S for the polynomial algebra on the covectors ξ. The annihilator H^⊥ has dimension n+1; choose a basis of symmetric matrices B_0,…,B_n and let C(ξ) have columns B_i ξ. Its signed n-minors form a syzygy δ(ξ) of degree n. On a nonempty generic open they have no common nonconstant factor. An explicit witness is H^⊥ spanned by the n coordinate diagonal matrices and the matrix with ones off-diagonal and zero diagonal. Then the minors are, up to signs, the product of all ξ_i, and (Σ_{j≠i} ξ_j) times the product over j≠i. No coordinate variable divides all of them. The condition of having a common homogeneous factor of some degree 1 through n is closed on the projective parameter space of tuples of homogeneous polynomials, by multiplying a projective factor by a tuple of projective quotients. Take the complement in the nonzero-minors locus. The rational kernel of C has dimension one. Unique factorization then gives its whole homogeneous polynomial syzygy module S δ: putting a rational scalar multiplier in lowest terms forces its denominator to divide every minor. Write w_n(ξ)=Σ δ_i(ξ) B_i. Its components have the same gcd property since the B_i are independent.

Let Y_m be the Zariski closure of the ordinary metric m-jet image, and let W_m be the highest homogeneous part attainable in T_{y_m}Y_m while all lower parts vanish. At generic coherent data, consecutive tangent projections are onto. Indeed each metric differential is onto its respective tangent at general parameters by characteristic zero, and the parameter jet truncations are onto. For finitely many levels we take the common open. Thus dim T_{y_L}Y_L=Σ_{m=0}^L dim W_m. Any functional annihilating W_m is the top part of a conormal of T_{y_m}Y_m: extend its negative evaluation on a lift as a functional of the lower coefficients. Conversely all conormal top parts annihilate W_m. One may equivalently use differentials of universal polynomial equations at smooth y_m.

Under homogeneous Taylor pairing these top conormals are polynomial symmetric matrices W(ξ) with W(ξ)ξ=0 and each W(ξ) in H^⊥, since the homogeneous horizontal symmetric-gradient and the degree-m scalar multiples of each H_a lie in W_m. Thus each top conormal is a w_n, with polynomial multiplier a of degree m−n; for m<n the space is zero. Denote its space of multipliers by V_{m−n}, and put V_j=0 for j<0. All comparisons below use the full conormal spaces, not an arbitrarily chosen set of equations. The joint base locus of the vector stress symbols contains the frozen rank-drop locus Σ_H={all δ_i=0}. Away from Σ_H the additional common zeros are exactly those of the scalar multipliers. For the generic tower S_1 V_j⊂V_{j+1}, by taking total source derivatives of a universal equation of true order j+n. Thus the multipliers give a graded ideal in the field of generic coefficients. This inclusion alone does not identify its saturation.

## No divisor can annihilate every principal stress

Put d_m=binom(n+m−1,n−1) and B_m=binom(n+m,n), zero at negative m. Suppose an irreducible homogeneous nonconstant polynomial divides every multiplier through level L. Then dim V_{m−n}≤d_{m−n−1} at each m, including when some multiplier space vanishes entirely. Therefore

    dim Y_L = Σ dim W_m ≥ p B_L−B_{L−n−1}.

On the other hand in an L-jet of the metric one may freely vary the q value coordinates of the map, as well as its r d_{L+1} highest normal coefficients. These families independently preserve the image. The ordinary generic rank bound is

    dim Y_L ≤ q B_L+n d_{L+1}−q.

It also follows by introducing the n linear pairings of each highest derivative with the first tangent vectors as independent scalar variables in the Leibniz formula. Combine the two inequalities using p=q+1. Their compatibility would force

    Σ_{i=0}^n d_{L−i} = B_L−B_{L−n−1} ≤ n d_{L+1}−q.

The left side has n+1 leading terms of degree n−1, the right side n. For an explicit bound, assume L>(n+1)(n+2)(n−1)/2. For i≤n,

    d_{L−i}/d_{L+1} = ∏_{j=0}^i (L+1−j)/(L+n−j)
                     ≥ 1−(i+1)(n−1)/L.

This uses L as a lower bound for all denominators. Summation yields a ratio strictly greater than n and gives a contradiction. Thus already the finite set of full multiplier spaces through this L has gcd one. Equivalently a finite collection of scalar universal equations has multipliers with no common complex projective hypersurface. It is possible for every individual equation to have a positive-degree multiplier.

This result bounds the *common divisor* of principal symbols; the reported lower bound of order at least 2n−1 in the concurrent minimal-order investigation concerns the first nonzero equation. The two assertions are compatible: a principal polynomial can factor as a positive-degree multiplier times w_n even when all such factors together have no common divisor. The present proof does not require, reprove or upgrade that order bound. The separate fixed ternary calculation minimal-order.md, blob f9544cba4ae634df21a4ad66a106bb7f5df7aec6, reports the sharper first order seven for n=3.

Dimension at this accuracy does not exclude additional codimension-two or higher common zeros. More precisely suppose the multiplier ideal has projective support of dimension n−3, with degree d. By the Hilbert polynomial the accumulated deficit relative to the space of unrestricted multiples of w_n is d L^{n−2}/(n−2)!+O(L^{n−3}) for n≥4, with the usual bounded lower-order term for n=3. The above parameter upper bound allows at most

    n d_{L+1} − Σ_{i=0}^{n−1} d_{L−i} − q
       = p L^{n−2}/(n−2)! + O(L^{n−3}).

In particular d≤p. This numerical leading term does not locate that support. Lower-dimensional and embedded components cannot in general be read off this leading term either.

## In dimension three the next symbol locates all six points

Here n=3, q=5, r=2. At a general point a symmetric pencil over the complex numbers is congruent to a diagonal pencil with distinct generalized eigenvalues. In such coordinates H^⊥ has as basis the three off-diagonal elementary symmetric matrices and one diagonal B_0=diag(d_1,d_2,d_3), all d_i nonzero. There are exactly six distinct characteristic points [ξ], the two distinct factors of each of the three rank-two singular pencil members. They have exactly two nonzero coordinates: a singular member is a nondegenerate diagonal quadratic on the other two coordinates. Each factor ξ has a companion η and a nonzero pair c=(c_1,c_2) with H_c=Σ c_a H_a=ξ⊙η up to absorbing normalization into η. These are precisely the zeros of w_3. The diagonal entries of w_3 are a common nonzero scalar multiple of d_i ξ_1ξ_2ξ_3, since the minor using the three off-diagonal columns is ±2 ξ_1ξ_2ξ_3.

For clarity use graph coordinates and let an order-m conormal at the single point act as Σ_{j≤m} W_j(∂), with constant coefficients evaluated at that point. Horizontal velocities show W_j(ξ)ξ=0 for each j. Applying it to v H_a(x) for arbitrary scalar v and collecting the degree-(m−1) coefficients in the jet of v gives

    W_{m−1}(ξ):H_a(0) + Σ_i ∂_{ξ_i}W_m(ξ):∂_{x_i}H_a(0) = 0.

This is just the Leibniz product rule in raw derivative coordinates. At any of the six points, contract the equations with c. The first term vanishes by H_c=ξ⊙η and W_{m−1}ξ=0. Write W_m=a w_3. The derivatives of a drop out at this point because w_3(ξ)=0. Hence

    a(ξ) Σ_i ∂_{ξ_i}w_3(ξ):∂_{x_i}H_c(0) = 0.

The remaining factor is generically nonzero at each of the six points. If l is the missing index of ξ, one admissible third-derivative choice for the scalar c-component of F is precisely the symmetric pure cube in coordinate l. Then the test reduces to the derivative in ξ_l of the ll diagonal entry of w_3, namely a nonzero multiple of d_l times the other two nonzero ξ coordinates. A prescribed cubic for the c-component is arbitrary since c≠0. For a fixed general pencil finitely many proper linear subspaces of cubic coefficients can thus be avoided simultaneously. This genericity is algebraic: over the general pencil chart the factors are a finite projective family, and simultaneous nonvanishing on its fibers is open (one may equivalently take the product over the finite splitting cover and clear denominators). The real parameters are Zariski dense. Consequently every accessible multiplier vanishes at every one of the six points.

To exclude all other points one needs more than the preceding jet upper bound. Conditional on the independent Hilbert-function computation in ternary-hilbert.md, for m≥8 the dimension of V_{m−3} is d_{m−3}−6 on its stated generic locus. Six distinct projective points give six independent evaluations on homogeneous forms of degree at least five: for each point multiply five linear separators, and raise the degree with a form nonzero there. Thus for every m≥8 the multiplier space is *exactly* the degree-(m−3) component of the reduced ideal of these six points. Equality of the tails gives equality of the projective saturated ideals. There are no extra characteristic points or projective embedded multiplicities in this ternary case. The Hilbert function alone would only give a zero-dimensional scheme of length six; the subprincipal equation supplies both the locations and the argument for reducedness. This is a parallel calculation with the other algebra subtask of this session, not a claim of independent project admission.
