# A hybrid A-process and complete arithmetic traces at its equality line

This is an independent pointwise mechanism under Dirichlet GRH. Its unspecified saving over the classical radius exponent 5/4 is not claimed to supersede the project's stronger conditional numerical exponent. The purpose is to retain genuinely oscillating arithmetic in a Weyl-differenced denominator band.

Use F=F_{M,P}, H=R/M and the smooth dyadic coefficient Γ(n)=2πΣ_{q∼P}η(q/P)A_q(n) from [the arithmetic reciprocity note](22-arithmetic-block-reciprocity.md). Write X=M². All coefficients and smooth cutoffs are fixed up to rescaling. The classical GRH dyadic bound is |Γ(n)|≪_ε R^ε/√P for n∼X. We can restrict to M≤R and P≤R^C with fixed C; high dual bands are harmless and a large polynomial truncation error decays by GRH.

## One differencing step without sacrificing the numerator average

On replacing 1/√n by its smooth dyadic form, F=M^{-1}Σ_n Γ(n)W(n/X)e(s√n). For 1≤B≤X/C₀, the elementary van der Corput inequality gives
    
    |F|² ≪ R^ε M²/(PB) + B^{-1}Σ_{b≤B}|C_b|,
    C_b=Σ_n Γ(n+b)overline{Γ(n)} W_b(n/X)e(f_b(n)),
    f_b(x)=s(√(x+b)−√x).

The W_b have uniformly bounded seminorms. Put ξ=Rb/M³ and Λ=Xξ=Hb. On a fixed slight enlargement of the annular support |f_b'|≈ξ and |f_b''|≈ξ/X, with constant sign, and |f_b^{(j)}|≪_j ξ X^{1−j}. Expand the Γ pair at q,r∼P: its individual coefficients are O(P^{-3}), and its additive phase in n is t=a/q−a′/r; also retain the independent of n factor e(ab/q). Scalar Poisson produces integrals I_b(k−t)=∫ W_b(x/X)e(f_b(x)−(k−t)x)dx.

On the stationary window |k−t|≈ξ, the second derivative test gives |I_b|≪X^{1/2}/√ξ=M/√ξ. For any fixed q,r, summing over units a,a′ and k, the nonzero grid values |k−t|≤Cξ have total multiplicity O(qr ξ). Indeed they are integer multiples of 1/lcm(q,r) with multiplicity at most gcd(q,r); counting **nonzero** multiples permits a floor bound irrespective of whether this interval is shorter than one grid spacing. That pair contributes O(P^{-3}qr M√ξ).

For clarity the remaining integrations have, for each fixed A away from the stationary window, the bound O_A(X(1+Λ+X|k−t|)^{-A}). The zero grid value occurs with multiplicity ≤gcd(q,r). Summing all other values dyadically using the same nonzero grid count shows their contribution is O_A(P^{-3}qr (1+Λ)^{1−A}); the zero contributes O_A(P^{-3}(q,r)X(1+Λ)^{-A}). Thus for H≥R^c (any fixed c>0, enough throughout the band-critical region and most of frequency space), the nonstationary total is negligible with any prescribed polynomial accuracy. In the unused complementary range H<R^c the prior √(H/P) bound suffices. Consequently |C_b|≪ PM√ξ+O_A(R^{-A}).

Balancing yields B₀=M^{5/3}P^{-4/3}R^{-1/3} and
    
    |F|≪_ε R^ε (RMP)^{1/6}.          (1)

If B₀<1 the initial pointwise bound M/√P is already smaller than the right side. B₀≪X/C₀ otherwise except bounded parameter cases. The p-power 1/6 differs from the √P loss obtained by treating the individual scalar additive twists separately.

## Why and where a new saving is needed

Write μ=log_R M and p=log_R P. Combining (1) and the dual arithmetic bound √(H/P) gives exponent at most min((1+μ+p)/6,(1−μ−p)/2)≤1/4, with equality only at μ+p=1/2. The original cap M/√P removes μ<1/3, and the scalar BA Bourgain bound (55−29μ)/194+p/2 removes μ>55/126. The possible equality set is therefore the compact segment
    
    μ+p=1/2,   1/3≤μ≤55/126.
    
