# Arithmetic integer-window estimate from two pointwise signed shell bounds

This note combines, but does not supersede, two pointwise results: the fixed-d arithmetic completion in [the fixed-offset estimate](57-small-shifts-by-class-numbers.md) and the signed-square-offset double completion in [the double quadratic completion](65-real-radius-signed-offsets.md). The latter depends on the stationary denominator block in [the signed denominator estimate](22-arithmetic-block-reciprocity.md). Only Dirichlet GRH is assumed. The original aim is the pointwise sphere conjecture. These shell bounds leave general large-D pointwise blocks open; temporal averaging below is a separate consequence.

Write R for the large radius, A∼a≤O(R) for a dual radial dyad, D∼|d|≤O(A) for the nonzero shifts in n=a²+d, t=D/A, F=Rt, H₀=R/A, U=1/t. A temporal interval of length h≥R^{5/11+η} is sampled at integer radii. The integral-J carrier of the single-endpoint packet is e(J√n) with J comparable to R; estimates with J in place of R only change constants. For a smooth temporal interval choose an integer J nearest its real center: the leftover e((R−J)(√n−a)) has bounded rescaled derivatives. For a hard interval the exact geometric series difference of two integer-endpoint carriers gives multiplier L=min(1,1/(ht)) times a smooth normalized symbol; in the inner region ht≲1 retain the original averaging sum after removing one endpoint phase. Fix a smooth period partition so |√n−a|≤3/4. Separate the radial mollifier amplitude as in [the closed-ball sampling normalization](51-square-root-window.md). Omitted A>R has rapid dyadic decay, as addressed below.

## Fixed-q completion in a

The odd/even signed d packets may be estimated separately. The normalized coefficients b(n)=r₃(n)/(2π√n) have singular expansion with
     
    A_q(n)=q^{-3} Σ_{r mod q}^* G(r;q)^3 e_q(−rn),  G(r;q)=Σ_{u(q)}e_q(ru²).

Use the Dirichlet-GRH smooth dyadic coefficient truncation at a sufficiently large fixed power of R, with negligible error, as in [the signed denominator estimate](22-arithmetic-block-reciprocity.md). No exact finite sharp conductor cutoff is needed. If using the exact extra conductor weight, its √n/A-derivatives are absorbed as ordinary smooth amplitudes and all estimates remain valid. For each fixed d and q the finite Fourier coefficients of A_q(a²+d) are, up to the harmless sign on k,

    C_q(k;d)=q^{-4} Σ_r^* G(r;q)^3 G(−r,k;q)e_q(−rd).

Because (r,q)=1, both complete Gauss sums are bounded by √(2q). Thus |C_q(k;d)|≤4/q for all integers k, with period q in k, including even q and nonfundamental discriminants. The original a-sum with its normalized 1/A is now exactly a sum over k∈Z of C_q(k;d) times normalized integrals with phase

    f(a)−ka/q,   f(a)=J(√(a²+d)−a).

Here the linear term e(Ja)=1 at integer a. For a∼A, |f'| is comparable to F/A for d≠0 and has fixed sign; |f''| is comparable to F/A²; normalized derivatives A^j f^{(j)} are O_j(F). All amplitude derivatives in a/A are bounded. The stationary k lie on one side of zero at |k| comparable to qF/A, and the corresponding normalized integral is O(F^{-1/2}). If qF/A≥c>0, their number is O(qF/A), and k=0 is nonstationary. Outside an enlarged gradient interval the integral is O_N((F+A|k|/q)^{-N}) for F≥1, by integration by parts; at k=0 use O_N((1+F)^{-N}). If qF/A<c, no nonzero k is stationary and one uses the same bounds. For a fixed polynomial lower bound F≥R^b and q≤R^c these remainders are negligible after choosing N in terms of b,c. Summing the stationary contributions over q≤R^c and d∼D thus gives

    O(R^c D√F/A) = O(R^c √R t^{3/2}).

This is an estimate for the low denominator prefix; its proof does not discard any imprimitive complete coefficient.

## Small F without polynomial or logarithmic loss

First suppose A≲R. If F≤R^b then A≫R^{1−b} and H₀≲R^b, since D≥1. For the dyadic q-range P≥R^{2b}, the full signed shell has bound O(R^ε√(H₀/P)) by the first Wiener transfer in [the real-radius signed transfer](65-real-radius-signed-offsets.md); the sum over such P saves a power. In using the Wiener transfer at small D, where U may be comparable to R, there is a caveat addressed in the next paragraph. For q up to R^{2b}, all nonzero k in the fixed-q completion are arbitrarily small since A/q≫R^{1−3b} and F≤R^b, for b small. At k=0 the exact Gauss product gives

    C_q(0;d)=χ₋₄(q)c_q(d)/q²     for odd q,
    C_q(0;d)=4i q^{-2} Σ_r^* χ₋₄(r)e_q(−rd)     for 4|q,
    C_q(0;d)=0                       for q≡2 mod 4.

