# An elementary conormal proof of full order-six metric rank in (3,5)

Author derivation, pending independent review. This replaces the 504-row arithmetic in jacobian-ternary.md by six evaluations of ternary cubics and sextics. Base 3384830. The conclusion is local for Euclidean graphs on a marked parametrized three-dimensional source: for some polynomial graph the differential of the sixth-order metric jet map is onto. Hence there is no nonzero polynomial identity on full metric jets of order at most six. In combination with jacobian-order.md the first such identity has order seven. No uniqueness or minimal order of general rigidity is implicit.

Use source variables x,y,z and dual polynomial variables X,Y,Z (also assembled as ξ). Consider graphs (x,y,z,F₁,F₂) with

    F₁=(x²−z²)/2 + ε G₁,     G₁=y³+xyz⁴,
    F₂=(y²−z²)/2 + ε G₂,     G₂=xyz+xy⁵.

For a variation of this five-component graph, allow all components to vary; write a₁,a₂ for its vertical variations and v_i for its pairing with the three graph derivatives. The variation of the metric equals sym∂v−2 Σ_a a_a Hess F_a, since the second graph derivatives are vertical. Arbitrary v and a may be specified independently by adjusting the first three variation components. Pairing source polynomials and dual polynomials by ⟨x^α,ξ^β⟩=α!δ_(αβ) identifies an annihilator of the ordinary metric differential with a symmetric matrix T(ξ) of polynomials through degree six satisfying

    Tξ=0,       (Hess F_a)(∂):T=0  for a=1,2.

Here full matrix contraction sums both off-diagonal entries; this identifies symmetric matrix covectors by a nondegenerate pairing. The first condition is an exact polynomial equality through degree seven, because v varies through that order. The last two conditions are exact since a varies through degree six. All are finite-dimensional linear equations on T.

Suppose there are arbitrarily small ε≠0 admitting a nonzero T, and take a norm-one subsequential limit T⁰ as ε→0. Then T⁰ξ=0 and its three diagonal entries coincide, say with s. For each permutation (i,j,k) of (1,2,3) the off-diagonal entries equal −s(ξ_i²+ξ_j²−ξ_k²)/(2ξ_iξ_j). Polynomiality forces each coordinate to divide s, since it does not divide the indicated numerator. Hence T⁰=C P with deg P≤3 and

    C_ii=2XYZ,       C_ij=−ξ_k(ξ_i²+ξ_j²−ξ_k²)  (i≠j).

The norm condition gives P≠0. Set G₃=0 for the remaining calculation. For the six vectors v with missing coordinate i, take the other coordinates j<k to be v_j=1,v_k=δ=±1. For every T satisfying Tξ=0 the diagonal entries T_jj(tv) and T_kk(tv) agree identically in t by combining its j,k equations. Subtract their diagonal constraints from the perturbed Hessian equations at tv, divide by ε, and pass to the limit. This yields

    (Hess(G_j−G_k))(∂):T⁰ (tv) = 0.

To evaluate it, for any polynomial G and any symmetric stress T with Tξ=0 one has

    (Hess G)(∂):T = Σ ξ_i ξ_j G(∂)T_ij.

Indeed expand G(∂)(Σ ξ_iξ_j T_ij)=0 by the product rule, using (∂_jG)(∂)(Σ ξ_i T_ij)=0 for the first-order terms. The six identities therefore become, after removing t²,

    [(G_j−G_k)(∂)(Q_v P)](tv)=0,
    Q_v = vᵗ C v = 2δ ξ_i (ξ_i²−(ξ_j−δξ_k)²).

The cubic Q_v depends only on the two coordinates transverse to the line tv, and all derivatives of orders <3 vanish on that line. Thus the cubic part of G_j−G_k contributes exactly λ_v P(tv), where λ_v is that cubic differential operator applied to Q_v. The sextic part contributes a constant involving only the cubic homogeneous part P₃. In the order of missing coordinate i=1,2,3, taking δ=+ then − for each, the six λ_v are (4,4,12,−12,−4,−4), all nonzero. Comparing positive powers of t shows that P₁,P₂,P₃ vanish on all six sampled vectors. For linear and quadratic polynomials this forces zero: pair the signs on each coordinate plane to isolate the linear entries, respectively each off-diagonal entry and each sum of two diagonal entries. A homogeneous cubic vanishing on the six vectors is uniquely a linear combination of

    U₁=XYZ,  U₂=X(X²−Y²−Z²),  U₃=Y(Y²−X²−Z²),  U₄=Z(Z²−X²−Y²).

