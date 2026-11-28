# Integer-radius means on intervals of length R^{3/5+η}

Let D(r)=#{v∈ℤ³: |v|≤r}−4πr³/3, with the closed-ball convention. Let w be a fixed nonnegative smooth function compactly supported in (0,1) with positive integral. For every η>0 and R^{3/5+η}≤H≤R,

    [∑_j w((j−R)/H)D(j)/j]/[∑_j w((j−R)/H)]
      = −π log R/[2L(2,χ_{−4})] + O_{w,η}(1).

This argument uses classical fixed-level spectral theory, the GL₂ symmetric-square lift and edge bounds, and the ordinary zero-free region for a fixed Dirichlet character. It needs no GRH. All sampled radii are exactly integers. No half-integer conclusion is asserted.

Use e(z)=exp(2πiz), χ=χ_{−4}, Γ=Γ₀(4), dμ=dxdy/y², and an inner product linear in its first argument. Write Θ=y^{1/4}θ(z) for the unitary weight-1/2 theta function. Normalize the metaplectic lift of W₄:z↦−1/(4z) by its theta multiplier J(W₄,z)=(-2iz)^{1/2}/|(-2iz)^{1/2}|, so Θ|W₄=Θ; use the compatible powers for all weights. Write E_∞^k(z,u) for the weight-k Eisenstein series with leading term y^u at ∞ and E₀^k=E_∞^k|W₄. The two singular cusps are ∞ and 0; θ decays at 1/2, and its multiplier there is nonsingular also in weights 1 and 3/2.

### 1. No unknown projection for the cubic theta

In weight 3/2 E_∞ and E₀ are regular at u=3/4. Any pole in 1/2<Re u<1 is a residual L² eigenfunction. At u=3/4 its eigenvalue is 3/16, the precise lowest weight bound k/2(1−k/2). The lowering-operator norm identity makes it holomorphic. An L² holomorphic form of weight 3/2 must vanish at the cusps. But multiplication by θ embeds S_{3/2}(Γ₀(4),vθ³) into S₂(Γ₀(4))=0, since X₀(4) has genus zero. At u=3/4 subtract E_∞^{3/2}+E₀^{3/2} from Θ³. At both singular cusps the y^{3/4} terms cancel, leaving O(y^{1/4}); at 1/2 there is exponential decay. The difference is L² with the same eigenvalue and therefore zero by the same argument. Consequently the exact scalar identity in these cusp phases is

    Θ³ = E_∞^{3/2}(.,3/4)+E₀^{3/2}(.,3/4).

The independently available vector-valued statement is the three-square example in Herrero–Imamoğlu–von Pippich–Schwagenscheidt, “Special values of Green's functions on hyperbolic 3-space,” §3.1 (the e₀-component is θ³).

Similarly in weight 1 the bottom of the L² spectrum is at least 1/4. Thus no residual poles with u>1/2 occur, in particular not at u=1. There is also no L² eigenfunction precisely at 1/4: the same norm identity makes it holomorphic, and multiplication by θ² embeds S₁(4,χ) into S₂(4)=0. Consequently the weight-one cusp parameters are real and bounded away from 0. Subtract

    V=Θ³ conjugate(Θ)−E_∞^1(.,1)−E₀^1(.,1).

At ∞,0 the y terms cancel, leaving O(1) as y→∞, and the nonsingular cusp causes no growth. V is L² and Fricke-invariant under the chosen weight-one slash. Its inner product against any cusp form equals that of Θ³ conjugate(Θ), since Eisenstein series pair to zero with cusp forms by unfolding their zeroth Fourier coefficient and continuation.

### 2. The reverse-unfolding identity with all archimedean factors

Let f be an L²-normalized weight-one Hecke–Maaß newform of level 4, central character χ, and spectral parameter t>0. Use the expansion

    f(z)=∑_{n≠0}ρ_f(n) W_{sgn(n)/2,it}(4π|n|y)e(nx),
    ρ_f(±n)=ρ_f(±1) λ_f(n)/√n,  n≥1.

