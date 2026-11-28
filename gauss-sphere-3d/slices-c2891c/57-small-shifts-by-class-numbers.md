# An absolutely summable part of the pointwise near-square expansion under Dirichlet GRH

For a large real radius R, suppose a∼A, 1≤|d|∼D≪A, F=RD/A, and let w(a/A) be compactly supported with bounded smooth derivatives (uniformly in d). Consider
     
    S_d = A^{-2} Σ_a w(a/A) r₃(a²+d) e(R√(a²+d)).

The same estimate applies with the complex conjugate. One has, for 2≤K≤A/10,
     
    |S_d| ≪ε (AR)^ε [K√F/A + F^{-1/2} + K^{-1/2} + √(K/A)].

Indeed, write N=a²+d, remove 4^t exactly dividing N in powers of 4, and apply Gauss's three-square formula to N/4^t. The case 7 mod 8 vanishes. The other cases give a constant times H(4N/4^t) or H(N/4^t). The Hurwitz formula is a sum over u with u² dividing the class-number argument, its quotient a discriminant in absolute value, of the imprimitive Kronecker L-value at 1 multiplied by √N/(2^t u) times an absolute constant. To treat the possible extra factor 4 set v=2^t u if the class-number argument is N/4^t and v=2^t u/(u,2) if it is 4N/4^t. In each case v²|N and the multiplier is O(A/v). The bookkeeping over t,u with the same v costs O(log A). For v>U, trivial L(1,χ)≪log(2A) and the divisor bound give a total O(A^ε/U) after normalization.

For v≤U take a smooth Dirichlet polynomial of length K (a compactly supported weight equal to 1 near zero) in place of L(1,χ). Dirichlet GRH and the Lindelöf bound for primitive L-functions allow a shift of the Mellin contour to Re s=−1/2+ε, costing O(A^ε K^{-1/2+ε}) per L-value, also for imprimitive characters since the removed Euler factors on Re(1+s)>1/2 cost A^ε. All characters are attached to negative discriminants, hence nonprincipal. The total corresponding error is O(A^ε K^{-1/2+ε}) by the divisor bound pointwise in N.

For a polynomial index n≪K, the character and all local congruence and discriminant conditions are functions of a modulo P=O(v²n), and can be taken with P=32v²n. Indeed all conditions involve N/v² or 4N/v² modulo at most 8n. This permits at most O(nρ(v²)) residue classes, where ρ(v²) counts roots of a²≡−d mod v². Prime-power counting yields ρ(v²)≪v^ε gcd(v,d), also at 2. On each progression, the phase second derivative, in the progression variable, has absolute value comparable to P²F/A², since (R√(a²+d))''=Rd/(a²+d)^{3/2}. When P≪A the second derivative test yields O(√F+A/(P√F)) per progression, uniformly in any added linear phase. Partial summation absorbs √N/A and the smooth cutoff. Sum the bound with factors 1/(Avn); using Σ_{v≤U}ρ(v²)/v≪A^ετ(|d|) gives the first two terms. Take U comparable to √(A/K).

For √A≤F≪A² choose K comparable to (A/√F)^{2/3} (a bounded K can be replaced by the trivial estimate). This gives |S_d|≪(AR)^ε[(√F/A)^{1/3}+F^{-1/2}]. Thus a whole signed d-dyad contributes O(R^ε) whenever

    √A≤RD/A≪A²,    D≤min((A³/R)^{1/7},R/A).

In particular this covers 1≤D≪R^{1/14} at A comparable to √R. Each such dyad is individually consistent with the target pointwise exponent; the complementary shifts remain open. The uniformity in the linear term makes this valid at noninteger radii. Any extra smooth factor must have bounded rescaled derivatives; this does not assert the same bound after arbitrary oscillatory weighting.

## Completing the quadratic character in the radius index

For 1≪F≪A² and any K≥2 of at most fixed polynomial size, the stronger bound is

    |S_d| ≪ (AR)^ε [ √(KF)/A + 1/√F + 1/√K ].

