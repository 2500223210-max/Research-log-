# An elementary four-slot proof of the optimal Gauss density

Team 20261129-2050-6f8bf0bb. Research derivation, awaiting independent review. This replaces the external tensor-space theorem used in gauss-shearer.md by two direct vector-space splittings. It also proves an explicit finite-dimension sufficient range

    r ≤ n²/√6 − 3 n^{3/2},       n≥324,

for generic injectivity of the ordinary Gauss pairing. The finite templates of gauss-amplification.md can be sharper at moderate n. The geometric conclusion first requires that a metric-jet identity or another argument recover the normal Hessian subspace.

## Three and four tensor slots

All spaces can be real. A pair space is a subspace of two slots of a tensor product, extended by the whole of every remaining slot. In three slots label pair ranks **relative to their local two-slot dimensions** as x on 12, y on 13 and z on 23. Assume rational y,z>0 and y+z≤1. In sufficiently divisible slot dimensions a choice of the pair spaces gives quotient by their joint span of relative dimension

    [1−x−y−z]_+,       [u]_+=max(u,0).

Split slot 3 in the proportions y:z as W₁⊕W₂. Choose S₁ in slot 1 and S₂ in slot 2 each of relative dimension y+z. Use the pair spaces S₁⊗W₁ and S₂⊗W₂ on edges 13,23. On the W₁ sector, after these constraints, the remaining 12 space is (U₁/S₁)⊗U₂. On the W₂ sector it is U₁⊗(U₂/S₂). A general 12 space of the prescribed dimension projects with maximum rank to both quotients simultaneously: each maximum is an ordinary nonzero minor condition, achievable for that projection by linear algebra. The two sector quotients thus have the stated common relative dimension measured against their respective original sectors. This achieves the claim, and no smaller quotient is possible by the sum-of-dimensions bound. For fixed divisible dimensions the good triple of pair spaces forms a nonempty dense open set.

Now take a rational relative pair rank 0<p<1/5 in four equal slots of a sufficiently divisible dimension k. Split slot 4 into three equal W_i. For each i=1,2,3 take on pair i4 the space S_i⊗W_i with dim S_i=3pk. In the W_i sector the surviving triangle has slots U_i/S_i, U_j, U_l. The relative ranks available for edges jl,ij,il are x=p and y=z=p/(1−3p). Here y+z≤1 and all spaces of the prescribed raw dimension pk² fit in the corresponding pair spaces after projection. Choose the three original triangle subspaces generically in their original pair spaces. For a fixed sector their projections are general triples of the prescribed ranks: every subspace in the quotient has a lift of the same dimension, and on the transverse open projection is a surjective Grassmannian chart map onto the quotient Grassmannian. All three sector conditions can therefore be met by the same three original subspaces. This gives a four-slot quotient of relative dimension

    (1−3p)[1−p−2p/(1−3p)]_+ = [1−6p+3p²]_+.

Rationality and finitely many sector proportions ensure the required integer dimensions on taking k sufficiently divisible. Existence of this tuple suffices; the nonzero rank minors give the same upper bound for a dense open of arbitrary six pair spaces.

Put p₀=1−√(2/3)<1/5. The group construction in gauss-shearer.md now yields, without external input, exact generic Gauss injectivity for every r≤(1/√6−ε)n² in sufficiently large dimensions. It also gives the normalized generic kernel dimension κ(n,r_n)/n⁴→[ρ²/2−1/12]_+ for r_n/n²→ρ. To see that the restricted p range suffices, use p just above p₀ for the zero-quotient assertion and rational p increasing to 1−2ρ≤p₀ on the other side. The endpoints follow from the trivial bounds. The elementary reason the constant is 1/√6 is (1−p₀)/2=1/√6. The dimension inequality r(r+1)/2≤n²(n²−1)/12 gives the opposite asymptotic constraint.

## An explicit rounding bound

Take k a multiple of six, k≥18. Put s₀=3p₀k and choose the smallest even integer s≥s₀+1, so s≤s₀+3<3k/4. Use all slots of dimension k, slot 4 split into equal thirds and each S_i of dimension s. The common desired local rank is d=sk/3, an integer. In one sector split U_i/S_i into two equal blocks (k−s)/2. In each of the other two slots use a subspace of dimension h=⌈k−s/3⌉. The specialized two pair spaces of this triangle initially use h(k−s)/2 dimensions each. The remaining pair projects onto a quotient of dimension k(k−h) in each block. Both numbers are ≤d. The bound for k(k−h) follows directly from the ceiling. For the other bound it suffices, since h≤k−s/3+1, that

    k²−2ks+s²/3 + k−s ≤ 0.

The first three terms vanish at s=s₀, and their difference from that value is (s−s₀)(−2k+(s+s₀)/3)≤−4k/3. Thus the inequality holds. Enlarge either specialized pair space to dimension d, which fits since s<3k/4, and choose the last pair generically to project onto both quotient spaces. This gives zero quotient in every sector. The same dense-open intersection lifts the independent triangle choices into a simultaneous original tuple. Thus an entire four-slot space is spanned at local rank d with

    d/k² ≤ p₀+1/k.

For n≥324 choose k=6⌈√n/6⌉, b=⌊n/k⌋ and use b groups of size k. Put all within-group quadrics and all quadrics involving an extra coordinate outside those bk variables into J. For every pair of distinct groups include a general d-plane of its cross-group quadrics. All quartics with a group repeated already lie in the ideal; every four distinct groups are covered by their six cross-group spaces on a common dense open. The normal-Hessian dimension at this witness is

    r_b=(k²−d)binom(b,2).

Write n'=bk≥n−k. Then (n')²−n'k≥n²−3nk, and k≤√n+6≤4√n/3. Consequently

    r_b ≥ (1−p₀−1/k)(n²−3nk)/2
        ≥ n²/√6 − (3nk+n²/k)/2
        ≥ n²/√6 − (5/2)n^{3/2}.

In particular the stated rounded estimate with constant 3 holds, and one may use 5/2 directly or the exact integer formula r_b. Enlarging J only helps. This establishes the quantitative bound without a large finite-field rank certificate.

The external four-slot theorem in gauss-shearer.md remains an independent derivation of the qualitative limit. Its exact special case was the motivation for the elementary two-stage split here; the proof above uses only dimension, maximal-rank minors, and finite intersections of dense opens in products of real Grassmannians.
