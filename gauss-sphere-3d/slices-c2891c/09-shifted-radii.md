# Uniform logarithmic profile of the discrete signed mean

This strengthens the smoothing argument in integer-radius-bias.md. For the same smooth temporal weight w of integral one and 0≤τ≤1, the two displayed asymptotics in that file hold with O_w(1) remainder. The proof below also addresses irrational τ, rational τ of any denominator, and congruence classes imposed on the radius index. It uses no unproved hypothesis.

## A uniform fixed-shift count

For A≥1, integer d≠0 with |d|≤5A, one has

    Σ_{A≤a<2A, a nearest integer to √(a²+d)} r₃(a²+d) ≪ A² (1+|d|)^4.

Only positive radicands are included. For a representation a²+d=x²+y²+z², replace z by |z| at cost at most 2. Since √(a²+d)<a+1, one has 0≤z≤a. Put h=a+z∈[A,4A] and k=a−z. The pair x,y has |x|,|y|≤3A and satisfies x²+y²≡d mod h. For a fixed h and pair (x,y), k=(x²+y²−d)/h and hence a,z are uniquely determined. Each admissible residue pair has O(1) lifts to the stated box, since h≥A. It remains to bound Σ_{A≤h≤4A}ρ_h(d), where ρ_h(d) counts solutions to x²+y²≡d mod h.

The function ρ_h is multiplicative in h. For an odd prime p not dividing d, the finite-field conic has exactly p−χ_{−4}(p) points (for example by quadratic character summation). Every such solution is nonsingular and has p lifts at each stage. Hence ρ_{p^e}(d)/p^e≤1+1/p. For an odd p dividing d, the number of primitive solutions modulo p is ≤2p, and all lift with the same factor p. For p=2, the number of primitive solutions modulo 2^e is ≤8·2^e: either coordinate is odd and, after the other is fixed, a prescribed odd square has at most four square roots modulo 2^e, including e=1,2. For a prime p dividing 2d decompose arbitrary solutions modulo p^e according to t=min(v_p(x),v_p(y)). If 2t<e, then p^{2t}|d and the primitive density at modulus p^{e−2t} is unchanged by scaling: p^{2t} is exactly the number of free lift pairs. If 2t≥e, both coordinates are multiples of p^{ceil(e/2)}, contributing normalized count at most 1. It follows that, at odd p|d, the normalized count is ≤2(v_p(d)+2), and at p=2 it is ≤8(v₂(d)+2)+1. The product of these exceptional factors is O((1+|d|)^4), by e.g. bounding 2(v+2)≤8^v for v≥1 at odd primes and absorbing the one factor at 2. Thus
    
    ρ_h(d) ≪ h(1+|d|)^4 Π_{p|h}(1+1/p)
           ≤ h(1+|d|)^4 Σ_{m|h} 1/m.
    
Summing up to 4A and interchanging divisors gives the claimed O(A²(1+|d|)^4) by convergence of Σm^{-2}. In particular the case d=0 is excluded throughout.

## Nonsquare contribution at the natural scale

Set δ=1/H in the ball sandwich. Group √n by its nearest integer a and then group a dyadically, A≤a<2A. For d=n−a²≠0 only |d|≤5A occurs. The temporal multiplier and the spatial Schwartz cutoff give an absolute contribution within this group bounded by

    (1+A/H)^{-B}(A/H)^K
     Σ_{d≠0} |d|^{-K} A^{-2}
           Σ_{a∼A, nearest} r₃(a²+d)
      ≪ (1+A/H)^{-B}(A/H)^K,

with fixed K>6 and B>K+1. The dyadic sum converges uniformly, hence all nonsquares now contribute O_w(1). The absolute sine and factor-adjustment bounds in the companion note still hold. Each zero-mode change divided by R is O(1). Thus the companion proof establishes both signed formulas with bounded error. This argument tolerates a general fixed real offset τ∈[0,1] in the temporal phases with identical constants.

## Uniform profile including variable offsets

