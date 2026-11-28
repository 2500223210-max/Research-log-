# Signed square-offset packets at a prescribed radius

Let R≥2, 1≤A≤R, 1≤D≲A, U=A/D, H=R/A. Use a fixed smooth compactly supported weight on a≈A, |l|≈D. Put b(n)=r₃(n)/(2π√n). The packet is A⁻¹Σ_{a,l} b(a²+l)e(R√(a²+l))W(a/A,l/D), restricted to positive n≈A². Under the GRH denominator-block estimate in [the signed denominator estimate](22-arithmetic-block-reciprocity.md) its modulus is

    ≪ε R^ε [1+(H²/U)^{1/3}].

In particular the packet is critical for D≤A³/R². At A≈R the quantity H is bounded, and U≳1 even for D≈A, so the bound includes the whole square-offset partition. The original sum estimate at small D absorbs an arbitrarily small exponent at the outset. Only the second, large-P estimate uses GRH.

## First completion

At n=r² the positive a-window is periodized in a by writing a=r+v/U. Then (a²−r²)/D=2(r/A)v+v²/(AU), and v belongs to a fixed compact set. Poisson gives U⁻¹Σ_h e(hr)V(r/A,h/U), with uniform mixed Schwartz seminorms in the second argument. The substitution of A⁻¹ for n⁻¹/² is a smooth weight. For D≤R^δ the original packet is trivially O(D R^δ) by the divisor bound, with arbitrarily small δ. Otherwise discard |h|>R/2 at arbitrary power cost before opening rational coefficients, since U≪R^{1−δ}. A smooth cutoff in h/R retains all symbol bounds.

Insert the exact rational expansion of b(n) with its smooth conductor weight V_g(q/√n) and sum dyadic q≈P up to a polynomial cutoff. The first Poisson formula in the cited note gives a constant times

    Σ_{d≈HP,c≈P} G(c;d)/(cd) U⁻¹Σ_h e(c(R+h)²/d) W₁(c/P,d/(HP),(R+h)/R,h/U),

restricted to (c,d)=1 and the two parity branches in that note. Equivalently, use the Dirichlet-GRH smooth dyadic truncation at a sufficiently large polynomial cutoff, as detailed in the linked proof. This avoids any reliance on rapid decay just beyond P=A. The h-weight on h/U has all Schwartz estimates, including parameter derivatives. Fourier expansion of the periodic factor e_d(ch²) has coefficients O(d⁻¹/²), by quadratic Gauss evaluation. Poisson on h with the real twist 2cR/d then bounds the normalized h sum by d⁻¹/²(1+d/U), uniformly in the location of the frequency center. As |G(c;d)|≤√(2d), the block is O(1+HP/U). The other block bound O(R^ε√(H/P)) follows from the cited GRH estimate for each h separately. Smooth radial variation of the conductor weight is admissible there, via Mellin separation on q/P and √n/A with rapid decay of the separating coefficients. Take the smaller bound, splitting at P=(U²/H)^{1/3} (if below one use just the GRH bound). This proves the first claim.


## Second completion for all real radii

For A≥R^{1/2+η} we claim the additional estimate
$$
 |\mathcal P_{A,D}(R)|\ll_{\epsilon,\eta} R^\epsilon \bigl(1+\sqrt{RH}/U^{3/2}\bigr).
$$
Thus D≤A^{4/3}/R^{2/3} suffices for a critical bound. Treat P≥H by the GRH bound already proved. For P≤H write L=HP and R=J+τ with J integral and |τ|≤1/2. All c,d measure factors before completing are G(c;d)/(cd). Use e(x)=exp(2πix), and G(c,b;d)=Σ_{x(d)}e_d(cx²+bx).

For each c,d the exact Fourier expansion of e_d(ch²+2cJh) is
$$
 e_d(ch^2+2cJh)=d^{-1}\sum_{b\bmod d} G(c,2cJ-b;d)e_d(bh).