To see this, keep all the square divisors v≪A. At fixed t,u,n let Q=32v²n. Write n=sh, where s consists of all primes p exactly dividing n and prime to 2d. For each residue a₀ mod 32v²h satisfying the local restrictions there are at most s lifts modulo Q, with a=a₀+32v²h l. The number of such a₀ is O(hρ(v²)). All conditions at 2 are constant on these lifts. The Kronecker factors at primes dividing h are constant as well, since the discriminant is a fixed signed factor of N/v² with factor from {1,4} or its reciprocal with bounded 2-adic denominator. For p|s, the quadratic polynomial in l giving this discriminant modulo p has two distinct geometric roots if p does not divide v. Its discriminant is a unit times −4d because p does not divide 2h. If p divides v, then a₀ is a unit mod p and the polynomial is genuinely linear. In both cases the mixed character sum with any additive character is O(√p) by the finite-field Weil bound. CRT on s therefore bounds every complete Fourier coefficient, without dividing by Q, by O(n^ε h√s ρ(v²)).

Poisson with this actual Q multiplies the complete coefficients by 1/Q. The derivative of the phase in a varies over an interval of length O(F/A). On the dual grid j/Q take the interval of radius CF/A about a derivative value, with C large fixed. This contains O(1+QF/A) points. Each Fourier integral is O(A/√F) by the second derivative test for integrals; higher derivatives on the normalized support are O_j(F) for orders j≥2. Outside the interval, repeated integration by parts gives O_J(A[A|j/Q−f'(a₀)|]^{-J}), where here a₀ can be any fixed real reference point in the support. Summation gives O_J(A F^{-J}(1+QF/A)). This argument works also for Q>A and for nonintegral R. The smooth amplitude √N/A and fixed cutoffs satisfy the required uniform bounds.

Reinstate the factors 1/(Avn). The 1 in the dual count costs at most O(R^ε/√F), since h√s≤n and Σ_v ρ(v²)/v³ ≪ A^ε. The term QF/A costs at most O(R^ε√(KF)/A), using Σ_v ρ(v²)/v≪ A^ε and

    Σ_{n≪K} h√s/n ≤ O(√K) Σ_{h≪K} h^{-1/2} ≪ √K (KA)^ε.

In this last sum every allowable h is the product of a squarefull integer and a squarefree divisor of 2d. The squarefull sum at exponent 1/2 is O(log(2K)) by the decomposition h₁=j²k³, k squarefree. Errors in the smooth L-value approximation are bounded as above. Taking K comparable to A/√F gives a summable range

    1≪RD/A≪A²,    D≤min((A³/R)^{1/5},R/A).

At A comparable to √R this includes D up to R^{1/10}. No cancellation in d has been used in this improvement.

## An unconditional subrange

At A comparable to √R and 1≤D≤R^{1/250}, the sum of absolute values over the dyad remains O(R^ε) unconditionally. Take K=A^{0.85}. The squarefree part m of N=a²+d determines the primitive quadratic character attached to every Hurwitz term at that a. Its conductor is O(A²). By Montgomery's Dirichlet family density estimate the number of primitive characters of conductor ≤Q=CA² having a zero with real part ≥0.96 and imaginary part ≤T=A^{0.01} in absolute value is
     
    ≪ (Q²T)^{3(1−0.96)/(2−0.96)} log^{O(1)}(QT) ≪ A^{0.47}.

For a fixed such m>1, every solution a²−mz²=−d determines an integral principal ideal in the real quadratic field Q(√m) dividing (d), since the conjugate factor also is integral. The number of ideal divisors of (d) is ≤τ(|d|)^2 by prime decomposition, including ramification. Generators of a single ideal differ by units. The first real embedding of the chosen generator a+z√m lies between cA and CA with positive z, and positive units have logarithmic spacing bounded below by an absolute positive constant (by their integral trace and norm ±1). This yields O(τ(|d|)^2 log(2A)) possible a, even with a wider dyadic convention. For m=1 use the factorization into a−z and a+z. Distinct positive squarefree m give distinct primitive negative discriminants. The normalized bad contribution to both the original expression and its replacement polynomial is thus O(A^{-0.53+ε}) by the divisor bound.

For the remaining primitive L-functions, take a branch of log L continued from Re s>1 inside the zero-free rectangle. The Borel–Carathéodory inequality gives log L=O(log A) in absolute value on Re s≥0.97 up to height 0.9T. For instance use overlapping disks centered at 2+it of fixed radii strictly between 1.03 and 1.04 and the polynomial convexity bound for L on the outer disks. At Re s=1+1/log A the Euler bound is O(log log A). Interpolating log L in the finite rectangle, using the exponential decay of harmonic measure of the horizontal sides in the interior (equivalently, the three-lines lemma with a decaying Gaussian), gives log L=O((log A)^{0.6}) in absolute value at 0.99 for |t|≤T/2. The imprimitive Euler factors cost A^ε on this line. Shift the Mellin contour of the smooth truncation to Re s=−0.01 at heights ±T/2, using rapid decay of its Mellin transform and polynomial growth of L on the horizontal sides. The resulting replacement error is O(A^ε K^{-0.01})=O(A^{-0.0085+ε}) per value.

In this range F is comparable to AD, so √(KF)/A≪A^{-0.071} and F^{-1/2}≪A^{-1/2}. There are O(A^{0.008}) shifts. The original dyad therefore even has a small negative power bound if ε is sufficiently small.

Reference for the density estimate: H. L. Montgomery, *Topics in Multiplicative Number Theory*, LNM 227 (1971), with the displayed modern formulation in S. Inoue, *Some explicit formulas for partial sums of Möbius functions*, J. Théor. Nombres Bordeaux 34 (2022), §2, https://doi.org/10.5802/jtnb.1162.

A stronger numerical choice is D≤R^{3/100}, still with A comparable to √R. In the preceding density argument substitute σ₀=0.92 and retain T=A^{0.01}. The bad-field exponent is at most 4.01·0.24/1.08<0.892. Apply Borel–Carathéodory at real part 0.921 and interpolate at 0.923. The exponent on log A in the bound for log L stays strictly below one for these fixed parameters, which suffices. With K=A^{0.8} and D≪A^{0.06}, the polynomial remainder is O(A^{-0.0616+ε}); the two Fourier terms are O(A^{-0.07}+A^{-0.5}). The normalized dyadic contribution summed absolutely over d is O(A^{-0.0016+ε}).

## Low A by higher derivatives

Instead of Poisson, expand the finite arithmetic function in its full finite Fourier series. At modulus Q the sum of absolute values of its normalized Fourier coefficients is at most ρ(v²)h√s n^ε, by the same complete sum bound. With weights 1/(vn) the sum of all these norms is O(√K R^ε). On every resulting linear twist apply the third derivative test to the original a variable, uniformly in that twist. Here |f'''(a)|=3R|d|a/(a²+d)^{5/2} is comparable to F/A³. The classical estimate Aλ^{1/6}+A^{1/2}λ^{-1/6} gives a normalized bound

    g = F^{1/6} A^{-1/2} + F^{-1/6}.

Dirichlet GRH now gives |S_d|≪R^ε(√K g+K^{-1/2}). Choose K comparable to 1/g when g is small. The absolute sum over a d-dyad is O(R^ε) for

    D≤min((A⁴/R)^{1/13}, (R/A)^{1/11}).

In particular A comparable to R^{3/10}, D up to R^{1/65} is admissible. More generally if A lies between R^δ and R^{1−δ}, for fixed 0<δ<1/2, choose k>2/δ. For d≪A, the k-th derivative of R√(a²+d) is comparable to F/A^k: expand √(1+d/a²) and differentiate the convergent series, whose first surviving term is Rd/(2a). If D is sufficiently small as a power of R, both F≫A^{c(δ)} and F≪A^{k−c(δ)} hold. Heath-Brown's k-th derivative bound (Theorem 1 of 'A new k-th derivative estimate for exponential sums via Vinogradov's mean value', https://arxiv.org/abs/1601.04493) gives a power saving A^{-c'(δ)} uniformly in all added linear phases. One can therefore pick a constant c''(δ)>0 so that all D≤R^{c''(δ)} are summable for all R^δ≤A≤R^{1−δ}. The same qualitative statement holds unconditionally: use the good/bad character split above with fixed σ₀=0.92, a small positive power of A for K, and finally decrease c''(δ) to pay for summing the polynomial approximation errors as well as the finite Fourier polynomial.

## Periodic coefficients in the dual stationary sum

Suppose F≥CA for a fixed sufficiently large constant C (bounded F/A can use the previous bounds), and A≤R. The preceding Poisson argument can exploit the Q-periodicity of the transformed arithmetic coefficient. Summing one compact smooth a-weight with the spectral d-polynomial approximated at K gives

    |S_d| ≪ R^ε [ K^{-1/2} + (√F/A) {√K ((A/F)^{1/2}+F^{-1/12}) + K^{1/4} A^{1/4} F^{-1/6} } ].

The stationary range in dual h has h/Q on the side of R determined by d, at distances comparable to F/A. Thus its length is N comparable to QF/A. Standard one-variable stationary phase gives an amplitude of size A/√F times a smooth bounded weight at scale N, times e(φ(h)), where the exact Legendre phase is

    φ(h)=sgn(d)√{d[R²−(h/Q)²]}.

For completeness the phase is evaluated by solving h/Q=Ra/√(a²+d) and substituting the positive a into R√(a²+d)−ha/Q. The positive square root in the display has positive real radicand for both signs of d. To justify uniform error and smooth support, take an enlarged compact positive interval for a/A strictly containing the given support, and a smooth frequency cutoff in the corresponding image under the normalized derivative map, identically one on the support image. On this cutoff stationary phase in a/A has large parameter F and nondegenerate Hessian bounded away from zero, and the normalized phase derivatives in a/A and in (h−QR)/N are uniformly bounded after an irrelevant constant term. The smooth compactly supported transformed amplitudes have bounded derivatives of every fixed order in that normalized frequency. Taking arbitrarily many expansion terms and using the nonstationary bounds outside the enlarged interval gives an error O_J((1+N)AF^{-J}) before the factor M/Q. All parameters and moduli here are polynomial in R; if used for the stated A comparable to √R application, F≥c√R and the accumulated remainders are negligible. For more general parameters with subpolynomial F the rapid remainder is to be kept in terms of F.

Let g(h) denote the complete coefficient divided by the common bound M=R^ε h₀√s ρ(v²), where h₀=n/s here denotes the part complementary to the good squarefree s. Then g has period Q and |g|≤1. For each smooth stationary amplitude w on length N, Cauchy over the residue classes gives

    |Σ_h g(h)w(h)e(φ(h))|²
    ≪ Q [ N + Σ_{1≤j≪N/Q} |Σ_h w(h+Qj)conj(w(h)) e(φ(h+Qj)−φ(h))| ].

Here and below one can subdivide dyadically at the finitely many endpoints so both stationary points lie on the same side; a common enlarged interval at distance comparable to N from QR contains the entire segment between them. On this interval, the fourth derivative of φ has constant sign and magnitude comparable to F/N⁴. Indeed write it as a constant times |h−QR|^{1/2}(1+(h−QR)/(2QR))^{1/2}; the ratio |h−QR|/(QR)≪D/A², and the fourth derivative of the first factor has nonzero fixed coefficient. The third derivative of the difference thus has size comparable to F_j/N³ for F_j=FjQ/N. The third derivative test and partial summation give a bound per correlation of O(N[F_j^{1/6}N^{-1/2}+F_j^{-1/6}]). Summing j and dividing by N², the normalized original h-sum gains a factor at most

    (Q/N)^{1/2}+F^{-1/12}+F^{1/12}N^{-1/4}
    ≪ (A/F)^{1/2}+F^{-1/12}+A^{1/4}F^{-1/6}Q^{-1/4}.

The complete normalization, including M/Q, is unchanged. Because F/A≫1, N dominates 1 in the earlier absolute Poisson count. For the last term of the gain use Q≥n and Σ_{n≪K} n^{-1/4}h₀√s/n ≪K^{1/4}R^ε, by first summing s≤K/h₀ and then h₀^{-1/2}. The other terms use the previous √K bound. This proves the displayed estimate throughout polynomial A,F.

In particular take A comparable to √R and F comparable to AD. For D≥2 set K comparable to D². After summing d absolutely, the three analytic terms are bounded up to R^ε by

    D²/A^{1/2},    D^{29/12}/A^{7/12},    D^{11/6}/A^{5/12}.

Thus the entire block 1≤D≪A^{5/22} contributes O(R^ε) under Dirichlet GRH, equivalently D≪R^{5/44}. Bounded D uses the trivial arithmetic bound. This is an estimate for a genuine component of the unsmoothed pointwise discrepancy expansion at real R, and still leaves larger near-square shifts untreated.

### Shortening the shifts before Cauchy

A further elementary optimization gives D≤A^{3/13} at A comparable to √R, under the same Dirichlet GRH. For any 1≤J≤N/Q, periodicity gives the exact identity

    Σ_h g(h)w(h)e(φ(h)) = J^{-1} Σ_h g(h) Σ_{j=1}^J w(h+Qj)e(φ(h+Qj)).

Cauchy in the unrestricted h variable now gives a diagonal contribution 1/J after division by N², and differences of length Qj with j≤J and the original integration/summation length N. Thus the gain, before summing v,n, is

    J^{-1/2}+(AJ)^{-1/12}+(AJ)^{1/12} (QF/A)^{-1/4}.

Here F_j is comparable to A j. In the critical shell, after choosing K=D² and summing the d-dyad, the three terms become respectively

    D^{5/2} A^{-1/2} J^{-1/2},
    D^{5/2} A^{-1/2} (AJ)^{-1/12},
    D^{7/4} A^{-5/12} J^{1/12}.

Take J comparable to 1+D⁵/A, reducing by a fixed constant if needed for support. For D≤A^{1/5}, use instead the previously proved bound. Above this threshold and up to A^{3/13}, J is admissible, the first term is bounded, the second is ≪D^{25/12}/√A, and the third is ≪D^{13/6}/√A. This proves the claim.

A known exponent pair (u,v) improves the last calculation. To justify the use of a monomial exponent pair with perturbed phase, take J≪ηN/Q for an arbitrarily small fixed η, and split the h range into a bounded number of dyadic intervals in its distance from the nearest integer to QR. The derivative differences of the rescaled phase are within O_P(η+D/A²+1/N) of those of a constant multiple of x^{-1/2}, to any prescribed finite derivative order P. This follows by integrating the derivative of |h−QR|^{1/2}(1+(h−QR)/(2QR))^{1/2} over the difference step, then normalizing by the step. The leading constant in the model phase is absorbed into its time scale. The non-asymptotic definition of exponent pair (e.g. the Analytic Number Theory Exponent Database, Lemma 5.2) now applies if F_j≥N. For F_j≪N, the absolute derivative is comparable to F_j/N≪1 and monotone, which gives the normalized bound O(1/F_j). In the overlap F_j comparable to N, the second derivative bound gives O(N^{-1/2}), at least as strong as the exponent pair bound. Absorbing logarithms, the correlation gain after Cauchy is

    J^{-1/2}+(AJ)^{-1/2} + (AJ)^{u/2}(QF/A)^{-(1+u−v)/2}.

The imprimitive n-sum with Q^{-(1+u−v)/2} costs K^{(v−u)/2}R^ε for v>u. Substituting J comparable to 1+D⁵/A as above, D≥A^{1/5}, K=D², the new term after the d-sum is D^{1+u+3v/2} A^{-1/2}. In particular the published Bourgain pair (13/84+ε,55/84+ε) yields D≤A^{84/359}, equivalently D≤R^{42/359}. Source: J. Bourgain, 'Decoupling, exponential sums and the Riemann zeta function', JAMS 30 (2017), https://arxiv.org/abs/1408.5794. The elementary 3/13 conclusion does not require this input.
