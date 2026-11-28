# Arithmetic reciprocity of a stationary denominator block and a fourth-moment consequence

This note uses the GRH singular-series truncation, the original quadratic-root direct pair spacing, and the stationary linearization RMS bound developed in the three integer-radius-rms notes. It keeps the Gauss phases that an arbitrary coefficient envelope loses. All q-blocks below have a smooth dyadic cutoff. A symbol can depend on fixed test functions. Bounds absorb a factor R^ε and constants for a fixed rational sampling shift as indicated.

Write e(x)=exp(2πix), G(a;q)=Σ_{x(q)}e(ax²/q), and

    A_q(n)=q^{-3} Σ_{a(q)}^* G(a;q)^3 e(−an/q).
    
Let 1≤M≤R, H=R/M, and R≲s≲R with fixed positive comparability constants (in particular s∈[R,2R]+[−1,2]). For an admissible compact radial symbol W set
    
    F_{M,P}(s)=Σ_n n^{-1/2} W(√n/M)e(s√n)
                     Σ_q η(q/P)·2π A_q(n)
    
for P a dyadic parameter ≥1. The two most useful pointwise upper bounds are

    |F_{M,P}(s)| ≪_ε R^ε min(M/√P, √(H/P)),
    
for P of polynomial size in R. The first follows immediately from smooth dyadic GRH truncation on n≈M². The second has a proof by two Poisson transformations. Both estimates are uniform over real s. Neither drops the n=0 contribution to a nonprincipal character without checking it: the second argument samples the original singular series only near n=s², a positive number.

## Exact parity and Gauss factors

The scalar Poisson transform in n from the preceding RMS note has stationary phase e(s²/(4z)), z=k+a/q≈H, and amplitude
    
    √2 e(−1/8) z^{−1/2} · complex smooth symbol.
    
This follows exactly by Fourier inversion of W and the Gaussian oscillatory integral; insert a smooth stationary-range cutoff z/H. The discarded portion contributes O_A(R^{-A}) for each P of fixed polynomial size by nonstationary integration by parts. The remaining symbol is smooth with uniformly bounded derivatives of every fixed order in the rescaled ratios q/P, z/H, s/R: the integral involves only sv/(2Mz) and v²/(4M²z) with a Schwartz v-weight. In the stationary part put d₀=kq+a>0 (so d₀≡a mod q, in the sign convention of A_q above). For fixed q the surviving d₀ are all the positive integers in the support coprime to q, with multiplicity one. This uses the original complete set of reduced numerators a modulo q and all k.

After omitting the common Fresnel scalar, the arithmetic factor is
    
    2π q^{-3}G(d₀;q)^3 z^{-1/2}.
    
The following two exact identities describe it.

* q odd. Set c=q, d=4d₀, so z=d/(4c). Then the displayed factor is 2π(1−i)G(c;d)/(cd). Indeed G(d₀;q)=ε_q(d₀/q)√q, and G(c;4d₀)=(1+i)ε_c^{-1}(4d₀/c)√(4d₀), with ε_c=1 or i for c≡1 or 3 mod 4. In particular ε_c³=ε_c^{-1}. Here 4|d and the condition (c,d)=1 enforces odd c.
* 4|q. Set c=q/4 and d=d₀, so d is odd and z=d/(4c). The factor is −π(1−i)G(c;d)/(cd). To check it use G(d;4c)^3=−8c G(−d;4c) and G(−d;4c)=(1−i)√(4c/d)G(c;d). Both follow directly from the preceding standard Gauss evaluations, with Jacobi/Kronecker symbols for a negative numerator. Here c may be even, subject only to (c,d)=1.
* When q≡2 mod 4 the unit Gauss sum vanishes. The formulas include q=1 and d=1 with the usual unit-group convention.

In each branch c≈P up to a fixed factor, d≈N=HP, and the phase is e(cs²/d). Thus a single block is a constant times

    Σ_{d∼N, parity} d^{-1} Σ_{(c,d)=1} G(c;d)c^{-1}
                    e(cs²/d) W_1(c/P,d/N;s/R).
    
The two branches may have different fixed scales/supports in W₁. All indicated rescaled derivatives are bounded. This description keeps the common Gaussian phase rather than replacing the arithmetic by unrelated complex coefficients.

