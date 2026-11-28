# A genuine two-sign endpoint packet with constant dual coefficient

Let N be a positive integer, R=√N, and Q≥2 with Q≲√N. The observed endpoint has
     
    B_q(N)=q^{-3}Σ_{a(q)}^* G(a;q)^3 e(−aN/q)/(1−e(a/q)).

Localize its actual conductor q/λ_q near 2Q, and its two signed slopes ±a/q near ±1/(4Q). Take the compact conductor cutoff K supported in a sufficiently narrow fixed interval around one, evaluated at q/(λ_q 2Q). A fixed smooth bump in 4Q|a|/q equal to 1 near one suffices on this conductor support. With the centered signed numerator representative |a|≤q/2, the odd q branch then has no terms: q≈2Q forces |a|≈1/2. On the 4|q branch write q=4k; now k≈Q and the only admissible numerators are a=±1. These are exact support statements, uniform when Q grows. A positive underlying Gaussian modulation of q/(λ_qR) can be absorbed into the smooth dyadic conductor weight (and inverted on its compact support when isolating a desired test).

Since G(1;4k)=(1+i)√(4k) for every k and the negative numerator gives its conjugate, this entire real packet is

    2 Re Σ_k K(k/Q) (−2+2i)(4k)^{-3/2} e(−N/(4k))/(1−e(1/(4k)))
     = 2 Re [c₀ Σ_k K(k/Q)(4k)^{-1/2} e(−N/(4k))]+O_K(Q^{-1/2}),

with c₀=−(1+i)/π. Here the 1/2 term in the Laurent expansion of the endpoint denominator contributes O(Q^{-1/2}) over the dyad, and all constants are independent of N. In the [exact conductor Fricke identity](20261129-0300-true-conductor-fricke-row.md), the dual q′/λ_{q′} in this localization is near 1. Only q′=1 contributes, so its coefficient D₁(m)=1 is exactly constant for every m. Thus a missing local sign or an unremoved even-modulus component cannot cancel this packet internally.

Suppose one could bound each such localized real packet by O_ε(N^ε), for all smooth real cutoffs in these fixed-scale bands, with the usual uniformity on bounded families of test functions. Then one gets the complex estimate

    |Σ_k W(k/Q)e(X/k)| ≪_{W,ε} Q^{1/2} X^ε

for every real X≳Q² of polynomial size in Q. This assertion only concerns an implication of a bound on *each* localized packet, not an implication from a bound on the aggregate sphere discrepancy. For the proof, first absorb √(k/Q) into the test and bound the real part in the fixed phase c₀. Compare the two integers N and N+h_Q, with h_Q the nearest integer to Q. The extra rotation has angle −2πh_Q/(4k), whose sine is bounded away from zero on the fixed support. Use the two real bounds with smooth weights W/sin(2πQ/(4k)) and W cos(2πQ/(4k))/sin(2πQ/(4k)) to recover the imaginary part. Replacing Q by h_Q in this rotation costs only O(1/Q) per term. Choose N nearest to 4X; its phase error costs O(1) in the whole unnormalized sum, and conjugation gives either sign. Repartition a general fixed dyadic W into finitely many such narrow bands. There is no large conductor compared with N in this reduction.

### Consequence for the Dirichlet divisor problem without a hidden sharp cutoff

The preceding conjectural bound for all these packets would imply the Dirichlet divisor conjecture (under the same hypotheses if the packet theorem were conditional),

    Σ_{n≤x}τ(n)=x log x+(2γ−1)x+O_ε(x^{1/4+ε}).

Here are details to avoid mistaking fixed-scale smooth exponential-sum estimates for an estimate with an arbitrary discontinuous upper limit. Take smooth nonnegative θ(v) with θ(v)+θ(1/v)=1, equal to 1 near zero, vanishing beyond 2. Then exactly D(x)=2Σ_aΣ_{b≤x/a}θ(a/b), since each ordered divisor pair is accounted for. With ψ(y)={y}−1/2 (including the right endpoint), Euler summation twice gives
     
    D(x)=2Σ_a I(a)−2Σ_a θ(a²/x)ψ(x/a)+O(log(2x)),
    I(a)=∫₀^{x/a} θ(a/t)dt.

For each a the endpoint derivative and the L¹ norm of the second derivative of θ(a/t) cost O(1/a), and the nonempty a-range has a≲√x. For a≤√(x/2), I(a)=x/a−ca with c=∫₀^∞[1−θ(1/v)]dv. Choose M=⌊√x/4⌋. Sum through M using the harmonic expansion with its 1/(2M) term. Above M Euler summation of I gives ∫_M^∞ I(t)dt−I(M)/2+O(1): I varies on scale √x and the required derivative norms are bounded. The endpoint half terms cancel the x/M and linear-in-M terms. The remaining continuous expression
     
    2x log M−cM²+2∫_M^∞ I(t)dt

is independent of M throughout 0<M<√(x/2), by differentiation. Its limit as M→0 is x log x−x. Indeed in the integral set y=ab and da db=dy da/a; for y≫M² the inner cutoff yields log y−2 log M with zero additional constant because ∫₀^∞[θ(u)−1_{u<1}]du/u=0. The y≲M² endpoint error tends to zero. This verifies 2Σ I(a)=x log x+(2γ−1)x+O(1).

For the remaining smooth sawtooth sum split into ordinary smooth dyads Q. Treat Q≤x^{1/4} trivially. For the others use Vaaler's trigonometric approximation to ψ with length J=⌈x⌉: its nonconstant coefficients are O(1/h), h≤J, and the pointwise error is bounded by a constant times the Fejér majorant with mean O(1/J) and Fourier coefficients O(1/J). Apply the claimed complex bound to each smooth sum with X=h x. Here Q≲√x and all h x≤2x² are of fixed polynomial size in Q since Q≥x^{1/4}/O(1). This gives per dyad O_ε(Q^{1/2}x^ε+Q/J). The same estimate covers the positive majorant of the approximation error, with the smooth nonnegative radial partition. The value ψ at integers can be handled by the same majorant or by the divisor bound for x integral. Summing the dyads proves the implication. For the approximation see J. D. Vaaler, *Some extremal functions in Fourier analysis*, Bull. AMS 12 (1985), https://doi.org/10.1090/S0273-0979-1985-15349-2.

Thus reaching the conjectural bound separately on every fixed-conductor, fixed-slope packet would already reach a familiar open square-root exponential-sum scale. The signed transforms and the sphere identity still permit cancellation between such localized packets; the implication above does not rule out that possibility.
