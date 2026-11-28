# Fixed-numerator Farey cells on the critical denominator scale

This is a local reduction for the sharp ordinary generating function. It does not sum the full Farey dissection. Put e(t)=exp(2πit), θ(z)=∑_{m∈ℤ}e(m²z), y=1/(2πN), Q=⌊√N⌋, with integer N≥2. The ball count, including zero, is exactly

    exp(1) ∫_{−1/2}^{1/2} θ(α+iy)^3 [1−e(α+iy)]^{-1} e(−Nα) dα.

This is coefficient extraction. For Farey fractions a/q of order Q, take the disjoint cells between the mediants with their left and right neighbors. Fix a positive integer a and 0<c<1. The total integral over the cells with this numerator and cQ≤q≤Q is O_{a,c}(√N). Reflection gives the negative numerator case. Big-O constants below may depend on a,c.

**Proof.** For large N all these fractions are interior. For order-Q Farey neighbors b/r, one has ar=bq±1 and Q−q<r≤Q. Thus b is bounded in terms of a,c. After splitting q into its residue classes modulo a and a bounded number of intervals where the linear inequalities for b hold, the two neighbor denominators are affine functions r_±(q)=(b_±q±1)/a. On each such piece write α=a/q+u/N, where u ranges between −N/[q(q+r_−)] and +N/[q(q+r_+)]. Both endpoints are bounded and have derivatives O(1/Q). Affinely parametrizing this interval by v∈[0,1] gives u(q,v), ∂_v u=O(1), and ∂_q u, ∂_q∂_v u=O(1/Q).

Jacobi inversion is θ(z)=(-2iz)^{-1/2}∑_{m∈ℤ}e(−m²/(4z)). Put z=a/q+(u+i/(2π))/N. Uniformly, |z|≍Q^{-1}, Im(−1/z)≍1, and 1/z−q/a=O(1) has q-derivative O(1/Q). The last assertion follows by writing 1/z−q/a=−q²(u+i/(2π))/(a²N[1+q(u+i/(2π))/(aN)]).

After inversion and cubing, the cell sum over each progression and piece is an integral over v of sums over m∈ℤ³ and q, with q-phase

    f(q)=−Na/q−|m|²q/(4a).

The amplitude B_m(q,v) comprises N^{-1}(∂_v u)(−2iz)^{-3/2}[1−e(z)]^{-1} e(−u) e(−|m|²(1/z−q/a)/4). It satisfies

    |B_m|+Q |∂_q B_m| ≪ Q^{1/2}(1+|m|²) exp(−κ |m|²)

for some κ>0. In particular it can be removed by partial summation. Since |f''(q)|=2Na/q³≍1/Q, the van der Corput second-derivative bound on each fixed-step progression (including every initial subinterval) is O(√Q). The weighted sum is therefore O(Q(1+|m|²)exp(−κ|m|²)). Summing over m and integrating v proves the result.

The width of each cell is comparable to N^{-1}. Taking absolute values over q in this argument only yields O(Q^{3/2})=O(N^{3/4}). The local gain is in the denominator sum. The proof does not give the conjectured global bound because a ranges up to order Q, and the Gaussian gain in the inverted theta sum weakens with a.

## Large numerators near a fixed rational

Fix a reduced rational h/d strictly between zero and one, an integer k≠0, and c>0. Work on the periodic interval [0,1]. The total integral over all order-Q cells p/q with cQ≤q≤Q and dp−hq=k is O_{h,d,k,c}(1). In particular this covers numerators p of order Q. A direct absolute sum over the cells would only give O(Q^{1/2}).

Indeed set w=z−h/d=k/(dq)+(u+i/(2π))/N. The fraction condition is periodic in q modulo d|k|: one needs d∣hq+k and gcd((hq+k)/d,q)=1; any prime common divisor divides k. The neighboring fractions p'/r have ℓ=dp'−hr satisfying kr=ℓq±d, with ℓ bounded. The requirements that r=(ℓq±d)/k and p'=(hr+ℓ)/d be integral are fixed congruences modulo d|k|. The inequalities Q−q<r≤Q split the permitted progressions into boundedly many intervals as before. The same smoothness for u follows.

Poisson summation in each residue class mod d gives

    θ(h/d+w)=[d√(−2iw)]^{-1} ∑_{m∈ℤ} G(h,m;d) e(−m²/(4d²w)),
    G(h,m;d)=∑_{v mod d}e((hv²+mv)/d).

Here |w|≍1/Q, Im(−1/w)≍1, and 1/w−dq/k is bounded with q-derivative O(1/Q). The q-phase after cubing is −Nk/(dq)−|m|²q/(4dk), apart from a constant. Its second derivative has size comparable to 1/Q. Since |1−e(h/d+w)|≍1, the amplitude and its scaled derivative Q∂_q now have size O(Q^{-1/2}(1+|m|²)exp(−κ|m|²)). Partial summation with the same O(√Q) bound gives O(1) after integrating and summing. Constants depend on the fixed rational and determinant.

## A power-growing family controlled at the conjectural scale

For k=±1, the dependence on the cusp can be kept uniform. For each reduced 0<h/d<1, 2≤d≤D≤cQ/2, the cell sum is

    O_c(√d/min(h,d−h)).

Fix a sign k. The union of these cells over all h,d therefore contributes O_c(D^{3/2}log(2D)), and the same estimate holds including both signs when D<cQ/2. In particular one can take D=⌊Q^{2/3}⌋ for all sufficiently large Q and get O_c(√N log(2N)). The associated fractions p/q are precisely the indicated interior-cusp portion with dp≡±1 mod q for some d≤D. The cusps 0/1, 1/1 are separately covered by the fixed-numerator bound, with reflection at the latter. The modular inverse d is unique for each fixed sign since D<q. Opposite signs cannot occur together when 2D<q.

