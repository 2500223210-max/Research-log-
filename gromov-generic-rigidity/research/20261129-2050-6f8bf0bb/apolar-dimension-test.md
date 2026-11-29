# When a dimension count proves the scalar Hessian tests

Team 20261129-2050-6f8bf0bb. Independent auxiliary argument. Let Δ₁,…,Δ_s be linearly independent homogeneous degree-n polynomials in N variables, A a subspace of the space S_h of homogeneous degree-h polynomials, d_j=dim S_j and 0≤t≤h. If

    dim A > d_h−d_{h−t},

then the map from (S_t)^s taking (Q_i) to the family Σ_i Q_i(∂_ξ)(Δ_i a), indexed by a∈A, is injective over the reals.

First fix Q≠0 and write P(ξ,z)=Σ_i Δ_i(ξ)Q_i(z), which is nonzero by independence. Put r=ξ·z and Λ=Σ_i ∂_{ξ_i}∂_{z_i}. Apply the assumed differential expression D_Q(a) to a=r^h. Leibniz's rule gives

    r^{t−h}D_Q(r^h)=Σ_{j=0}^t ((h)_{t−j}/j!) r^j Λ^j P,

where (h)_b is the falling factorial. For example the terms where j derivatives fall on Δ are indexed by multiindices β of length j, with coefficient (h)_{t−j}/β! times ∂_ξ^βΔ_i ∂_z^βQ_i. In the Fischer inner product on polynomials in both sets of variables, monomials are orthogonal with squared norms equal to their multiindex factorials. Multiplication by r is adjoint to Λ. Thus the inner product of the displayed sum with P is a sum of nonnegative terms with strictly positive zeroth term. It follows that D_Q is nonzero on S_h.

Dehomogenize the homogeneous operator on an affine projective chart, identifying S_h with polynomials in N−1 variables of degree ≤h. The resulting scalar linear differential operator has order b≤t and acts nontrivially there; this follows either by differentiating the homogeneous extension or by using (ξ_N∂_{ξ_N})a=h a−Σ_{i<N}ξ_i∂_{ξ_i}a before restriction. At a regular point, choose a noncharacteristic affine hyperplane for its actual order b. A local polynomial solution is determined by its Taylor coefficients through total degree h with normal index <b: use the equation and its derivatives in increasing total degree, and within each degree in increasing normal index, to determine all other coefficients. For b=0 the solution is zero on an open chart. The number of free coefficients is d_h−d_{h−b}≤d_h−d_{h−t}. Consequently A cannot be in ker D_Q, proving the claim.

For the maximal-subcritical metric-jet tests with a primitive cofactor tensor M=Σ B_iΔ_i, the multiplier space A of top adjoint symbols for a general order K has dimension μ_K=c_K−c_{K−1}: symbols zero in degree K are exactly the order-(K−1) adjoint kernel. The characteristic-zero cofactor entries are independent at a general Hessian plane, witnessed by the n+1 hyperplane star configuration. Use h=K−n and all multipliers in the lemma. In the five-variable order-23 test, μ₂₃=2300 and d₁₈−d₁₇=1330, proving the degree-one six-polynomial factor test without modular evaluation. In three variables at order 7 the same reasoning gives the degree-one test from 6>15−10.

For five variables and every K≥59, the Hilbert formula of quinary-deformation.md alone gives the factor tests all the way through t=⌊K/2⌋−1. At K=59+2v or 60+2v the positive difference μ_K−d_{K−5}+d_{K−5−t} is, respectively,

    v⁴/24 + 19v³/4 + 4151v²/24 + 8309v/4 + 1235,
    v⁴/24 + 19v³/4 + 4151v²/24 + 8189v/4 + 340.

Ordinary Gauss aligns two-jets; the j=1 differenti­ated Gauss and five-slot argument of quinary-contact.md handles cubic differences, and J·S₂=S₄ handles j≥2. This gives comparison through map order ⌊K/2⌋+1, above the square-error threshold, and consequently all the way to K−2 by the linear kernel theorem. Thus the individual order-23 Hessian rank certificate is needed for the *sharp low-order start* in that proof, while these higher finite orders follow directly from the deformation Hilbert calculation and the lemma here.
