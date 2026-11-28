# Conditional cancellation in odd-determinant Hecke trace packets

This note proves an estimate for the actual nonsplit hyperbolic orbital sum of the ordinary level-four Hecke correspondence with character χ modulo 4 and an archimedean weight depending only on positive trace and determinant. Inserting a Fricke, a reflection, or a derivative spectral multiplier needs a separate orbital identity. The statement below does not assume that the complete sphere coefficient is this one correspondence.

Let h=b² with b odd, T comparable to R, X comparable to T². Write m for the positive integral matrix trace, centered at b(sqrt X+1/sqrt X). A smooth trace packet W(m) has support in an interval of length O(b) and |W^(j)|≪_j b^{-j}; harmless R^ε enlargements can be accommodated. The length-side amplitude T is excluded in defining W. In the standard 1/sqrt h Hecke normalization, the nonsplit hyperbolic orbital mass is

    ≪_ε (bT)^ε sqrt b

under Dirichlet GRH. Multiplying by T restores the length transform amplitude. For the sum over odd b≤B with coefficients bounded by b^{-1+ε}, the bound is O_ε(T^{1+ε}B^{1/2+ε}). The same proof works when the square h is replaced by a fixed positive integer times b² with odd h≡1 (mod 4); replace the gcd estimates by gcd(v,2b) times fixed local constants. For odd h≡3 (mod 4) the ordinary local trace vanishes identically.

## Finite local calculation

The trace induced from Γ₀(4) with χ(d) is a sum over the six primitive lines in (Z/4)² stabilized by A, with weight χ on the eigenvalue on the line. The quotient eigenvalue differs by χ(h); in the surviving h≡1 case their weights agree. The calculation is independent of basis. If A modulo 2 is nonscalar, it has a cyclic vector over F₂ and a lifted one over Z/4. In companion coordinates its primitive eigenlines correspond bijectively to roots of the characteristic polynomial mod 4: normalized eigenvector (r−m,1) in the standard subdiagonal-one convention. For odd h, both unit roots 1 and 3 occur or neither does (the trace must be even, with m≡1+h mod4). The two character values cancel. [With convention matrix ((0,−h),(1,m)), the displayed vector solves both equations.]

If A is scalar modulo 2 then A=I+2C. Every mod-2 line has exactly two lifts. A lift is fixed precisely when its underlying line is an eigenline of C mod 2, and its character is (−1)^e for the corresponding eigenvalue e. For h≡3 mod4 any contribution requires m≡0 mod4; tr C is odd, and there are either zero eigenlines or exactly one of each eigenvalue. For h≡1 mod4 a contribution requires m≡2 mod4; tr C is even and the only eigenvalue is det C=(h−m+1)/4 mod2. Set v=gcd(A₁₂,A₂₁,A₁₁−A₂₂). Then A scalar mod2 means 2|v and C scalar mod2 means 4|v. Exactly 2 lines contribute for v≡2 mod4, and all 6 for 4|v. Thus for h=b² the signed multiplicity is c(v)χ(m/2), c(v)=0,2,6 in the three cases v odd, v divisible by 2 exactly, 4|v, respectively. Define the factor χ(m/2) as zero unless m≡2 mod4.

## Class number formula and cancellation

For each positive nonsquare discriminant D=m²−4h, the integral matrix classes with given v correspond to primitive indefinite forms of order discriminant Δ=D/v² via (A₂₁,A₂₂−A₁₁,−A₁₂)/v. Conversely these coefficients and m recover A uniquely; diagonal integrality follows from the discriminant parity for v even and m even. Stabilizers in SL₂ give the narrow class number and regulator, whose product is a fixed constant times sqrt Δ L(1,χ_Δ) with the Kronecker character, including nonfundamental discriminants. The archimedean orbital denominator and normalized Hecke factor together give 1/sqrt D. Hence the required sum, up to a fixed normalization, is

    Σ_m W(m) χ(m/2) Σ_{v²|D, Δ≡0,1 (4)} c(v) L(1,χ_Δ)/v.

Here one uses all integral determinant-h matrices in the usual Hecke correspondence (including imprimitive scalar multiples), as appropriate for eigenvalue λ(b²). The standard absolute class grouping and its normalization can also be read off Booker–Lee, The Selberg trace formula as a Dirichlet series, section 2 (2017), https://research-information.bris.ac.uk/files/73772971/paper.pdf. Fixed additional Hecke primitivity conditions, if imposed, have to be rechecked before using this identity.

The congruence m²≡4b² mod v² has at most 4^{ω(v)+1}gcd(v,2b) roots, by solving separately at each prime power p^{2j}: when j≤ord_p(2b) the solution count is p^j; otherwise it is at most four times p^{ord_p(2b)}. Thus in the trace window the number is O_ε((bT)^ε(1+b/v²)gcd(v,2b)). For Y≥1,

    Σ_{Y≤v<2Y} gcd(v,2b) ≪ Y τ(2b),

