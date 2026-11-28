Research draft. The independent checks of the Kuznetsov normalizations and of the symmetric-square mean-square tail are ongoing; consult the linked parallel packet calculations. The starting point is [the three-fifths integer-window calculation](19-integer-mean-three-fifths.md).

# A spectral extension to smaller integer-radius windows

This note develops a further argument built on the exact identities in integer-mean-three-fifths.md. It bounds the cusp residues more efficiently using the square-index Dirichlet series in their coefficients. The intended threshold is H≥R^{4/7+η}; the shifted contour in the previous proof already has this threshold. This note concerns level 4 and exact integer samples only.

## Parameters and the cusp residue

Keep the previous notation: a∼A, q=|d|≥1, F=1+Rq/A, and the factor P_B=(1+Hq/A)^{−B}(1+A/R)^{−B}. In estimates below B will instead denote a *Dirichlet-series truncation*; write P for a cutoff with any prescribed decay orders. One may restrict A,H,q up to harmless R^δ tails to H R^{−δ}≤A≤R^{1+δ}, q≤R^δ A/H, since outside these ranges the original absolute bounds with P give arbitrary savings for fixed sufficiently large initial decay orders. In this central range F≤R^{1+δ}/H, A/F≫1 by a fixed power for H≥R^{4/7}; absorb R^{O(δ)} into R^ε by choosing δ small. Also q≤(A/R)F and A/R≤R^δ. The case F bounded can always use the old estimate.

On combining the two s-residues one obtains a spectral test built from g(t)=∫G(u)e^{2itu}du, where u=(1/2)log(2(2a²+d+q)/q). Its support has e^u≍Y:=A/√q≫1, length O(1) in u. Apart from uniformly smooth bounded amplitudes with derivative bounds O_j(P), G has phase 2πRδ(u), δ(u)=√(a²+d)−a. All its derivatives are O_j(F), and δ'≈−δ, δ''≈δ in the sense of relative errors O(q/A²); the approximation and its differentiated forms follow directly by Taylor expansion on a∼A. Consequently g(t)≪PF^{-1/2} on its stationary dyadic range |t|≍F. It is ≪_J P(1+|t|+F)^{-J} outside that range, and also whenever t has the opposite sign to d (since dδ/du≈−δ). The definition of u, rather than simply log(2a/√q), includes ALL powers of 2: the product (2π)^s(4πq)^{1−s} times the gamma ratio at s=1/2+it and (2a²+d+q)^{it} has the phase e^{2itu}. Indeed Γ(2it)/[Γ(it)Γ(1/2+it)]=2^{2it−1}/√π; for negative d the denominator instead contains Γ(1+it) and an extra 1/(it) results.

After removing the factor A^{-1}, the positive-d cusp sum is a fixed linear combination for α=∞,0 of the products √q conjugate(ρ_f(q)) ρ_{f_α}(−1) U_{f_α}(1)/cosh πt with test g(t)+g(−t). Here f_∞=f, f₀=f|W₄. For d<0 use ρ_f(−q) and [g(t)−g(−t)]/(it). All constants are fixed. The original continuous residues in the complete formula are already ≪R^ε P A^{-1}F^{1/2} using the explicit coefficient bounds of the 3/5 proof.

## Mean square approximation to the cusp period

For each dyadic T≥1 and 1≤B≤T^{O(1)} the smoothed prefix satisfies

    ∑_{T≤t_f≤2T}ν_f |U_f(1)−∑_{b≥1} λ_f(b²)b^{-1} e^{-b/B}|²
      ≪_ε T^{2+ε} B^{-1+ε}.

