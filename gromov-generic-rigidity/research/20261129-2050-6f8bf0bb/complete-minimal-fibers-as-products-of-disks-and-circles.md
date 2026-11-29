# Entire fixed-source minimal fibers with prescribed topology in Euclidean space

Take a product of k connected complex coordinate domains U_j⊂C, with their *parametrizations fixed*, and numbers 0<t_j<1. Allow all U_j=C; the metric below is then complete. Put
$$
 m=\sum_{j=1}^k (1+|z_j|^2)(1+t_j^2|z_j|^2)|dz_j|^2.
$$
Among all isometric immersions into R^{4k+d} which are minimal for this metric, modulo ambient Euclidean motions, the *whole* fiber is the following compact space, with the compact-open C² (also C^∞) quotient topology:
$$
 \left\{(s_1,\dots,s_k): |s_j|\le t_j,\quad
       \#\{j:|s_j|<t_j\}\le\lfloor d/2\rfloor\right\}.
$$
This is a union of products of closed disks and boundary circles, sometimes called a moment-angle complex for a simplex skeleton. At d=0 or 1 it is a k-torus; at d=2k−2 or 2k−1 it is the boundary of a polydisk and hence a sphere S^{2k−1} (k≥1); at d≥2k it is the full polydisk. For k=3, n=6, target q=16, the entire minimal fiber is S⁵, strictly within q<21. The result imposes only intrinsic minimality on the comparison maps. The full smooth isometric fiber with no minimality condition need not have this description. The argument extends to weak locally W^{1,2} isometric maps satisfying the linear equation Δ_m g=0 in distributions, by interior elliptic regularity. The torus at d=0 recovers the independent computation in product-minimal-torus-fiber.md.

**Mixed terms vanish.** Let B be the second fundamental form of a minimal comparison map, H_i the partial trace on its ith factor. Then ∑H_i=0. The metric is a Riemannian product, so the mixed sectional curvatures vanish. For i≠j summing the mixed Gauss equations over orthonormal bases gives
$$
       \langle H_i,H_j\rangle=\sum_{a,b}|B(e_{ia},e_{jb})|^2 .
$$
Sum over j≠i. Both |H_i|² and the sum of the mixed squares must vanish. The mixed Christoffel symbols vanish as well; integrate the vanished mixed partials to obtain g=∑g_j(z_j) plus translation. Orthogonality of derivatives at independent arguments gives fixed mutually perpendicular real linear spaces for the g_j derivative spans. Each g_j is minimal. The metric on its plane is conformal, so its Cartesian components are ordinary harmonic functions.

**Classification of one factor in every target dimension.** On a simply connected chart write g_j=Re F(z) with F holomorphic and write a Hermitian inner product as † and its complex bilinear extension of the Euclidean product as a dot. Conformality and isometry say F′·F′=0 and |F′|²=2(1+|z|²)(1+t²|z|²). Applying ∂_z³∂_bar(z)³ to the latter identity gives |(F′)‴|²=0, so
$$
                  F′(z)=a+bz+cz^2.
$$
These vector polynomials agree on overlaps since F′=g_x−i g_y, so no simply connected assumption on the domain is ultimately needed. Their coefficients are global in the given coordinates, even on a domain not containing zero, by polynomial identities. Reading off mixed monomials z^i times conjugate(z)^j gives a,b,c mutually Hermitian orthogonal with squared lengths 2, 2(1+t²), 2t². Reading off F′·F′ gives a·a=c·c=a·b=b·c=0 and b·b=−2a·c. These conditions suffice for isometry.

The real and imaginary parts of a form an orthonormal pair. Use an ambient motion to set a=ℓ=e₁−ie₂. The two orthogonality conditions on b put b in the complexification of their real perpendicular space. Decompose c=−s conjugate(ℓ)+u with u in the same complexified perpendicular space (there is no ℓ term by a†c=0). Thus s=−a·c/2 is an ambient-isometry invariant and
$$
 b\cdot b=4s,\qquad u\cdot u=0,\qquad
 |u|^2=2(t^2-|s|^2),\qquad b\cdot u=b^\dagger u=0 .
$$
In particular |s|≤t. The last two zero pairings say that both real components of u are orthogonal to both real components of b. The real and imaginary parts of b have Gram matrix with diagonal entries 1+t²±2 Re(s) and off-diagonal entry 2 Im(s). It is positive definite since 1+t²>2t. If |s|<t the real and imaginary parts of u are two further perpendicular vectors of equal positive length; when |s|=t they both vanish. These data fully classify each orbit under real target orthogonal transformations, since every pair of real vector lists with the same Gram is related by an isometry. Conversely the positive square root of the b Gram and a fixed orthonormal pair for u realize each s in the allotted dimension. The real affine dimension of the factor is exactly 4 on its circle and 6 in the open disk: the derivative of Re F spans over the reals all real and imaginary parts of its coefficient vectors on any open set, by the real polynomial identity theorem. This accounts for all partners, including those inside a proper affine subspace.

**Budget and topology.** Summing these real dimensions gives exactly 4k plus twice the number of interior disk parameters. Orthogonal sums furnish every admissible tuple in the indicated target, with no constraints on how close two immersions must be. For a fixed allowed set of interior indices, choose mutually orthogonal real target slots for those extras, use a positive square root for each two-by-two matrix and lengths sqrt(t²−|s|²) for the u-vectors. This gives a continuous map from that closed disk/circle product to the compact-open smooth mapping space; along its boundary, different choices of slot allocation represent the same orbit. Finitely many such closed products cover the parameter set and glue after taking the quotient. Conversely s=−a·c/2 for each factor is continuous on the solution space, even in C² loc: a,b,c can be recovered by evaluating F′ at three distinct fixed points and inverting the Vandermonde matrix, with the other factor coordinates fixed. This proves the stated homeomorphism. For the boundary case, radial projection along rays takes the boundary of the product of disks to the Euclidean unit sphere in R^{2k}; its inverse uses the maximum of the normalized complex coordinate lengths.

At endpoint t_j=1 the same formulas give one modification: on |s_j|=1 the b Gram has rank one, so the affine dimension is 3 there, and remains 6 on its open disk. At t_j=0 the parameter is fixed to zero, b still has real span two, c=0, and the dimension is fixed at 4. Consequently mixed endpoints also have an exact additive budget, with 3, 4, or 6 slots as specified. This extends the one-block circle models; no density in the whole parameter space and no sharpness claim for the ordinary jet order of generic rigidity is inferred.