Because χ is primitive all forms are new; f|W₄ is another normalized Hecke newform (not assumed proportional to f). For well-defined phases any Fricke pseudo-eigenvalue is already inside ρ_{f|W₄}(−1). Set

    U_f(s) = ∑_{a≥1} λ_f(a²)/a^s.

In its half-plane of absolute convergence and then by analytic continuation,

    U_f(s)= [L^{(2)}(s,Sym² f)/ζ^{(2)}(2s)] [1−λ_f(2)^2 2^{−s}]^{−1}.

Here superscript (2) means the factor at 2 is removed. The good-prime formula follows from the Satake parameters αβ=χ(p), χ(p)^2=1. At 2 the newvector Hecke relation is λ_f(2^j)=λ_f(2)^j. Its absolute value is ≤1 at this fixed conductor: a complementary-series local representation would have the two inducing characters equal up to opposite real powers, forcing equal finite conductors and a central-character conductor strictly smaller than the representation conductor if they are ramified; generic tempered local factors have this bound. Thus its square-index local factor at one is bounded uniformly.

U_f is holomorphic at 1. In fact a pole of Sym² there would force self-duality, via Rankin–Selberg and the factorization L(f×f)=L(Sym² f)L(χ). A representation with central character χ could be self-dual only if f≅f⊗χ. At the real place this is impossible for t>0: the two principal-series characters have distinct imaginary exponents ±it and opposite parities; tensoring with sgn changes each parity and cannot permute the exponents. The possible t=0 was excluded above. The fixed-level degree-three convexity bound at Re s=1, or the usual edge bound for isobaric constituents, therefore gives |U_f(1)|≪ε(1+t)^ε. In the possible dihedral, non-self-dual case any isobaric constituents have no pole at one; bounded-conductor degree-one factors with spectral t away from a pole also satisfy this bound. In fact the ramification at level 4 precludes nontrivial real-quadratic inductions here.

For Re u initially large unfold

    J_f(u)=∫ f(z)Θ(z) conjugate(E_∞^{3/2}(z,conjugate(u))) dμ.

