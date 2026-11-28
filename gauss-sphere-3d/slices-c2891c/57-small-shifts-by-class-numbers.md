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