Here ν_f is the usual harmonic weight. To verify it, shift the Mellin integral with Γ(z)B^z U_f(1+z) to Re z=−1/2+δ (δ>0 small). Only the Γ pole at 0 is crossed: ζ^{(2)}(2+2z) is nonzero, the remaining Sym² L-function has already been verified finite at 1, and the factor at 2 is bounded on Re(1+z)>1/2. By Minkowski it suffices that the ν_f-weighted second moment of U_f(1/2+δ+iv) is O_ε(T^{2+ε}(1+|v|)^C). For |v|≤T^{1/2} use the ordinary GL₃ approximate functional equation for Sym² f (its three real parameters have imaginary parts 0, ±2t_f). Its sums are effectively of length N≤T^{1+ε}(1+|v|)^C, and both weights obey dyadic smooth bounds x^j V^{(j)}(x)≪_{j,ε}T^ε(1+|v|)^C, rapid beyond this length. The dual conductor factor at Re=1/2+δ is ≤1 up to fixed harmless factors. At good primes the coefficients are the convolution of λ_f(b²) with the indicator of squares: L^{(2)}(s,Sym² f)=ζ^{(2)}(2s)∑_{b odd}λ_f(b²)b^{-s}. The fixed bad prime can be removed by its fixed-degree Euler polynomial; equivalently expand its bounded geometric coefficients, with powers of 2 absolutely summable against 2^{-j(1/2−δ)}. For each square divisor r², apply the ordinary fixed-level GL₂ spectral large sieve at the *sparse indices b²≤(N/r²)²*. The resulting squared norm for the coefficients b^{−1/2±δ−iv} is ≪(T²+(N/r²)²) (NT)^ε N^{2δ}, apart from powers of 1+|v|. Summing r with weights ≤r^{−1+2δ} costs only N^{O(δ)}. The f-dependent cutoffs in the approximate functional equation can be separated by partial summation on each dyadic b interval, using uniform derivative bounds and Minkowski, before applying the sieve on each common initial subinterval. For |v|>T^{1/2} a polynomial individual convexity estimate suffices after enlarging C. This gives the required moment with O(ε) in place of ε; rename ε. The inverse ζ^{(2)}(1+2δ+2iv) is uniformly bounded for fixed δ. Applying the same estimate to the Fricke-transformed basis is legitimate.

By the coefficient inequality and Cauchy from the 3/5 proof, replacing U by this prefix in the residues incurs, after the factor A^{-1},

    ≪_ε R^ε P A^{-1} F^{3/2} B^{-1/2}.

Use dyadic spectral summation: at T≍F the test has size F^{-1/2}; other dyads have rapid decay. The coefficient at q uses ∑ν_f|λ_f(q)|²≪T²+(qT)^ε√q; the latter has the stated size in the main dyad, with any extra A/R powers absorbed by P. The prefix series may be cut off at b≤BR^δ with negligible error.

## Conversion of the prefix to Kloosterman sums

Each b in the prefix corresponds to a Kuznetsov sum with indices q and ±b² and coefficient 1/b, in the fixed cusp pair (∞,α). Indeed ρ_f(−1)λ_f(b²)=b ρ_f(−b²). The trace normalization is √q b. The relevant general-cusp formulas are given by Topacogullari, The shifted convolution of generalized divisor functions, Theorem 2.4 (the opposite-sign K transform), and for the precise positive-sign odd-weight normalization by Balkanova, “Spectral decomposition formula and moments of symmetric square L-functions,” (2.41)–(2.46). Different fixed nonzero constants in the Bessel transforms below only rescale the chosen test.

For d>0 the spectral transform in the opposite-sign formula is a fixed multiple of coshπt∫K_{2it}(x)φ(x)dx/x. The identity

    cosh(πt) K_{2it}(x)=∫₀^∞ cos(x sinh v)cos(2tv)dv

holds as an oscillatory Fourier transform (shift the contour in the exponential representation of K). Cosine inversion therefore realizes the exact desired spectral test g(t)+g(−t) by taking, up to the normalizing constant,

    φ(x)= x∫G(u) cos(x sinh u) cosh u du.

For d<0 first turn the two negative coefficients into positive ones. Reflection f(z)↦f(−conjugate z) has weight −1; composing with the raising operator K_{−1}=iy∂_x+y∂_y−1/2 and dividing by t yields a unitary map on the t-principal eigenspace (the sign of this unitary normalization is immaterial). The elementary identity [y∂_y−2πny−1/2]W_{−1/2,it}(4πny)=−W_{1/2,it}(4πny) for n>0 shows that its +n coefficient is −ρ_f(−n)/t. It intertwines W₄ up to a fixed sign: reflection commutes with W₄ from weight 1 to −1 in our theta phases, while raising from −1 to 1 anticommutes with W₄ because those two Fricke slashes differ by the factor i²=−1 relative to the ordinary slashes. Thus two negative coefficients yield t² times two positive coefficients, with a fixed cusp sign. The resulting test is a constant times t[g(t)−g(−t)]=2it∫G(u)sin(2tu)du.

The other working group’s [weight-one-bessel.md](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/parallel-bb794c/weight-one-bessel.md) (audited blob cb9ba731cf3c5a8918022b55baa83b0ebdacff96) supplies the exact, preferable inversion for this branch. Write ℬ for Balkanova’s weight-one positive-sign transform (2.42). Then

    ℬ_t[sin(x cosh u)]=2πi cos(2tu),
    ℬ_t[x sinh u cos(x cosh u)]=−4πit sin(2tu).

For verification, for w=cosh u>1 the Abel-regularized Laplace identity ∫₀^∞e^{-p x}J_ν(x)dx/x=(p+√(1+p²))^{−ν}/ν yields ∫J_ν(x)sin(wx)dx/x=sin(πν/2)e^{−νu}/ν. Continue to ν=±2it and insert in ℬ; differentiate in u against the compactly supported G. For even ν=k−1>0 the sine factor vanishes, as does its u-derivative. Consequently the choice

    φ(x)=constant·x∫G(u) sinh u cos(x cosh u)du