Both P and M are fixed positive powers of R here. We show a fixed saving in an open neighborhood of this segment for the hybrid estimate combined with the other caps. This is an independent demonstration that its 1/4 balance is not rigid.

## Elementary mixed smooth-phase trace lemma

Fix C≥1. There exists η>0 with the following property. Let Q be odd and squarefree, χ_Q(x)=(x/Q), and Q^{9/10}≤L≤Q^C. On an interval of length O(L) let a smooth phase have derivatives |g^{(j)}|≤C_j Q^C L^{-j} for all fixed positive j (an arbitrary linear twist is also allowed). Smooth weights with bounded scaled derivatives are allowed. Then

    |Σ_x χ_Q(x)e(g(x)+αx)ψ(x)| ≪ L Q^{-η}.

The constants may depend on the finitely many derivative bounds used, not the interval origin or α. To prove this, partition into intervals of length J≈Q^{3/4}. Taylor expansion to a fixed degree D depending on C and the 9/10−3/4 gap leaves a remainder of bounded variation and bounded sup norm on each interval. Partial summation reduces to a polynomial phase of degree ≤D on an arbitrary subinterval of length ≤J. Subintervals ≪JQ^{-η} can be summed trivially.

Choose K=floor(Q^δ) for a sufficiently small fixed δ=δ(D)>0. Repeated finite van der Corput with D shifts in [1,K] removes the polynomial up to an x-independent phase (boundary intersections are intervals). The exceptional shift tuples with two identical integer subset sums number O_D(K^{D−1}), by counting solutions of one nontrivial linear equation with coefficients 0,±1. For other tuples h, the product
    
    Π_{ω≠ω′}|(ω−ω′)·h| 
     
is a positive integer ≪_D K^{O(4^D)}. Except at primes dividing this product, Π_ω(x+ω·h) has distinct roots modulo the prime, so the complete shifted quadratic character trace, with any linear additive character, is bounded by O_D(√p) by the usual one-variable Weil bound. At a bad prime use p. CRT and C_D^{ω(Q)}≪_{D,ε}Q^ε bound the full complete trace by Q^{1/2+ε}K^{O(4^D)}. Choose δ small so this is O(Q^{3/5}); completion of an interval costs O(log Q), uniformly for subintervals shorter than Q. Relative to J, all nonexceptional final traces enjoy a power saving, as do the degeneracy proportion and shift cost 1/K. The D applications of van der Corput take at most 2^D-th roots of these savings. This proves the lemma with a small positive η. Only finitely many derivatives were needed. One may equivalently use the standard finite differencing inequality with a global normalizing J, allowing all subintervals to be handled uniformly.

## CRT decomposition after differencing

For q,r∼P, let w consist of the full prime powers in qr for every square-dividing prime and also its 2-part. The number of pairs for which w>P^σ is ≪_ε P^{2−σ/3+ε} for any fixed small σ>0: apart from a possible isolated factor 2, qr then has a square divisor v² with v≫P^{σ/3}. Sum τ(v²m) over v≫P^{σ/3}, m≪P²/v². The previous **individual-pair** stationary grid bound applies to these bad pairs, giving a power saving relative to PM√ξ.

For a remaining pair write q=q₁q_b, r=r₁r_b where q₁,r₁ are the coprime odd squarefree factors comprised of primes occurring exactly once in qr, and q_b r_b=w. Hence Q=q₁r₁≈P²/w≥cP^{2−σ}. Decompose each additive unit fraction by CRT: a/q=a₁/q₁+a_b/q_b mod 1 and likewise for r. The Gauss coefficients factor across coprime moduli in exactly this additive parametrization, because normalized complete quadratic sums factor. On the q₁ and r₁ components their phases are quadratic Jacobi symbols (up to constants), and their magnitudes are independent of the unit. Fix the bad residues in at most w ways (their coefficients remain bounded by the original envelope).