## Complete the numerator

Write s²=n₀+β with n₀ the nearest integer and |β|≤1/2. Incorporate e(βc/d) and P/c into W₁; this preserves the bounds, since P/d≈1/H. Poisson summation on each c-class modulo d transforms the last display into a constant times

    Σ_{ℓ∈Z} Σ_{d∼N, parity} d^{-1} K_d(n₀+ℓ)
                      W_2(d/N,ℓ/H;s/R,β),
    K_d(n)=d^{-1}Σ^*_{c(d)} G(c;d)e(cn/d).

Here W₂ and any fixed number of derivatives in d/N are bounded by O_B((1+|ℓ|/H)^−B). In detail the Poisson dual weight is the Fourier transform in c/P at argument Pℓ/d; differentiating in d/N and integrating by parts establishes the indicated Schwartz bounds.

The unit-frequency trace is exactly the original three-square coefficient in both parity branches:
    
    K_d(n)= d A_d(n)          (d odd),
    K_d(n)=−d A_d(n)/2        (4|d).

For odd d use G(c;d)^3=dG(−c;d); for 4|d use G(c;d)^3=−2dG(−c;d). Replacing c by −c in A_d gives the identities, with no squarefreeness required. Equivalently K_d(n)=Σ_{v|d}μ(d/v) ρ_v(−n), where ρ_v counts scalar square roots. Thus the sign factors in the two branches even yield the same overall constant after the K_d substitution, although the dyadic cutoff in c retains its branch.

For n≈R², the GRH dyadic singular-series truncation bounds Σ_{d∼N, parity} A_d(n)W₂ by O_ε(R^ε N^{-1/2}(1+|ℓ|/H)^−B). The odd-only series has the same Mellin strip: omit the factor at 2 directly in the Euler product, using the odd factors and the bounded missing zeta Euler factor. Since A_{2 mod 4}=0, the restriction 4|d is the difference of the unrestricted and odd series. Dyadic smooth weights require no Mellin pole term because they vanish near zero. When |ℓ| is large enough that n₀+ℓ fails to be comparable to R², its distance from zero in ℓ-space is ≫R², and absolute summation using |A_d(n)|≪d^{-1/2} and arbitrary B gives O_A(R^{-A}); here H≤R and N is polynomial in R. Thus no special n≤0 character input is needed. Summing ℓ gives H/√N=√(H/P), as claimed. Taking a polynomially large upper cutoff P≤R^C and discarding the remaining original series by the GRH pointwise coefficient truncation incurs a negligible error.

## Direct RMS and scalar exponent-pair estimates

Let ||·||_p denote the normalized discrete L^p norm at s=j+τ for R≤j≤2R and fixed rational τ. Real shifts are permitted in the first RMS bound and in all supremum bounds. Put L=max(1,M/√R). The previously established direct spacing estimate, applied to this smoothed q block, gives
    
    ||F_{M,P}||₂ ≪ R^ε L/√P.

Indeed the coefficient of e(s√n) is O(R^ε/(M√P)) by GRH. The finite stationary linearization estimate in the RMS notes also gives
    
    ||F_{M,P}||₂ ≪_τ R^ε (1+H√(P/R))
    
at least when HP≪_τ R. This is sufficient: it is used only when P≤M²/R, which implies HP≤M≤R. The estimates can be combined to give exponent −max(0,p/2−v) when P=R^p and v=max(0,log_R(M)−1/2).

For an exponent pair (κ,λ) put U=H^κ M^{2λ−1}. Applied to the scalar sum with centered linear twist a n/q, smooth partial summation gives
    
    |F_{M,P}(s)| ≪ R^ε √P·U.

The phase s√n+(a/q)n on n≈M² has derivative on scale H and monomial derivatives of order ≥2; when H exceeds a sufficiently large constant, its first derivative is a small relative perturbation of the monomial derivative. Thus it is in the standard smooth exponent-pair class with first-derivative exponent −1/2, even with the centered rational linear twist. For bounded H one uses the stronger previous √(H/P) estimate directly. Each |γ_{a/q}|≪q^{-3/2} and summation over all reduced a and q≈P costs O(√P). The exponent pairs used below are Bourgain's (13/84+ε,55/84+ε) and its classical BA transform (55/194+O(ε),55/97+O(ε)). A primary source for the first pair is J. Bourgain, *Decoupling, exponential sums and the Riemann zeta function*, JAMS 30 (2017), arXiv:1408.5794; the ordinary A and B operations preserve exponent pairs.