matches the negative-d test exactly, and *every holomorphic transform vanishes identically*. This neither assumes a cutoff on k nor costs a remainder. The companion [discrete-packet.md](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/parallel-bb794c/discrete-packet.md) (audited blob 5a24919a7fddfb2945ae9ae5707a6960f892462e) independently identifies the weight −1 coefficient on the Gaussian Hermitian cone; its opposite sign convention and fixed-eigenform estimates do not supply the spectral family tail used here.

The additional continuous terms on the geometric side have per-b size ≪R^ε P F^{1/2}: use the explicit Eisenstein coefficients from the 3/5 proof. At opposite indices the opposite powers (1+t)^{±1/2} cancel, and at two positive indices the extra t in the test supplies exactly the canceled power. The cusps at 0 are obtained by Fricke exchange and the same estimates. The resulting total after restoration is O(R^ε P A^{-1}F^{1/2}). Compact approximations to the above φ are justified on the geometric side by Weil and the small-x bounds below. On the spectral side the opposite-sign test vanishes linearly at x=0; truncation at x<δ₀ changes its K transform on t bounded by O(δ₀|log δ₀|), and for t large by an arbitrary inverse power of t times O(δ₀^{1−ε}), using the small-x K_{2it} series and integrations by parts in log x. The same argument with the J series applies to the same-sign test, which also vanishes linearly at 0. Both tests decay rapidly at infinity. Thus one may pass from compactly supported versions of the trace identities to the stated kernels.

## Geometric estimate and balance

Put Y_x=xA/√q. Both transforms satisfy |φ(x)|≪PF^{1/2} for Y_x≍F, and ≪_{J} P Y_x(1+F+Y_x)^{−J} off a fixed enlarged such band. Indeed their amplitude is O(PY_x) with bounded normalized derivatives. At a critically oscillatory u the equation that the phase derivative of 2πRδ(u)±x sinh u (or cosh u) is small forces its second derivative to have size ≍F, since δ'≈−δ and δ''≈δ, whereas the first and second derivatives of x sinh u or x cosh u have the same sign and comparable magnitude. In the remaining range integrate repeatedly by parts using the first derivative. A finite uniform partition or the explicit monotonic derivatives on the fixed support justifies the usual first/second-derivative tests.

For the argument x=4πb√q/c the modulus is consequently c≍C:=bA/F. Here C≫1 in the central range. For (∞,∞) the moduli are multiples of 4 and the fixed-nebentypus Weil bound is ≪ε c^{1/2+ε}(c,q,b²)^{1/2}. For (∞,0) they are 2c' with c' odd; multiplying a Γ₀(4) matrix on the right by W₄ shows the resulting sum is, up to a modulus-dependent unit, an ordinary Kloosterman S(q,±inverse(4)b²;c'), with the same bound. On each dyadic interval ∑_{c∼C}gcd(c,q)^{1/2}≪ Cτ(q), by summing possible common divisors (multiples outside the interval give zero). The geometric contribution is thus Oε(R^ε P√F√C)=Oε(R^ε P√(bA)) per b. The rapidly decaying off-band dyads obey the same total bound, including c≫C where the factor Y_x supplies one power of 1/c for summability.

After summing b with weight e^{-b/B}/b and restoring A^{-1}, the prefix contributes ≪R^ε P√(B/A). For F³≥A take B=F^{3/2}/√A, so prefix and tail balance, yielding per shift

    ≪R^ε P A^{−3/4} F^{3/4}.

For F³<A keep the old A^{-1}F^{3/2} estimate, which is already ≤this bound. The other continuous and auxiliary contributions above fit as well. For H≤A≤R, summing over q with the sampling cutoff gives ≤R^ε R^{3/4}A^{1/4}H^{−7/4}≤R^{1+ε}H^{−7/4}. The adjacent dyadic ranges are handled by the rapid sampling/mollifier cutoffs exactly as in the prior proof. The σ=1/4 remainder is O(R^{2+ε}H^{−7/2}) and hence already bounded for H≥R^{4/7+η}. The resulting candidate bound for the nonsquares is therefore

    O(1+R^ε[R/H^{7/4}+R²/H^{7/2}]).

The only use of a mean-square Sym² estimate was reduced above to the fixed-level GL₂ spectral large sieve. No GRH, general Ramanujan, or conjectural Kloosterman estimate appears in this argument. The negative-index Bessel identity is independently supplied by the cross-referenced research group and was checked by the Abel–Laplace calculation above. A separate full-paper verification remains appropriate before making a priority claim.
