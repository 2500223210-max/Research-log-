# All-scale signed offset estimate at real radii

Use the packet and two exact Gauss branches in [the real-radius double-completion argument](65-real-radius-signed-offsets.md). Set H=R/A and U=A/D with 1≤A≤R, 1≤D≲A. All smooth weights have the bounded seminorms used there. The dyadic rational modulus is P.

## Zero and low modes

The second estimate holds uniformly for 1≤A≤R. First remove D≤R^δ by the trivial estimate as before. Then A≫R^δ and AU≫R^δ. Use a smaller tail exponent, for instance δ/4, so |t|/(cR)≪1/R+R^{δ/4}/(AU)=o(1) for all retained t. Thus F≈A|t+2cτ|/P continues to hold for all nonzero displacements with no lower bound on F. The t with |t+2cτ|≤1 have total O(1).

At b=0 one may invert d mod 4c in the odd case. The character χ₋₄(d) is invariant under inversion. Expand it into additive characters modulo 4 after inverting, so the Fourier coefficient is bounded by a constant times the largest normalized Ramanujan sum at t²+jc modulo 4c. This is ≪gcd(t²,c)/c. The even case directly gives the same bound, using v² with t=2v and c odd. Integration in d adds (1+F)⁻ᴷ by parts. For every interval I of length Z one has

    Σ_{t∈I} gcd(t²,c)/c ≤ τ(c) [1 + Z w(c)/c],

where w(c) is the largest integer with w(c)²|c. Indeed expand the gcd over l|c and observe that l|t² is equivalent to t being a multiple of s(l)=∏_{p^e||l}p^{ceil(e/2)}. Then l/s(l)≤w(c), and Σ_{l|c}l≤τ(c)c. This interval estimate is uniform in its center. Dyadically sum the archimedean decay centered at −2cτ with width P/A; the total zero mode per fixed c is Oε(R^ε[1+(P/A)w(c)/c]). Since Σ_{c≈P}w(c)≪P log(2P) by writing c=mk² with m squarefree, the normalized c sum gives Oε(R^ε).

For b≠0 and F≥1 the stationary reasoning is unchanged; the nonstationary tail is bounded by P⁻¹/² times the sum of B(1+F+HB)⁻² over dyadic B≥1, via the gcd sum over b. This is ≪P⁻¹/²/H, fitting the previous per-t bound. When F<1 and H|b|≫1 the same sum is ≪P⁻¹/² H⁻². Any modes H|b|≲1 satisfy the same bound with enlarged absolute constants since H≥1; use the trivial integral estimate. There are O(1+P/A) values of t with F<1. Since P≤H and A≥1 this contribution is O(1) after the normalized c sum. All remaining t have the previous bound, giving 1+√(RH)/U^{3/2} uniformly. The range A<√R added here does not enlarge the critical strip at polynomial D: the condition D≤A^{4/3}/R^{2/3} there forces D≤1.

## Balancing the two pointwise block bounds

For P≤H the proof above, before replacing P by H, gives

    |block(P)| ≪ε R^ε [1+√(RP) U^(−3/2)].

The GRH bound for the same block is ≪ε R^ε √(H/P), at every P. For positive b,x, min(1+x,b)≤1+min(x,b)≤1+√(xb). Thus at P≤H both estimates together give

    |block(P)| ≪ε R^ε [1+(RH)^(1/4)U^(−3/4)].

The right side also covers P>H by the GRH bound alone. Polynomially many dyadic scales here means O(log R) scales, since the denominator itself is polynomially bounded after smooth dyadic truncation by the GRH estimate; this count is absorbed by enlarging ε arbitrarily little. Finally (RH)^(1/4)=R^(1/2)A^(−1/4), U^(−3/4)=(D/A)^(3/4). The original packet consequently satisfies

    |packet(A,D;R)| ≪ε R^ε [1+R^(1/2)A^(−1/4)(D/A)^(3/4)].

If D≤R^δ, both signs of the offset are bounded directly by absolute summation, O(D R^{o(1)}), using the divisor bound on b(n) and O(A) positive a in the fixed dyad. This handles A≲R^δ as well because D≪A (constants can be absorbed by an arbitrarily small enlargement of δ). Otherwise use |t+2cτ|≤(HP/U)R^{δ/4} as above; the comparison B/d≈F is an absolute-value statement, uniform in the sign of t+2cτ, and the second-derivative and nonstationary estimates apply on both signs. The final exponent ε is arbitrary because the tail exponent and δ may be chosen sufficiently small relative to it.

The independent [finite Gauss-sum check](experiments/check_real_gauss_offsets.py) verifies the exact phases in the two parity branches in 17,955 cases at three rational displacements, with maximum complex residual below $4\times10^{-15}$. It checks the identities, independently of the asymptotic estimates.