Indeed on each coordinate plane the two sign tests determine its two mixed cubic coefficients from its two pure cubes. Write P=P₀+Σ u_a U_a. The six constant coefficients, in order on the columns (P₀,u₁,u₂,u₃,u₄), are

| missing coordinate, sign | P₀ | u₁ | u₂ | u₃ | u₄ |
|---|---:|---:|---:|---:|---:|
| 1,+ | 4 | 0 | 0 | −240 | 0 |
| 1,− | 4 | 0 | 0 | 240 | 0 |
| 2,+ | 12 | 0 | 48 | 0 | 96 |
| 2,− | −12 | 0 | −48 | 0 | 96 |
| 3,+ | −4 | 48 | 0 | 0 | 96 |
| 3,− | −4 | −48 | 0 | 0 | 96 |

Each nonfirst entry is just the sextic monomial coefficient pairing ⟨(G_j−G_k)_6,Q_v U_a⟩. For example in the first pair use G₂−G₃, whose sextic is xy⁵: among the U_a only U₃ gives nonzero coefficient of XY⁵, and it is −2δ, multiplied by 1!5!=120. The first pair forces P₀=u₃=0. The last pair then gives u₁=u₄=0 and the middle pair gives u₂=0. This contradicts P≠0. Hence for every sufficiently small ε≠0 the displayed finite jet differential has zero conormal and full rank 504.

This proof uses compactness of the unit sphere in a fixed finite space, not an implicit generic PDE regularity assertion. Perturbing the normal functions by a common ε works because the evaluation of the unperturbed diagonal difference on each characteristic line vanishes for every divergence-free T, not merely for the limiting stress.

## The same graph gives the exact order-seven rank

At metric order seven take a unit limiting stress as before, now T⁰=C P with deg P≤4. On each characteristic line, after division by t² the cubic perturb contributes λ_v P(tv), and the sextic perturb contributes a polynomial in t of degree at most one. Its constant term uses only P₃ and its linear term only P₄. The t²,t³,t⁴ coefficients therefore show that P₂,P₃,P₄ vanish at all six vectors. As above P₂=0; P₃ lies in the four-dimensional span of the U's. The previous six-row constant table still applies verbatim and forces P₀=P₃=0. The space of degree-four homogeneous polynomials vanishing on the six vectors has dimension nine, since there are fifteen monomials and evaluation is onto: multiply every quadratic by X²+Y²+Z², whose value is two at all six vectors, and the quadratic evaluation map was already shown to be invertible.

There remain at most twelve coefficients from P₁ and P₄. The coefficient of t on each line gives six independent equations on them. It suffices to restrict to P₁=X,Y,Z and to P₄=XU₁,XU₂,XU₄, all of the latter vanishing at the six vectors. In that column order the six rows are

| missing coordinate, sign | X | Y | Z | XU₁ | XU₂ | XU₄ |
|---|---:|---:|---:|---:|---:|---:|
| 1,+ | 0 | 4 | 4 | 0 | 0 | 0 |
| 1,− | 0 | 4 | −4 | 0 | 0 | 0 |
| 2,+ | 12 | 0 | 12 | 0 | 96 | −48 |
| 2,− | −12 | 0 | 12 | 0 | −96 | −48 |
| 3,+ | −4 | −4 | 0 | 96 | 0 | 0 |
| 3,− | −4 | 4 | 0 | −96 | 0 | 0 |

The linear entry for a selected quartic W is the sextic coefficient pairing with Q_v ∂_v W, since ∂_v Q_v vanishes identically and differentiating in t along tv takes the degree-one output to its coefficient. The first row pair kills Y and Z coefficients. The last pair then kills the X and XU₁ coefficients, and the middle pair kills XU₂ and XU₄. Thus at most 12−6=6 conormals can persist. More formally, if arbitrarily small nonzero ε admitted seven independent conormals, choose orthonormal seven-frames and take a subsequential limit. The seven limiting conormals would remain orthonormal while lying in the six-dimensional space just bounded.

Conversely the all-projection top cofactor and Gram count in jacobian-projected-order.md has excess 9−15=−6 at (n,q,M)=(3,5,7). Hence the maximum metric differential rank is at most 714 on a dense raw-jet chart, and therefore everywhere by polynomial minors. This also follows from the ternary pencil six-direction count in jacobian-ternary.md. Together these show that the same four-term perturbation for all sufficiently small nonzero ε attains rank 714, which is exactly the generic rank among all immersion jets. Both ranks 504 and 714 thus admit direct symbolic proofs; the independent explicit modular computations give a second check.
