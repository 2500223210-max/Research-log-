# A Dirichlet-GRH signed mean for smooth and hard integer windows at exponent 5/11

Use R for the center of the integer-radius interval, H for its length and S for the positive sum of the fixed smooth temporal weight, exactly as in [the earlier conditional window estimate](51-square-root-window.md). Assume Dirichlet GRH. For every fixed η>0 and R^{5/11+η}≤H≤R, the smooth signed mean of the discrepancy of the closed balls is

    Σ_j w((j−R)/H) D(j)/(jS) = −π log R/(2 L(2,χ₋₄)) + O_{w,η}(1).

The smooth conclusion here uses only the previously established separate continuous bounds. After extracting the temporal Fourier cutoff, keep A∼a, D∼|d|, F=RD/A and D≲A/H. The cutoff has bounded scaled derivatives in a/A for each d and the phase e(R(√(a²+d)−a)) contains only an additional linear twist in a. Thus [the arithmetic offset estimate](57-small-shifts-by-class-numbers.md) gives, up to R^ε, for the original arithmetic shell,

    B₁ = D F^{1/4} A^{-1/2}+D F^{-1/2}.

This follows by K≈A/√F when F≤A²; if F>A², its first term exceeds the trivial D. For F bounded use the earlier low-F treatment or D=O(1) at A≲R; the dyadic logarithmic losses must still be paid by either the short-window savings or the original low-F spectral estimate. For the same original shell, [the earlier conditional window estimate](51-square-root-window.md) gives the cuspidal cost

    B₂ = R^{1/2}D^{3/4}/A

plus the artificial continuous bounds D√F/A and F/A, the direct true continuum O(R^ε D/A), and the fixed regularizer as there.

