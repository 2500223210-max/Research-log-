# A weight-one special-point sieve and unconditional square-root smooth integer windows

The signed closed-ball average in [the first window derivation](50-six-elevenths-window.md) has the same coefficient −π/[2L(2,χ₋₄)] and an O_{w,η}(1) remainder, unconditionally, for smooth integer windows R^{1/2+η}≤H≤R. For the completely unweighted integer window the argument gives H≥R^{5/8+η}. No use of Dirichlet GRH or of the c-character completion is made here. The independent hard-window threshold H≥R^{1/2+η} under Dirichlet GRH is in [the conditional window proof](51-square-root-window.md). We prove the tailored short-polynomial sieve, then state exactly how the tails and sharp cutoff are handled.

## The special-point polynomial

For F≥2 let h be a nonnegative smooth dyadic majorant supported in [F/2,3F] with fixed normalized derivative bounds. Put ν_f=πt_f|ρ_f(1)|²/sinh(πt_f). For L≤F^{1/2+δ}, with any fixed δ<1/10, the level-four, weight-one newforms with character χ₋₄ satisfy

    Σ_f ν_f h(t_f) |Σ_{l∼L} a_l λ_f(l) l^{±it_f}|²
       ≪_ε F^{2+ε} Σ_l |a_l|².

The same bound holds for the contragredient basis and after smooth parameter separation described below. Deshouillers–Iwaniec, Kloosterman sums and Fourier coefficients of cusp forms, Theorem 6, introduced the special-coefficient bound of size (F²+L²)(FL)^ε; Luo states that result as (7) of his Acta Arithmetica paper (https://matwbn.icm.edu.pl/ksiazki/aa/aa70/aa7044.pdf). The cited special-point statements in these formulations concern weight zero. Instead of assuming a change of nebentypus and weight, the small L range needed here follows directly from the audited weight-one Kuznetsov formula.

The diagonal l=l' follows from the standard single-index fixed-level sieve Σ_{t_f≤3F}ν_f|λ_f(l)|²≪F^{2+ε}+l^{1/2+ε}. For l≠l', the spectral carrier is exp(it log(l/l')). Its frequency U=|log(l/l')|/2 satisfies F^{-1/2−δ}/O(1)≤U≤log(2)/2 for coefficients in one dyad. To use the same-sign Kuznetsov formula with positive l,l', remove the factor (sqrt(ll') conj ρ_f(l)ρ_f(l'))/cosh πt from the expression; the necessary transform is π t coth(πt) h(t) exp(±2itU) on t>0. Apart from the factor t its envelope is a smooth compact dyadic symbol. Take the sine transform of this symbol on positive t and truncate its u variable smoothly to |u−U|≤F^{−1+δ'} in u>0, with δ'>0 fixed small (e.g. .1). The mirror carrier is at −U and is disjoint by a power. These transform truncations change the prescribed spectral test by O_J(F^{-J}(1+t/F)^{-J}) times at most a fixed polynomial in t, for every J: the original u-transform and its derivatives decay arbitrarily rapidly beyond the truncation, and integration by parts in u bounds the large-t inverse transform. This deduction uses the separation U≫F^{-1+δ'}; it does not apply on the diagonal.

The verified Bessel identity of [the inverse-transform proof](23-spectral-prefix-draft.md) realizes the truncated test with a geometric kernel proportional to
     
    x ∫ G(u) sinh(u) cos(x cosh u)du.

