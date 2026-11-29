# The ordinary marked thresholds at (8,26) are both six

For n=8, q=26, p=36, r=18, e=p−q=10, one has A=K₀=6. A generic prescribed ordinary fifth-order first-end jet has an analytic realization with a second analytic realization of the same metric and a different marked second-form space. At a generic ordinary sixth-order first-end jet every smooth realization and every smooth same-metric partner are congruent near the mark. All statements use fixed source coordinates. The argument uses an all-hyperplane rank test that tolerates a nonmaximal sample rank. It applies beyond the e≤n−1 Buchsbaum–Rim range.

**Actual graph and fixed-order tests.** Take the eight source weights (1,2,3,6,17,16,15,12) modulo 18. All 18 sums h occur among the 36 symmetric slots s=(i,j). Let Q_ii=x_i²/2, Q_ij=x_ix_j/2 for i<j, and G_s=Q_s+R_s with all terms of R_s of weight h and degree at least three. Select one anchor s₀ in each class and take the 18 real normal coordinates G_s−(β_s/β_{s₀})G_{s₀} for the remaining slots. Adding x gives the 26 coordinates of one graph. The β and higher coefficients are ordinary rational numbers with denominators invertible at 97. The grading sorts monomials into independent integer matrix blocks and needs no 18th root in the base field.

In the adjoint degree d, one solves for the current T_s as β_s y_h plus the known higher Hessian remainder with the ordinary factorial pairing. The quadratic conventions give the unit coefficient T_s for every slot, since the off-diagonal entry of Hess Q_ij is 1/2 and occurs twice in full contraction. For every ordinary degree, impose T(ξ)ξ=0 and update all higher stress tensors by the resulting whole nullspace. The routines and their checked arithmetic come from eight-diagonal-rank.py (a3c5c1b6445f309721eca5ce5f44ef61e02ec956) and field.py (14218f53fae08ab00944d62938b871d8411f10de). The graph coefficients are regenerated at each window, so the witnesses at orders five and six may differ. The data support ordinary nonzero minors; they do not require one graph to realize unrelated regularity conditions.

For K=5, d=5 down to 3, all eighteen final kernels are zero. The reflected representatives w=0,…,9 give the following three successive dimensions:

    28,6,0   33,12,0  33,11,0  31,5,0  31,12,0
    30,11,0  29,3,0    31,9,0   30,9,0  24,2,0

Here the domain permits free b of degrees 3,…,5 and free symgrad potentials v of degrees 4,…,6, so the input perturbation fixes the ordinary second jet. This is exactly the high correction surjectivity, not just surjectivity of the unrestricted fifth-order metric map.

**Low movement at the same regular Gauss point.** Use the Vandermonde construction of 0026/vandermonde-mates.md (90d094d5b9848a455d8269d7a9d787b6897d5ef6), including its final e≥n interface. Let L=28, N_ij=(i+1)^j for i=0,…,27, j=0,…,9 and take A with row space ker Nᵗ. The random seed 642319 specifies 28 integral covectors l in eight variables. For the hyperplane T given by the vanishing eighth coordinate, the 28 squares l²|T are independent modulo 97. On the very same quadratic graph with Hessians A(l_i²), the degree-two matrix [symgrad,Hb] has size 1296×1608 and rank 1296 modulo 97. Both ranks were measured directly. The chosen modular kernel basis for Nᵗ lifts to a rational basis by the same pivot coordinates. Lower degrees have no stress, since a lower homogeneous stress in the constant graph would multiply to a nonzero one at degree two. Thus this graph is a regular point of the low ordinary map.

The single Vandermonde movement uses the invertible diagonal D_ii=1/∏_{j≠i}(i−j); here 2e=20≤28, and interpolation gives NᵗDN=0. Solve AᵗB+BᵗA=D. As AᵗBN=DN has rank ten, the restricted annihilator ten-plane moves by a derivative injective modulo itself. The corresponding actual quadratic normal and cubic horizontal velocity is in the ordinary low fiber, by the explicit cancellation in vandermonde-mates. Full low rank and the ten-by-ten movement minor at this same witness persist on an ordinary second-form open. Intersect its pullback with the fifth-order high correction open; the triangle of low and high equations gives full rank and lifts the low fiber curve to a fixed order-five metric fiber. Two nearby endpoints have transverse section annihilators. Applying the ordinary common-metric analytic jet preservation of 0026/probe/multi-ck.md (a29503c07fb3a2fdeb3804bfa88c4e317e433c76) gives the claimed real analytic pair, with the given ordinary order-five first-end jet. Hence A≥6 and K₀≥6.

