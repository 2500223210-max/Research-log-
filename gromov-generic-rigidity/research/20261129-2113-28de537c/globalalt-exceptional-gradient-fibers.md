# Codimension of failure for the projected osculating fibers

Over the complex numbers let H be an r-plane of quadrics on V, 1≤r<n. Call H good when the kernels of the contraction matrices h(t,·), over their regular parameters, together span V, with regular meaning row rank r. For n≥3 the algebraic complement has codimension at least two. For n=2,r=1 the complement is the conic of singular binary quadrics and has codimension one. The real good locus has the identical polynomial test: nonempty Zariski opens of real parameter space contain real t, and spanning is a polynomial minor test.

Indeed the annihilator of the sum of the kernels consists of constants ℓ with h₁(t)∧⋯∧hᵣ(t)∧ℓ identically zero in t. The matrix of polynomial coefficients of this linear map in ℓ must have full column rank for goodness. This also excludes the case of generically deficient h(t). The test is invariant under changing the basis of H.

Restrict to the diagonal quadrics D. A diagonal H is good exactly when H contains no coordinate square. If it contains a square, that coordinate covector belongs to every generic row space. Conversely, deleting any one coordinate column of a coefficient matrix for H leaves row rank r when H does not contain its square. Choosing t with that coordinate zero and other coordinates one produces a regular parameter whose kernel contains the corresponding source axis. Inside Gr(r,D), each coordinate containment has codimension n−r. For r≤n−2 a general Plücker line in this Grassmannian avoids all these loci (homogeneity and incidence). Every effective divisor in the ambient complex Grassmannian has positive Plücker degree, hence meets that line. Therefore the closed bad locus contains no divisor.

For r=n−1 the diagonal Grassmannian is the projective space of diagonal hyperplanes, with coordinates c determining H=c⊥. A general line intersects the coordinate hyperplanes cᵢ=0 transversely and avoids all their pairwise intersections. At such a crossing relabel c₁=0. The signed maximal minors K_j(t) of h(t) are proportional with a common nonzero constant to

$$
 c_j\prod_{l\ne j}t_l.
$$

The n−1 polynomials K_j for j>1 are independent, and K₁=0. In the corresponding minor chart the failure equations are precisely the vanishing of K₁ in the quotient of the polynomial coefficient space by the varying span of the other minors. The differential at K₁=0 just projects δK₁ to the original quotient.

Take h₁=x₁²/2 and choose the other rows among diagonal quadrics on the remaining variables. Replace h₁ by h₁+εQ on those remaining variables. Expanding the minor deleting the first column gives, up to one common nonzero factor,

$$
 \delta K_1=\sum_{j>1}c_j(\partial_j Q)(t)\prod_{l\ne1,j}t_l.
$$

For Q=x₂²/2 the result is a nonzero multiple of the missing squarefree monomial ∏_{l>1}t_l. For Q=x₂x₃ it is a sum of two different repeated-index monomials with nonzero coefficients. Both variations omit t₁, whereas every original nonzero minor contains t₁. The projected differentials consequently have rank at least two at every intersection of the chosen line with the bad set. No such point can lie on a bad divisor. The positive-degree argument now applies to this line as well. The same codimension holds back in the space of ordered tuples since the independent-tuple locus fibers smoothly over the Grassmannian and dependent tuples have codimension dim(S²V*)−r+1.

## Global application and the small exception

On a connected smooth source, transversality of the second jet to a finite Whitney stratification of the algebraic bad set makes its inverse image of codimension at least two. Include the nonimmersion locus (codimension r+1) and frame-deficient locus on the immersion stratum (codimension p−r+1, p=n(n+1)/2); taking closures adds only subsets already considered or of lower dimension. Gram data are invariant under coordinate changes together with the lower derivative columns. The complement is path connected by perturbation of paths transverse to all strata. On it the osculating-fiber lemma gives one local motion for every W²,² partner, hence one global motion by full frames on overlaps. It extends by continuity across the lower-dimensional set. Smooth strong C³ jet transversality on locally finite compact coordinate blocks gives an open dense sufficient family, using Whitney (a) for openness. No projective-pencil symbol-discriminant or irreducibility theorem on intersections of quadrics is required. The frame-symbol test separating constant columns after quotient by ξ⊙V uses a different contraction and has different exceptional dimensions.

For n=2,r=1 the conic really gives a wall. For a smooth immersed surface with transverse rank-one parabolic locus, two adjacent affine motions agree on f and its first derivatives there because g is C¹. If they differ, their orthogonal linear parts differ by reflection in a single fixed plane, and the tangent planes of f along the wall must equal that plane. At a point where the wall is transverse to the null direction of the second fundamental form this is impossible: differentiation of its normal along the wall has a nonzero component. Generically the excluded rank-one jets satisfy two independent scalar equations at order three, det h=0 and d(det h)(η)=0 for a nonzero null direction η. After diagonalizing h with the null axis first, the second equation has a nonzero coefficient of the pure null third derivative. A generic path avoids these codimension-two inverse strata as well as rank-zero points and nonimmersion points. This yields smooth generic crossing, e.g. by third-jet transversality in strong C⁴. The n≥3 codimension-two statement at second order does not extend to this case.
