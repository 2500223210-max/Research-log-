# Harmonic square-prefix completion for the integer critical shell

This calculation returns to the original harmonic Kuznetsov weights, before any adjoint unweighting. It treats the principal cuspidal part for signed shifts d=±q≠0 on a dyadic block a∼A, q∼D, at integer radius R, most cleanly when A,D are comparable to R, a/R and q/R bounded above and below and the offset from the nearest integer x=|sqrt(a²+d)−a| has smooth compact support in (0,1/2). Constants in harmless smooth cutoffs are fixed. The output after division by the external A factor is O(R^ε) for this block. The precise status of other blocks, real continuous spectra, nearest-integer cutoffs and noninteger radii is given below.

### Exact summation of the signed Mellin spectrum

Set C=(2a²+d+q)/(2q)>1, u=1/2+it, κ=sgn d. The Mellin quotient in the prior period audit is Γ(s−u)Γ(s−conj u)/[Γ(s)Γ(s−κ/2)]. For the inverse kernel at C the full upper-pole family adds to the first residue times
     
    ₂F₁(1−u,1−u+κ/2;1−2it;1/C).

This follows by the residue formula at u−j and Γ(w−j)=(−1)^jΓ(w)/(1−w)_j. One may verify the Barnes inversion without a large left-contour estimate uniform in t: for each fixed t>0 integrate against a compactly supported smooth C-test with C>1; shift the contour to −L−θ along half-integers avoiding poles. The reflection formula turns the gamma quotient there into a product of ratios at positive real part L and sine quotients uniformly bounded at fixed t, up to a polynomial in |s| with t-dependent constant. The Mellin test decays in Im s after IBP, with polynomial L cost and exponential (inf C)^{-L}; hence the remainder tends to zero. The resulting power series converges absolutely for 1/C<1 and the two polar families exhaust the kernel. The threshold t=0 must be treated as the two-branch limit in continuous spectra; there are no such cusp forms in the audited level-four space.

With a₀=1/2−it the two quadratic evaluations are

    ₂F₁(a₀,a₀+1/2;2a₀;z)=(2/(1+sqrt(1−z)))^{2a₀−1}/sqrt(1−z),
    ₂F₁(a₀,a₀−1/2;2a₀;z)=(2/(1+sqrt(1−z)))^{2a₀−1}.

They follow by substitution into the Gauss differential equation and the analytic initial value at zero. Using Γ(2it)/[Γ(it)Γ(1/2+it)]=2^{2it−1}/sqrt π, the carrier (4C)^{it} is replaced by (sqrt C+sqrt(C−1))^{2it}. For either sign this equals (sqrt q/x)^{2it}, hence EXACT separation q^{it}x^{−2it}. The remaining positive-sign amplitude is (1−1/C)^{-1/2}; the negative sign has the audited extra 1/(it) and no such amplitude. The other branch is obtained by conjugating the gamma parameters. This calculation makes no truncation at the first pair of poles.

Write X₀=D/A, T=RX₀, x=X₀v, q=Dξ. The inverse coordinates a=(q−κx²)/(2x), sqrt(a²+d)=(q+κx²)/(2x) show by differentiation that the remaining normalized kernel is a smooth function of ξ,v on fixed positive compact intervals. The external normalization A^{-1} is exactly as for the first residues; the new square-root factor is uniformly smooth here. In particular ratios of real powers of q,a in this statement are included in the smooth weight. The sharp ball's cosine contributes a linear phase ±2πR x; diagonal mollifier side phases depending smoothly on radius noise give smooth amplitude at A∼R.

### Applying the ordinary GL₂ functional equation at a spectral parameter

For the upper branch the v phase is −2t log(X₀v)±2πT v. Only the + sign has a positive saddle for t>0; the other has arbitrary decay. Stationary phase in v gives T^{-1/2}, with carrier (πR/t)^{2it}e^{2it}, at v=t/(πT); after this carrier is extracted the stationary symbol has bounded derivatives in t/T and in ξ to all fixed orders, including its asymptotic remainder after multiplication by any fixed power of T (by taking enough stationary-phase terms). Nonstationary t outside an enlarged fixed T-dyad has arbitrary joint decay; small T can instead be treated directly. The exact x-kernel means the saddle is independent of q. Mellin-separate ξ at z, leaving D^z L(z−it,conj f) and the stationary symbol, rapidly decaying in Im z with all fixed derivatives.