The odd Ramanujan sum has absolute value at most (q,d). The even branch is at most O((q,4d)/q²): use CRT and, at 2^e, decompose into the two odd classes mod 4. The inner phase sum on a class vanishes unless 2^{e−2}|d, and then is at most 2^{e−2} per class. Thus Σ_q |C_q(0;d)|≪τ(4|d|)^C by summing gcd(q,4d)/q². The zero-frequency normalized integral is O_N((1+F)^{-N}). Its total over A,D has no log R loss, since F=RD/A and Σ_{dyadic F≳D≥1} D^{1+ε}(1+F)^{-N}=O(1).

For the small-F high-q tail one cannot indiscriminately drop Wiener frequencies |s|>R/2 when D is bounded. Instead, in this specific small-F region apply the GRH *original coefficient* tail bound b(n)−Σ_{q≤R^{2b}}^{smooth}A_q(n)≪R^ε R^{-b}. After summing O(AD) terms with weight A^{-1} this costs O(R^ε D R^{-b}). Enlarge the small-F prefix to R^{4b}, and consequently this error is O(R^{-b+ε}) because D≪R^b. The preceding Poisson reasoning holds unchanged with q≤R^{4b} and b<1/10. This direct coefficient treatment replaces the high-P Wiener step in the preceding paragraph and works for every D≥1.

## General large-P pointwise estimate at integer center

For F≥R^b and 1≤D≤O(A), the following bookkeeping will only use the Wiener transfer when both R/U=RD/A=F≥R^b and the relevant kernels are smooth. This condition, weaker than requiring D itself to exceed a power, ensures that truncating |h_W|>R/2 in the first Wiener transfer costs O_N(A R^ε F^{-N}); h_W is its Fourier index, unrelated to the temporal length h. The retained frequencies yield R+h_W comparable to R. The uniformity statements about conductor and weight in the two source notes therefore apply.

Put q∼P for an original denominator block. It always satisfies the large-P estimate O(R^ε√(H₀/P)). For P≤H₀ use the completion in [the double quadratic completion](65-real-radius-signed-offsets.md), retaining the exact signed quadratic Fourier factor. Let k denote the auxiliary h_W-completion frequency there. At k=0 the odd-d_mod branch has multiplier χ₋₄(d_mod); in the 4|d_mod branch it is a fixed constant times χ₋₄(c). Here c∼P and d_mod∼L₀=H₀P are coprime. The normalized reciprocal weights 1/(c d_mod) multiply a smooth function of c/P,d_mod/L₀ with bounded derivatives (the h_W Fourier ordinate is zero). For the odd branch, open (c,d_mod)=1 by Möbius and sum the nonprincipal character in d_mod against smooth weights; this costs O(R^ε/L₀). For the 4|d_mod branch interchange the c and d_mod sums and sum the character in c, giving O(R^ε/P). This also covers P bounded, but that range is dealt with separately above.

For k≠0 define E_k=A|k|/P. In the reciprocal d_mod sum this is its exact phase scale up to fixed factors, because |k|≲(L₀/U)R^b after truncation and |k|/(Jc)≪R^b/(AU) in the range A≥R^{1/4} considered here. The case A<R^{1/4} has the elementary hard or smooth temporal bound D L≤A/h and may be summed directly with power saving. Isolate 0<E_k≤R^b first. There are at most 2R^b P/A such *nonzero integer* k for each c, even if P/A<1. Apply the absolute modulus bounds before d_mod completion for each, costing O(R^b P/A) per q-block after the normalized c,d_mod sums. No additive 1 is needed in this count. In all other k one has E_k>R^b. Complete d_mod, apply Weil to the twisted Kloosterman sums, discard the nonstationary b-frequency including zero exactly as in the cited arithmetic note, and sum the nonzero frequencies by the stationary integral bound E_k^{-1/2}. The result is

    O(R^{O(b)+ε} √(RP) t^{3/2})

on this q-block, with the O(b) from the Schwartz truncation freely reducible. The needed d_mod and c parity restrictions have fixed modulus; the nonzero-frequency divisor estimate is uniform even for k with a common factor with c. It is often cleaner to choose the loss in the Schwartz truncation independently of b. For P≥H₀ the large-P estimate is ≤R^ε, but this alone has no power saving near P=H₀; see the caveat below.

The same d_mod completion actually holds for P>H₀ as well whenever the stationary d_mod interval is nonempty and H₀≥1. In both branches the reciprocal phase has derivatives ∼E_k/L₀^j because |k|/(Jc)≪R^b/(AU). The number of stationary dual indices is O(E_k/H₀) if E_k/H₀≳1, otherwise none; the zero dual index is nonstationary because E_k>R^b. Divisor summation and IBP are independent of P≤H₀. The deduction in the cited integer note used P≤H₀ only to guarantee E_k≫R^{2η} automatically, and this is now an explicit split. Consequently for every polynomial P the two estimates on the same block imply, writing Z=R^{1/2}A^{-1/4}t^{3/4}, S₀=(R/A²)^{1/3}, that the block is at most

    R^{O(b)+ε} [1/P + S₀ + Z].

Indeed min(P/A,√(H₀/P))≤S₀, and min(√(RP)t^{3/2},√(H₀/P))≤Z. This bound can be summed over P≥R^c. The 1/P term then saves a power if c is chosen larger than the small O(b)+ε loss (the 1/P term itself did not incur the Fourier truncation loss). In particular the estimates for indices k≠0 do not rely on discarding a constant per denominator scale.