Recall f(s)=r₃(s²)/6=id*h and Σ|h(d)|/d²<∞ from the companion note. On the two sides of the sharp sandwich, the remaining square term, before multiplying by −6/π, is the real part of

    Σ_{d≥1} h(d)/d² Σ_{k≥1} m(tk)e^{±2πitk} e(τdk)/k,
    t=d/H,     m(y)=ψ̂(y e₁).

Replacing m(y)e^{±2πiy} by exp(−y) costs O(1) uniformly in τ,H: the difference vanishes to first order in magnitude at zero, decays at infinity, and so has uniformly bounded sum Σ_{k≥1}|m(tk)e^{±2πitk}−e^{−tk}|/k for all t>0. Sum the resulting logarithmic series. Both sides of the sharp sandwich therefore have the identical kernel up to O_w(1), giving

    B_τ(H) = −(6/π) Σ_{d≥1} h(d)/d²
               · log[1/|1−exp(−d/H)e(τd)|] + O_w(1).        (1)

Consequences follow directly.

* For τ=u/q reduced, (1) gives B_τ(H)=−C(q) log H/π+O_w(log(2q)), where C(q)=6Σ_{q|d}h(d)/d². Indeed, terms with q∤d have logarithm O(log(2q)); for q|d and d≤H the term equals log H−log d+O(1). The tail d>H changes the conclusion by O(1) using h(d)≪_ε d^ε. The coefficients in C(q)/C(1) factor over p^e exactly dividing q: at an odd prime the factor is (1−χ(p))p^{-2(e−1)}/(p²−χ(p)), since h(p^j)=1−χ(p) for every j≥1. At p=2 it is −1/(2·4^{e−1}), since h(2^j)=−1 for j≥1. In particular the coefficient is zero if q contains a prime 1 mod 4.
* Uniformly for all τ and H, |B_τ(H)|≪_w log(2H). For every fixed irrational τ the ratio B_τ(H)/log H tends to zero by dominated convergence in (1). If ||dτ||≫_τ d^{-κ} for some finite κ, (1) gives |B_τ(H)|≪_{w,τ,κ}1 for every H≥2, since Σ|h(d)|log(2d)/d² converges.
* More generally the positive majorant C_w + CΣ |h(d)|d^{-2}(1+log^+(1/||dτ||)) bounds sup_{H≥2}|B_τ(H)| away from its singularities (at singular τ one can take +∞). The L^p([0,1]) norm of log^+(1/||dτ||) is O(p) uniformly in d for p≥1 by direct integration. Minkowski's inequality and optimization in p give meas{τ : sup_{H≥2}|B_τ(H)|>V}≪_w exp(−c_w V). Thus the logarithmic rational biases are consistent with bounded signed averages for almost all fixed offsets. This statement concerns a signed mean over j.

## Congruence localization in j

In the normalized progression average (q/H)Σ_{j≡b(q)}w(j/H)D(j+τ)/(j+τ), with 1≤q≤√H and integer b, choose δ=q²/H. The temporal kernel is bounded by (1+(H/q)||q√n||)^{-K}, and its value on square frequencies is 1+O_N((q/H)^N), uniformly in b. Put a=nearest integer to q√n, d=q²n−a². For nonsquare n, d≠0, and r₃(n)≤r₃(q²n)=r₃(a²+d) by multiplication of all three coordinates by q. For a∼A the weight n^{-1} is O(q²/A²). On discarding the congruence restriction q²|a²+d, the fixed-shift count therefore bounds this entire nonsquare block by

    O(q²)(1+δA/q)^{-B}(qA/H)^K.

Since δ=q²/H the two dyadic scales match, giving O(q²) altogether. The zero-mode error is O(q²) as well. With τ=0 or 1/2, square modes give the preceding coefficient times log(H/q²); replacing this by log H costs O(log(2q))=O(q²). Thus the progression averages have the same integer and half-integer main terms as their unrestricted versions, uniformly with O_w(q²) remainder. Any q=o(√log H) preserves the leading asymptotic independently of the residue b. To see the near-resonance limitation, take a=q²k+1, n=(a²−1)/q²=q²k²+2k for q≥2. This nonsquare has dist(√n,q^{-1}Z) asymptotic to 1/(2q²√n).
