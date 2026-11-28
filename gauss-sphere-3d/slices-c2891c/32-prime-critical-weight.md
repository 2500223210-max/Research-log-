# Genuine inert coefficient on the prime-modulus critical block

Let χ=χ_{−4}, c multiplicative on odd positive integers with c(p^r)=0 for split p, and c(p^r)=2(1+p^{−2})/(1+p^{−1}+2p^{−2}) for inert odd p and r≥1. Set c(even)=0. Uniformly in p odd prime, p^{.98}≤B≤p^{1.01}, a∈F_p, d∈F_p^× and any smooth fixed dyadic envelope, one has

    |Σ_{b∼B} c(b) e_p(ab) Kl₂(d b²;p) w(b/B)| ≪ B p^{−1/600}.

One may multiply the coefficients by a fixed-modulus Dirichlet character; costs are polynomial in the modulus if it grows slowly. The proof is unconditional. References: Fouvry–Kowalski–Michel–Sawin, Bilinear forms with trace functions, arXiv:2511.09459, Example 1.1, Theorem 1.3(2), https://people.math.ethz.ch/~kowalski/bilinear-forms.pdf ; Katz, Gauss sums, Kloosterman sums and monodromy groups, monodromy theorem for the classical Kloosterman sheaf.

## Sheaf and bilinear estimate

The classical normalized rank-two Kloosterman sheaf has connected geometric monodromy SL₂. The map x↦d x² on G_m is finite étale of degree two (over the algebraic closure). Its pullback still has connected monodromy SL₂ because restricting to an index-two subgroup leaves the identity component unchanged. Tensoring by the finite-order Artin–Schreier character e_p(ax) leaves the identity component unchanged for the same reason: restrict to its finite-index kernel. The resulting rank-two sheaf is geometrically irreducible and pure of weight zero. Its complexity is bounded absolutely (degree two pullback and a linear additive character on A¹; tame ramification at zero and bounded Swan conductor at infinity). Thus it is light and gallant in FKMS terminology, as in their Example 1.1. Dilation by any scalar is uniform. Zero terms involving variables divisible by p may be removed with O(Bp^{-1+ε}) or defined by the sheaf's middle extension, which is bounded.

For this trace K, FKMS Thm 1.3(2) with both monomials of exponent 1 and l=16 gives

    |Σ_{m∼M,n∼N} α_m β_n K(mn)|
    ≪ p^ε ||α||₂||β||₂ (MN)^1/2 [M^{-1}+(p^{3/4+7/64}/MN)^{1/16}]^{1/2}

when M≤p and 10p^{3/32}≤N≤p^{1/2+3/64}. For MN≥p^.94, M,N≥p^.18 and N≤p^.51 this saves p^.0025 over the trivial norm bound, before epsilon losses.

## The actual b weight

The good-prime Euler calculation gives c=1_odd * (μχ) * g, where Σ|g(s)|s^{−σ}<∞ for each σ>0 (here s is an integer summation variable). Indeed every inert local correction to L(z,ψ)/L(z,ψχ) is [1+(κ_p−1)ψ(p)p^{−z}]/[1+ψ(p)p^{−z}], κ_p−2=O(1/p). The bad prime is excluded throughout. Hence in the b sum the g-variable t>p^.02 costs ≪B^{1+ε}p^{−.018}, using σ=.1 and the divisor bound on the remaining convolution coefficients. For smaller t the product of the remaining variables has length B/t≥p^.96 up to fixed factors.

To treat μχ use a finite Heath–Brown identity for the reciprocal Dirichlet series: with Y=(4B)^{1/10}, M(z)=Σ_{r≤Y}μ(r)χ(r)r^{−z}, the first 2B coefficients of L(z,χ)^{-1} equal those of
     
    Σ_{i=1}^{10} (−1)^{i−1} binom(10,i) M(z)^i L(z,χ)^{i−1}.

The difference is [1−ML]^{10}/L and begins above Y^{10}. The resulting convolutions have at most 20 factors. Every Möbius variable has size ≤p^.11. The other factors have weights equal to 1_odd or χ and are unrestricted apart from intervals. Dyadically decompose all factors; the product cutoff w is separated by Mellin inversion with bounded derivatives, or partial summation, at logarithmic cost. A possible extra small artificial imaginary-power weight in the following completion is handled by partial summation.