Its holomorphic integrals vanish identically (all orders k−1 positive even in this level/weight). At x=4πsqrt(ll')/c with 4|c we have x≪L≪F^{.6}. Uniformly there the kernel is O_J(xF^{-J}) for all J. In fact the principal bump G is a translate by U of a Schwartz transform at scale F, whose all polynomial moments vanish because its t/F-envelope is supported away from zero. The tails removed from the full-line bump lose O_J(F^{-J}) in each rescaled moment. Taylor expand sinh(u)cos(x cosh u) around U; its jth derivative in the relevant compact interval is O_j((1+x)^j). On the rescaled bump each further Taylor term therefore costs (1+x)/F≪F^{−.39}. This proves the bound with an arbitrary J, and the leading x is essential for the c tail. With Weil's fixed-level estimate the c sum of these kernels is O_J(F^{-J}), after increasing J to allow powers of L. The truncation error on the spectral side is negligible by the ordinary spectral coefficient bounds and Cauchy on dyads.

This is an off-diagonal estimate for **cusp plus continuous**. One may sum both as the positive quadratic norm and then discard the continuous contribution, whose normalized diagonal is O(F^{1+ε}) at each l by the unitary Eisenstein formulas. Alternatively bound each off-diagonal continuous contribution absolutely by O(F^{1+ε}L^ε) (the unitary arithmetic coefficients are divisor bounded with inverse fixed-L edge factors). Summing this against |a_l a_l'| costs O(F^{1+ε}L Σ|a_l|²), safely within F^{2+ε}. Either argument proves the stated cusp inequality for both signs. The argument works with bounded extra smooth coefficients in (l/L,t/F), including separate symbols on the two archimedean parity channels: expand the coefficient on its fixed compact parameter rectangle in a rapidly convergent Fourier series, absorb its l-frequency in a_l and its t-frequency into h or bounded factors, and use Minkowski. One may restrict afterward to either parity subfamily since the squared terms are nonnegative. This does not insert a parity sign in the Kuznetsov off-diagonal proof.

## The q-packet in the numerator tail

Use exactly the cuspidal expansion and odd-b numerator Ug(1) from [the harmonic shell](39-harmonic-critical-shell-draft.md), with a∼A,q∼D,F=RD/A≫1. The standard harmonic second moment tail for an exponentially smoothed prefix of length B is O_ε(F^{2+ε}B^{-1+ε}). Denote its remainder by E_f(B). Apply Cauchy to the spectral sum *before taking absolute values in the q or dual n sum*. The root and local factors, of modulus O(1), may be attached to E_f(B), and the contragredient choice changes neither weighted moment nor the norm inequality. For τ=0 the saddle in x is independent of q. If D≤sqrt F, the exact spectral q weight before the functional equation has coefficient of size F^{-1/2}, a carrier exp(it log q) or its opposite, a common t-dependent unit phase, and smooth normalized dependence on q/D,t/F to arbitrary order. This is ordinary one-dimensional stationary phase for −2t log x+2πR x: the saddle is x=t/(πR), with sign changed for the other branch. A sufficiently wide fixed compact t/F cutoff includes the entire stationary band. Nonstationary t are arbitrary-power small. Thus the special-point inequality bounds the q-polynomial norm squared, including its stationary factor, by O_ε(F^{1+ε}D). Multiplication by the L² norm of E_f(B) bounds the original spectral tail by
     
    O_ε(R^ε A^{-1}F^{3/2}sqrt(D/B)).

If D>sqrt F, use the exact two-real-Fourier functional equation on the cusp polynomial and put M=F/D=R/A<sqrt F. The dual n has length M with total absolute weight O(1), Fourier carrier n^{-it} (or its opposite) times the common (4R²)^{it}; the n-dependent coefficient has size O(1/M) on its natural support, with rapid tails and uniform symbol bounds in n/M and t/F after extraction of the carrier. To check this when τ=0, the first ordinary transform is concentrated at v=R in width A/D=R/F. The second transform is A times a Schwartz function of A n/(4v), with no nonzero modulation. After v integration at scale R/F the amplitude is A/R=1/M. On n≪M the same bound applies, so summing squared dyadic norms costs O(1/M); for n≫M rapid decay applies and any tail above F^{1/2+δ} is negligible. At small spectral t there is no need to pay a fresh reciprocal carrier: the original stationary condition already localizes to t∼F before taking the cusp functional equation and a complementary smooth cutoff can be discarded. The dual-polynomial squared norm is then O_ε(F^{2+ε}/M). Combining with the E_f(B) norm gives O_ε(R^ε A^{-1}F²/sqrt(MB)), exactly the same display because DM=F. In this Cauchy estimate all fixed bad-prime factors remain bounded scalar multipliers of E_f(B), so none change the dual polynomial length.

The pre-functional-equation b-prefix is bounded as in [the conditional window proof](51-square-root-window.md) by O_ε(R^ε D sqrt(B/A)), including the two original cusp normalizations and their convergent 2-power factors; the artificial continuous error here is only O(R^ε D sqrt F/A). Balancing the prefix and tail at B=F^{3/2}/sqrt(AD) yields
     
    O_ε(R^ε A^{−3/4}D^{3/4}F^{3/4})
      = O_ε(R^ε R^{3/4}(D/A)^{3/2}).

If the formal B is <1, apply the same Cauchy estimate to the full numerator (its mean square is O(F^{2+ε}), by adding a length-one prefix to the tail at B=1), which gives the displayed bound or better. When F is larger than a fixed small power of R, this B lies in the established polynomial range in F. If F≤R^δ use the original per-q spectral estimate O_ε(R^ε D F^{3/2}/A); on the smooth H window this is O(R^ε R^{3δ/2}/H). The true continuous and regularizer components retain their bounds in the companion notes, irrespective of this improved *cuspidal* tail.

## The two window statements

For the smooth signed temporal mean the factor H enforces D/A≲1/H with arbitrary rapid tails, giving
     
    O(1+R^ε R^{3/4}/H^{3/2})

for the nonsquare term; the artificial continuum D sqrt F/A is at most O(R^ε sqrt R/H^{3/2}). Radial tails at A>R and extremely small/large dyadic variables are absorbed by the arbitrary decay stated in the earlier notes. The sine contribution, sharp closed-ball one-sided radial mollification and exact square coefficient were verified in §5 of [the signed square coefficient](19-integer-mean-three-fifths.md). Hence the signed weighted mean is −π log R/[2L(2,χ₋₄)]+O_{w,η}(1) for H≥R^{1/2+η} without GRH.

For the *sharp temporal* average use the explicit Dirichlet kernel slow multiplier L_H≤A/(HD), as in [the conditional window proof](51-square-root-window.md). The three available normalized shell bounds, after this factor and up to R^ε, are A/H by elementary counting, R/(HD) by post-FE harmonic b-completion, and R^{3/4}sqrt(D/A)/H by the new sieve. They suffice in the following disjoint ranges:
     
    A≤R^{5/8}                           use A/H;
    A>R^{5/8}, D≥R^{3/8}                use R/(HD);
    A>R^{5/8}, D<R^{3/8}                use R^{3/4}sqrt(D/A)/H.

In the last range 3/4+(3/8−5/8)/2=5/8. With F small use the same direct bound as above times L_H. The pre continuum always costs at most R^ε sqrt R/H, while in the second range the post continuum is at most R^ε R/(AH)≤R^ε R^{3/8}/H. The true continuum and fixed E(.,1) regularizer are also harmless with the Dirichlet multiplier. This gives O(1+R^ε R^{5/8}/H) and the same logarithmic signed sharp-time mean unconditionally for H≥R^{5/8+η}. At A=R^{5/8},D=R^{3/8} the three displayed elementary bounds meet. This argument does not prove an unconditional sharp-time H≥R^{1/2+η} result or the pointwise sphere conjecture.

### Whitney decomposition for a sharp time cutoff

Fix an exponent θ such that the pointwise normalized discrepancy is O(R^{θ+ε}) throughout [R,3R]. Uniformly for every fixed positive δ and R^δ ≤ h ≤ R, the normalized compactly weighted window estimate above has error O(1+R^{3/4+ε}h^{-3/2}). The constant depends on finitely many derivatives of the rescaled bump. A smooth dyadic partition of the open interval (R,R+H) by distance to the nearer endpoint uses O(1) translates of uniformly smooth bumps per dyadic length h. Retain lengths h≥h₀, choosing the dyadic cutoff within a factor two of the nominal h₀. The omitted endpoint pieces are bounded by one, each supported in an interval of length O(h₀+1). For each retained piece use the compact window formula with its mass, so the coefficient of log R adds with the total mass. Replacing the local log by log R costs O(1). The total error divided by H is
     
    O(1 + R^{3/4+ε}/(H sqrt(h₀)) + h₀ R^{θ+ε}/H).

Here the finite O(1) contribution is summed with factors h/H, and the omitted main term costs O(h₀ log R/H). The estimate accommodates either inclusion convention at both endpoints. Taking h₀ comparable to R^{1/2−2θ/3} gives the hard-window threshold H≥R^{1/2+θ/3+η}. Heath-Brown's published θ=5/16 gives 29/48. The Bellotti–Kerr October 2026 preprint arXiv:2610.29636, Theorem 1.1, gives θ=13/42 and hence 38/63. The input θ concerns the unnormalized discrepancy divided by the radius, so one subtracts one from the pointwise radius exponent.
