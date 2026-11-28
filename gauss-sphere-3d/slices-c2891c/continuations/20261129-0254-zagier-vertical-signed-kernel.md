# Exact signed Zagier kernel on the whole vertical line; the square poles

Let e(x)=exp(2πix), N>0 real, H>0, and g(u)=f̂(−u) smooth with compact support in a fixed [c,C]⊂(0,∞), where f̂(ξ)=∫f(v)e(−ξv)dv. The other directional case is given below. Put x=2^{−s} and denote by L_D(s) the generalized Zagier L-series in [the underlying signed modulus transform](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/parallel-bb794c/zagier-short-wave.md). Use L_D=0 for inadmissible D modulo 4 and L_0(s)=ζ(2s−1). Define the actual common-weight parity row

    P_k(s)=[(1+2x²)L_{−4k}(s)−6x² L_{−k}(s)]/(1−x²).

The following ordinary integral gives its transformed wave at all s with Re s>1/2, by meromorphic continuation as needed:

    Σ_{k∈Z} f((k−N)/H) P_k(s)
      = H e(1/8)/√8 Σ_{j∈Z} B_j(s) I_j(s),

    B_j(s)=[2(1+2x²)L_j(s)−3L_{4j}(s)]/(1−x²),
    I_j(s)=∫₀^∞ t^{−s−1/2} g(H/t) e(N/t−jt/4)dt.                  (1)

The extension to all integer k makes the formula exact; to retain only k>0 subtract the explicit k≤0 terms on the left. At N≈R² and H≪R^{1+o(1)} these terms are rapidly small on any compact vertical strip off their poles. No GRH, sector asymptotics or specialized Voronoi constants are required for (1). Balkanova and Frolenkov's full metaplectic Voronoi formula is the broader background (https://doi.org/10.1007/s00605-023-01921-3); (1) directly identifies the two rows and their ordinary oscillatory kernel for this particular directional test.

### The finite transformations

Write G(a;q)=Σ_{v(q)} e_q(av²), ρ_m(j)=#{v mod m:v²≡j mod m}, and Z_j=L_j/ζ(2s). Direct Gauss evaluation on the units gives
     
    P_k(s)=ζ(2s) Σ_q q^{−1−s} w(q) Σ_{a(q)}^* G(a;q) e_q(ak),

where w(q)=1−3·1_{4|q}; at q twice an odd integer the Gauss sum is zero. Begin at Re s>3 where all interchanges below are absolutely justified. Poisson in k replaces the reduced numerator by an ordinary positive integer a coprime to q and gives the multiplier H g(Ha/q)e(aN/q); the zero frequency has g(0)=0. This works for real N because the phase shift from each Poisson alias is retained.

The ordinary quadratic Gauss reciprocity identity is

    G(a;q)=e(1/8)√(q/(8a)) G(−q;4a)  (a,q positive).

For example it follows by applying Poisson to a Gaussian with a small positive real part and grouping into residue classes before taking the limit; it is the standard Landsberg–Schaar identity, here written with the full sum modulo 4a (twice the sum modulo 2a). It holds for all parities and no coprimality restriction is needed for this identity itself.

For a fixed a apply Poisson to the q test modulo 4a. Its complete coefficient at j is
     
    H_a(j)=(4a)^{-1} Σ_{q(4a),(q,a)=1} w(q)G(−q;4a)e_{4a}(jq).

The unrestricted-weight portion is exactly Σ_{d|a}μ(d)ρ_{4a/d}(j): insert Möbius for coprimality, expand G and use additive orthogonality, noting the d lifts of each root modulo 4a/d. For the correction 4|q, the unit condition forces odd a. Set q=4u and use G(−4u;4a)=4G(−u;a). The correction before its multiplier −3 is exactly 1_{a odd}Σ_{d|a}μ(d)ρ_{a/d}(j). These are finite identities for every integer j, including zero, all prime powers, and arbitrary a.

Scaling the ordinary q-transform by q=at leaves precisely a^{-s}I_j(s) after including the a^{-1/2} in Gauss reciprocity. Therefore it remains to sum a^{-s}H_a(j). Since ρ_{4m}(j)/2 is the root count in the definition of L_j, its unrestricted part is 2 Z_j(s). Write O_j(s) for the odd-modulus part of the μ*ρ series for j, i.e. the odd Euler series of Z_{4j}. At 2 one has exactly

    Z_{4j}=(1−x²)O_j+2x² Z_j.

