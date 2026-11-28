# Ordinary Poisson in the Wiener frequency and a divisor estimate at real radius

Fix real R≥2, 1≤A≤R, 1≤D≪A, H₀=R/A and U=A/D. For one sign of the nonzero integer shift d₁ consider the pointwise smooth packet

    P(R;A,D)=A^{-1} Σ_{a,|d₁|∼D} w(a/A,d₁/D)
                     b(a²+d₁)e(R√(a²+d₁)),
    b(n)=r₃(n)/(2π√n),    a²+d₁∼A².

The smooth weight has fixed positive compact support on its radial coordinate and bounded derivatives of each required order. Under Dirichlet GRH one has, uniformly in real R,

    |P(R;A,D)| ≪ε R^ε H₀^{1/4}(1+H₀/U²)^{1/4}.

In particular the cost is R^ε H₀^{1/4} for U≥√H₀, and R^ε√(H₀/U) for 1≲U≤√H₀. For H₀ bounded this is the critical bound. For growing H₀ the displayed result alone still has a power cost.

Let P≥1 also denote a dyadic **denominator parameter** in the following proof, distinct from the packet on the left above. By the singular-series dyadic decomposition and the first two Poisson steps in [the signed-offset transfer](65-real-radius-signed-offsets.md) and [the denominator reciprocity formula](22-arithmetic-block-reciprocity.md) the P-block has the form, up to fixed constants and fixed parity restrictions,

    Σ_{c∼P, m∼H₀P, (c,m)=1} G(c;m)/(cm) ·
       (1/U) Σ_{h∈Z} e(c(R+h)²/m)
              W(c/P,m/(H₀P),(R+h)/R,h/U).

The mixed rescaled derivatives of W, including derivatives in its third variable, are Schwartz in its last variable. A smooth original conductor factor is allowed, since the scalar Poisson calculation preserves its rescaled symbol bounds. Alternatively use singular-series coefficient truncation smoothly at a sufficiently large fixed power of R under Dirichlet GRH. Only polynomial P are needed. With A_q(n)=q^{-3}Σ_b^*G(b;q)^3 e_q(−bn), in the scalar n-Poisson step the stationary coordinate is k+b/q and its numerator is kq+b; it is congruent to b, giving the displayed Gauss sum after the two parity transformations.

For a prescribed final ε choose δ>0 arbitrarily small in terms of ε. If min(A,F)≤R^δ, with F=R/U=RD/A, then D≪min(A,F)≤R^δ. The original arithmetic packet is O(R^{δ+ε'}) by the divisor bound for b. If an estimate on individual P blocks is desired in this case, the direct GRH smooth coefficient estimate gives O(R^{δ+ε'}/√P). Hence assume henceforth A,F≥R^δ. In the first Wiener transfer the discarded portion |h|>R/2 costs O_J(A R^ε F^{-J}) **before** opening the coefficients: the normalized ℓ¹ tail of h/U is O_J(F^{-J}), while the absolute n-sum with the radial 1/A is O(A R^ε). An individually truncated denominator dyad has polynomial coefficients and the order can be increased further. Insert a smooth cutoff equal to one for |h|≤R/3 and zero beyond R/2. Its derivatives in h/U cost powers of U/R=1/F. Thus |R+h| is comparable to R everywhere in the following calculation.

Here the h sum is transformed by ordinary Poisson with the complete quadratic polynomial in its real phase. In particular one does not replace it by a quadratic Gauss sum of modulus m. After scaling h=Uz the integral at dual integer k, apart from a unit factor, is

    I(k;c,m)=∫ W̃(z)
       e( (cU²/m) z² + U(2cR/m−k)z ) dz,

where W̃(z) equals the preceding symbol evaluated at (R+Uz)/R,z with the smooth cutoff. Its Schwartz seminorms are uniform in c,m. Put T=U²/H₀, so the quadratic coefficient is comparable to T. The integral second derivative test (or trivial integration for T<1), with partial summation for the uniformly bounded amplitude and its first derivative in L¹, gives

    |I(k;c,m)| ≪ (1+T)^{-1/2}.

For a small κ∈(0,δ/4) also insert |z|≤2R^κ, with a fixed rescaled smooth cutoff identically one for |z|≤R^κ. This can be done on the original discrete h sum before ordinary Poisson and costs O_J(R^{-J}) after the polynomially long c,m sums, by the Schwartz decay. For

    |U(2cR/m−k)| > C R^{2κ}(1+T)

the linear derivative dominates the quadratic derivative on this support. Repeated integration by parts gives O_N((1+|U(2cR/m−k)|)^{-N}), summable along the frequency grid of step U≳1. Increase N to absorb all polynomial numbers of c,m. Consequently the retained integer k satisfy

    |2cR−km| ≪ R^{2κ} [H₀P/U+PU].

The possibility k=0 is excluded *by an integral estimate*, not by applying a divisor bound to zero. On all the positive-radius support |h|<R/2 its derivative has magnitude ≍ AU in the z variable; the ratio of its second derivative to this scale is O(U/R)=O(F^{-1}), and higher derivatives vanish. Integration by parts gives O_N((AU)^{-N}), uniformly, which is negligible since A≥R^δ. This also treats the tail if R happens to be integral or exceptionally close to an integer. For bounded R all claims follow by adjustment of constants.

For a fixed c let n_c be the nearest integer to 2cR. For each remaining pair (m,k) set r=n_c−km. The number of possible integers r is
     
    ≪ R^{2κ}(H₀P/U+PU),

since PU is bounded below by a positive constant. For fixed r one must have m|(n_c−r). The integer n_c−r=km is nonzero and has polynomial size in R, and consequently there are O_ε(R^ε) possible positive m; then k is determined. No Diophantine hypothesis on the real radius and no restriction on common factors of r with c are used. Dropping the original parity and coprimality restrictions in this nonnegative count is harmless. Since |G(c;m)/(cm)|≪1/(P√(H₀P)), and there are O(P) possible c, the block costs

    ≪ R^{O(κ)+ε} (H₀P/U+PU) (1+T)^{-1/2}/√(H₀P)
     ≪ R^{O(κ)+ε} √P (1+H₀/U²)^{1/2}.

Together with the uniform GRH denominator-block bound R^ε√(H₀/P) of the cited reciprocity note, averaging the two exponents (geometric mean of the two positive upper bounds) gives exactly the claimed expression, independently of P. Summing the logarithmically many dyads and taking δ,κ,ε' small in terms of the originally prescribed ε finishes the proof. In particular nothing degenerates at H₀≈1, even when the relevant denominator or reciprocal-modulus dyad starts at one.

The pointwise setting is essential: the only sum over shifted radii R+h used here is the exact frequency identity for the original signed offset weight. No averaging over the prescribed R occurs.
