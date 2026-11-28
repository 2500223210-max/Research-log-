# A sharp-ball signed mean at integer and half-integer radii

Working proof for independent checking. This is a lower bound and a signed discrete mean, not a pointwise upper estimate. No historical priority is asserted.

Let r₃(n) count ordered signed integer triples of norm squared n, write χ=χ_{−4}, and D(R)=#{k∈Z³: |k|≤R}−4πR³/3. Fix w≥0 in C_c^∞((1,2)) with integral 1. For τ=0 or 1/2 put

    B_τ(H) = H^{-1} Σ_{j∈Z} w(j/H) D(j+τ)/(j+τ).

Terms outside the support are omitted. As H→∞, for every fixed 0<η<1,

    B_0(H)   = −[π/(2L(2,χ))] log H + O_{w,η}((log H)^η),
    B_{1/2}(H) = [π/(4L(2,χ))] log H + O_{w,η}((log H)^η).

In particular every sufficiently large dyadic interval contains radii with discrepancies of both signs of order ≥R log R (the negative radii here are integers, the positive ones are half-integers, allowing a bounded endpoint adjustment). In the squared-radius convention this means Ω_±(√x log x), compatible with O_ε(x^{1/2+ε}).

## Arithmetic inputs

The Gauss primitive representation formula, e.g. Chamizo–Iwaniec, *On the sphere problem*, (1.1)–(1.2), or Bellotti–Kerr, *On the Gauss sphere problem*, (3.1), gives R₃^prim(u)=(c_ν/π)√u L(1,χ_{−4u}), ν=u mod 8, with c_1=c_5=24 and c_0=c_4=0. Its remaining local constants are bounded. The nonprincipal (possibly imprimitive) character has modulus 4u. Summing its Dirichlet series absolutely to 4u and estimating the tail by summation by parts with the elementary bound on complete-period partial sums gives |L(1,χ_{−4u})|≪log(2u). As r₃(n)=Σ_{d²|n}R₃^prim(n/d²), this proves unconditionally

    r₃(n) ≪ √n log²(2n).

For odd s, χ_{−4s²} is induced by χ with the Euler factors at p|s removed, and L(1,χ)=π/4. For even s primitive representations vanish. Therefore

    f(s):=r₃(s²)/6 = Σ_{d|s, d odd} d Π_{p|d}(1−χ(p)/p).
    Σ_s f(s)s^{-z} = ζ(z−1) A(z),
    A(z) = ζ(z)(1−2^{1−z})/L(z,χ),     Re z>2.

The Euler products are verified prime by prime. The coefficients h(d) of A satisfy |h(d)|≪_ε d^ε by convolution of 1, μχ and the finite factor at 2. Thus f=id*h. For Y≥2, sum first over the id variable and use the harmonic number asymptotic:

    Σ_{s≤Y} r₃(s²)/s²
      = 6 Σ_{d≤Y} h(d)/d² (log(Y/d)+γ+O(d/Y))
      = C log Y + C₀ + O_ε(Y^{-1+ε}),
    C = 6A(2) = π²/[2L(2,χ)].

As r₃((2s)²)=r₃(s²), the logarithmic coefficient of the same sum with sign (−1)^s is −C/2, by writing it as 2 times the even subseries minus the full series. Both partial sums have the stated form with a bounded remainder for Y≥1.

## Smoothing the closed ball

Choose a nonnegative radial integral-one ψ∈C_c^∞(R³) supported in the unit ball. Put L=(log H)^η, δ=L/H and ψ_δ(x)=δ^{-3}ψ(x/δ). With R=j+τ and S=R±δ, the convolutions of the indicators of B_S with ψ_δ give upper and lower bounds for 1_{B_R}. This is pointwise even on the boundary. The changes in volume divided by R are O(Hδ)=O(L). Average these two inequalities with the stipulated nonnegative weights.

Write m(y)=ψ̂(y e₁), an even Schwartz function with m(0)=1; use e(x)=exp(2πix). By Poisson summation the centered convolution count divided by R is
    
    Σ_{n≥1} r₃(n)m(δ√n)
    · [−(S/R)cos(2πS√n)/(π n) + sin(2πS√n)/(2π² R n^{3/2})].

This is an absolutely convergent sum for each δ. The sine term is O(H^{-1}log³(2H)), directly by the arithmetic bound and Schwartz decay. For the part S/R−1=O(δ/H), the absolute error is O(H^{-1}log²(2H)), since Σ_n r₃(n)|m(δ√n)|/n ≪ δ^{-1}log²(2/δ). These two errors are uniform in j∼H, so do not require oscillation.

## Discrete temporal smoothing and nonsquares

Poisson summation in j gives

    |H^{-1}Σ_j w(j/H)e(jt)| ≪_{w,A} (1+H||t||)^{-A}

for all real t, with ||t|| distance to the nearest integer. At every integer t its value is 1+O_{w,A}(H^{-A}). For a nonsquare n choose a as the nearest integer to √n and write n=a²+d. Then a≥1, 0<|d|≪a, and ||√n||=|d|/(√n+a) ≍ |d|/a. On using the representation bound and the Schwartz bound |m(δ√n)|≪_B(1+δa)^{-B}, the absolute contribution of all nonsquares is bounded by a constant times

    Σ_{a≥1} log²(2a)/a (1+δa)^{-B}
           Σ_{1≤|d|≪a} (1+H|d|/a)^{-A}
    ≪_A H^{-A} Σ_{a≥1} a^{A−1}log²(2a)(1+δa)^{-B}
    ≪_{A,B} (Hδ)^{-A} log²(2/δ),       B>A+2, A>1.

The first inequality sums |d|^{-A}; the second follows by splitting at a=1/δ and summing dyadically. Choose a fixed A>3/η and B>A+2. This renders the entire nonsquare contribution o(1), uniformly for the two sandwich radii. Temporal phases from τ±δ have unit modulus.

## Resonant terms

For n=s² and τ=0,1/2 one has cos(2π(j+τ±δ)s)=b_τ(s)cos(2πδs), where b_0=1 and b_{1/2}(s)=(−1)^s. With g(y)=m(y)cos(2πy), the square contribution is therefore

    −(1+O_A(H^{-A}))/π · Σ_{s≥1} r₃(s²)b_τ(s) g(δs)/s².

Here g is smooth and Schwartz and g(0)=1. Abel summation with Σ_{s≤Y} r₃(s²)b_τ(s)/s²=C_τ log Y+O(1) yields C_τ log(1/δ)+O(1) for the series before the prefactor, with C_0=C and C_{1/2}=−C/2. Indeed integrate −g'(y) against the partial sum at y/δ on [δ,∞); its bounded remainder is integrable and log y ·g'(y) is absolutely integrable. Finally log(1/δ)=log H−η log log H, and the raw zero-mode sandwich costs O((log H)^η). Both majorant and minorant give the same asserted main term and error.

## Independent checks and numerical sanity check

The exact signs follow from the negative cosine term in the three-dimensional ball transform. The factor 1/4 in the even-s subseries is exact because every representation of a multiple of 4 uses even coordinates. The square-series Euler factor at 2 is (1−2^{-z})^{-1}. With unweighted integer j∈[h/2,h], direct shell counts gave B approximately −3.48, −4.81, −6.04, −7.12, −8.28 for h=40,80,160,320,640. These latter data use a sharp temporal cutoff, outside the theorem's explicit hypotheses, and check only trend and scale.