Indeed ρ_1(j)=ρ_2(j)=1, and the powers 2^{v+2} in ρ give twice the local Zagier root count at 2^v. Thus the unrestricted result with the correction is 2Z_j−3O_j. Multiplying by ζ(2s) yields the B_j in (1). The integral I_j decays faster than every power in |j| at fixed N,H,s; the derivatives needed for continuation are uniform on compact s-sets. Polynomial growth of generalized L-values in their discriminant on compact strips follows from the fundamental-discriminant factorization and ordinary convexity. These facts extend the identity from its initial half-plane by the identity theorem.

For the negative numerator direction write g_−(u)=f̂(u), supported in the same positive interval. Its formula has e(−1/8) and e(−N/t+jt/4) with the same B_j and the same t^{−s−1/2}. This follows by conjugating the two finite Gauss transforms and reversing the dual integer. In particular it is *not* appropriate to conjugate s unless the original wave also has that conjugation. Linear combinations give both projections of a real wave.

### Square residues, including unequal odd and even radial weights

At s=1 every L_{m²}(s) for m≥1 has residue exactly 1. Explicitly the finite multiplier of ζ(s) there is Σ_{d|m}μ(d)d^{-1}σ_{−1}(m/d)=1 by Dirichlet convolution. L_0(s)=ζ(2s−1) has residue 1/2. For j=m²>0 the two terms of B_j(s) therefore cancel their residues **at each individual dual j**, because 2(1+2·2^{-2})−3=0. The same factor cancels the residue at j=0. Negative and nonsquare j give no pole there. This is a simple-pole cancellation statement, not pointwise cancellation of the finite values. For example for j=−3, the character is nonprincipal, and at s=1 the odd character χ_{−3}(2)=−1 gives L_{4j}(1)=2L_j(1), so B_j(1)=−4L_j(1)≠0.

The actual smooth radial conductor modulation can have distinct odd and four-divisible weights. In this case apply the same formula separately to each directional test after the existing q-Mellin separation. The odd row without its scalar is ζ(2s)(2Z_j−O_j), and the four-divisible row (with the original −2 multiplier) is −2ζ(2s)O_j. Their residues at a positive square are 4/3 and −4/3, respectively; at zero they are half these values. Unequal kernels do not cancel these term by term. There is nevertheless an exact combined-zero-mode description for *each* such kernel. At s=1 Fresnel Poisson, with Abel regularization if needed, gives

    (1/2)I₀(1)+Σ_{m≥1} I_{m²}(1)
        = e(−1/8)/(√2 H) · Σ_{l∈Z} f((−l²−N)/H).

Indeed Σ_m e(−tm²/4)=e(−1/8)√(2/t)Σ_l e(l²/t), then use u=H/t and Fourier inversion. The identity is in distributions on t>0, applied to a smooth compactly supported test; both resulting series are absolutely summable after integration. As a normalization check the odd-row residue on the right of (1) becomes (1/3)Σ_l f((−l²−N)/H). This equals residue 2/3 at each nonzero negative-square input and 1/3 at zero, as predicted by the odd Euler factors. The even signed row gives the opposite signs. Thus after restricting the original input strictly to k>0 and subtracting the omitted tail, even an individual unequal-weight component has no residual pole. The apparent square-pole mass of its full-line extension is a Schwartz tail, not a pointwise main term near +N. The opposite-direction formula has the conjugate Fresnel factors.

### The stationary side

Upon t=Hy the oscillation in (1) is e(N/(Hy)−jHy/4). For bounded Im s and N/H≫1, stationary indices are negative, |j| comparable to N/H², at both numerator signs. In particular all positive squares are already nonstationary. For j<0 in the stationary band the integral is of size O(H^{1/2−Re s}(N/H)^{-1/2}) with a single leading phase e(±√(N|j|)) and a uniformly smooth dyadic amplitude; integrate by parts to arbitrary order outside the enlarged band. At the square-root line, including the outside H, this gives precisely the scale H^{3/2}/√N per generalized L coefficient, consistent with the previous central Voronoi calculation. For example j=−3 above proves that no algebraic annihilation of the full negative-index row is possible. The square-pole calculation does not estimate the surviving long sum of negative discriminants at a fixed N. Equation (1) is valid at all spectral parameters by continuation; the stated stationary asymptotic is explicitly on bounded Im s or on dyads where that extra Mellin derivative is controlled.

The previously recorded source for the original row is the [signed Zagier short-wave formula](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/parallel-bb794c/zagier-short-wave.md). For a second-moment interpretation see the [directional spectral variance](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/parallel-bb794c/zagier-wave-variance.md).

Direct finite check: for 1≤a≤26 and −25≤j≤25 the 1,326 unsimplified complex Fourier coefficients agree with the Möbius/root-count formula above (maximum floating discrepancy 7×10⁻¹⁵).
