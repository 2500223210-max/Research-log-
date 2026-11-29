# Finite-order gauges for flat finite-state systems on unrestricted jets

Let F be any smooth map of n≥2 independent variables, with arbitrarily many but finitely many dependent components. On an open product chart of (x,j^tF,z) suppose
$$
 D_i z=B_i(x,j^tF,z)
$$
has identically zero horizontal curvature for all jets through t+1 and all states in the chart. Locally there is an invertible smooth state change depending on x,z and j^(t−1)F only that takes the system to D_i z'=0. For t=0 no F dependence is needed. This is a local statement on the unrestricted jet bundle; no global orbit, monodromy, or integration-domain assertion is required.

**One horizontal order.** Write Y=D^tF, a symmetric t-linear array, and u=D^(t−1)F. Fix lower variables and the state. The curvature term linear in the next derivative, evaluated on a pure tensor vξ^(t+1), gives
$$
 ξ_i\, d_YB_j[vξ^t]=ξ_j\,d_YB_i[vξ^t].
$$
For each v the left vector of polynomials d_YB_i[vξ^t] is ξ_i times the same polynomial of degree t−1. Indeed each component vanishes on ξ_i=0 by the displayed identities, and the quotients agree. By polarization this produces a linear map b on the u-space with values in state vectors. If Y varies by wη^t, differentiating the display shows that the vector of second derivatives in the two specified arguments is parallel to ξ (componentwise in the output). Hessian symmetry gives that it is also parallel to η. Independent covectors are dense when n≥2, so the expression vanishes identically, and pure tensors span all Y variations. Thus the coefficients B_i are affine in Y on a connected local fiber. Writing Y_i for the insertion of the i-th coordinate vector into Y gives
$$
 B_i=C_i(x,j^{t-1}F,z)+b(x,j^{t-1}F,z)[Y_i].
$$
This step is valid for smooth nonlinear state dependence; it differentiates only in the finite top Taylor coordinates.

**Flatness in the lower jet layer.** In coordinates u_α define the state-dependent horizontal lifts L_α=∂_(u_α)+b_α·∂_z at fixed lower parameters. The quadratic term in Y of the original horizontal curvature is precisely the vertical component of [L_(Y_i),L_(Y_j)], where the inserted directions are held constant during this computation. Terms involving C or lower jets have at most one Y factor; derivatives hitting Y itself involve the next jet and cancel by symmetry. Even in an open not containing Y=0 one may read this quadratic coefficient because the full expression is polynomial in Y. Polarize with Y=vξ^t+wη^t. For R the curvature of L this gives
$$
 (ξ_iη_j-ξ_jη_i) R[vξ^{t-1},wη^{t-1}]=0.
$$
For a linearly independent pair some scalar prefactor is nonzero. Taking continuity and using spanning again yields R=0. This includes t=1: now ξ⁰=η⁰=1, while the two independently chosen covectors still separate the indices.

The lifts commute and are transverse to the state fiber. Flowing along u from a fixed reference value, with all lower parameters passive, gives local first integrals T satisfying L_α T=0 and invertible ∂_zT. Their total derivatives have no coefficient of Y, by the affine formula. After replacing z by the inverse change this produces an identically flat system on jets of order at most t−1. Induction yields a composite gauge of order at most the original t−1. At order zero the coefficient of arbitrary F_i in each curvature identity implies ∂_F B_j=0 by taking i distinct from j; the remaining flat system in x,z is locally trivial by the same commuting-flow argument.

If x is excluded even as an explicit coordinate argument of the gauge, the autonomous terminal system may consist of nonzero commuting vector fields independent of F. In general removing them needs x: already ∂₁z=1 cannot be changed to ∂₁z'=0 by any invertible state-only change. Without simple connectivity and global existence of the flows the statement is local. For n=1 flatness has no content; for example a derivative-square right side is not a total derivative of an order-zero gauge of the asserted type.

**Use in rigidity.** If a full product of states is flat over unrestricted first-end maps and its readout gives smooth Gauss/Codazzi-compatible candidate second forms on that product, trivialization supplies a finite-order function of the free jet and a locally constant parameter. Fixing each such parameter permits the free-jet Codazzi argument. This does not follow merely from a finite-dimensional candidate space on each individual metric, from curvature zero along some selected states, or from a compatibility locus projecting onto all maps without a flat product neighborhood. Nor does separate genericity for each constant by itself give genericity for all constants: either the requisite identities and rank-chart hypotheses must hold on the full product, or an additional parameter-incidence argument is needed.
