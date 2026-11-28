# A target-dimension gap for all smooth immersions of the round projective space

Let n≥3, N=n(n+1)/2, m=n+1, d=m(m+1)/2−1=N+n, and

    c_m = 4/[m(m−1)(m+1)(m+2)].

Use the unit-curvature round metric. Suppose F:RPⁿ→R^D is a smooth isometric immersion with D<d. Let k=d−D be its dimension deficit relative to the quadratic Veronese model. On its even lift to Sⁿ subtract the constant component and write F=P+H, where P is its spherical harmonic of degree two and H contains **all** degrees four and higher. All sphere and unit tangent bundle integrals below use probability measure. Then

    ∫|dH|² ≥ n c_m (sqrt(1+sqrt(k))−1)²,
    sup_{x, |v|=1}|II_x(v,v)|² ≥ 4 + [6(n+5)/(n+2)] c_m (sqrt(1+sqrt(k))−1)².       (1)

The second inequality also holds with the supremum of the squared curvature replaced by its average over the unit tangent bundle. In the problem's target D=N, insert k=n. This is a global positive gap above the curvature 2 realized by the standard quadratic Veronese embedding in R^d. It applies to every smooth branch, without a degree cutoff, equivariance hypothesis or a prescribed core. The bound is finite and does not exclude an immersion with larger curvature.

## Covariance of the Veronese tangent directions

Write W=Sym²₀ R^m with its Hilbert–Schmidt norm, and V(x)=(xxᵀ−I/m)/sqrt(2). The derivative at a random unit tangent vector (x,v) is Z=(xvᵀ+vxᵀ)/sqrt(2), a unit random matrix uniformly on the orthogonal orbit of z=diag(1,−1,0,…)/sqrt(2). For every real self-adjoint A on W,

    E ⟨AZ,Z⟩² ≥ c_m |A|²_HS.                                               (2)

Here is the covariance computation, including normalization. Sym²W is the orthogonal multiplicity-one sum of the scalar, tracefree quadratic, tracefree fully symmetric fourth-order, and Weyl-curvature modules. This follows by symmetrizing four indices, using the usual alternation to the algebraic curvature tensors on its complementary GL summand, and removing traces. Equivalently decompose Sym²(Sym² R^m) and subtract the scalar plus Sym²₀ R^m arising from Sym² R^m=R g⊕W. Harmonic symmetric tensors and the Weyl module are irreducible for O(m); in m=4 the two SO(4) Weyl summands are exchanged by reflection. Schur averaging on each summand gives a covariance eigenvalue equal to the squared norm of the projection of z⊗z divided by the summand's dimension.

| Summand | Squared projection norm | Dimension |
|---|---:|---:|
| scalar | 1/d | 1 |
| tracefree quadratic | 2/(m+4) | d |
| harmonic fourth | 2(m²+4m+6)/[3(m+2)(m+4)] | m(m−1)(m+1)(m+6)/24 |
| Weyl | (m−3)/[3(m−1)] | m(m−3)(m+1)(m+2)/12 |

For the quadratic entry, a traceless symmetric a determines M_a:w↦((aw+wa)/2)₀ on W. On diagonalizing a one finds |M_a|²_HS=(m−2)(m+4)|a|²/(4m), whereas ⟨M_a z,z⟩=tr(a z²) and |(z²)₀|²=(m−2)/(2m). For the fourth entry symmetrize z⊗z to T. Its squared norm is (|z|⁴+2tr(z⁴))/3=2/3, its trace is (2/3)z² and its double trace 2/3. Subtracting the tracefree quadratic and scalar trace components from this symmetric tensor decreases the squared norm by 4(m−2)/[3m(m+4)]+4/[3m(m+2)]. The final Weyl entry is the remaining norm. Of the four eigenvalues the smallest is the Weyl entry divided by its dimension, which is exactly c_m. This proves (2). The standard O(m) decomposition of curvature tensors is also given in Besse, *Einstein Manifolds*, Ch. 1 G.

## How all higher harmonics enter

The harmonic P is of the form L V for a linear map L:W→R^D. Put a=||L||_op and A=LᵀL−I. At least k eigenvalues of A equal −1, thus |A|²_HS≥k; for a≥1 also |A|²_HS≥(a²−1)². Since |dF(v)|=1 and |dP(v)|≤a,

    |⟨AZ,Z⟩| = ||dP(v)|²−1| ≤ (a+1)|dH(v)|.

Averaging, using (2) and E_v|dH(v)|²=|dH|²/n, gives

    ∫|dH|² ≥ n c_m |A|²_HS/(a+1)².

For a≥1 the last ratio is at least max(k/(a+1)²,(a−1)²), whose minimum occurs at a=sqrt(1+sqrt(k)). For a≤1 the lower bound k/4 is at least the same minimum. This proves the energy estimate in (1).

For any real vector-valued map, averaging its squared Hessian on the tangent unit sphere gives (|ΔF|²+2|∇²F|²)/[n(n+2)]. On the unit sphere integrate Bochner to replace ∫|∇²F|² by ∫|ΔF|²−(n−1)∫|dF|². For isometric F, ∇²F=II, ∫|dF|²=n. Since the even eigenvalues in degrees two and four are λ₂=2(n+1), λ₄=4(n+3), spectral orthogonality gives

    ∫|ΔF|² ≥ λ₂ n + (λ₄−λ₂)∫|dH|².

Combining yields the curvature estimate in (1). The argument only requires a weak second derivative in L², and the curvature bound applies in particular to C^{1,1} isometric maps with essential supremum in (1). It can thus be combined with the exact finite-distance test from 04-finite-distance.md to assert existence of a finite failing configuration for every K strictly below the displayed curvature threshold. The assertion is existential, not an explicit specification of the configurations. For any fixed finite proposed K larger than the threshold no failure follows from this argument.
