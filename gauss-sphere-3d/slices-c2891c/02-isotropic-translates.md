# Rational translated spheres on the isotropic cone

Let p be an odd prime. Set Q(a)=a·a on F_p³, C={a:Q(a)=0}, and let L be the set of projective isotropic lines. Write μ_C, μ_l for the uniform probability measures on C and on l, viewed in the torus by a ↦ a/p. For the Euclidean ball let D_R(t) count integer points in B(t,R) minus 4πR³/3.

**Proposition.** For all R≥2,
1. |μ_C(D_R)| ≪ R^{3/2}/√p.
2. An absolute positive proportion of l∈L satisfy |μ_l(D_R)| ≪ R^{3/2}/√p simultaneously for all R≥2.
3. If p≥R², then μ_C(|D_R|²) ≪ R².
4. In the family μ_C and all μ_l, the unique linear reconstruction of the point evaluation measure is δ_0=Σ_l μ_l − pμ_C. Its coefficients have absolute sum 2p+1.

**Proof.** For odd p the quadratic Gauss sum G satisfies G²=χ(−1)p. Additive orthogonality and completing three squares give, for a frequency k nonzero modulo p,
    
    Σ_{a∈C} e_p(a·k) = (G³/p) Σ_{s≠0} χ(s)e_p(−Q(k)/(4s)) = pχ(−Q(k)).

At k=0 the sum equals p². Thus |C|=p², |L|=(p²−1)/(p−1)=p+1, and away from the zero class the absolute normalized cone multiplier is at most 1/p.

Choose a nonnegative compactly supported smooth integral-one radial mollifier, supported in the unit ball, and scale to width δ≤1. For S=R±δ, the convolution of the S-ball indicator with this mollifier gives lower and upper majorants for the closed R-ball (the minus convolution is the lower bound). The change in the zero mode is O(R²δ). After periodization each nonzero frequency satisfies
    
    |c_k| ≪_A R |k|^{-2} (1+δ|k|)^{-A}.

The ℓ¹ norm is O(R/δ), and the nonzero multiples of p contribute O(R/(p³δ)), by scaling and dyadic summation. This proves (1) on balancing R²δ with R/(pδ), hence δ=(Rp)^{-1/2}.

For a line l its multiplier is the indicator of the dual lattice Λ_l={k∈Z³:k mod p lies in l^⊥}. Any nonzero residue k is orthogonal to at most two isotropic lines, since a projective line intersects a smooth conic in at most two geometric points. For sufficiently small absolute c and p sufficiently large, the union of excluded lines as k runs over 0<|k|<c p^{1/3} has size ≤2·O(c³p) ≤(p+1)/2. Small primes may be absorbed in constants. All surviving lattices have minimum λ≥c p^{1/3}; ball packing gives O((T/λ)³) lattice points of norm ≤T for T≥λ. Dyadic summation gives Σ_{k≠0∈Λ_l}|k|^{-2}(1+δ|k|)^{-A} ≪ λ^{-3}δ^{-1}. Use the same sandwich and width for (2).

For (3) choose δ=1/R. Each centered smoothed approximant has Σ|c_k|≪R² and Σ|c_k|²≪R². Expand its squared modulus and average over the cone. Terms whose frequency difference is nonzero modulo p have total absolute value ≪R⁴/p, and the identical frequencies give ≪R². For unequal same-residue frequencies at least one norm is ≥p/2, so the contribution is ≪_A R⁴(1+p/R)^{-A} by the Fourier ℓ¹ tail, with the cutoff derivative order increased as necessary. All these bounds are ≪R² for p≥R². The squared zero-mode changes are O(R²), and the two majorants give the sharp-radius conclusion.

For (4), each nonzero a∈C belongs to a unique projective line, and 0 belongs to every line. If δ_0=bμ_C+Σc_l μ_l, inspection at a nonzero point of l forces c_l=−b/p. Inspection at 0 gives b=−p and c_l=1.

In particular the sharp average of p rational shifts can meet O(R) when p≥R, and most individual shifts meet O(R) with an arbitrarily large fixed implied constant when p≥R². Evaluation at the original center requires a further cancellation not delivered by the first or second moment estimates. Nothing here asserts that these elementary transverse results are historically new.

**Local geometry.** For 0<h≤1/2 use coordinate representatives in [−p/2,p/2]. A nonzero lift in the h-ball has squared norm pj for an integer 1≤j≤ph². Consequently there are no nonzero shifts at torus distance <1/√p and the number of shifts at distance ≤h is bounded by

    1 + Σ_{1≤j≤ph²} r₃(pj) ≪_ε 1 + p^{2+ε} h³.

Indeed r₃(n)≪_ε n^{1/2+ε}, by summing the divisor bound for two squares over the third coordinate and treating zero separately. Summing j^{1/2+ε} proves the bound with a rescaled epsilon. At h=1/R, a bounded number of adjacent squared-radius shells of the unshifted problem controls any translation of length ≤h, at error O_ε(R^{1+ε}); but sampling the cone at this scale sees no new point unless p≥R², and any nonzero sample occupies at most O_ε(p^ε/R³) of the probability measure.