**Hyperplane test with a dimension margin.** Let M be an ordinary adjoint matrix acting on stress jets and W=ker M. At its top degree K the values of a stress lie in J=ann H. At an immersion with independent normal Hessians, J has local algebraic frames. For a nonzero constant λ∈J*, define E_λ W by contracting the entire polynomial top stress with λ. All actual highest coefficients are contained in ker λ precisely when E_λ W=0. If a universal dimension bound gives dim W≥L₀ on the regular immersion locus, it suffices to exhibit one actual graph with

    dim ker [M ; E_λ] < L₀    for every projective λ.

Indeed failure of this strict inequality is a closed rank locus in (first-end jet,[λ]). Projectivity of [λ] makes its image closed as well. This argument is valid in a local algebraic frame for J, extending λ to the ambient symmetric tensor space by that frame. A finite-field witness satisfying the condition for *all geometric λ* certifies a characteristic-zero nonempty open: if every char-zero λ-family had a bad point at the rational lift of this same witness, take a finite number field containing a bad point, a valuation over 97 and integral primitive projective coordinates; the vanishing minors would specialize to a bad geometric λ over the residue field. The minor defining the frame is a unit. The resulting characteristic-zero open is nonempty also over the reals. No lower bound on the generic dimension is inferred from a positive modular kernel.

More concretely, at a graded sample with one top coefficient y_h for each degree-group index h (after factoring β_s), suppose dim W≤L₀+b is certified. In any fixed source weight w, y_h has polynomial weight w−h, different for every h. If for each h some source weight w has rank(y_h|W_w)>b, taking any h with λ_h≠0 gives rank(E_λ|W_w)>b, by projecting the polynomial output to w−h. This proves the required inequality for all λ over the algebraic closure and uses only individual extraction matrices. The same bound works with repeated h only if the evaluated within-class *linear combination* has a corresponding bound.

**Order six.** B_k=binom(k+8,8), D_k=binom(k+7,7). The ordinary universal dimension lower bound from the free top normal derivatives and ambient Euclidean motions is

    L₀ = 36 B₆ − 26 B₇ + 18 D₇ + 351 = 2925.

The top-normal shell and Euclidean velocities are independent at a full first/second frame: a motion vanishing through order two is zero. This gives K₀≤6 immediately. Run the full adjoint from degree 6 through degree 0 on the single indicated integral graph (seed 8911). The eighteen dim W_w at the endpoint, in residue order, are

    154,172,172,151,170,169,149,169,168,151,168,169,149,169,170,151,172,172.

Their sum is 2945, giving b=20. In the weight-zero sector of dimension 154, the extraction ranks for the eighteen h are

    86,90,90,82,87,88,80,92,91,82,91,92,80,88,87,82,90,90.

The extraction uses the highest T_6 *after* all lower kernel changes, reading one slot from each sum class. Its nonzero β rescales rows and does not change rank. Thus the enhanced adjoint has dimension ≤2945−80=2865<2925 for every geometric λ. The actual highest coefficients generically span the full J of dimension 18. To apply the ordinary marked first-end conclusion, use the highest symgrad quotient and smooth generic image point of 2113/pointwise-full-symbol.md (or 0026/probe/five-distributed-evaluation.md). This passes the test to the ordinary order-six jet; the free seventh horizontal layer is quotiented. For any same-metric partner the tangent-image containment reads off its marked second-form rows. The established neighborhood polarization/centered-bending argument yields one local Euclidean motion. This proves A≤6. In the full adjoint the routine may specify an eighth graph term in b₀ Hess F; varying that term adds a seventh-degree symgrad potential, since b₀ is constant. The ordinary degree-six metric Jacobian is consequently independent of the chosen completion.

**Reproduction.** Use OPENBLAS_NUM_THREADS=1 for the following commands in this directory. The two scripts locate 0026/sixfold/field.py in the sibling research session; SIXFOLD_PATH can specify its directory. No large temporary arrays are written to disk.

    python eight_twenty_six_vandermonde.py
    python eight_twenty_six_rank.py 5 3 8911
    python eight_twenty_six_rank.py 6 0 8911

The two targets on the earlier diagonal are recorded in 0026/probe/diagonal-rigidity.md (b7d0672261d1d208b262e04ff9a65778e109b4f6), and the existing (7,23) threshold of nine in 0026/probe/seven-twenty-three.md (ceaf1bd1467a9fb16292f7c244e2e489e48a6c67). They are separate from this result. This calculation is an ordinary marked-jet theorem, with no global minimum differentiability or topology claim.