by expanding gcd as a divisor sum (only divisors ≤2Y occur). GRH bounds L(1,χ_Δ)≪_ε(bT)^ε. Consequently v>b^{1/2−δ} contributes O_ε((bT)^ε(1+b^{2δ})) after summing dyadic v up to O(bT).

For the remaining v use N_v=b^{1−2δ}/v²≥1. Exponentially smooth ∑_k χ_Δ(k)/k at N_v; shift the Γ Mellin contour to −1/2+ε. GRH's Lindelöf bound there (including imprimitive Euler factors) gives error O((bT)^ε N_v^{−1/2+ε}). With the v weight and congruence count, the total error is

    ≪ (bT)^ε b^{−1/2+δ} Σ_{v≤sqrt b} (1+b/v²)gcd(v,2b)
    ≪ (bT)^ε b^{1/2+δ}.

The exponential tail k>N_v b^δ is negligible up to arbitrary powers of b, with acceptable log factors in T. For each retained v,k, the function

    χ(m/2) 1_{v²|m²−4h} 1_{Δ≡0,1 (4)} (Δ/k)

has period dividing 8v²k. Indeed shifting m by 8v²k preserves χ, integrality, the discriminant residue, and Δ mod 8k. Negating m reverses χ while fixing every other factor. Every full period has mean zero. For period P≤8b^{1−δ} the sum against W is O_J(b(P/b)^J) by periodic Fourier expansion, normalized Fourier coefficients bounded by 1, and repeated integration by parts (increase J by two for summing the nonzero harmonics). This beats any power of b. Completing the m sum for this purpose also includes the square-D cases; there are O_ε((bT)^ε) such positive m since (m−sqrt D)(m+sqrt D)=4h. Their introduced truncated weight costs O_ε((bT)^ε) by divisor and harmonic-sum estimates. The claimed bound follows after choosing δ sufficiently small. Near b bounded all steps may be replaced by the single-trace bound.

The crucial odd periodic factor comes from the exact local induced character, with the v-dependent positive multiplicity explicitly included. Merely imposing m≡2 mod4 would leave a main local density in the period completion. This proof controls the indicated Hecke model and leaves the full sphere critical packet and its Fricke component open.

## Positive Fricke orbit pairing and the b average

Conjugate Γ₀(4) to Γ(2) by H=diag(2,1). For an odd determinant h correspondence, multiplying a matrix ((a,u),(4v,d)) on the right by the normalized Fricke operator and conjugating by H gives Y=((2u,−a),(d,−2v)), an integral matrix of determinant h, congruent to S mod 2. The finite factor is χ(Y₂₁). The adjugate of Y lies in the same full matrix coset, has identical trace and determinant and inverse normalized real eigenvalues. The centralizer and translation length agree. But χ(adj(Y)₂₁)=−χ(Y₂₁). Hence for a positive hyperbolic orbital factor invariant under inversion the full Fricke hyperbolic sum vanishes by pairing. This argument presupposes the actual orbital kernel has the stated inversion symmetry; orientation-reversing operators and the original signed sphere period require separate matching.

The leading stationary constant from the GL₂ functional equation at level 4 is X=4R²/n. Indeed the v saddle point is πRD/(2At), and (4A²/D²)v^{2it} interpreted as (4A²v²/D²)^{it} contributes (π²R²/t²)^{it}e^{2it} together with the radial phase. The high gamma multiplier then supplies (t/e)^{2it} and the finite conductor and π factor supplies (4/π²)^{it}. Thus the length center after insertion of determinant h=nb² is 2Rb+nb/(2R). For integral R one may set m=2Rb+u, |u|≪b for fixed n, with
     
    Q(b,u)=4(R²−n)b²+4Rbu+u².

For squarefree odd k coprime to 2n(R²−n), the complete b sum of (Q(b,u)/k) equals (4(R²−n)/k)c_k(u). At an odd prime the discriminant in b is 16nu²; completing the square gives the negative leading-character value when p does not divide u, and p−1 times that value otherwise. CRT then gives the formula. This identity is for the full unweighted b period. In the actual Euler quotient the first term at an odd prime is (1−χ(p))λ_f(p²); a general Hecke expansion is not the unrestricted sum on b.

There is an elementary power improvement for the artificial model with unrestricted b, fixed v=2, and squarefree odd k coprime to 2n. For a dyadic block b of size B, take two-variable weight B^{-1}w(b/B,u/B) with bounded smooth derivatives, optionally fix any residue pair modulo 32 to encode the 2-adic factors, and retain the finite linear combination whose mean in u modulo 32 vanishes for each b. The completed character satisfies

    |Σ_{a,c mod k}(Q(a,c)/k)e((ra+sc)/k)| ≤ k.

