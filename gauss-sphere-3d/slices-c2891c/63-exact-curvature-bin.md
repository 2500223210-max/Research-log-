# One curvature coordinate after inversion

This refines the first-point spacing step of [the rectangular curvature calculation](62-rectangular-curvature.md). Retain its hypotheses, including RH, compact dyads and smooth cutoffs. Write N=HTC, L=max(T,C), and let Δ be the relative tolerance. The inverse expansion from [the inverse-graph calculation](41-inverse-spacing.md) gives z₁=αz₂+A/z₂+O(L⁴/H³+HΔ), where α=(t₁/t₂)^(1/2)(c₁/c₂)^(2/3), B=25t²/36+5c²/8, A=(2α/3)(B₁/α²−B₂). All variables are positive on fixed-ratio dyads.

## Selecting the bins

Set w=B/(t c^(4/3)). Split its log into intervals of width 1/P. Its range has bounded length, so Cauchy before the double large sieve costs O(P) in the squared estimate. Within each bin B₁/α²=B₂w₁/w₂, hence |A|/H ≪ D=L²/(HP). All same-bin pairs may be aggregated by the enlarged constraint |log(w₁/w₂)|≪1/P.

Put ξ=max(Δ,L⁴/H⁴,L^(2/3)/(P^(1/3)H²)), W=Hξ. Use 1≤P≤min(T,C,1/(HΔ),H³/L⁴,H^(3/2)/L). These ensure PW≤1. Bounded constant factors in this inequality only change constants below. W≥1/H since P≤L. If W is bounded below, elementary interval counting in z₁ gives ≪(1+W)H(TC)²/P, using the w count proved below.

## Spacing in the rational frequencies

Let x=t^(1/2)c^(2/3), so that α=x₁/x₂. For m,k comparable to K, count pairs satisfying |log(x₁k/(x₂m))|≪η and |log(w₁/w₂)|≪1/P. The count, up to R^ε, is at most

    TCK + K(TC)²η + (TCK)²η/P.                              (1)

For 0<η≤1 majorize both interval indicators by dilated squared sinc functions, with suitably small frequency cutoffs so each is positive bounded below across its required interval. Their Fourier transforms are triangular, nonnegative, and bounded by O(η) and O(1/P). Majorize m,k using the same smooth nonnegative bump. The integral bound becomes (η/P) times the integral of |D_K(u)S(u,v)|² over |u|≪1/η, |v|≪P. Here D_K is the smooth sum of k^(iu), and S sums x^(iu)w^(iv) over (t,c). RH and smooth Mellin inversion give |D_K(u)|²≪R^ε[K+K²(1+|u|)^(-A)] for every fixed A throughout these polynomial ranges. Move the zeta contour to 1/2+ε and retain its pole.

For fixed v, the u integral of |S|² is ≪R^ε[TC/η+(TC)²]. Indeed, reduced t ratios with denominator ∼J have spacing ≫J⁻² and multiplicity O(T/J), and reduced c ratios with denominator ∼Q have the corresponding bounds Q⁻² and O(C/Q). Raising bounded ratios to fixed nonzero powers preserves spacing. The two counting orders give at most (TC/JQ)min(J²(1+ηQ²),Q²(1+ηJ²))≪TC+(TC)²η per dyad. Enlarging η over dyadic scales in a Gaussian majorant for the u integral proves the assertion even for arbitrary unit-modulus coefficients. Integration over v gives the first two terms of (1).

For fixed u, the v integral of |S|² is ≪(TC)². Indeed each target w has ≪TC/P partners at relative tolerance 1/P. Put b=(25t²/36)/B. The log derivatives of w along t,c are respectively 2b−1 and 2/3−2b, whose sum is −1/3. On the region where the first has modulus at least 1/6, for each c its monotonicity divides a t slice into at most two intervals, contributing O(1+T/P). On the complement use the second derivative in the sense of the first derivative along log c, of magnitude at least 1/6 and monotone along each c slice, contributing O(1+C/P) for fixed t. P≤min(T,C) handles endpoints. Larger tolerances multiply this count by at most the enlargement factor via covering. A Gaussian integral majorant in v now proves the bound uniformly in u. Integrating the pole's (1+|u|)^(-A) yields the last term in (1), even for K<P. If η exceeds a fixed constant, direct counting gives the last term for comparable m,k. For the Poisson application one can truncate nonnegligible η to a constant up to R^ε since α is bounded and |A|/H²≪1.

## Passing the dyads through the bound

Use the smoothed periodic majorant for z₁ in the inverse expansion, as in [the inverse-graph calculation](41-inverse-spacing.md). The constant Fourier term is ≪WH(TC)²/P by the w count. On each nonzero |k|∼K≤R^ε/W and curvature stratum |A|/H∼D′≤O(D), the Poisson integral in z₂ costs O(H/√(1+KD′)) by the second derivative bound and the trivial bound. Group KD′≤1 into a single stratum. Its nonnegligible m satisfy |α−m/k|≪η=R^ε(1+KD′)/(KH); the smooth tails outside are negligible by repeated integration by parts. Actual m are comparable with k once the tail enlargement is implemented about the derivative range kα+O(kD′/H), since D′/H≪1 on the supported small shifts. For bounded frequencies spurious noncomparable m, including zero, are negligible by integration by parts directly when their distance from this range is ≫k. Retaining only enlarged positive counting conditions allows applying (1) without smooth cutoffs on A.

Multiply (1) by WH/√(1+KD′). The three terms up to R^ε are

    WH TC K/√(1+KD′),     W(TC)²√(1+KD′),
    W(TC)²(K/P)√(1+KD′).

Each increases with K. At the upper endpoint 1/W (allow R^ε factors) the first is ≤N, and only at that endpoint is the second absorbed by the third using PW≤1. This proves the same bound on every small K dyad without imposing P≤K individually. Summing logarithmically many dyads and strata gives

    Σ_bins near pairs ≪ R^ε [N+(TC)²/P · (HW+1+√(D/W))].

Our W satisfies √(D/W)≤HW and HW≥1. After multiplying by the outer Cauchy factor P and dividing by N², the effective spacing is ≪R^ε(P/N+ξ).

## Optimizing

Clip P₀=(L^(2/3)TC/H)^(3/4) to the above admissible interval. The resulting normalized bound is controlled by the sum of 1/N, Δ and the following six terms:

    L⁴/H⁴,  L/H^(5/2),  L²/H³,  L^(1/2)/(H^(7/4)(TC)^(1/4)),
    L^(2/3)/(H²T^(1/3)),  L^(2/3)/(H²C^(1/3)).

The cap 1/(HΔ) contributes at most Δ+L/H^(5/2) by weighted AM–GM. The caps H³/L⁴ and H^(3/2)/L yield the third and second terms. If P₀<1 the diagonal covers the curvature floor. If a cap is below 1, use the unpartitioned inverse estimate: HΔ>1 or L⁴/H³>1 implies Δ or the quartic floor dominates L^(2/3)/H² using L≤H. The remaining cap H^(3/2)/L is always at least one.

With these six floors inserted in the signed dyad conditions of [the rectangular curvature calculation](62-rectangular-curvature.md), [the standalone certificate](verify-629-1016.py) proves rational polygon coverage at ρ=121/508. The contact (175/254,27/254) activates the elementary first rule, this spacing rule and the dual-index first-correction rule. The squared-radius exponent is 629/1016. This certificate verifies the parameter bookkeeping conditional on the analytic estimates specified here and in its companion notes.