The x-average selects the indices n=−a², with multiplicity two and no a=0 term. After t'=4πa²y, the y-integral uses

    ∫₀^∞ e^{−t'/2}W_{−1/2,it}(t') (t')^{v−1}dt'
       = Γ(v+1/2+it)Γ(v+1/2−it)/Γ(v+3/2),
    v=u−3/4.

Thus the exact continuation is

    J_f(u)=2 (4π)^{3/4−u} ρ_f(−1)
         Γ(u−1/4+it)Γ(u−1/4−it)/Γ(u+3/4) · U_f(2u−1/2).

Cusp decay means the left side continues wherever E_∞^{3/2} is regular. For the 0-cusp integral change variables by W₄; Θ is invariant and f becomes f|W₄. Hence at u=3/4,

    ⟨f,V⟩ = [2 Γ(1/2+it)Γ(1/2−it)/Γ(3/2)]
       [ρ_f(−1)U_f(1)+ρ_{f|W₄}(−1)U_{f|W₄}(1)].

This period has no auxiliary residue or regularization. Only the later *continuous-spectrum* period needs regularized unfolding.

For the spectral sum, individual equality of f and its Fricke image is unnecessary. Put ν_f=πt |ρ_f(1)|²/sinh πt. Humphries, “Density theorems for exceptional eigenvalues for congruence subgroups,” Lemma 4.2, identifies ν_f with the inverse Rankin–Selberg residue up to a fixed factor, and gives |ρ_f(−1)|=t|ρ_f(1)|. Therefore for d=±q,

    |ρ_f(d)⟨f,V⟩| ≪ε q^{−1/2} |λ_f(q)| (1+t)^{ε+1_{d<0}}
                   [ν_f+(ν_fν_{f|W₄})^{1/2}].

This follows explicitly from (π/cosh πt)t|ρ_f(1)ρ_g(1)|=tanh(πt)(ν_fν_g)^{1/2} for g=f or f|W₄. Global spectral large sieve then gives a bound Oε((qT)^ε T(T²+q)^{1/2}) for the sum of the displayed λ- and ν-factors over t≤T. For the cross term use Cauchy with ∑ν_f|λ_f(q)|² and ∑ν_{f|W₄}; the Fricke images form an orthonormal Hecke basis, so the latter sum is O(T^{2+ε}). These are the classical fixed-level Hecke–Maaß spectral large sieve bounds (equivalently the large sieve for normalized Whittaker coefficients in fixed integral weight).

### 3. Continuous period, including the auxiliary constant

The following direct computation checks the continuous identity unconditionally; a fixed-character zero-free region is sufficient.

For integer weight 1, the primitive-row expression for E_∞ at ∞ is (sum over signs divided by two)

    (1/2)∑_{(4c,b)=1} χ(b)y^u/[|4cz+b|^{2u−1}(4cz+b)].

After the chosen Fricke transform, E₀ has the primitive-row expression

    i·4^{−u}(1/2)∑_{(4c,b)=1}χ(b)y^u/[|bz−c|^{2u−1}(bz−c)].

In the latter formula b is odd. Removing coprimality contributes 1/L(2u,χ) in either formula. In E_∞, the zeroth Fourier coefficient is exactly y^u since the sum of χ over the reduced additive residues mod 4c vanishes. In E₀ the zeroth Fourier coefficient at ∞ is Φ(u)y^{1−u}, with

    Φ(u)=4^{−u}√π Γ(u)/Γ(u+1/2) · L(2u−1,χ)/L(2u,χ).

For this calculation use ∫_ℝ (x+iy)^{-1}|x+iy|^{1−2u}dx=−i y^{1−2u}√π Γ(u)/Γ(u+1/2), and sum the positive odd b. In particular Φ(1)=π/(8L(2,χ))=:c. Since the constant Fourier coefficient of Θ³conjugate(Θ) is y+2y∑_{a≥1}r₃(a²)e^{−4πa²y}, the exact coefficient of V is V₀(y)=g(y)−c, where

    g(y)=2y∑_{a≥1}r₃(a²)e^{−4πa²y}.

This verifies which constant is subtracted. As y→∞, V₀→−c, so simply integrating g and ignoring the subtraction before continuation would diverge at y=0. Define Z(w)=6(1−2^{1−w})ζ(w)ζ(w−1)/L(w,χ), the square series. The residue of Z at w=2 is π²/(2L(2,χ)), and the apparent pole at w=1 cancels against 1−2^{1−w}. Unconditionally g(y)−c≪_B y^{1/2}(log(2/y))^{−B} as y→0. Indeed, truncate its Mellin inversion at height T=K log(2/y) on Re u=2 and shift to Re u=1/2−c₁/log(3+T). The classical fixed-χ zero-free region for L(2u,χ), taken with a smaller c₁ inside it, bounds its reciprocal by a power of log(3+T). Fixed bounded heights are included by taking c₁ small, since L(1+it,χ) never vanishes. The sole pole crossed is at u=1. Stirling controls the horizontal integrals and initial tails by O(y²) for fixed large enough K. On the new line polynomial vertical growth times the gamma factor is integrable with at worst a power of log(3+T) (the canceled zeta pole at 2u=1 causes no singularity). The resulting y^{1/2} exp(−c₁log(1/y)/log(3+T)) times a polylogarithm is smaller than the claimed bound. If GRH for χ is assumed, shifting instead to 1/4+δ gives the stronger but unnecessary error Oδ(y^{3/4−δ}). Thus the Mellin integral ∫V₀(y)y^{u−2}dy converges at u=1/2+iv and evaluates, by continuing ∫g(y)y^{u−2}dy from Re u>1, to

    2(4π)^{−u}Γ(u)Z(2u).

To identify it with ⟨E_∞¹(.,u),V⟩ without interchanging a divergent Eisenstein series: unfold an incomplete weight-one Eisenstein with compactly supported smooth height seed f(y). Its pairing with V is ∫f(y)V₀(y)dy/y². Mellin-invert its seed initially on Re u>1, continue the Eisenstein integral to Re u=1/2 (no residual spectrum, as proved above), and pair there. This wave-packet pairing is convergent since V is bounded at the cusps and Eisenstein growth there is O_t(y^{1/2}). Compactly supported smooth functions f of log y give Fourier transforms dense in the test space, identifying the two period functions almost everywhere, equivalently everywhere by continuity. This also follows from the usual truncated-Eisenstein regularization. At cusp 0 the period is identical by Fricke invariance. On the unitary line the bound is ≪ε exp(−π|v|/2)(1+|v|)^{1/2+ε}, by the functional equation for ζ(2iv) and the bounds at 1+2iv for ζ and the reciprocal fixed Dirichlet L. The expression is finite at v=0.

For clarity, the nonconstant Whittaker coefficients of the *same* Eisenstein functions, with coefficient multiplying W_{sgn(d)/2,u−1/2}(4πqy)e(dx), q=|d|, are

    ρ_∞(d,u)= 2·4^{−2u} π^u q^{u−1} [∑_{b|q} χ(d/b)b^{1−2u}]
                   /[Γ(u+sgn(d)/2)L(2u,χ)],
    ρ₀(d,u)= 4^{−u} π^u q^{u−1} [∑_{b|q} χ(b)b^{1−2u}]
                   /[Γ(u+sgn(d)/2)L(2u,χ)].

The first formula follows by grouping lower rows modulo 4b: the Fourier arithmetic factor is 2i∑_{b|q}χ(d/b)b^{1−2u}/4^{2u}. The real-line Whittaker Fourier integral contributes −i π^u q^{u−1}/Γ(u+sgn(d)/2). In the second formula the Fricke i cancels this −i, and ordinary residues modulo b leave b·1_{b|q}. These formulas also give ρ_α(d,1)≪ε q^ε. On u=1/2+iv with |v|≥1 the product of either coefficient with the continuous period therefore satisfies

    ≪ε q^{−1/2+ε} (1+|v|)^{ε+1_{d<0}}.

For |v|≤1 the coefficient is bounded by Oε(q^{−1/2+ε}) for d>0 and Oε(q^{−1/2+ε}|v|) for d<0 by 1/Γ(iv). In particular the apparent 1/|v| singularity of the negative-index gamma residue near v=0 cancels. There is no loss from the compact continuous range.

### 4. Exact seed and a normalization correction

For d≠0 take the Poincaré seed y^s e(dx) exp(−2πq y), q=|d|; its weight-one invariantization is denoted P_d(s). Unfolding against Θ³conjugate(Θ) gives

    ⟨P_d(s),Θ³conjugate(Θ)⟩
      = Γ(s)/(2π)^s ∑_{a∈ℤ, a²+d≥0} r₃(a²+d)/(2a²+d+q)^s.

Indeed the theta product contributes exp[−2π(2a²+d)y] and the seed contributes exp(−2πq y). This is the direct formula; the version with denominator 2a²+d found in Lowry-Duda's Proposition 5.3.1 differs from the seed actually given in §5.3. Without the extra decaying exponential one cannot use the following gamma quotient unchanged. The correction is harmless: define the Mellin test in X=(2a²+d+q)/A² when a∼A; it is still a smooth monotone change of variable on the specified dyadic range. For d<0 this variable is simply 2a²/A².

Against f the precise identity is

    ⟨P_d(s),f⟩=(4πq)^{1−s} conjugate(ρ_f(d))
        Γ(s−1/2+it)Γ(s−1/2−it)/Γ(s−sgn(d)/2).

The same expression with u−1/2 in place of it holds for E_α¹(u) at real u=1 and on the unitary axis (where conjugating u merely exchanges the symmetric gamma factors). It follows that the explicit regularizing term in the Dirichlet series (after multiplication by (2π)^s/Γ(s)) is

    (2π)^s(4πq)^{1−s}[conjugate(ρ_∞(d,1)+ρ₀(d,1))]
        Γ(s−1)/Γ(s−sgn(d)/2).

It has just the pole at s=1 in Re s≥1/4, residue Oε(q^ε), and polynomial growth to the left. The spectral series itself has no residual summand at level four, and the cusp parameters have no zero mode as established above. All factors in the positive and negative level-4 spectral estimates are thus accounted for. The remaining sections use exactly this corrected Mellin variable.


### 5. Exact integer samples and the two Fourier cutoffs

Write S=∑_j w((j−R)/H), which is comparable to H. Fix κ∈C_c^∞((0,1/16)), nonnegative, of integral one. At every sampled j (R<j<2R), 0<u<1/(16R) implies (j+u)²<j²+1. Hence N(j+u)=N(j) exactly, including any boundary points. As N(j)≪R³, D(j+u)/(j+u)=D(j)/j+O(1) uniformly. It suffices to estimate ∫ p(r)D(r)/r dr, where

    p(r)=S^{-1}∑_j w((j−R)/H) Rκ(R(r−j)).

The radial function v↦∫_{r≥|v|}p(r)/r dr is smooth, compactly supported and constant near zero. Poisson summation and the explicit ball transform show that the normalized average equals

    −π^{-1}∑_{n≥1}r₃(n)n^{-1}∫ p(r)cos(2πr√n)dr
    +(2π²)^{-1}∑_{n≥1}r₃(n)n^{-3/2}∫ p(r)r^{-1}sin(2πr√n)dr + O(1).

The second series is O(log(2R)/R), by integration by parts in κ and ∑_{n≤x}r₃(n)≪x^{3/2}. Write hat f(t)=∫f(x)e(−xt)dx. The first integral is the real part of

    hat κ(−√n/R)·(H/S)∑_{a∈ℤ} e(R(√n−a)) hat w(−H(√n−a)).

For n=a² with positive a the original j-average of e(ja) is identically one. The square contribution before −1/π is Z-residue log R+O(1), explicitly π² log R/[2L(2,χ)]+O(1). Here Z(s)=ζ(s−1)B(s) with B(s)=6(1−2^{1−s})ζ(s)/L(s,χ) absolutely convergent for Re s>1. Partial summation of the convolution gives ∑_{a≤x}r₃(a²)/a²=B(2)log x+O(1), ∑_{a≤x}r₃(a²)≪x². Replacing the sharp cutoff by hat κ(−a/R) therefore costs O(1).

For nonsquares insert a smooth cutoff in δ=√n−a equal to one on |δ|≤1/4 and supported on |δ|<1/3. The discarded dual a's have total kernel ≪_J H^{−J} for every n, including the region where two nearest integers are tied in distance; after summing n this costs O_J(RH^{−J}) using the κ cutoff. Thus a≥1 is the unique relevant integer, d=n−a² ≠0, and |d|≤Ca, with a²+d positive. Introduce a smooth dyadic partition on a∼A. Bounded initial a are harmless by the H cutoff. The normalized contribution from each sign of d and each A has coefficient A^{-2} times

    ∑_{a≥1} r₃(a²+d) W_d((2a²+d+q)/A²),   q=|d|.

The smooth test W_d includes the factor A²/(a²+d), both Fourier cutoffs, the dyadic and δ cutoffs, and e(Rδ). Extend W_d by zero outside the compact dyadic support in X=(2a²+d+q)/A²; its support lies inside a fixed compact subinterval of (0,∞) independent of A,d. The full Dirichlet series runs over a∈ℤ; on these supports a=0 never appears, and one divides its sum by two to recover a≥1.

Put F=1+Rq/A and P_B=(1+Hq/A)^{−B}(1+A/R)^{−B}. The Mellin transform Ψ_d(s)=∫W_d(X)X^{s−1}dX satisfies on every fixed vertical strip, for any B,J,

    |Ψ_d(σ+iτ)| ≪_B P_B F^{−1/2}           for cF≤|τ|≤CF,
    |Ψ_d(σ+iτ)| ≪_{B,J} P_B(1+F+|τ|)^{−J} otherwise when F is large.

Here c,C are fixed positive constants chosen to cover the full stationary range; when F=O(1), a uniform Schwartz bound applies. In log X, smooth amplitude derivatives cost no more than P_B by the rapid decay of κ and w, after raising the initial decay orders. For A larger than a fixed constant, |d|≪A makes δ=(d/(2a))(1+O(q/A²)); on the support every log X derivative of the relative error is O(q/A²). The first two log X derivatives of Rδ have magnitude comparable to Rq/A. Explicitly the leading log derivatives are −Rδ/2 and Rδ/4. This proves the displayed bounds by integration by parts and the second-derivative test and gives Ψ_d(1)≪P_B F^{-J}. Finitely many small A are bounded directly using H^{-J}.

### 6. Shift separately in each spectral parameter

For each d apply Mellin inversion on any line Re s>2, with factor A^{2s−2}Ψ_d(s) and the spectral expansion from §§1–4. On that line the spectral sum/integral may be inserted under the Mellin integral: the gamma product decays exponentially in |t_j|−|Im s| when positive, all coefficients have polynomial spectral growth by §§2–3, and Ψ_d is rapidly decreasing for fixed A,d. For EACH t_j (and EACH v in the continuous integral), shift the Mellin line to σ₀=1/4, crossing s=1/2±it_j (or s=1/2±iv). The regularizer has instead its pole at s=1. This termwise shift avoids passing a contour through the continuous spectral line. Stirling plus the estimates below justify resumming the new line and the residues by absolute convergence. The case v=0 can either be omitted as a set of measure zero or obtained by taking the joint residue limit. There is no cusp parameter 0 and no complementary eigenvalue by §1.

For ε_d=sgn d, the absolute gamma quotient at s=1/2+it is

    |Γ(2it)/[Γ(1/2+it)Γ((1−ε_d)/2+it)]|.

For |t|≥1 it is ≪(1+|t|)^{−1_{d<0}}. Multiplying by the signed coefficients from §2 or §3 cancels this factor. At small |v| in the continuous spectrum the quotient is bounded for d>0, and O(1/|v|) for d<0; in the latter case the continuous Fourier coefficient has already been shown to be O(q^{−1/2+ε}|v|). The product is locally integrable without using cancellation between the two residues.

The magnitude A^{2Re s−2}q^{1−Re s} of the remaining factors on the residues is A^{-1}√q. With the q^{-1/2} in the spectral coefficient and the factor F^{-1/2} from Ψ_d, the sum of both residues over all cuspidal and continuous parameters is

    ≪_ε (qF)^ε P_B A^{-1} F^{-1/2} · F(F²+q)^{1/2}
    ≪_ε (qF)^ε P_B (1+A/R)^{1/2} A^{-1}F^{3/2}.

Here the global large sieve in §2 bounds the sum on |t|≤CF; for |t|>CF use the rapid Mellin decay and dyadic summation with that same inequality. The continuous spectrum has length O(F) rather than the O(F²) spectral count and is covered by the same majorant. The last inequality uses q/F²≤A/R.

For precision, the positive-index gamma quotient on the new line σ=1/4, near |τ|=|Im s|∼F and |t|≤C'F, is bounded by

    C F^{1/2−σ}(1+||τ|−|t||)^{σ−1} exp(−π max(|t|−|τ|,0)).

This follows by Stirling directly, including the bounded transition region, since σ−1/2=−1/4 is not a gamma pole. Its τ-integral on |τ|∼F is O(F^{1/2}) because σ>0. Multiply by the stationary bound P_B F^{-1/2}. For d<0 the extra denominator factor s−1/2 is of size comparable to F here, while the Fourier coefficient carries (1+|t|); since |t|≲F the same bound follows. Outside the τ-band the rapid Ψ decay (and, for |t|≫F, the gamma exponential or Ψ decay at |τ|≳|t|) gives a summable dyadic tail with arbitrary polynomial saving. For F=O(1) use τ-Schwartz decay and the same Stirling exponential. Hence the new line after summing spectra costs

    ≪_ε (qF)^ε P_B (1+A/R)^{1/2} A^{−3/2} q^{1/4} F².

The extra q^{1/4} is q^{1−σ}q^{−1/2}. The explicit Eisenstein residue at s=1 is Oε(q^ε P_B F^{-J}). Its shifted line is at most Oε(A^{−3/2} q^{3/4+ε} P_B), since Γ(s−1)/Γ(s−ε_d/2) is O((1+|τ|)^{−1/2}) or better; this fits the preceding new-line bound after allowing a fixed extra power of 1+A/R. Factors depending only on A/R are absorbed into P_B by choosing its initial B higher.

### 7. Summation and the exponent

For H≤A≤R, sum q≥1 with (1+Hq/A)^{−B}. The residue and new-line bounds above give respectively

    ≪_ε R^ε R^{3/2}/H^{5/2},
    ≪_ε R^ε R² A^{−1/4}/H^{13/4} ≤ R^ε R²/H^{7/2}.

For A<H, the corresponding estimates gain factors (A/H)^{B−5/2} and (A/H)^{B−7/2}, respectively, by extracting (A/H)^B from the q sum. For A>R the same power calculation holds, with rapid decay in A/R that can absorb all the indicated polynomial factors. Precisely, q≪A, F≪1+R, and (qF)^ε is absorbed by R^{O(ε)} times a fixed power of 1+A/R. Summing the dyadic A costs at most an additional logarithm, absorbed by R^ε. The explicit s=1 residues have bounded total with no R^ε loss: for A≤R use ∑_q q^ε(1+Rq/A)^{-J}≪(A/R)^J, and for A>R use ∑_q q^ε(1+Rq/A)^{-J}≪(A/R)^{1+ε} against the κ cutoff. All discarded and sine terms were bounded in §5. Consequently the nonsquare contribution is

    O_{w,ε}(1+R^ε [R^{3/2}/H^{5/2} + R²/H^{7/2}]).

For H≥R^{3/5+η} choose ε sufficiently small depending on η. The first power is then bounded (in fact decays); at H=R^{3/5} the second is already R^{−1/10}. The dyadic square term in §5 proves the stated mean. In particular each such window contains an integer j with D(j)/j ≤−π log R/[2L(2,χ)]+O_{w,η}(1). This argument concerns a signed mean on exactly integral radii and supplies no uniform pointwise upper estimate.

References for independent checking:

* D. Lowry-Duda, On Some Variants of the Gauss Circle Problem, Chapter 5: https://arxiv.org/abs/1704.02376 . In particular compare the seed in §5.3 with the shifted-series formula, and compare (3.14) with the independent constant-term computation above.
* S. Herrero, Ö. Imamoğlu, A.-M. von Pippich, and M. Schwagenscheidt, Special values of Green’s functions on hyperbolic 3-space, §3.1, rank-three example: https://people.math.ethz.ch/~oezlemi/pdf/papers/HIPS-Traces_Greens_function.pdf .
* P. Humphries, Density theorems for exceptional eigenvalues for congruence subgroups, Algebra & Number Theory 12 (2018), Lemma 4.2: https://msp.org/ant/2018/12-7/ant-v12-n7-s.pdf .
* B. Topacogullari, The shifted convolution of generalized divisor functions, Lemma 2.9: https://d-nb.info/1130400832/34 . With fixed level 4, weight one, cusp ∞, this gives ∑_{t_j≤T} ν_j|λ_j(q)|²≪T²+(qT)^ε√q, stronger than the T²+q needed here.
* S. Drappeau and A. Nordentoft, Central values of additive twists of Maass form L-series, §2 and §5 on arbitrary-weight Maaß newforms and Fricke involutions: https://drappeau.perso.math.cnrs.fr/documents/maass-modsymb.pdf .

Related literature on symmetric-square periods and square shifts: Olga Balkanova, Izvestiya Mathematics 87 (2023), 641–682, https://doi.org/10.4213/im9330e . The spectral argument above is a working derivation for independent verification.