If any unrestricted variable has size >p^.55, fix the others. Completion of its interval gives O(sqrt p log p) for K(cx) times a fixed progression restriction, since all its complete additive twists have O(sqrt p) by Deligne (a geometrically irreducible rank-two pure sheaf has no additive-character constituent). Modulo 4 split into progressions. If the interval exceeds length p, divide it into full periods plus a remainder, obtaining O((1+N/p)sqrt p log p); the same saving holds. Thus this range saves p^.04, with a negative power still available after divisor losses.

Otherwise all variables have dyadic length ≤p^.55. Starting from any ordering, group them until the product is ≥p^.19, hence at most p^.75 up to fixed constants. Its complement has length ≥p^.20 (constants absorbed) since the global product is ≥p^.96 up to fixed factors. The two resulting variables have divisor-bounded coefficients, so their square norms lose only p^ε. Each product of dyadic intervals has a fixed multiplicative width (depending only on the ≤20 factors); subdivide these resulting variables again into finitely many conventional dyads, absorbing the fixed length ratios into p^ε. Use the shorter as N, so N≤p^.51 and M≤p. For nonempty blocks with w supported as stated, MN≥p^.94. The quoted FKMS theorem supplies the saving. Finally summing t is harmless by Σ|g(t)|/t<∞. Keeping 1/600 absorbs all epsilon and logarithmic losses. Auxiliary small progression mod Q costs at most Q^{O(1)} throughout: reduce gcd classes first to units and expand unit progressions in characters, or partition both grouped variables modulo Q; in the long smooth-variable case complete on each arithmetic progression.

## Returning to the prime shift-character block

Fix the order-content v and the 2-adic conditions from the trace calculation, and take p∤2nv. The quadratic character (Δ/p) equals ((m²−4nb²)/p) whenever Δ=(m²−4nb²)/v² is integral. Split the (b,m) congruences modulo O(v²) and perform Poisson on m−2Rb, whose weight is smooth at scale B on b∼B. Modulo p its nonzero Fourier coefficients give sqrt p times the preceding trace: this follows by writing x=m+y on y²=m²−4nb², giving m=(x+4nb²/x)/2. The centering phase is a linear additive twist in b, already allowed above. Coprime CRT components only impose fixed congruences/twists modulo O(v²). Zero frequency modulo p has size 1 for p∤b, through the quadratic complete sum; p|b costs O((B/p+1)B^{ε}) after averaging b and normalization. A smooth non-product envelope in (b/B,(m−2Rb)/B) is separated by Fourier inversion on a bounded rescaled rectangle with arbitrary decay and polynomial derivative losses. Each p therefore costs

    O_ε(v^{C} (BT)^ε [sqrt p p^{−1/600}(1+B/p)+1])

before its L-value coefficient 1/p and before the length-side amplitude T; here C is an absolute constant. One can ensure a polynomial v loss, e.g. by splitting into O(v⁴) residue pairs, expanding progressions on each of the ≤20 factors at polynomial cost and truncating the smooth dual sums with arbitrary decay. For B≤p≤B^{1+1/1000} this is O_v((BT)^ε B^{1/2−1/1000}), since (1+.001)(.5−1/600)<.499. Dyadically summing with weight 1/p preserves the saving. For p slightly below B the same formula applies in the range of the proposition. This is a bound for a genuine prime portion of the arithmetic prefix, not an estimate for arbitrary composite k. 

If v>V=B^γ, the earlier fixed-b GRH estimate with N_v=B^{1−2δ}/v², v≤B^{1/2−δ}, has an improved tail ≪(BT)^ε B^{1/2+δ}/V+O((BT)^ε B^{2δ}), by summing gcd(v,2b)/v² over dyads beginning at V. The finite prefix for these v is negligible by periodic cancellation, and the previous elementary estimate covers v>B^{1/2−δ}. Thus sufficiently small power-sized v suffice in attempts to improve the complete prefix; for v≤B^γ with γ smaller than 1/(10000(C+1)), the prime-modulus saving survives. The remaining composite critical moduli, the signed real orbital correspondence and the full pointwise sphere sum are open in this calculation.
