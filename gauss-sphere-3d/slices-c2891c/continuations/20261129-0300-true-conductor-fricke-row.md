# The physical conductor dyad is a Fricke eigenrow

This note uses the same notation as [the signed vertical kernel](20261129-0254-zagier-vertical-signed-kernel.md). It is about **the actual unequal parity scales in the sphere**, not an artificial common q-cutoff. Let λ_q=1 for odd q and λ_q=2 for 4|q; twice an odd integer gives A_q=0. Let K be any smooth compact cutoff in a positive compact interval, or a smooth rapidly decreasing cutoff bounded at zero with the derivatives needed below. Set

    C_k^K(L)=Σ_{q≥1} D_q(k)K(q/(λ_qL)),    k∈Z,  L>0.

Here D_q is the three-square singular coefficient; it is defined for every integer k by the finite Gauss sum. This includes *one dyad in the true conductor q/λ_q* simply by taking compactly supported K. It equally includes the Gaussian cutoff from the endpoint formula.

For g(u)=f̂(−u) supported compactly in (0,∞), every real N and H,L>0, the resummed physical identity is

    Σ_{k∈Z} f((k−N)/H) C_k^K(L)
       = −H e(1/8)/√2 Σ_{j∈Z} ∫₀^∞
          t^{-3/2} g(H/t) e(N/t−jt/4) C_{−j}^K(2L/t) dt.       (1)

Each j integral is taken before summing j. For fixed N,H,L all terms outside a finite j interval are absolutely summable after arbitrarily many integrations by parts: from the original rapidly convergent q-sum each scaled t-derivative of C_{−j}^K(2L/t) on the compact t support is bounded independently of j. The negative numerator direction has conjugate Fresnel constant and opposite oscillatory phase, with the original f-dependent symbol replaced as appropriate.

### Finite proof valid for arbitrary K

The k-Poisson and Gauss reciprocal steps of the signed-kernel note, applied before taking any Mellin transform, give the prefactor H e(1/8)/√8 and the kernel t^{-3/2}g(H/t)e(N/t−jt/4). Indeed q=at changes q^{-2}√(q/a)dq into a^{-1}t^{-3/2}dt. With X=L/t, the remaining sum is

    Σ_{a≥1} a^{-1}[(U_a(j)−1_{a odd}V_a(j))K(a/X)
                       −2·1_{a odd} V_a(j)K(a/(2X))],

where V_a(j)=Σ_{d|a}μ(d)ρ_{a/d}(j) and U_a(j)=Σ_{d|a}μ(d)ρ_{4a/d}(j). For every a and j one has the exact local identity

    U_a(j)−1_{a odd}V_a(j)=V_{4a}(j).