Split at A₀=R^{1/3}H^{2/3}. On A≤A₀ use B₁. The first term is ≪R^{1/4}A^{1/2}H^{-5/4}≤R^{5/12}H^{-11/12}. The second is at most A/(√(RH))≤(H/R)^{1/6}. For H potentially comparable to R one can first use the already proved H≥R^{1/2+η'} result; thus H≤R^{0.51} may be assumed, giving a fixed power saving on this second term. On A≥A₀ use B₂. It is ≪R^{1/2}A^{-1/4}H^{-3/4}≤R^{5/12}H^{-11/12}. The two artificial terms are ≪√R/H^{3/2} and R^{2/3}/H^{5/3}; both have power savings for H≥R^{5/11}. The actual continuum and regularizer are handled as in the companion notes. Off-range tails and polynomial F cutoffs are absorbed as in [the earlier conditional window estimate](51-square-root-window.md); choose ε and any dyadic enlargements smaller than a fixed multiple of η. This proves the smooth statement and reproduces the same exact square coefficient and closed-ball desmoothing.

The following sections extend the assertion to a hard temporal cutoff by estimating the artificial continuous terms on large D. They keep the root at 2 and the pole residue in the Mellin transform explicit. The hard-window extension is a project derivation pending independent audit of the spectral normalizations.

## The artificial continuous integrals before and after the q functional equation

The following improvement of their absolute bounds applies with Dirichlet GRH. All finite b prefixes and both original cusp normalizations must be combined with the full local factor at 2 before making the comparison. On the unitary Eisenstein system with parameter t, put z=2^{-2it}. The explicit Fourier coefficients, gamma identities and the algebraic continuous period in [the critical-shell Fourier coefficients](39-harmonic-critical-shell-draft.md), §Exact continuous period, show that the true integrand contains, apart from fixed constants, smooth bounded normalized weights, q-divisor phases and the x carrier, the scalar

    tanh(πt) (1−z) |ζ(1+2it)/L(1+2it,χ)|².

For the conjugate system all phases are conjugated. Replacing the common good numerator U_g by its single odd index λ_E(b²) replaces this scalar by

    c tanh(πt) (1−z) λ_E(b²) |1/L(1+2it,χ)|²
       /[(1−z/2)(1−z⁻¹/2)].

Indeed U_g=(2/π)(1−z/2)(1−z⁻¹/2)|ζ(1+2it)|² and the normalized Hecke polynomial is the same on both contragredients at the square b². The two geometric series at 2 have absolutely summable coefficients. The Hecke polynomial λ_E(b²) is a sum of O(τ(b²)) pure frequencies of bounded coefficients. On dyadic t ranges from a constant to a fixed power of R, GRH gives a smooth polynomial approximation of arbitrary power accuracy to each inverse L value. For example apply Mellin inversion with the exponential cutoff at a sufficiently large power of R and shift to Re w=−1/2+ε, using the GRH bound for the inverse; all truncated normalized coefficients have total absolute mass O(log R). The same assertion holds for the L value itself at 1±2it because χ is nonprincipal. The fixed nonzero constants and z factors cause no growth. Tanh and its dyadic derivatives are bounded. Close to t=0 the combined scalar is bounded by continuity and the same one-dimensional estimate with t-window length one applies.

For fixed q and b, before the q functional equation, the t carrier is (y/x)^{±2it}, y independent of x, and the x-integral is with dx/x on x∼D/A. Smooth spectral dyadic cutoffs and any bounded joint symbols of t/F,x/(D/A) can be separated by Fourier expansion with rapid coefficient decay (or apply Fourier inversion with x as parameter). Integrating first in t∼S≳1 yields O_J(S(1+S|log(y/x)|)^{-J}) and then integrating dx/x costs O(1), uniformly in y. Original x oscillation e(±Rx) can be discarded at this last step. The q-divisor factors and b-polynomial cost R^ε. Thus the entire artificial pre-FE continuous term per odd b, without the 1/b and with the external A^{-1}, is O(R^ε D/A).

For the post-FE Kuznetsov identity it is important to account for the Eisenstein pole. The two unitary systems have Hecke L-series ζ(s+it)L(s−it,χ) and its contragredient. For the first, μ(2)=2^{-it} and comparing the two degree-one completions with the standard factor 2^s gives the root 2^{2it}=μ(2)^{-2}; for the other branch take the conjugate. The parity placement in the real gamma factors follows either from the two Dirichlet completions (ζ even and χ odd) or from the Whittaker parity quotients in the original Fourier coefficients. At the two cusps the explicit ratio ρ₀(−1)/ρ∞(−1)=−2^{2it} in [the critical-shell Fourier coefficients](39-harmonic-critical-shell-draft.md) and the opposite parities give ρ₀(1)/ρ∞(1)=2^{2it} for this system. Consequently the root and the full local multiplier occurring when the cusp Kuznetsov identity is applied to the post-FE Hecke packet are exactly those in the Eisenstein functional equation also. The harmonic density uses the same ρ(1) throughout. This verifies the matching at 2 even when n has a 2-power: the unramified factor at 2 supplies exactly μ(2)^{v₂(n)}, and the geometric local series is absolutely convergent. Work with an unexpanded local coefficient first and only then use the 2-power expansion in the trace identity.

In the Tate transform of [the two Fourier transforms](42-two-real-fourier-shifts.md) the pre-FE Mellin integrand is L_E(s) times the two Mellin transforms of smooth compact F₁(x), F₂(y) with shifts ±it. When it is moved from Re s>1 to Re s<0, one additional simple pole at s=1∓it is crossed. Its residue, up to the bounded sign/constant conventions already included above, is

    L(1∓2it,χ) MF₁(1) MF₂(1∓2it)
    or
    L(1∓2it,χ) MF₁(1∓2it) MF₂(1),

where MF(s)=∫F(x)x^s dx/x. There are no other poles of the original uncompleted integrand. The first ordinary transform is at x∼X=D/A with modulation e(±Rx); the second is at y∼A without modulation for integer sampling. For the first residue, MF₁(1)≪_J X F^{-J} by integration by parts and |MF₂(1∓2it)|≪A. For the second, |MF₂(1)|≪A. Keep MF₁(1∓2it) as the integral of x^{∓2it} F₁(x)dx. The same t-first estimate applied to the pre-FE scalar *without* the q-divisor factors, now times the additional L(1∓2it,χ), costs O(R^ε X). Restoring MF₂(1) and the external 1/A yields O(R^ε D/A). Smooth separated cutoffs in x,y are harmless by rapid Fourier expansion, including uniform derivative bounds on the hard-window multiplier after extracting an endpoint carrier. Each spectral t dyad in the support has t polynomial in R; away from the stationary t∼F range the original weight is negligible before transfer, and it is equally legitimate to insert a t cutoff before taking the pointwise-t Mellin identity. Bound the first rapidly decreasing residue when F is a fixed positive power of R and handle small F by the independent elementary/spectral estimate below.

It follows that the post-FE artificial continuous term is bounded by the pre-FE artificial term plus this residue, hence by O(R^ε D/A) per b up to the 1/b weight. This argument replaces the much larger F/A bound obtained by integrating the transformed continuum absolutely. Smooth length-P prefixes or logarithmically many b dyads retain O(R^ε D/A).

## The hard window

At F above any sufficiently small fixed power of R, the full nonsquare shell (with any of the admissible fixed-scale amplitudes) is at most R^ε times

    min(U+V,Z)+D/A,

where t=D/A, U=R^{1/4}A^{1/2}t^{5/4}, V=R^{-1/2}A t^{1/2}, and Z=R^{1/2}A^{-1/4}t^{3/4}. This takes the minimum of the original arithmetic bound and the geometric cuspidal bound after the refined continuous estimates above. The direct true continuum and regularizer obey the bounds in the companion notes. We have

    min(U+V,Z) ≤ U^{1/3} Z^{2/3} + V^{1/5} Z^{4/5}
               = R^{5/12}t^{11/12} + R^{3/10}t^{7/10}.

The exact hard-interval multiplier in [the earlier conditional window estimate](51-square-root-window.md) gives L=min(1,1/(Ht)) after extraction of one integer endpoint phase at a time. Thus multiplying the above inequality by L bounds this shell by R^ε times

    R^{5/12} H^{-11/12} + R^{3/10} H^{-7/10} + 1/H.

For 1≤F≤R^δ use instead the pre-FE bound O(R^ε D F^{3/2}/A), times L, at most R^{ε+3δ/2}/H. All sums over the dyadic parameters and prefactors can be absorbed by choosing ε and δ sufficiently small relative to η. The diagonal, sine, true fixed regularizer and radial cutoffs are precisely the same as in [the earlier conditional window estimate](51-square-root-window.md). Hence under Dirichlet GRH the *hard integer-time interval* H≥R^{5/11+η} admits the same signed mean with O_η(1) error as the smooth statement. The use of the genuine sharp closed ball is common to both.
