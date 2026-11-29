# A quartic spanning test for first-Codazzi closure, all targets through dimension eighteen

Assume neighborhood Hessian inclusion and equal metric on the immersed good ball, as in gram-first-codazzi-eight-nine.md. For C³ maps choose an orthonormal normal frame parallel at the marked point. Write h,c for the normal quadratic and cubic tensors; let H span the r independent component forms, and I=ann H. The partner gives S=BᵀB−Id and T∈H⊗K₃ as in the preceding note, K₃ the cubics with single contractions in H. In particular Q_abuv=〈S h_ab,h_uv〉 is fully symmetric by Gauss, and I contracted on either pair kills Q. The once differentiated Gauss equation is the vanishing of the linearized curvature of the symmetric cubic polynomial tensor
P_ab(x)=(〈S h_ab,c_cde〉+T_ab;cde)x_c x_d x_e
(summed cubic indices). This follows by taking the linear Saint-Venant operator on P, whose linear coefficients give exactly the four terms of polarized Gauss. Thus P_ab;cde=U_a;bcde+U_b;acde for some U with the final four indices symmetric, absorbing a fixed nonzero factor. Polynomial Saint-Venant exactness follows by taking the linear Christoffel symbols, integrating their closed rows twice by the polynomial Poincaré lemma, and using homogeneity to remove constants.

For A∈I put C_A,e=A^{cd}c_cde, V^A_a;be=A^{cd}U_a;bcde, D^A_ab;e=〈S h_ab,C_A,e〉. Contracting P in cd kills T, so V_a;be+V_b;ae=D_ab;e. Christoffel polarization gives
2V^A_a;be=D^A_ab;e+D^A_ae;b−D^A_be;a.
Now for each A,J∈I interchange their contractions against the four symmetric indices of U_a. The last terms vanish since Ah=Jh=0. The resulting necessary equations involve only the Gram unknown:
Σ_be J^{be}〈S h_ab,C_A,e〉−A^{be}〈S h_ab,C_J,e〉=0 for every a.
No nuisance rank or Codazzi frame derivative remains in this test.

Choose coefficients d_cde^{uv}, symmetric in cde and indexed by unordered uv, representing c_cde=Σ_{u≤v} d_cde^{uv}h_uv. Such coefficients always exist by full normal span. Write C_A,e(x) for the quadratic polynomial with coefficients Σ_cd A^{cd}d_cde^{uv} on monomials x_u x_v. The displayed equation means Q annihilates x_a times the cubic
F_AJ(x)=Σ_be x_b (J^{be}C_A,e(x)−A^{be}C_J,e(x)).
Changing the lift d of c changes each quadratic lift by an element of I, leaving the following test unchanged. If the degree-four polynomials I·S² together with F_AJ·S¹ span all quartics, Q=0, hence S=0. This is sufficient; no converse is used here. In degree four Q pairs an ordinary monomial x_i x_j x_k x_l with Q_ijkl. This fixes all coefficient multiplicities.

**Finite verification.** At the largest target take m=n+1 independent ordinary quadrics in I and arbitrary lifts d. The attached quartic-codazzi-certificate.py generates their coefficients with fixed seed 83411 modulo 101. Taking the gradient of each ordinary quadric gives twice its tensor entries (for off-diagonal monomials each tensor entry is half its coefficient); this scales each F uniformly. The rows of the resulting matrix are the products in the test above, lexicographic combinations with replacement indexing monomials. The number of rows is m binom(n+1,2)+n binom(m,2). Running the generator and gram-codazzi-modrank.cpp gives the following total ranks, equal to the full column counts:

| Dimensions in order | Ranks, in the same order |
|---|---|
|3,4,5,6|15,35,70,126|
|7,8,9,10|210,330,495,715|
|11,12,13,14|1001,1365,1820,2380|
|15,16,17,18|3060,3876,4845,5985|

Reproduce each rank by running python quartic-codazzi-certificate.py 18 matrix.bin, replacing 18 by the desired dimension; use the printed rows and columns as the first two arguments to the compiled gram-codazzi-modrank.cpp, a third argument 0, and the matrix file on stdin. For n=18 the file has SHA256 1ea83422f290a2b6b82bac9193280a38ee9a5b2698d783d8814ebac66a45a878. The nonzero minor lifts to characteristic zero. Full rank of I itself is compatible with this nonempty Zariski open (or perturb the lifted integer entries). Given a basis of H as normal frame coordinates one constructs the prescribed real h,c by a cubic graph. A choice of I and d is rational on full row-frame charts, and the condition is invariant under basis or lift changes; it is a nonempty open condition on actual first-end jets. For every smaller r, freely extend generic h,c to the already certified maximal number of components and pad a putative smaller Gram discrepancy by zeros, as proved in the preceding note. This step uses the *full* differentiated-Gauss equation, whose nuisance tensor embeds upon extension.

Thus n=3 through 18 admit removal of the centered bending in the closure after paired row inclusion, for all n<q<n(n+1)/2. Also in all n>18 one may take r≤152: restrict h,c and the full differentiated identities to an 18-dimensional vector subspace. The 18-dimensional first-end good condition is generic on restrictions, and forces the same normal Gram discrepancy S to vanish. These are tensor restrictions, not the second fundamental forms of a lower-dimensional geometric subslice in a larger Euclidean target. The fixed-source topology and C³ regularity details are as in the preceding note. The test neither obtains Hessian inclusion from a third metric jet nor claims a low-order stability estimate.