For even a the nonzero Möbius factors already run over all squarefree divisors of 4a. For odd a the additional terms d=2d' in V_{4a} are exactly −V_a since ρ_{2a/d'}=ρ_{a/d'} at coprime 2 and a/d' (there is one root modulo 2 for either parity of j). The q=4a and odd q=a pieces in the last sum are now exactly −2 C_{−j}^K(2X), using qD_q(−j)=V_q(j) at odd q and −2V_q(j) at 4|q. This proves (1). One may start with compact K and pass to the stated Gaussian by smooth dyadic approximation and absolute decay at large q.

### Which spectral row occurs

Cut the endpoint by its **slope** |a|/q in a smooth band comparable to 1/H, so the geometric denominator 1/(1−e(±a/q)) together with the cutoff is part of the fixed Fourier symbol g(H|a|/q), not an additional function of q alone. Multiplicative constants depending on the chosen normalization of g are then applied to both sides of (1). Cut only in q/λ_q if denominator localization is also desired. On Mellin-transforming K, put s=1+w. At 4|q the true λ contributes 2^{s−1}, so the total parity weights on the one-Gauss expression are 1 and −2^s. The resulting Dirichlet row, before the removal of ζ(2s), is

    E_s(k)/(1−2^{−s}),     E_s(k)=L_{−4k}(s)−2^{1−s}L_{−k}(s).

In the normalization H e(1/8)/√8 of the signed vertical kernel, L_{−4k} transforms to 2L_j and L_{−k} to 2^{2s−1}L_{4j}. Thus exactly

    E_s(k)  ↦  −2^s E_s(−j).

The dependence of the eigenvalue on s accounts precisely for the new cutoff length 2L/t in (1). No half-plane restriction needs to be imposed on (1), which was obtained from finite arithmetic and ordinary Poisson. At s=1 the square generalized-L residues cancel for each dual j including zero. The transforms at s=1 of the two discriminants are not enough to remove the nonzero stationary bulk at other s.

### Gaussian Mellin reflection and the sign at the return

For the actual Gaussian K(t)=(6t/π)Σ_{l≥1}1/sinh(πt l²), write C_k=C_k^K. Its Mellin transform at w=s−1 equals

    12π^{-1−s} Γ(s)(1−2^{-s})ζ(s)ζ(2s).

Therefore the completed integrand simplifies, for positive k, to

    C_k(L)=[12/(πL)](1/(2πi))∫ (L/π)^s G_k(s) ds,
    G_k(s)=Γ(s)ζ(s)E_s(k).

For negative discriminants D, Zagier's fundamental-discriminant factorization and the Dirichlet odd functional equation give the factor |D|^{1/2−s}π^{s−1/2}Γ(1−s/2)/Γ((1+s)/2). For the imprimitive multiplier, the divisor polynomial satisfies the same reciprocity under s↔1−s after extracting its conductor square. Applying this to D=−4k and −k, the relative factor on the former is 4^{1/2−s}=2^{1−2s}. The vector in E_s then becomes that same factor times E_{1−s}. Apply also the *even* ζ functional equation and gamma duplication. The resulting scalar completion has **positive** sign:

    G_k(s)=π^{2s−1} k^{1/2−s}G_k(1−s).

For completeness, when D=d l² with primitive d, the local divisor multiplier at p^a||l is σ_{1−2s}(p^a)−χ_d(p)p^{-s}σ_{1−2s}(p^{a−1}). Replacing s by 1−s and multiplying by p^{a(1−2s)} recovers the original local multiplier. The gamma poles away from 0,1 are removable by this functional equation and holomorphy on the right half-plane. The residues of G_k at 1,0 are E_1(k), −√k E_1(k)/π. Since b(k)=Σ_q D_q(k)=12E_1(k)/π², a contour shift and the displayed symmetry yield

    C_k(L)−(√k/L) C_k(k/L) = (1−√k/L)b(k).

This independently recovers the earlier planar Gaussian reflection. It shows concretely why the minus Fricke eigenvalue does not force disappearance of the sharp ball's signed wave: the difference between the two Gaussian scales gives back its actual three-square coefficient.

In (1), on the significant negative-dual band j=−m, N=R², the stationary point is t=2R/√m and the phase there is +R√m. The transported cutoff at this point is L√m/R, preserving the ratio of physical conductor to the current radius. The ordinary stationary-phase Fresnel contributes e(1/8); with the outside negative Fricke phase the product is −i. For the conjugate numerator its phase is +i. The leading odd-in-slope endpoint factor 1/(1−e(u))=i/(2πu)+O(1) for positive small u therefore produces a nonzero real cosine after the two conjugate contributions are assembled (with the alternative Fourier orientation its overall sign reverses). Thus no exact sign argument removes this bulk. The remaining pointwise problem concerns its values C_m(L√m/R) and oscillation e(R√m), not an unaccounted square pole.

For the pre-existing Gaussian cutoff and two real dilations see [the recorded reflection](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/slices-c2891c/46-gaussian-cutoff-reflection.md). For the initial input row see [the signed Zagier transform](https://github.com/2500223210-max/Research-log-/blob/main/gauss-sphere-3d/parallel-bb794c/zagier-short-wave.md).

Numerical sign and normalization check for (1): smooth flat bumps on 0.7<q/(λL)<1.8 and 0.65<Hu<1.25, N=17.375, H=2, L=4, evaluating both original parity branches directly with the complete cubic Gauss sum, give −0.19462516676377+0.15565218860299i. Summing |j|≤1200 on the right on a 10,001-point quadrature grid differs by 9.2×10⁻¹⁴. A second test with N=13.2, H=L=2 differs by 1.7×10⁻¹⁴.