On Re z=−J (fixed J>0) apply the standard level-four functional equation and expand the dual L-function in n. The high gamma ratio times the conductor supplies, apart from a bounded symbol and fixed parity constant,

    (4/π²)^{it}(t/e)^{2it} t^{1/2−z}.

For bounded Im z this follows from Stirling with all derivatives in t/T; for |Im z| beyond a small power of T, use the arbitrary Mellin decay and polynomial gamma estimates on that line (exponential parts of real gamma ratios cancel, because each ratio pairs opposite imaginary parts with the same absolute value). The low real gamma ratio is a meromorphic function of z alone, bounded polynomially on each chosen negative line. The corresponding dual coefficients are λ_f(n)n^{z−1−it}, possibly conjugated on the opposite branch. Combining with the saddle, T^{-1/2} is canceled by t^{1/2} up to a smooth factor. The net carrier is EXACTLY (4R²/n)^{it}, with a residual smooth symbol (in particular the inverse powers from Stirling do not introduce another large linear phase). The length of n is T/D=R/A: the weight for each n is O_J(n^{-1}(1+nD/T)^{-J}) when nD/T≥1, with the same derivative estimates. For nD/T≤1 use the line Re z=−ε at a harmless factor (T/D)^ε. This gives a linear combination of smooth tests at spectral scale T, frequency ±log(4R²/n), times the Dirichlet weight 1/n. For the critical shell n above R^ε has negligible total cost for sufficiently high cutoff, and all n costs denoted n^{O(1)} can instead be summed using arbitrary large J. Dependence on parity is resolved into the two coefficients 1 and ε_f. All functional-equation roots and the Fricke contribution are as in sphere-parity-fricke.md.

### Prefix with harmonic normalization retained

The natural coefficient here is ν_f U_good(1), where U_good=Σ_{b odd}λ_f(b²)/b by continuation. Use its exponential prefix of length P=T², with the old *harmonic* mean-square tail ≪T^{2+ε}/P^{1−ε} from four-sevenths-kuznetsov.md (removing the 2-factor uses a bounded local polynomial). Since ∑ν_f |λ_f(n₀)|²≪T^{2+ε}+sqrt(n₀)(n₀T)^ε, replacing this factor costs O_n(T^{2+ε}/sqrt P)=O_n(T^{1+ε}) on the given critical dyad before A^{-1}. No inverse adjoint Euler series is being expanded. Coefficients μ(2)^{2j} from the smooth local multiplier have size O(2^{−|j|}) and the tail |j|≫log R can be discarded by the Weyl bound. If n=2^e n₀, n₀ odd, combine μ^{±e+2j} with λ_f(n₀) or its conjugate into λ_f(n') or its conjugate, n'=2^{|2j±e|}n₀. The switch of conjugate orientation uses λ_f(n₀)=χ(n₀)conj λ_f(n₀). Since b is odd and λ_f(b²) real, attach every 2 factor to n', leaving a primitive quadratic b-index on the geometric side. Let γ=sqrt(n'/n), so γ≤2^{|j|} times at most a polynomial in n and γ^{-1}≪n^{O(1)}.

