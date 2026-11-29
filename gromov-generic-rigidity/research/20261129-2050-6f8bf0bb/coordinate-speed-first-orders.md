# Three and four source variables: first relations among the coordinate speeds

Author-side proof pending independent review. Take n=q+1, a fixed coordinate chart and marked point, real Euclidean target. The measurement map Ψ_K sends a map (K+1)-jet to the K-jet of the n ordered functions |∂_i f|². All map and measurement jets are ordinary Taylor coefficients about the point. For (n,q)=(3,2), the first universal polynomial relation occurs at K=4, where the generic image codimension is 2. For (n,q)=(4,3) it occurs at K=9, with generic image codimension 25. All lower-order images have full dimension. The numbers concern only coordinate speeds in a fixed chart, not the full induced metric.

## A paper upper bound for the Jacobian rank

Put D=K+1. Index a variation coefficient by the source multiindex α of its monomial x^α, with q entries per α. Label a measurement coefficient in channel i and monomial x^β by the pair (i,σ), where σ=β+e_i. Thus each nonzero multiindex σ with |σ|≤D carries exactly |supp σ| rows. In dΨ_K a column at α can contribute only to rows with σ≥α componentwise: differentiating the variation changes the monomial to x^(α−e_i) and multiplying by any term x^γ of ∂_i f gives σ=α+γ.

Take an upward-closed set U in the finite poset 1≤|α|≤D (upward-closed relative to the truncation). Restricting input to U gives at least q|U|−Σ_{σ∈U}|supp σ| kernel dimensions supported in U. For q=n−1 this equals −|U|+Σ_i |{σ∈U:σ_i=0}|. In the cases below U has minimum degree ≥2, hence these fields have zero first jet. At every submersion jet, the q translations and q(q−1)/2 rotations give independent kernel directions modulo U: their first jet determines the infinitesimal rotation and translation. Submersions are Zariski dense, so the rank bound holds generically.

- n=3, K=4: use U={max α_i≥4}, |α|≤5. Its three translated degree-at-most-one simplices are disjoint. Then |U|=12 and each coordinate hyperplane contains 6 of its indices. The surplus is 6. With 3 Euclidean motions there are ≥9 kernel dimensions. The raw matrix is 105×112, giving rank ≤103.
- n=4, K=9: use U={max α_i≥5}, |α|≤10. Each of the four individual inequalities gives binom(9,4)=126 monomials; each pair overlaps in one, and no triple overlaps. Thus |U|=498. On a fixed coordinate hyperplane there are 3 binom(8,3)−3=165. The surplus is 162. With 6 motions the kernel dimension is ≥168. The raw matrix is 2860×3003, giving rank ≤2835.

## Prime-field witness and exactness of its compression

Run the companion coordinate-speed-rank.py (blob 3ae5e4decf103f6419dd92df866ec371471eba38). It uses the prime 1009 and constructs a fixed integer cubic f. Its linear columns are the q standard vectors and the all-ones vector. The quadratic and cubic coefficients are signed integers from −4 to 4, generated using the literal deterministic recurrence in the script.

Let c_u be the vector coefficient of x^u in f. Write T_{i,β} for the ordinary dual coordinate on the coefficient of x^β in the i-th measurement. Discarding the invertible common factor 2, the full transpose equation at a nonconstant input monomial x^α is the q-vector equation

    Σ_{i:α_i>0} Σ_{u:u_i>0} α_i u_i c_u T_{i, α+u−2e_i} = 0,

omitting indices of measurement degree >K. The constant-input equation imposes nothing. Process |α| from D downward. All terms with |u|≥2 refer to a strictly higher measurement degree than |α|−1, hence are already known linear expressions in introduced free variables. Move them to the right, obtaining y. The unknowns τ_i=α_i T_{i,α−e_i} with i∈supp α now satisfy Σ_i f_i(0) τ_i=y. Each dual entry belongs to exactly one such block at its level.

If the last index n is absent, put b=0 and require y_i=0 at every missing i≤q. If n is present and some i≤q is missing, take b to equal the first such y_i and require the others equal b; then set τ_n=b. If all indices are present, let b=τ_n be a fresh free scalar. Set τ_i=y_i−b for each present i≤q and divide by α_i to recover T. All denominators are ≤10. The total free parameters number binom(D,n), one per positive multiindex of degree ≤D. The accumulated linear consistency conditions cut out exactly the full left nullspace: every solution generates unique free coefficients and the recursion recovers every actual dual entry. Consequently the small matrix below is an exact elimination of the raw differential at this witness.

| n | K | Raw measurement rows × input columns | Consistency matrix | Raw left nullity mod 1009 |
|---:|---:|---:|---:|---:|
| 3 | 3 | 60 × 70 | 12 × 4 | 0 |
| 3 | 4 | 105 × 112 | 15 × 10 | 2 |
| 4 | 8 | 1980 × 2145 | 288 × 126 | 0 |
| 4 | 9 | 2860 × 3003 | 350 × 210 | 25 |

These ranks are reproducible with integer operations on matrices of at most 350 rows. A nonzero raw rank minor modulo 1009 at the integer model is nonzero in characteristic zero. Thus the first and third rows imply full target rank at those orders, hence also at every lower order by projection. The next rows attain the sharp paper upper bounds. For a polynomial map in characteristic zero generic Jacobian rank equals the dimension of its algebraic image closure (the Jacobian criterion for algebraic independence). The full ranks rule out every nonzero universal polynomial at lower orders; the positive codimensions prove existence at the displayed first orders. These comparisons make no assumption that a finite speed jet determines the full metric, or that an arbitrary formal solution is an actual local map.