$$
Leave e(2cτh/d) in the real Fourier transform. With the convention Vhat(ξ)=∫V(y)e(−ξy)dy, Poisson in h gives the translated weight Vhat(−U(t+2cτ)/d) on all t=b−kd for k integral. Here V is the entire previous smooth factor as a function of h/U and depends smoothly on c/P,d/L. The rescaled d derivatives at fixed c,t are Schwartz in U(t+2cτ)/d. The remaining factors include e(cR²/d) and G(c;d)G(c,2cJ−t;d)/d.

For odd d the Gauss product is χ₋₄(d)e_d(−overline{4c}(2cJ−t)²). Multiplication by e(cR²/d) leaves χ₋₄(d)e_d(Jt−overline{4c}t²)e(c(2Jτ+τ²)/d). Additive reciprocity then gives the periodic factor e_{4c}(bar d t²) and archimedean factor e(B/d), where
$$
 B=Jt+c(2J\tau+\tau^2)-\frac{t^2}{4c}
  =(t+2c\tau)\left(J+\frac{\tau}{2}-\frac{t}{4c}\right).
$$
For 4|d only t=2v contributes, and G(c;d)²/d=2iχ₋₄(c). Completing the even linear term produces e_d(Jt−bar c v²)e(c(2Jτ+τ²)/d). Reciprocity gives e_c(bar d v²)e(B/d) with the same real B. Substitute d=4d′, so the periodic part is e_c(overline{4}·bar d′ v²), with c odd and (c,d′)=1. Both branches have residual outside measure 1/(cd), times generators of bounded magnitude independent of t.

Fix c before summing in t. Restrict to |t+2cτ|≤(L/U)R^δ by the Schwartz bound; the discarded sum is negligible to arbitrary order with δ>0 arbitrary. For |t+2cτ|≤1, at most three t contribute; each has absolute normalized d measure O(1), even when the archimedean phase is identically zero. In the remaining range |t|≪c+LR^δ/U implies |t|/c≪1+HR^δ/U=o(R) if δ is sufficiently small. Thus B/d has absolute scale F≈A|t+2cτ|/P≥A/H≥R^{2η}.

Apply Poisson in d modulo 4c (odd case), or in d′ modulo c (even case) with normalized d measure. In the odd case χ₋₄(d) has an additive expansion on mod 4; each complete coefficient is a classical Kloosterman sum with arguments t² and b+jc modulo 4c, normalized by 4c. The gcd of these arguments with 4c divides 4 gcd(b,t²,c). In the even case the coefficient is a Kloosterman sum modulo c with arguments v² times the unit inverse of 4, and b. In both cases Weil's bound yields Oε(R^ε P⁻¹/² gcd(b,t²,c)¹/²). This remains true for composite moduli and includes nonprimitive t. The normalized integral has reciprocal phase with scale F and linear phase with scale H|b|. For b=0 integrate by parts to get O_K(F⁻ᴷ), absorbing any gcd loss. For nonzero b with H|b|≈F the second derivative bound gives O(F⁻¹/²); outside this range repeated integration by parts gives O_K((F+H|b|)⁻ᴷ). There are only polynomially many original variables, and the rapidly convergent nonstationary tails are negligible because F≥R^{2η}. For B₁≥1,
$$
 \sum_{1\leq |b|\leq B_1}(b,t^2,c)^{1/2}
 \leq 2B_1\sum_{\ell\mid c}\ell^{-1/2}\leq 2B_1\tau(c).
$$
If F/H is too small for any nonzero stationary mode the entire remaining integral sum is negligible. Otherwise the bound per t is Oε(R^ε√F/(H√P)), uniformly in t and c. Taking the sum over |t+2cτ|>1 gives Oε(R^{ε+O(δ)}√(RP)/U^{3/2}) since its weight is proportional to √|t+2cτ| and the length is ≪(HP/U)R^δ. The normalized c measure has mass O(1). Choose δ arbitrarily small relative to ε, absorb the dyadic count, and maximize P≤H. This proves the claimed estimate.

At $A=R^{3/4}$ this covers $D\le R^{1/3}$ at every real physical radius, up to the usual $R^\epsilon$ loss. The result concerns the indicated signed offset packets; the complement is part of the full sphere problem.

The [Ramanujan-sum extension](67-all-scale-signed-offsets.md) removes the lower restriction on $A$ for the packet estimate while preserving the same critical range at $A>\sqrt R$.
