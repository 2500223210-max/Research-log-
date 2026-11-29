# A submersive graph for the metric jet through order 2n−2

Team 20261129-2050-6f8bf0bb. Author-side derivation, awaiting independent review. This is a lower bound on the order of a universal scalar polynomial metric identity, to complement the upper bound in second-variation.md of commit ab86eee. It is not a lower bound on every possible method of comparing two maps.

Fix n≥3, p=n(n+1)/2, q=p−1, r=p−n−1. At an interior marked point and with fixed source coordinates let Φ_k take an ordinary (k+1)-jet of a smooth map to Euclidean q-space to the ordinary k-jet of its induced metric. The following explicit family has a member at which the differential of Φ_{2n−2} is onto. Consequently the image contains an ordinary Euclidean open set; no nonzero polynomial in the raw metric jet of actual order ≤2n−2 vanishes universally. In particular the least order of such a polynomial is at least 2n−1 (while k≤n²−1 was obtained by parameter count). The regular-point statement is independent of source topology, compactness and partners. It is not asserted for all lower target dimensions by projection.

## 1. Constant graph Hessians and their symbol

Let H be the subspace of symmetric n×n matrices with zero diagonal and zero sum above the diagonal; its dimension is r. Fix a basis h_a of H and a constant quadratic graph F₀^a(x)=h_a(x,x)/2. For f=(x,F(x)), a variation (w,e) with n tangent and r vertical coordinate components gives, on writing U_i=w_i+Σ_a(∂_iF^a)e_a,

    δm_ij = ∂_i U_j+∂_j U_i−2 Σ_a e_a ∂_{ij}F^a.

Here e need not be a true normal vector: it consists of vertical coordinate functions, and the change from (w,e) to (U,e) is invertible. Work with polynomial variations and truncate at the end so that changes of jet orders in this substitution cause no ambiguity.

For the constant Hessian graph and homogeneous metric degree d, the attainable subspace C_d is symgrad of degree d+1 vectors plus H times all degree d scalars. Write X=(X_1,…,X_n) for dual polynomial variables, L=ΣX_i, P=ΠX_i, m_i=Π_{j≠i}X_j. The factorial/trace pairing transposes derivatives to X_i multiplication. The annihilator consists exactly of symmetric polynomial matrices T of homogeneous degree d with TX=0 and T valued in

    H^⊥=span{11ᵗ,e_i e_iᵗ: 1≤i≤n}.

It is freely generated over the polynomial ring by the one matrix

    S(X)=P 11ᵗ−L diag(m_1,…,m_n).

Indeed if T=a₀11ᵗ+diag(a_i), the equations a_i X_i=−a₀L imply X_i|a₀ for every i because X_i does not divide L. Thus a₀=P b and T=b S, with no denominators. The displayed matrix is nonzero, so scalar multiplication by S is injective. It follows that C_d is the whole space for d<n. For d=n+j, j≥0, C_d is precisely the kernel of the surjective homogeneous constant-coefficient contraction

    S(D): degree-(n+j) symmetric-matrix polynomials → degree-j scalar polynomials.

This follows by transposing multiplication by S, with D=∂/∂x. This operator acts on the variation of the metric, with its matrix entries contracted by the trace pairing. Set ζ=(1,…,1), so S(ζ)=11ᵗ−nI is nonzero and S(X)X=0.

## 2. New homogeneous outputs from one graph perturbation

Add F^a=F₀^a+v_a(ζ·x)^n with a constant v to be chosen. This leaves the Hessian at 0 unchanged even for n=3. Consider all components of the following finite union Z of linear subspaces of covectors:

    {ξ_i=ξ_j=0}, i<j;       {ξ_i=0, Σξ=0}, 1≤i≤n.

On each such subspace take a fixed θ. On the first choose θ=e_i−e_j; on the second choose θ=e_i. Then h=ξ⊙θ belongs to H, with ⊙ the unnormalized symmetric product; this follows from disjoint supports and (Σξ)(Σθ)=0. It is nonzero for any nonzero ξ in the indicated subspace. Write h=Σ_a e⁰_a h_a, with e⁰ depending linearly on ξ for this choice of θ. On each component choose one real nonzero ξ: it exists for n≥3. Avoid the finite union of hyperplanes in v where v·e⁰ vanishes at one of these sample points. For this fixed v, detection v·e⁰≠0 holds on a dense subset of each component.

For a fixed j≥0 use the variation e_a=e⁰_a(ξ·x)^{j+2}. Its constant-Hessian contribution 2(ξ⊙θ)(ξ·x)^{j+2} is canceled exactly by choosing U a constant multiple of θ(ξ·x)^{j+3}. The remaining metric variation is homogeneous of pure degree n+j. Modulo symgrad, its class equals a nonzero numerical scalar times

    (v·e⁰) (ζ·x)^n (ξ·x)^j ξ² .

Indeed for any scalar polynomials E,B, symgrad(E dB−B dE)=2(E Hess B−B Hess E), and Hess((ξ·x)^{j+2})=(j+2)(j+1)(ξ·x)^j ξ². There is no contribution to a lower degree from this variation. At any degree d the highest fresh variables U_{d+1},e_d also produce the whole C_d without lower-degree effects; use of e_d against the perturbation first contributes in degree d+n−2>d. It therefore suffices to prove that after applying S(D) the displayed additional classes span the degree-j scalar polynomials, for every 0≤j≤n−2. Successive triangular correction, starting at zero degree, then gives the asserted raw Jacobian surjectivity.