The Kuznetsov formula at (∞,∞) now has c≡0 mod4, finite sum S_χ(±b²,n';c), x_B=4πb sqrt(n')/c. At two positive indices its spectral coefficient (sqrt n' b)ρ_f(n')conj ρ_f(b²)/coshπt is proportional to ν_f λ_f(n')λ_f(b²)tanh(πt)/t. At opposite signs ρ_f(−m)=iε_f tρ_f(m) introduces the parity and removes the 1/t. Thus the required parity-free spectral test is t times the smooth packet (up to a smooth coth factor); for the parity term use opposite signs and the packet itself. Their exact cosine/sine inversions in four-sevenths-kuznetsov.md give geometric kernels proportional to

    x_B∫ G(u) sinh u cos(x_B cosh u)du;   x_B∫ G(u) cosh u cos(x_B sinh u)du.

For the first use the odd extension of the packet and its sine transform to realize t h(t) on t>0; for the second use its even extension and cosine transform. The holomorphic transforms for the first vanish by the same Bessel-Laplace identity already audited. The artificial continuous contribution after Cauchy or direct bounds for the Eisenstein coefficients is O(T^{1+ε}(b n)^ε) per b before 1/b; unitary Hecke values at 2 are harmless. The standard dyadic approximation by smooth compact length tests can be used here.

### Bessel carrier and exact b completion

Write u₀=log(2R/sqrt n). The positive-length Fourier symbol is G(u)=T g(T(u−u₀)) with a Schwartz g, uniformly in the dyadic variables; a reflected packet at −u₀ is equivalent by symmetry. On x_B e^{u₀}∼T expand x_B sinh or cosh(u₀+y/T) around u₀. After extracting the constant sinusoid exp(±i x_B sinh u₀) or exp(±i x_B cosh u₀), all normalized derivatives of the remaining function of x_B e^{u₀}/T are bounded to fixed orders; the kernel height is O(T). Its real carrier as e(±L b/c) is

    L=2R sqrt(n'/n) ± sqrt(nn')/(2R).

The slow symbol can have rapid tails above the effective x_B range, by integration by parts in y. Below a sufficiently small fixed fraction of T, Taylor expansion to arbitrary order gives O_J(T^{-J}x_Be^{u₀}): every main term is a derivative of the original smooth spectral envelope evaluated outside its compact t/T support. The same expansion works with arbitrarily many normalized derivatives on a slightly enlarged main range. Equivalently truncate a tail and take a symbol expansion of arbitrary fixed order. Thus on b∼B the relevant c-scale is C₀=Bγ R/T, and in the critical A,D∼R case C₀∼Bγ. The amplitude after taking out T and e(±Lb/c) is smooth with b-derivatives on scale B. The 1/b factor and the exponential prefix are also smooth on this dyad.

Define M_c(r)=Σ_{b mod c, b odd} S_χ(σ b²,n';c)e(rb/c), σ=±1. Then

    |M_c(r)| ≪_ε c^{1+ε} gcd(c,r²−4σ n')^{1/2}.

To check this, open the twisted Kloosterman sum and complete the quadratic b Gauss sum. At an odd p^a||c the first Gauss sum contributes p^{a/2}, a character (unit/p)^a, and a phase in the inverse unit with numerator proportional to 4σn'−r². The remaining Gauss or Ramanujan sum is ≪p^{a/2}gcd(p^a,r²−4σn')^{1/2}: for the quadratic character induced from p it vanishes unless p^{a−1} divides the numerator and has size at most p^{a−1/2}, and for the principal character it is a Ramanujan sum. CRT rescales the determinant discriminant by a unit square. For 2^a||c with a≥2 the primitive quadratic Gauss sum vanishes for odd linear coefficient and otherwise gives O(2^{a/2}) times a bounded linear combination of unit characters mod 8 and a phase with numerator involving (r/2)^2. The conductor of the remaining unit characters is ≤8, including χ₋₄: elementary completion then bounds them by O(2^{a/2}gcd(2^a,r²−4σn')^{1/2}), allowing the fixed powers of 2. Restricting to odd b uses half the difference of the unrestricted sums at r and r+c/2. Their squared discriminants agree modulo c since 4|c. This establishes the estimate also at squareful c.

After Poisson in b the residual Fourier symbol decays as (1+|r∓L|B/c)^{-J}. This only involves a real carrier L; integrality is unnecessary here. At each dyadic C∼C₀, the net prefactors from φ, 1/(bc), b-Poisson and M_c are T/(Bc) times B/c times c^{1+ε}, or T c^{-1+ε}. For each r with nonzero discriminant use Σ_{c∼C}gcd(c,r²−4σn')^{1/2}/c ≪_ε (C(1+|r²−4σn'|))^ε by divisors. The r sum costs O(1+C/B). Exceptional r²=4σn' lie ≫Rγ from the carrier and hence ≫T in the normalized alias scale C/B, permitting arbitrary decay; for |j|≪log R absolute polynomial costs are absorbed. The resulting arithmetic prefix per dyadic b interval at A,D∼R is

    O_ε(T R^ε (1+γ)).

The factor γ≤2^{|j|}n^{O(1)} is canceled in summing the geometric 2^{- |j|} weights up to |j|≪log R; at critical A∼R all n^{O(1)} costs are summable against the dual cutoffs. Summation over dyadic b and division by A gives O(R^ε). The same b bound with 1+γR/T applies if A∼R but D is small and T grows, with a special check of very small t and no stationary inversion required when T is bounded.

This argument controls the genuine cuspidal spectral part of smoothly localized off-square shifts, including the full gamma quotient, in the integer critical shell. It has not estimated the regularizing Eisenstein counterterms in every shell, unsmoothed nearest-integer boundaries across all scales, or the sum with arbitrary noninteger center R. In particular for R=j+τ the original radial exponential also contains e(τa) after the integer translation, which is different from the harmless fractional part of L in the final Poisson step. For smaller A a straight application yields approximately R/A after normalization, before any savings in the c and dual n averages; this is a real gap to a uniform pointwise proof.
