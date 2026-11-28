# Two real Fourier transforms for arbitrary shifts of the radius

This is a local critical-shell extension of harmonic-critical-shell.md to R'=J+τ, J nearest integer, |τ|≤1/2. It avoids a Jacobi-group specialization or a growing-level additive twist. Keep the original level-four cusp spectral expansion; all changes take place in its scalar test function. Write q=|d|, κ=sgn d, x=|sqrt(a²+d)−a| and y=q/x=sqrt(a²+d)+a, so x∼X₀=D/A, y∼A and a=(y−κx)/2. Exactly,
     
    e(ηR' sqrt(a²+d)) = e(c₁ x+c₂ y),
    c₁=ηκ(R'−τ/2),     c₂=ητ/2,    η=±1.

The integer Ja has dropped. By the exact Barnes sum in the companion note the spectral exponential is (y/x)^{it} on one branch and its conjugate on the other. All normalized amplitudes outside e(c₁ x+c₂ y) are smooth in the rescaled variables x/X₀,y/A on a fixed compact rectangle. Separate with an auxiliary cutoff and double Fourier inversion or Fourier series; the separated envelopes have arbitrarily rapidly decaying coefficients against every fixed derivative norm. Thus it suffices to treat F₁(x)=W₁(x/X₀)e(c₁x), F₂(y)=W₂(y/A)e(c₂y).

## Exact identity and normalization

For a GL₂ principal-series newform of level 4 with completed gamma factors Γ_R(s−it+δ₁)Γ_R(s+it+δ₂), δ₁,δ₂=0,1 in one of the two orders, let ρ be its ordinary functional-equation root. Write Ĥ(s)=∫₀^∞ H(x)x^s dx/x. Define the one-sided Fourier transforms
     
    C₀ H(v)=2∫₀^∞ H(x) cos(2πvx) dx,
    C₁ H(v)=2∫₀^∞ H(x) sin(2πvx) dx.

On a common strip and then meromorphically,

    (C_δ H)̂(1−s) = Γ_R(1−s+δ)/Γ_R(s+δ) · Ĥ(s).

Indeed the cosine/sine Mellin integrals give 2(2π)^{s−1}Γ(1−s) sin(πs/2) or cos(πs/2), respectively, which equal the displayed ratios by duplication and reflection. In particular no separate i factor occurs with this real sine convention. The dual gamma shifts at arguments 1−s±it match term by term by contragredience. With λ(n) denoting the Hecke coefficients of the original L and λ∨(n) the dual's, the exact functional equation gives

    Σ_q λ(q) ∫ F₁(x)F₂(q/x)(q/x²)^{it} dx/x
     = (ρ/2) Σ_{n≥1} λ∨(n) ∫ (C_{δ₁}F₁)(v)(C_{δ₂}F₂)(n/(4v))
                                                (4v²/n)^{it}dv/v.

Specifically the starting Mellin transform is F̂₁(s−it)F̂₂(s+it). The completed-level factor gives 4^{1/2−s}; change s'=1−s in the dual expansion n^{s−1}. Mellin inversion at argument n/4 leaves the constant 1/2. For the conjugate branch swap the two imaginary shifts. The cusp L-function is entire and the contour change is justified by compact smooth input and absolute convergence of both series on their respective initial lines. For a genuine Eisenstein L-function the ζ poles must additionally be included if this identity is used; they are avoided by estimating the original continuum separately. The signs δ₁,δ₂ depend on parity, which is handled by the two Kuznetsov inversions as before.

## Location, width, and spectral scale of the true dual packet

For every j,J, the Fourier transforms of the separated weights satisfy symbol estimates with amplitudes X₀ and A, respectively, widths X₀^{-1} and A^{-1} and centers |c₁| and |c₂| on v>0. These follow immediately by splitting cos and sin into exponentials; when |c₂|A is small both signs are retained. The first center is comparable to R'. Supposing T₁=R'X₀ is larger than a fixed positive power of R', the first variable v can be restricted to v∼R' with a negligible tail. More precise rapid cutoffs restrict n to within a rapidly decreasing multiple of

    M = R'/A + |τ| A/D

of n_* =4|c₁c₂|=|(R')²−J²|. The additional product of the two frequency widths is 1/D≤1. This follows by expanding n=4v·(n/(4v)) about the two centers and using the Schwartz estimates. At A,D∼R' the interval has bounded width even when its center is order R'. For A∼R', D≥(R')^δ the same argument retains the dependence on M. Each dual coefficient integral has typical absolute size

    (X₀ A/R') W,    W=min(A/D,R'/(1+A|τ|)),

up to a harmless absolute factor when A∼R'. More precisely if A|τ|≲1 use only the first localization; otherwise the second gives v width O(R'/(A|τ|)) because n/(4v) has logarithmic derivative −n/(4v)∼−|τ|. When n_* is not large relative to M or one of the centers lies away from the overlap, sum the tails via the Schwartz bounds. For A∼R' in the stated D-range, n_*≲M implies A|τ|≲1 up to fixed factors (as D≫1); thus this distinction is harmless. Consequently the amplitude per n is O(1/M) and summable in n, with rapid decay outside the interval. Derivatives in the localized v-scale W are bounded. If the second cutoff is narrower, center at v_n=n/(4|c₂|); otherwise center at v_n=|c₁|. Whenever the packet is nonnegligible v_n∼R'. Its spectral carrier is (4v_n²/n)^{it} with a smooth symbol in t/T_eff, T_eff=R'/W comparable to max(R'D/A,1+A|τ|), whose derivatives have arbitrary rapid decay beyond T_eff. This last assertion is simply Fourier integration in log(v/v_n). One may refine the n-window and its tails by dyadic subdivisions, losing (R')^ε; all discarded tails have arbitrary powers against those subdivisions.

Use smooth t-subdyads 1≪S≤(R')^ε T_eff. On each the packet, after extraction of its carrier, is an admissible smooth symbol on scale S with the same O(1/M) size and arbitrary order derivative bounds. Unlike the unshifted single-stationary formula, the true arbitrary-shift packet need not vanish near t=0. The bounded spectral subspace is finite and may be bounded directly with the old Hecke large sieve or with pointwise Hecke coefficient bounds; when n∼R' one must not simply spend n^{2θ} on a normalized term. After external division A∼R' such a finite-mode bound O((R')^{2θ+ε}/A) is harmless.

The harmonic Kuznetsov b-completion from the companion note now applies separately to every n and S. A local multiplier indexed by j changes n to n'=2^{|2j±v₂(n)|} n_odd. The scale γ=sqrt(n'/n) is at most 2^{|j|}, with no n-power loss. The Bessel range is c∼Bγ v_n/S. The completion contributes O_ε((R')^ε(S+γv_n)/M) per supported n, uniformly even when n∼R': the divisor bound in r²−4σn' costs only (R'n')^ε. The exceptional r²=4σn' lie far from ±2γv_n on the normalized alias scale when S grows as a power. For S below a sufficiently small fixed power use the absolute spectral family large sieve in place of this tail argument. Its normalized pre-A contribution is bounded by O((R')^ε S(S²+sqrt n)^{1/2}), or by the weaker O((R')^ε S² n^θ); both are ≤R' by a power in this range. With n≤(R')^{1+ε}, the harmonic prefix length P=(R')^C (e.g. C=4) makes the Cauchy tail O((R')^ε R') even in the intermediate S range, by the same estimate ∑ν|U−prefix|²≪S^{2+ε}/P^{1−ε}. Take S≥(R')^δ when invoking the earlier proof with P≤S^{O(1)}. Summing n and local multipliers O(2^{−|j|}) through |j|≪log R', and dividing by A, bounds the cuspidal high shell A∼R' by O_ε((R')^ε). The original D≤(R')^δ blocks can instead be bounded trivially by O((R')^{δ+ε}) from r₃(a²+d)≪A^{1+ε}; choose δ as small as required. This treatment checks that R' need not be an integer in the critical-shell result.

## Continuous and fixed eigenvalue terms at real radius

In the continuous estimate in harmonic-critical-shell.md the new factor e(c₂ q/x) has modulus one and is independent of the continuous spectral parameter, so the t-first Fourier localization bound survives. One can remove its use of GRH as follows. On a dyad |t|∼S exclude t within (log R')² of half the imaginary part of a zero of L(s,χ₋₄) with Re s≥1−4δ. The fixed-character log-free zero density theorem, e.g. Thorner–Zaman's universal density theorem at n=1, bounds the excluded length by O(S^{Cδ}(log R')^C) for S greater than a sufficiently large power of log R'. On the rest, Borel–Carathéodory gives polynomial inverse-L control on Re s≥1−δ in the relevant rectangle; exponential Mellin smoothing approximates ζ/L at 1+2it with error (R')^{-J} by a polynomially long Dirichlet sum. Its absolute coefficient mass is polylogarithmic. Use this same polynomial across the whole dyad in the t-first Fourier calculation. On the exceptional set bound the replacement error by polylogarithmic size pointwise using the classical 1-line bound for ζ and inverse fixed L. The oscillatory x integral there is O(F^{-1/3}) where F≈|c₁|X₀+|c₂|A; on log x, the second and third derivatives of the phase apart from the linear spectral term are proportional to c₁x+c₂q/x and c₁x−c₂q/x, one of which has magnitude ≫F. A bounded-interval partition follows from monotonicity. When S≫F the first derivative gives arbitrary decay. Choose Cδ<1/4 to absorb the exceptional set. Polylogarithmic S is treated directly. Hence the original continuum is O_ε((R')^ε D/A) without GRH.

For the eigenvalue-one regularizer opened in the companion note, the q coefficient is a sum of the form Σ_{b|q}χ(q/b)/b or Σ_{b|q}χ(b)/b. If |c₁|X₀ and |c₂|A are not comparable, integrate in x by the first derivative to get arbitrary decay (if both bounded D is bounded on A∼R'). Otherwise open q=bk and apply ordinary Poisson in k, separating the fixed modulus-four character into at most four frequencies. For each b≤O(D) the normalized peak heights are O(D/b²), and the completed sum is rapidly decreasing outside |c₂ b/x−l/4|≪b/D in its natural scaled width. The number of relevant l is O(1+|τ|Ab/D), and its x integral with dx/x has width O(1/(|τ|A)) by monotonicity (tails with the same estimate after increasing the decay powers). Thus this b contributes O(1/b+D/(|τ|A b²)). Summing gives O(log(2D)+A/R') in the potentially stationary regime. This bound uses no unproved L-function hypothesis.

The smooth nearest-integer partition is harmless: take ψ∈C_c^∞((-1,1)) with Σ_a ψ(y−a)=1 by dividing a positive covering bump by its periodic sum. At an integer y only a=y contributes, separating the exact square frequency. The original sharp ball can be radially mollified on scale O(1/R') at a loss O_ε((R')^{1+ε}) from the bounded number of boundary squared norms, sufficient at the stated pointwise target. The present result controls the A∼R' part of that transformed non-square sum. Lower A remains a separate problem.
