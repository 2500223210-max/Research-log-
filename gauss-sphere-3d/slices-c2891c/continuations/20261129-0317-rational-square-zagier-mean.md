# The deterministic signed Zagier wave on every rational square-radius orbit

Let s=σ+iγ with fixed σ>1/2, and suppose Dirichlet GRH. Use g(u)=f̂(−u) smooth, supported on a fixed compact subinterval of (0,∞), and H≥2. Let τ=p/v be rational in lowest terms (v=1 includes integer shifts). For integers k>0 let L_D(s) denote the generalized Zagier coefficient and put
     
    J_k(s)=[L_{−4k}(s)−2^{1−s}L_{−k}(s)]/(1−2^{−s}).

This is the actual conductor Fricke Dirichlet row, with ζ(2s) restored as in the [physical conductor calculation](20261129-0300-true-conductor-fricke-row.md). Define the mean of the wave on real square centers by

    M_τ(H;s)=lim_{X→∞} X^{-1} Σ_{X<n≤2X} Σ_{k>0} f((k−(n+τ)²)/H) J_k(s).

In taking this limit H,v,s are fixed. For any J≥1, as H→∞,

    M_τ(H;s)= −i·2^{s−1} ζ(2s) [L(s,χ₄)/L(1+s,χ₄)]
                 H^{1−s} [∫₀^∞ u^{s−1}g(u)du] R_v(s)
                 + O_{s,f,v,J}(H^{−J}).                                (1)

Write v=2^e v₀ with v₀ odd. Its local multiplier is independent of the numerator p:
     
    R_v(s)=c_e(s) ∏_{l^a||v₀} z_l^{2a−1}(z_l−1/l)/(1−z_l/l),
    z_l=χ₄(l)l^{-s},  c₀=1,  c_e=−2^{−(2e−1)s} for e≥1.

For the opposite directional support replace g by f̂(u) and change the sign of i without conjugating s. Thus a symmetric test with identical two directions has cancellation of this leading imaginary arithmetic coefficient. An imaginary antisymmetric pair of Fourier windows, as in the leading part of the endpoint denominator, adds the two main terms. These are orbit means; they give no pointwise bound on the remaining wave. The reference [directional wave variance](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/parallel-bb794c/zagier-wave-variance.md) averages over linear integer centers instead of these quadratic centers.

### Passing to complete quadratic orbit averages

The one-Gauss expansion of J_k/ζ(2s) is Σ_q q^{-1−s} w_s(q) Σ_{a(q)}^*G(a;q)e_q(ak), with weights 1 at odd q and −2^s at q divisible by 4; the remaining q have G=0. The weight ratio is kept fixed at the chosen s when the q-series is temporarily smoothed by η(q/Y), with fixed compact η equal to 1 near zero. Under Dirichlet GRH the approximation error on k∼X² is O_{s,ε}(X^ε Y^{-b}) for b=(σ−1/2)/2 (or any smaller positive b). This is the ordinary coefficient Mellin shift: at s+z on the new line the two separately localized parity series are fixed bounded combinations of L_{−4k}(s+z),L_{−k}(s+z) divided by ζ(2s+2z), with finite factors at 2; GRH and fundamental-discriminant factorization bound them by (X(1+|Im z|))^ε. For fixed H, terms with k outside [X²/3,6X²] have rapidly decreasing total even with a fixed polynomial coefficient loss; this also permits extending the truncated k sum to all integers.

Poisson in k gives for every n the absolute-frequency expansion HΣ_{a,q>0,(a,q)=1}q^{-1−s}w_s(q)G(a;q)g(Ha/q)e(a(n+τ)²/q)η(q/Y). With v fixed, the phase as a function of n has period vq. Its average on n∈(X,2X] differs from the average over vq by O(vq/X), uniformly in a. Even the trivial bounds for all finite coefficients show a total error O_{s,H,v}(Y^4/X) when Y≥2 and σ>1/2. Take Y=X^{1/8}, then ε small compared to b. This proves the limiting calculation after evaluation of the smoothed mean and removal of η below.

### Parity and the fixed-denominator residue

Write
     
    F(a,q)=G(a;q)(vq)^{-1}Σ_{j mod vq}e(a(j+p/v)²/q),   (a,q)=1.