The good difference a₁/q₁−a′₁/r₁=ℓ/Q mod 1 runs bijectively through the units modulo Q. The product of the two good Jacobi factors is, up to a constant, χ_Q(ℓ) by CRT. The shift e(ab/q) also has a constant bad part and a linear additive character in ℓ on the good part. Fix the bad difference t_b; then summing over the good unit and scalar Poisson alias k is the single all-integer sum over m coprime to Q with k−t=m/Q−t_b. The good trace is χ_Q(m) times a constant and a linear additive phase, including the irrelevant sign convention for m.

## Stationary completion and power saving

When P is a fixed power of R as in a sufficiently small fixed neighborhood of the equality segment and R^{-δ₁}≤ξ≤R^{δ₁}, Q stays between fixed positive powers of R. Choose δ₁ small enough, independently of M,P in this neighborhood, that L=Qξ≥Q^{9/10}, and that Λ=M²ξ≤Q^C for one fixed C. On a slightly enlarged stationary window the unique saddle of f_b(x)−θx is smooth in θ/ξ. Standard high-order stationary phase, after scaling x=Xv, writes the Fourier integral as
    
    (M/√ξ) e(g(m)) ψ(m)
    
up to arbitrary inverse powers of Λ relative to this size; allowing a finite asymptotic expansion just gives finitely many such smooth symbols. Here θ=m/Q−t_b, the m interval has length ≍L, the envelope ψ has bounded seminorms in that scale, and |g^{(j)}(m)|≪_j Λ L^{-j}; differentiate the saddle equation on a fixed compact enlargement of the v-support. One may smoothly extend the phase there; outside the enlarged stationary set the earlier integration-by-parts estimate applies. The mixed trace lemma bounds the sum over m by O((M/√ξ)Qξ Q^{-η}). Accounting for the frozen bad residues with wQ≈P² and summing q,r gives
    
    |C_b| ≪ R^{-η₁} PM√ξ                   (2)
    
for these shifts and some uniform η₁>0, including the sparse bad-modulus contribution and negligible nonstationary tails. This step uses the actual arithmetic Gauss phases; it fails for arbitrary weights replacing them.

For ξ<R^{-δ₁} use the original |C_b|≪ PM√ξ. In the final neighborhood shrinkage one can arrange ξ(B) between R^{-δ₁/4} and R^{δ₁/4}, so the small-ξ shifts together save a fixed power upon averaging (already their individual sizes are smaller than PM√ξ(B) by R^{-3δ₁/8}). Pick a fixed b₀>0 much smaller than η₁ and δ₁, set B≈B₀R^{b₀}, and shrink the open neighborhood again if necessary. Throughout it B≫R^{b₀/2} (at the left edge B₀=1 on the segment), B≪X/C₀, and ξ(B) satisfies the preceding bounds, because on the segment B₀=M³/R. The van der Corput diagonal improves by R^{-b₀} and its average off-diagonal by a fixed power even after the √(B/B₀) increase. Consequently the interpolated hybrid bound gains a fixed power over (1) throughout this neighborhood.

Away from an arbitrarily small neighborhood of the equality segment, compactness and continuity of the preceding finitely many exponent bounds give a strict uniform saving over 1/4. Parameters M or P bounded or at subpolynomial scale are covered by the same closed exponent constraints and arbitrarily small fixed epsilons. This yields an unspecified η₂>0 for the individual bands in the conditional estimate |F_{M,P}(s)|≪R^{1/4−η₂}, uniformly for all 0≤μ≤1 and polynomial P. Summing logarithmically many bands and applying the usual sharp smoothing gives a method-level conditional improvement over radius 5/4, with an ineffective-for-practical-purposes saving much smaller than other progress in the project.

This is not a proof of the conjectured exponent 1. For the mixed trace lemma the number of differencing steps can be large and the formal saving is very small. It demonstrates arithmetic cancellation in the exact region where the elementary A-process loses it.
