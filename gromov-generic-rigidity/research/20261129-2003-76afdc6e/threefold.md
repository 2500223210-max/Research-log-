# An eighth-order sufficient condition for three-manifolds in five-space

Author-side sharpening for n=3, q=5, r=2. Frozen general proof: transverse.md e377032ee15a196fe960475e7887374f4b96d163 and assembly.md 77a4b78ba01860bb3c950fe54a30ae715d9c7c49. The previously obtained order 35 is a sufficient general-purpose estimate. Here an explicit degree-one relation for a pencil of ternary quadrics brings the sufficient order to eight. No minimality is asserted. When applying these results, only the first endpoint satisfies a generic hypothesis.

**Claim.** There is a nonempty Zariski open of normalized real immersion 8-jets in dimension (3,5) such that, if the first immersion has such a jet at a marked point, every smooth immersion germ inducing the same metric is congruent to it on a neighborhood of that point. The second map may be arbitrarily far away. An ordinary open dense semialgebraic saturation in raw jets yields the fixed-domain consequence of assembly.md for arbitrary smooth maps. A sufficient mapping-space neighborhood for the global stratified-transversality construction uses derivatives through order nine.

**1. A generic symbol can be calculated on one pencil.** Work over the complex numbers for this finite-dimensional calculation. Two scalar forms span the rows of the normal Hessian H. There is a dense open where its first form is nonsingular and the endomorphism obtained by inverting the first form against the second has three distinct eigenvalues. The eigenvectors are mutually orthogonal for the first symmetric bilinear form, and none is isotropic: otherwise it would be perpendicular to the whole eigenbasis. This makes both forms diagonal in one tangent basis. The three nonzero vectors of their diagonal coefficients in two-space are pairwise nonproportional. Send the first two to the two coordinate lines by a normal-basis change; the third then has both coordinates nonzero. A further diagonal normal rescaling sends its line to that of (1,1). Finally rescale each tangent coordinate to absorb its nonzero scalar (complex square roots exist). Thus the generic complex orbit contains the model

    H_11=E=(1,0),  H_22=F=(0,1),  H_33=E+F,  H_ij=0 for i≠j.

A linear change of generators or of tangent basis here is solely a computation of ranks of the polarized Gauss symbol and polynomial syzygies. This symbol is tensorial in the tangent slots and linear in each row of H. Replacing normal coordinates by an invertible matrix simply takes invertible linear combinations of those rows. Its kernels, graded cokernel dimensions, and the property of detecting scalar forms outside their span are preserved. Congruence of immersions still means orthogonal motion in the actual Euclidean metric. The orbit computation covers a real Zariski-dense open by complexification; simultaneous real diagonalization is unnecessary.

**2. Six parameters per fresh curvature layer.** Let S=C[x,y,z]. The columns of the degree-two symbol matrix F_H are indexed by the independent curvature coordinates (1212,1313,2323,1213,2123,3132). Coordinate functionals on this six-dimensional space give the columns without a choice of metric on curvature tensors. In the model the columns are

    y²E+x²F,   (z²+x²)E+x²F,  y²E+(z²+y²)F,
    yzE,       xzF,            xy(E+F).

With M=S²/(these six columns), where S² denotes the free module of rank two, set ℓ=x+2y. In M/ℓM the relations yzE=yzF=0 follow from the mixed columns. The relations y²(E+F)=0 and y²E+4y²F=0 then yield y²E=y²F=0. The two remaining unmixed columns imply z²E=z²F=0. Thus the whole degree-two piece and all larger pieces of M/ℓM vanish. Multiplication by ℓ therefore maps M_{d−1} onto M_d for d≥2. Since dim M_1=6, dim M_d≤6 whenever d≥1. At layer j the first-endpoint kernel cost is dim M_{j+2}≤6. This uniform bound passes to the generic symbol from step 1.

**3. A degree-one relation detects every extra form.** In the same curvature-coordinate order put

    v=(0,0,0,−x,−y,z).

Then F_H v=0. Write a scalar form b as the symmetric matrix with diagonal a,b₀,c and off-diagonals d,e,f in the positions (12,13,23). The polarized Gauss formula, evaluated on v, gives

    F_b v=(c−a−b₀)xyz
          +d(x²z+y²z+z³)
          +e(x²y−y³−yz²)
          +f(−x³+xy²−xz²).

The coefficients of xyz,z³,y³,x³ give four independent tests. Hence F_b v=0 if and only if b is diagonal with c=a+b₀, precisely the given pencil. This calculation can also be checked directly using the three mixed columns: their entries for b are a yz+f x²−e xy−d xz, b₀ xz+e y²−f xy−d yz, and c xy+d z²−f xz−e yz. For an arbitrary partner normal form B with a row outside the first pencil, F_B v is a nonzero polynomial vector. Multiplying v by all homogeneous polynomials of degree j−1 gives at least binom(j+1,2) independent added equations at layer j. No condition is imposed on the rank or the pencil type of B. On a different tangent basis v transforms with the curvature coordinate basis and the polynomial variables, preserving this degree-one test.

**4. Finish at order eight.** Begin with a degree-zero budget of 12 for the unrestricted partner Hessian. The joint affine-fiber calculation in transverse.md through curvature derivative order 6 gives the dimension excess

    ≤12+6·6−(1+3+6+10+15+21)=−8.

This is a relative dimension estimate on the generic first-symbol locus. The projection of these true two-endpoint necessary equations has proper closure. A degree-6 covariant derivative of curvature uses graph order 8 in the triangular Gauss formula. It follows that on a nonempty open set of first 8-jets one has h_g=A h_f at the point, allowing singular A so far.

The ordinary Gauss equation is already injective in the unknown normal symmetric form P=AᵗA−I on a nonempty open of first Hessians. At the displayed model its sectional components (12),(13),(23) are, successively, P_12, P_11+P_12, P_22+P_12. They determine P. This maximal-rank condition is a nonzero polynomial minor and intersects the previous normalized open. Consequently at every point of a good open patch A is a smooth normal isometry. Codazzi makes the skew difference of the transported normal connections satisfy c_i h_jk=c_j h_ik; the five-slot permutation calculation of same-span.md forces c=0. The Gauss–Weingarten equations then give one ambient motion on a connected good ball. A good marked jet persists on such a ball. No high-order normal-metric calculation or rank-deficient companion exclusion is needed in this case.

**Provenance and review status.** At 9ee5f4f255be96ed18859f69e2f9336348230669 we checked the parallel session 2001-dcff31d5's determinantal-proof.md (ceb3a7525709f9615fe8d2117711aa4f9562a0de), including its general low-codimension diagonal witness for the ordinary Gauss map. The concrete sectional calculation above rederives that step for r=2. That text also bounds the Hilbert function using two coprime maximal minors and gives an order-72 worked bound. The degree-one detector, six-dimensional quotient bound and cumulative degree-six estimate here are direct calculations. No historical verifier output is used. This explicit-order supplement is unverified pending independent fixed-version review, separate from any review of the full-range theorem.