Indeed Q is nonsingular mod p for p|k since det Q=−4n. Inserting the finite Gauss expression for its quadratic character, the additive binary quadratic Gauss sum gives constant of modulus p times e(−Q*(r,s)/(4t)); summing t against the quadratic character and dividing by the original Gauss sum gives zero or modulus p. CRT multiplies the bounds, including both zero and nonzero frequencies. Modulo 32k the same bound holds up to a fixed factor. Normalized double Poisson on two B-length variables now bounds a single k≥B by O(k/B). For k<B, the zero mode vanishes owing to the 2-adic odd sign and the same calculation gives O_J((B/k)(k/B)^J), with constants adjusted for the factor 32. Summing with 1/k weights up to N costs O(1+N/B). A GRH L-value truncation at N costs O(B^{1+ε}/sqrt N) after both original variables are summed and the normalization B^{-1} applied. Balancing would give B^{1/3+ε} at N=B^{4/3}, compared to the previous B^{1/2}. This balance only demonstrates what is possible if this completed model estimates the retained Dirichlet coefficients. The full L-value includes squareful k, the varying v, and the actual numerator trace has arithmetic coefficients on b. No B^{1/3} estimate for that full object follows from this model. In particular deleting nonsquarefree k before GRH truncation is not justified by the squarefree Fourier estimate alone.

### Removing the restrictions on v and k in the unweighted b model

Assume fixed positive n, h=nb²≡1 mod4, b odd (thus n≡1 mod4), R integral, and sum with smooth unrestricted b weight B^{-1}w(b/B,u/B), where u=m−2Rb. Then the whole ordinary nonsplit hyperbolic model, **including all v and all k**, costs O_ε((BT)^ε B^{1/3}) under Dirichlet GRH, before multiplication by T. The sign for n≡1 mod4 is χ(m/2) times a constant depending on n mod8 because b²≡1 mod8.

Here are the details replacing the squarefree warm-up. Take v≤sqrt B and N_v=max(1,B^{4/3}/v^{8/3}) and truncate k at N_v B^δ using the same exponential prefix. For v>sqrt B use the previous fixed b tail estimate, summed with the B^{-1} normalization, at cost (BT)^ε. The total GRH error is bounded by

    (BT)^ε Σ_{v≤sqrt B} (1+B/v²) τ(v) / (v sqrt N_v) ≪ (BT)^ε B^{1/3+ε}.

Indeed average gcd(v,2b) over b∼B is O_ε((BT)^ε) for v≤sqrt B (use the divisor expansion); the remaining two sums are B^{-2/3}Σ v^{1/3} and B^{1/3}Σ v^{-5/3}. For the finite coefficient on variables (b,u) one may equivalently calculate the complete Fourier norms in the variables (b,m), by the integral shear of determinant one. The congruence v²|m²−4nb², the discriminant-residue test and the 2-adic multiplier are all periodic.

For p odd not dividing 2nv, an odd valuation of p in k imposes a quadratic-character trace factor with complete Fourier norm ≤p as above. An even positive valuation imposes 1−1_{p|m²−4nb²}; expand that product, with B^ε possible choices. For each chosen p the norm is O(p) because there are ≤2p pairs modulo p on the conic (trivial point included). Unchosen primes impose no modulus. For p^a||v, the number of pairs satisfying m²≡4nb² mod p^{2a} is ≪_n (2a+1)p^{2a}, by summing the single-variable root count over b. At p also dividing k, enlarging the period to p^{2a+1} multiplies the bound by at most p², even for the factor (Δ/p) with Δ=(m²−4nb²)/v²; in the modulus-normalized bound this loses at most one extra p. Other primes dividing fixed 2n are harmless constants, with the 2-adic modulus ≤32 times the 2-part of v² and with the same congruence-count estimate there. The global modulus P of each expansion term is ≤32v²k, the complete Fourier norm at **every** nonzero frequency is O_ε((BT)^ε P gcd(v,k)), and its zero frequency vanishes exactly by (m,b)↦(−m,−b) in its 2-primary factor; χ(m/2) is odd, and all other 2-primary conditions are even. Constants in the norm can depend on n.

Normalized double Poisson therefore bounds the packet for each v,k by O_ε((BT)^ε P gcd(v,k)/B). For P≥B this follows by summing O((P/B)²) effective frequencies and multiplying by B/P²; for P<B the zero frequency vanishes and both remaining sums have arbitrary rapid decay. Therefore the coefficient sum is

    ≪ (BT)^ε B^{-1} Σ_{v≤sqrt B} v Σ_{k≤N_v B^δ} gcd(v,k)
    ≪ (BT)^ε B^{-1+δ} Σ_{v≤sqrt B} v N_v τ(v)
    ≪ (BT)^ε B^{1/3+δ}.

One may add back the split-discriminant terms for this completion since their m count for every b is (BT)^ε; the introduced finite coefficient weights are at most (BT)^ε. This establishes the balance for the complete unrestricted-b correspondence model. Anything beyond the oddness restriction on b changes the complete Fourier norms and requires its own argument.