## Combining the two arithmetic bounds

For large F use also the unrestricted arithmetic bound from [the fixed-offset estimate](57-small-shifts-by-class-numbers.md)

    U₁+V₁=R^{1/4}A^{1/2}t^{5/4}+R^{-1/2}A t^{1/2}.

It is a bound on the full sum; if the smooth prefix q<R^c is first removed, add its independently bounded contribution by the triangle inequality. The estimates for the large-q residual can be combined after adding back that same small prefix. Four weighted geometric means give

    min(U₁+V₁,Z+S₀)
        ≪ R^{5/12}t^{11/12} + R^{3/10}t^{7/10}
           +R^{2/7}t^{5/7}+ t^{1/5}.

To justify the inequality, min(x+y,z+w)≤Σ_{X∈{x,y},Y∈{z,w}}min(X,Y), and independently balance the A powers in each pair. Each exponent on t lies strictly between zero and one, so multiplying by L gives the corresponding bound with t replaced by 1/h. All four terms save a power at h≥R^{5/11+η}. For the small prefix, if t≤R^{-5/11+c'} its direct bound R^c√R t^{3/2} saves a fixed power when c,c' are small. For larger t the bare 1 in the coarser reciprocal bound for its k=0 part is absorbed by L≪R^{-η-c'}; its other parts already obey S₀+Z. Equivalently, combine the full U₁+V₁ bound with the full large/small-P reciprocal bounds in that range before interpolating. Choose all auxiliary powers sufficiently small in terms of η. For A≪R^{1/4} use the elementary bound stated above, and for F≤R^b use the separate low-F argument. This yields O(1) after the dyadic sums.

Finally the radial cutoff actually permits A>R. Write A/R=v≥1 dyadically, use R throughout the proof replaced by the equivalent scaling R₁=max(A,R), losing fixed polynomial powers of v in the estimates (or retain H₀=R/A=1/v throughout). For H₀<1 the c-numerator length P and the d_mod length L₀=H₀P differ by v, but the smooth reciprocity proof and residue-class Poisson bounds continue with polynomial losses in v when L₀≥1; when L₀≪1 the stationary region was empty. A direct formal way to avoid silently using a large-P bound with H₀<1 is recorded below. Such polynomial losses are absorbed by the arbitrary rapid dyadic decay in v from the one-sided radial mollifier.

The exact-square term, closed spatial ball and sine contribution are as in [the closed-ball sampling normalization](51-square-root-window.md). This proves the signed hard integer-radius mean with the previously specified coefficient, subject to the explicit high-frequency tail check below. This argument produces pointwise *subfamily* estimates at several steps; the time cutoff is used only in the final combination.

### Explicit tail when A>R

Let v=A/R≥1. Each fixed number of radial symbol seminorms is O_N(v^{-N}) in this range, since the one-sided compact radial smoothing kernel has Schwartz Fourier transform; smooth polynomial factors and its derivatives can be absorbed by increasing N. Discard v>R^κ using the elementary bound R^ε A^{1+ε} per shell and a geometric dyadic summation, choosing N≫1/κ. Choose κ much smaller than b, which is itself chosen small relative to η. When 1≤v≤R^κ the stationary n-Poisson formula in [the signed denominator estimate](22-arithmetic-block-reciprocity.md) remains uniform to within R^{O(κ)}: its large parameter is RA, its normalized derivative is z/H₀, and the residual Fresnel weight contains the dimensionless factors (s/R)/(z/H₀) and 1/(RA(z/H₀)), both bounded on the stationary locus. In the numerator c-Poisson step the ℓ-sum has Schwartz width H₀=1/v, so its absolute mass is O(1+H₀) rather than O(H₀). The denominator-GRH estimate is accordingly (1+H₀)/√(H₀P)≪v√(H₀/P), which costs only v relative to the previous argument. Even the fractional part phase e(βc/d_mod) has rescaled derivatives costing O_j(v^j), so one may instead allow O(v^{C_η}) across the bounded finite list of derivative estimates; κ is chosen after these orders. If L₀=H₀P below a sufficiently small fixed constant the d_mod stationary window contains no positive integer. If L₀ is bounded above and below use the trivial bound or the same smooth dyadic estimates at bounded modulus; the stated polynomial-in-v losses suffice. In the integer d_mod-completion the term with nonzero dual indices is O(√E_k/(H₀√P)) as before, also if H₀<1, by the same divisor sum and normalized Fourier integrals. Nonstationary tails at H₀<1 have at most polynomial losses in v by summing the Fourier grid. The small-F high-q tail receives at most v in D≤v F, absorbed by the q-prefix enlarged to R^{4b} with κ<b/2. Its zero-frequency dyadic estimate is valid even if F=D/v<1: summing D^{1+ε}(1+D/v)^{-N} over dyadic D costs O(v^{1+ε}), then summing dyadic v with the original rapid radial decay is finite. This verifies the A>R contribution separately and completes the arithmetic argument.