## 3. Dual scalar polynomial and its order of contact

If a homogeneous degree-j dual polynomial λ annihilates all these new outputs, consider the homogeneous degree-(j+2) polynomial in ξ

    F_λ(ξ) = [t^n u^j] S(tζ+uξ)(ξ,ξ) λ(tζ+uξ).

The bracket denotes coefficient extraction in two commuting scalars. This is, up to one nonzero factorial, the result of applying the scalar differential operator λ(D)S(D) to (ζ·x)^n(ξ·x)^j ξ² at 0. For each linear component in Z the nonzero weight v·e⁰ may be canceled on a dense subset, showing F_λ vanishes on all of Z.

The map λ↦F_λ is injective. For a nonzero λ let h be its vanishing order at ζ (0≤h≤j). Take ξ=ζ+εδ. The kernel identity S(Y)Y=0 gives

    S(tζ+uξ)(ξ,ξ) = ε² t²/(t+u)² · S((t+u)ζ+uεδ)(δ,δ).

This is an identity in the fraction field, available for coefficient computations by clearing denominators. The first possible nonzero ε term of λ((t+u)ζ+uεδ) is ε^h u^h (t+u)^{j−h} λ_h(δ), where λ_h is the nonzero leading Taylor polynomial at ζ. Hence the ε^{h+2} coefficient of F_λ is

    binom(n+j−h−2,j−h) S(ζ)(δ,δ) λ_h(δ).

This is not the zero polynomial in δ. This computation also shows F_λ always vanishes to order at least two at ξ=ζ. It is equivariant under permutations of the coordinate variables, since ζ is fixed and S transforms as a symmetric matrix.

## 4. The star of hyperplanes, including the endpoint j=n−2

The components of Z are the pairwise intersections of the n coordinate hyperplanes and L=0. Here the needed low-degree pieces of its vanishing ideal follow directly. A polynomial vanishing whenever any two distinct coordinates vanish has all its monomials supported on at least n−1 coordinates, by restriction to each coordinate subspace. Thus there is no such nonzero polynomial in degree <n−1. In degree n−1 it is a linear combination of m_i. Restricting to X_i=0, L=0 (where m_i is not identically zero, even for n=3) kills its coefficient. In degree n it is of the form aP+Σ_i m_i l_i with l_i linear. On X_i=0, L=0 all terms but the i-th vanish, so l_i vanishes on that subspace and is a linear combination of X_i and L. Thus the degree-n piece is spanned by P and L m_i. These n+1 forms are independent by restricting to X_i=0 and then considering P. For j≤n−3 we have j+2≤n−1; vanishing on Z therefore implies F_λ=0, hence λ=0.

Now set j=m=n−2≥1. A degree-n combination aP+Σ b_i L m_i that also vanishes to order at least two at ζ must be proportional to

    G(X)=n²P−L Σ_i m_i=S(X)(ζ,ζ).

For example divide by P, a unit near ζ. The gradient of a+Σ_i b_i L/X_i there has entries Σ_i b_i−n b_k; all b_i must coincide, and the value fixes a. If F_λ is nonzero, it is thus proportional to the symmetric G. Equivariance and injectivity force λ to be symmetric as well. Since S(tζ+uξ) kills tζ+uξ, we have u² S(tζ+uξ)(ξ,ξ)=t² G(tζ+uξ). Consequently F_λ(ξ) is exactly 1/m! times the m-th derivative of the polynomial Gλ in the ζ direction at ξ. This uses [t^{n−2}u^{m+2}], with total degree n+m.

Write X=xζ+y, Σ_i y_i=0. Let e_j(y) be elementary symmetric polynomials. Using Σm_i=∂_x P, L=nx, and P=Σ e_j(y) x^{n−j}, we obtain

    G=2n e₂(y)x^m+3n e₃(y)x^{m−1}+lower powers of x.

Both e₂,e₃ are nonzero on the sum-zero hyperplane for n≥3. Symmetry of λ implies λ(xζ+y)=A x^m+0·x^{m−1}+lower powers, since any permutation-invariant linear polynomial in y vanishes there. If ∂_x^m(Gλ) is a nonzero multiple of G then A≠0. The factors on the two displayed coefficients, after dividing out e₂,e₃ respectively, have relative multipliers A(2m)!/m! and A(2m−1)!/(m−1)!, which differ by a factor of two. They cannot give the same multiple of G. For n=3 one has m=1, λ=A x and G=6e₂ x+9e₃; the two factors are 2A and A, so no negative power of x or missing e₃ is needed. This contradiction eliminates λ at the endpoint and completes §2.

## Limits and relation to finite contact

This argument uses an ordinary-real open image of a finite raw metric-jet map. It forbids universal polynomial metric identities below order 2n−1. It does not by itself exclude arbitrary two-endpoint congruence tests below that order, give two isometric smooth germs for a prescribed jet, or replace the finite-contact upper estimates from differentiated identities. In particular, when using a nonzero principal identity of least polynomial degree, the balanced two-frequency contact proof should distinguish its actual order from the upper order budget of any identity family.

In degree j≥n−1, a vanishing F_λ can lie in many degree-(j+2) multiples of the generators P,Lm_i. The uniqueness of a symmetric double-zero combination used in §4 no longer follows from dimension; additional work is required there. No optimal lower order is claimed.