Shifting j by q shows that F is zero unless v|2a. When this holds put l=2ap/v. The inner factor becomes e(ap²/(v²q))G(a,l;q)/q. For odd q, the product of the two complete Gauss factors gives χ₄(q)e(a p² q̄/v²); here the inverse is taken modulo the reduced denominator v²/(a,v²), to which q is coprime. Indeed completing the square and adding the archimedean fraction is precisely ordinary additive reciprocity modulo 4a. For 4|q the linear Gauss factor vanishes unless l is even, i.e. v|a. In the latter case the result is 2iχ₄(a)e(a p² q̄/v²), with the same reduced-denominator convention. The test checked all these finite identities and their densities in 6,292 examples with v≤8, a≤13, q≤32; the worst complex roundoff was 3.1×10⁻¹⁵.

If v is odd, v|a is necessary. The odd-q part has zero principal q mean, since the inverse phase is then supported at odd modulus and the independent χ₄(q) has mean zero. The 4|q part requires odd a and has q-density (before the true −2^s weight)

    (i/2) χ₄(a) [φ(a)/a] c_v(a/v)/φ(v),

where c_v is the Ramanujan sum. In fact the density of 4|q,(q,a)=1 is φ(a)/(4a), and q̄ is uniform in the units modulo v.

If v=2^e v₀ with e≥1, the four-divisible contribution is absent: v|a would force even a. For the odd-modulus branch put a=(v/2)k. The phase is e(k p² q̄/(2v)). Conditional on coprimality the average on the 2^{e+1} part is zero unless v₂(k)=e−1, by the Gauss sum of the induced character χ₄. Writing k=2^{e−1}k₀ with k₀ odd, the normalized 2-part Gauss sum is iχ₄(k₀v₀), and the odd part is c_{v₀}(k₀)/φ(v₀). Thus a=2^{2e−2} u, u=v₀k₀ odd, and the unconditioned q-density is the preceding odd-v₀ expression with u in place of a. This includes v=2 without any convention for a unit modulo 1 beyond its ordinary value 1.

### Smooth q summation and Euler product

For each a the zero q mode contributes its arithmetic density times (Ha)^{-s}∫g(u)u^{s−1}η(Ha/(uY))du. Opening the primes of (q,a)=1 not already contained in the fixed modulus 4v² by Möbius gives q=d r, d|a. Every nonzero remaining Fourier mode can be summed to arbitrary order in the scale Ha/(d·4v²), since g is compactly supported, and the rescaled derivatives of η on the q support are uniform in Y. For each d this costs O_{s,f,v,K}((Ha)^{-σ}d^{-1}(Ha/d)^{-K}). Summing d|a and a uses Σ_{d,m}d^{-1−σ}m^{-σ−K}<∞. Restoring H gives O_{s,f,v,J}(H^{-J}) for any J. Dominated convergence removes η from this error. This also treats the odd q branch with zero principal contribution.

The a series for v₀=1 is Σ_{a odd}χ₄(a)φ(a)/a^{s+1}=L(s,χ₄)/L(s+1,χ₄). It converges in σ>0: Σ_{a≤x}χ₄(a)φ(a)/a=O(log(2x)) by expansion of φ(a)/a and bounded character partial sums. Fixed v₀ restricts the a-series, apart from a constant and finitely many Euler factors, by v₀|a and c_{v₀}(a/v₀); the same partial summation convergence holds, either via fixed divisor expansion or the local series below. Smooth η(Ha/(uY)) therefore gives the ordinary limit uniformly for u on the compact support.

At l^b||v₀ the local a exponent j begins at b. The Ramanujan sum divided by φ(l^b) is zero for j<2b−1, is −1/(l−1) at j=2b−1, and is 1 thereafter. The local sum is z_l^{2b−1}(z_l−1/l)/(1−z_l); its unrestricted local factor is (1−z_l/l)/(1−z_l). This gives the displayed product. The substitution a=2^{2e−2}u in the even-v case costs 2^{−(2e−2)s}, while the true −2^s parity multiplier occurs only for odd v. Their ratio is c_e(s). This proves (1).

At s=1 any split prime l≡1 mod4 dividing v annihilates the main term, whereas a nonsplit prime contributes 2l^{-2b}/(1+l^{-2}); c_e(1)=−2·4^{-e} for e≥1. These are exactly the known rational-radius square-bias local ratios. At general s a split prime need not annihilate the coefficient, so such cancellation at s=1 cannot be extended to the entire vertical contour. At fixed H the relation is a statement about the limiting square-center mean, not about any single center or a joint short-window asymptotic.