## Optimization

Let μ=log_R M, p=log_R P, h=1−μ, v=max(0,μ−1/2), s₀=min(μ,h/2), and let u be the best upper exponent for U from the displayed pair estimates. Then
    
    ||F_{M,P}||∞ ≪ R^{ε+min(u+p/2,s₀−p/2)},
    ||F_{M,P}||₂ ≪_τ R^{ε−max(0,p/2−v)}.

Interpolation between the two norms yields the following upper exponent, uniformly in P:
    
    min(s₀/2, (s₀+u)/4, (u+v)/2).
    
For the first term use p≥0; for the second bound the smaller of the two supremum exponents by their midpoint and use ||·||₂≪R^ε. The last uses u+p/2 for the supremum and v−p/2 for RMS. The available exponent pairs give
    
    u ≤ min(13(1+μ)/84, (55−29μ)/194).
    
For μ≤1/2, v=0 and the maximal u occurs where the two lines cross at μ=1049/2479; here u/2<17/152. For μ≥1/2, use the second line. The two terms (s₀+u)/4 and (u+v)/2 have opposite monotonicity and cross where u+2v=s₀, at μ=59/114. Their common value is 17/152. This proves the conditional all-band estimate
    
    ||F_M||₄ ≪_{ε,τ} R^{17/152+ε},    1≤M≤R,
    
after summing O(log R) smooth P blocks. Above M≈R, the three-dimensional reverse Poisson shell estimate bounds the full wave by O_ε(R^ε) times arbitrary decay in M/R. The sharp-radius smoothing sandwich then yields
    
    (R^{-1}Σ_{j∼R}|D(j+τ)/(j+τ)|⁴)^{1/4}
        ≪_{ε,τ} R^{17/152+ε}.
    
The ordinary interpolation of the 5/4 pointwise exponent with conjectural-scale RMS gives 1/8 instead of 17/152. The conditional fourth-moment bound is still supercritical.

The pointwise band envelope alone gives the exponent min(s₀,(s₀+u)/2) after optimizing P. In particular for μ>55/126 one has u<μ/2 by the BA Bourgain pair, so the block is strictly below the normalized 1/4 bound in this frequency range (or smaller by √H directly when μ>1/2). For μ<1/4 trivial absolute summation already gives a strict improvement. The intervening frequencies still obstruct a new full pointwise exponent using this argument alone.

## Higher moments at the ends

For a rational quadratic polynomial in j with fractions a/q in lowest terms, a smooth dyadic sample of length R and total coefficient mass O_ε(q^{-1/2+ε}) at each q≤Q, quadratic Gauss completion yields a normalized 2kth moment ≪_ε Q^ε(1+Q^{2k}/R) for each fixed k. Fixed rational τ may be handled by using the entire polynomial on the congruence class cj+b and upper-bounding its norm by the unrestricted sample; denominator cancellation by fixed c² causes only a constant. On expanding, write L=lcm(q_1,…,q_{2k}), J=Πq_i, and d for the reduced denominator of their signed sum. Then d≥L²/J by checking each prime. A positive maximal valuation surviving more than the sum of the others is unique and therefore survives unchanged. The complete-sample contribution bounded by d^{-1/2} is controlled after denominator weights by 1/L. Sum the divisor multiplicities over L≤Q^{2k}. The additional √d/R term is ≤1/R after denominator weights, costing at most Q^{2k}/R. Smooth temporal symbol separation, by Fourier inversion as in the RMS notes, preserves the argument. Applying this to the physical-shell expansion at width H and choosing cutoff Q=H² gives critical L^{2k} if H^{4k}≤R; in particular L⁴ is critical for M≥R^{7/8}. For small M the direct radical trace energy (finite field extension of degree ≤16, and linear independence of squarefree radicals) provides critical L⁴ at least up to M≤R^{1/15}. Neither endpoint argument bridges the middle range.
