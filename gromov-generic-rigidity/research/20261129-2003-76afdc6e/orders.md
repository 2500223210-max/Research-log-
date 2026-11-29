# Effective order of the two nonlinear tests

This calculation elaborates the unverified proofs transverse.md (e377032ee15a196fe960475e7887374f4b96d163) and same-span.md (6eba088ea15f67fa84565c57d75c574d18686932). Same assumptions, no additional external theorem. It bounds the order of a sufficient jet locus; the proof does not identify the least possible order.

Put r=q−n>0, e=2r, b(j)=binom(n+j−1,n−1) and C(j)=binom(n+j,n), with both functions zero for j<0. The two-endpoint transverse excess bound after Q rows is

    r b(2) + r [ C(Q+2)−C(2)−C(Q+2−e)+C(2−e) ] − C(Q−e).

The equality follows by summing b(j) over homogeneous degrees. The constant-rank-deficient estimate in transverse.md is no greater, since its negative summand is −b(j) in place of −b(j−e). Any Q≥1 for which the display is negative suffices for both. One exists because the difference of the two terms of degree n in the square brackets has degree at most n−1, whereas C(Q−e) has leading coefficient 1/n!.

For the invertible same-span branch set m=max(2,n−1). The number t of free lower-state coordinates before the determining symbol becomes injective is bounded by

    t = [r(r+1)/2] C(m−1) + n r² C(m−2).

The first summand counts the symmetric normal metric through order m−1 and the second the endomorphism-valued normal one-form through m−2. At level m+t the normalized immersion degree is m+t+2. Thus

    K=max(Q+2, m+t+2)

is a sufficient uniform immersion-jet order. The full raw second-derivative frame for global patching needs only order two. Strong openness of compact-patch stratified transversality is obtained with control through K+1.

**Example.** For n=3, q=5, p=6 one has r=2, e=4 and b(j)=(j+2)(j+1)/2 for j≥0. At Q=33 the cost r Σ[b(j+2)−b(j+2−e)] equals 4884 and the added-symbol saving Σ b(j−e) equals 4960. The allowed initial partner Hessian has dimension 12, so the excess is at most 12+4884−4960=−64. For constant deficient rank, Σ b(j)=7139, also sufficient. Here m=2 and t=3·4+12·1=24. The normal-metric calculation needs graph order 28, the transverse calculation needs 35, and K=35 suffices in the proposed proof. The number 64 bounds codimension relative to the low-order symbol-good region only. No assumption requires the 35-jet condition to hold at every point of a generic fixed-domain map.