For the proof, q is in a single class modulo d, and (p,q)=1 automatically. The neighbor relations give r=(ℓq±d)/k with |ℓ|≤(Q+d)/(cQ)=O_c(1). The corresponding p' is automatically integral by substituting hq=dp−k. Thus there are O_c(1) intervals on the progression on which both r are affine, with uniformly bounded slopes. The scaled cell endpoints and their derivatives have the bounds from the first proof uniformly in d,h.

Put b=u+i/(2π). Then

    1/(d²w)−q/(dk) = −q² b/[k² N(1+dqb/(kN))].

The denominator in parentheses stays uniformly bounded away from zero: b ranges in a compact subset of the upper half-plane, and the real parameter dq/(kN) in a fixed compact interval. Consequently the displayed remainder is O_c(1) with derivative O_c(1/Q). Also |w|≍_c 1/(dQ), and Im(−1/(d²w))≍_c 1. The complete quadratic Gauss sum satisfies |G|≤√(2d), by squaring and summing the difference variable (at most gcd(2h,d)≤2 solutions survive). When Q is large, |1−e(z)|^{-1}≪_c d/min(h,d−h); its logarithmic derivative in q is O_c(1/Q). This follows because w=O_c(1/(dQ)) and dw/dq=O_c(1/(dQ²)). The amplitude bound including Q times its q derivative is therefore

    O_c(Q^{-1/2} [d/min(h,d−h)] (1+|m|²) exp(−κ_c |m|²)).

The second derivative on the progression, as a function of its integer index, has size comparable to d/Q, and its length is O(Q/d). The second derivative test gives O_c(√(Q/d)), including all incomplete subsums. Partial summation proves the per-cusp estimate. Finally ∑_{h=1}^{d−1} 1/min(h,d−h) ≪ log(2d), which yields the asserted union estimate.

## The bulk angular sector for every critical denominator

Fix 0<η<1/2 and 0<c<1. The contribution of all order-Q Farey cells with cQ≤q≤Q and η≤p/q≤1−η is O_{η,c,ε}(Q^{1+ε}). There is no inverse-numerator restriction.

Write z=p/q+β with β=(u+i/(2π))/N as before, and put r equal to the inverse of p in [1,q−1]. The neighboring denominators are the unique numbers in (Q−q,Q] congruent to ±r modulo q. Therefore as functions of t=r/q their normalized values are piecewise affine with O(1) pieces and bounded slopes, since these ratios are Q/q plus a bounded adjustment. On each such piece u=u(t,v) and ∂_v u, for v∈[0,1], are smooth with uniformly bounded derivatives, by the mediant cell formulas. Poisson modulo q gives exactly

    θ(z)^3 = q^{-3} (−2iβ)^{-3/2} ∑_{m∈ℤ³} e(−|m|²/(4q²β)) ∏_{j=1}³ G(p,m_j;q).

Keep e(−Np/q) intact. After the factor N^{-1}∂_v u from angular integration, factor out Q^{-1/2} and normalize each G by √q. What remains outside the Gauss sums and the additive twist is a function W(s,t) of s=p/q, t=r/q. On η≤s≤1−η and each t-piece, its values and its first derivatives in either variable, including the mixed first derivative, are O_{c,η}((1+|m|)^C exp(−κ_c|m|²)). This follows since N/q²≍1, Im(−1/(q²β))≍1, and the kernel [1−e(s+β)]^{-1} and its derivatives are bounded on this range. Extend by zero outside the permitted rectangles. The normalized discrete Fourier transform of W sampled on (ℤ/qℤ)^2 has ℓ¹ norm bounded by the preceding quantity times O(log²(2q)). Indeed, partial summation in each variable, including endpoint jumps, bounds its normalized coefficients by a constant times [(1+|j|)(1+|l|)]^{-1} in centered frequency representatives. All estimates are uniform in v.

For every additive character arising by this completion one must bound

    ∑*_{p mod q} e_q(Ap+B p^{-1}) ∏_{i=1}³ q^{-1/2} G(p,m_i;q),

where A includes −N. Write q=a b with a the product of all odd primes of exponent exactly one in q. The other factor b is squarefull or twice a squarefull number, and gcd(a,b)=1. Chinese remaindering factors the complete sum. On each prime ℓ∣a use the usual odd-prime Gauss evaluation. Up to constants of modulus 1 and a change in B, the local sum is a Salié sum ∑* χ_ℓ(x)e_ℓ(A'x+B'/x); the cubic quadratic character is χ_ℓ itself. Its absolute value is ≤2√ℓ for all A',B': for nonzero parameters this is the classical Salié evaluation, for one zero it is a Gauss sum, and for both zero it vanishes. The b-factor is O(b) trivially: the complete quadratic Gauss sum for invertible leading coefficient is bounded by √(2b) for every linear coefficient, even for even b. The complete sum is therefore O(2^{ω(a)}√a b).

Partial cost per q, after integration and summation in m, is O_{c,η,ε}(Q^ε √b). The number of squarefull numbers ≤Y is O(√Y) since each has a representation u²v³ with v squarefree; the same bound holds for twice a squarefull number. Hence ∑_{b≤Q}b^{-1/2} over the permitted b is O(log(2Q)) and ∑_{q≤Q}√b(q)≪Qlog(2Q). This proves the claim. It treats, in particular, the range where both q and the smaller signed modular inverse of p are comparable to √N. Uniform treatment when the angular cutoff η tends to zero remains a separate issue.
