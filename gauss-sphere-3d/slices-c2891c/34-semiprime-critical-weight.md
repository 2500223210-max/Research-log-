# Extending the FKMS shift argument to a balanced semiprime

This argument treats q=p₁p₂ squarefree with distinct primes p_i≥q^.44, including the difficult balanced semiprimes for the genuine inert b coefficient. Write K(x)=K₁(x mod p₁)K₂(x mod p₂), where each local function is a bounded-complexity light and gallant trace sheaf. In the intended application K_i(x)=e_{p_i}(a_i x) Kl₂(d_i x²;p_i) with p_i∤d_i. Both primes are large, so constants from local complexity and their product are uniform. The primary source for the local stratification and analytic shift is Fouvry–Kowalski–Michel–Sawin, Bilinear forms with trace functions, https://people.math.ethz.ch/~kowalski/bilinear-forms.pdf, especially their Lemmas 2.1 and 4.3, Propositions 4.1, 4.4 and sections 5–6. Their stated Theorem 1.3 has prime modulus. The following argument only extends the required elementary shift and product of the stated local stratifications.

## Local restrictions before shifting

We need Type II only for divisor-bounded α_m,β_n on m∼M,n∼N, with MN≥q^.94, M,N≥q^.18, M≤q, N≤q^.51, and N the shorter factor. Contributions from m sharing a prime with q are O(q^ε MN(1/M+1/min p_i)). Fix l=16, V=q^{3/(2l)}, U=N/(10V), so 2U<min p_i, every amplifier u is a unit, and UN≤q. For each prime let d_i be the bounded symmetry exponent appropriate to FKMS's local (4.9); it is bounded in terms of the fixed sheaf complexity. In the first Cauchy inequality in n subtract **before any shifts** all pairs (m₁,m₂) with m₁^{d_i}=m₂^{d_i} modulo either p_i. Their number is O(M+M²/min p_i) since each unit m₁ admits at most d_i possible residue classes for m₂. In the squared normalized bound these pairs cost q^ε(1/M+1/min p_i), which is negligible. The degree exponents at the two primes need not be equal. There is no need to impose coprimality on the shifted variable n. The remaining pairs satisfy both local off-diagonal conditions.

## Analytic reduction over the product ring

For b=c=1 (the exponents in the FKMS notation) shift n by uv as in their Proposition 4.1(2). This translation is an identity for the smoothed majorant of the interval and does not use primality. The resulting multiplicity is
     
    ν(r,s₁,s₂)=Σ |α_{m₁} α_{m₂}|,
    r≡n/u mod q,   s_i≡u m_i mod q,

where s_i are units and satisfy locally s₁^{d_j}≠s₂^{d_j} for j=1,2. The two elementary estimates used for Hölder are Σν≪UMN ||α||₂² and Σν²≪q^ε UN ||α||₂⁴. For the second, expanding ν² imposes u₂n₁≡u₁n₂ mod q. Fixing u₁,n₂, the integer u₂n₁=u₁n₂+kq is positive with O(1) possibilities for k since UN≤q, and has O(q^ε) factorizations. Given u₁,u₂, the two congruences u₂m'_i≡u₁m_i determine m'_i uniquely up to O(1) values for each m_i because u₂ is invertible and M≤q. Cauchy in each pair of m coefficients gives the claimed fourth norm. This reasoning does not require that a nonunit n mod q have an inverse.

Consequently the Hölder step in their equation (4.3) gives a normalized Type II bound
        
    ≪ q^ε[(1/M+1/min p_i)
        + {V /(MN)² · average_v |Σ_II(v)|}^{1/(2l)}]^{1/2}

for the mean over v=(v₁,…,v_{2l})∈[V,2V]^{2l}, with divisor-bounded coefficients and normalized by MN. Fourier separation of the interval has logarithmic cost exactly as for a prime modulus. The completed product Σ_II sums over r mod q and s₁,s₂∈(Z/q)^× with the stated inequalities at **both** primes. It equals the product of the two local Σ_II^{(d_i)}(v mod p_i) by CRT. Subtracting pairs by the weaker global inequality would not give this factorization.

## Stratification

At p_i the FKMS local (4.9) bounds are p_i^{3/2}, p_i², p_i³ at the generic, exceptional, and deep exceptional levels. In dimension 2l the exceptional and deep loci have dimensions at most l+2 ceil(l/3), and l respectively, with bounded degree. Their small-box bound Lemma 2.1 applies separately at both primes since 2V<min p_i. Consequently, if v is in either deep set we take the trivial product bound q³, at a cost of O(V^l) tuples. If it is in either exceptional set but neither deep set, the product is O(q²), costing O(V^{l+2 ceil(l/3)}) tuples. Otherwise the product is O(q^{3/2}). Thus

    average_v |Σ_II(v)| ≪ q^{3/2}+q²V^{−l+2ceil(l/3)}+q³V^{−l}
                             ≪ q^{13/8}             (l=16).

Here the middle exponent is 2−4·3/32=13/8, the deep exponent is 3−16·3/32=3/2. In the analytic estimate, V times the average has exponent ≤55/32. Since (MN)²≥q^{1.88}, the normalized Type II saving before epsilon is at least (1.88−55/32)/64>0.0025. This proves the same conservative q^{−1/600} saving as in the prime case.

The long unrestricted variable dealt with by completion in the Heath–Brown decomposition also applies here: the complete additive Fourier transform of K splits into local ones, each bounded by O(sqrt p_i) by geometric irreducibility. Remove nonunit fixed multipliers at cost q^ε /min p_i, summing over their original factors, or separate those few original b divisible by a prime of q. Thus the arithmetic c sum and the restored dyadic k contribution follow word-for-word from 32-prime-critical-weight.md with q=p₁p₂. In the restored m-Poisson it is essential to remove frequencies divisible by p_i; all nonzero retained frequencies have absolute size q/B times the small auxiliary periods and a q^δ safety margin, hence <min p_i. The global zero frequency has O(1) (both primes coprime to b) and is harmless; b divisible by p_i should instead be kept in original untransformed kernel with bound 1. That last estimate alone would cost B/min p_i≈sqrt B. For these b the p_i-character is constant at nonzero m and zero when p_i|m. Split into these two terms. The branch with constant 1 leaves period O(v² q/p_i)≪B^{.57} and exact zero mean in m from the independent 2-adic sign, hence negligible by periodic completion; the branch with p_i|m costs O(q^ε(1+B/p_i)^2/B) after summing b and m, O(q^.13), negligible here. If p_i divides both b and v in small-v regime this is impossible. This completes the balanced-semiprime argument for the ordinary positive-determinant packet.

Small supplementary periodic weights on b,m can be absorbed with a polynomial loss in their modulus as in the prime proof, for example when q is the product of two balanced prime factors of k and the remaining cofactor is at most a sufficiently small power of B. This proof concerns the finite c prefix and the indicated nonsplit orbital component. An actual period tail for the ratio with 1/L(1,Ad f), reflection orbital transform, and the remaining sphere blocks are separately required.
