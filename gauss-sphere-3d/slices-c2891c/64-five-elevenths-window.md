# A Dirichlet-GRH smooth integer-window mean at exponent 5/11

Use R for the center of the integer-radius interval, H for its length and S for the positive sum of the fixed smooth temporal weight, exactly as in [the earlier conditional window estimate](51-square-root-window.md). Assume Dirichlet GRH. For every fixed η>0 and R^{5/11+η}≤H≤R, the smooth signed mean of the discrepancy of the closed balls is

    Σ_j w((j−R)/H) D(j)/(jS) = −π log R/(2 L(2,χ₋₄)) + O_{w,η}(1).

The smooth conclusion here uses only the previously established separate continuous bounds. After extracting the temporal Fourier cutoff, keep A∼a, D∼|d|, F=RD/A and D≲A/H. The cutoff has bounded scaled derivatives in a/A for each d and the phase e(R(√(a²+d)−a)) contains only an additional linear twist in a. Thus [the arithmetic offset estimate](57-small-shifts-by-class-numbers.md) gives, up to R^ε, for the original arithmetic shell,

    B₁ = D F^{1/4} A^{-1/2}+D F^{-1/2}.

This follows by K≈A/√F when F≤A²; if F>A², its first term exceeds the trivial D. For F bounded use the earlier low-F treatment or D=O(1) at A≲R; the dyadic logarithmic losses must still be paid by either the short-window savings or the original low-F spectral estimate. For the same original shell, [the earlier conditional window estimate](51-square-root-window.md) gives the cuspidal cost

    B₂ = R^{1/2}D^{3/4}/A

plus the artificial continuous bounds D√F/A and F/A, the direct true continuum O(R^ε D/A), and the fixed regularizer as there.

Split at A₀=R^{1/3}H^{2/3}. On A≤A₀ use B₁. The first term is ≪R^{1/4}A^{1/2}H^{-5/4}≤R^{5/12}H^{-11/12}. The second is at most A/(√(RH))≤(H/R)^{1/6}. For H potentially comparable to R one can first use the already proved H≥R^{1/2+η'} result; thus H≤R^{0.51} may be assumed, giving a fixed power saving on this second term. On A≥A₀ use B₂. It is ≪R^{1/2}A^{-1/4}H^{-3/4}≤R^{5/12}H^{-11/12}. The two artificial terms are ≪√R/H^{3/2} and R^{2/3}/H^{5/3}; both have power savings for H≥R^{5/11}. The actual continuum and regularizer are handled as in the companion notes. Off-range tails and polynomial F cutoffs are absorbed as in [the earlier conditional window estimate](51-square-root-window.md); choose ε and any dyadic enlargements smaller than a fixed multiple of η. This proves the smooth statement and reproduces the same exact square coefficient and closed-ball desmoothing.

The hard temporal cutoff requires a further treatment of the artificial continuous terms on large D; the smooth assertion above does not rely on that step.
