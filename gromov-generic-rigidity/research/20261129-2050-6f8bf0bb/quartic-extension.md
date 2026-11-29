# A proposed asymptotically sharp degree-four vanishing range for quadratic ideals

Team 20261129-2050-6f8bf0bb. New proof attempt, unverified. Its use of the Buchsbaum–Rim theorem and the equivariant module construction below require independent review. No earlier rigidity conclusion or numerical matrix certificate is an input. This text takes the direct route to the leading constant. It does not use the intermediate cyclic three-colour estimate.

## Statement and meaning for the nested branch

Let S be the polynomial ring in n variables over the complex or real numbers, p=dim S₂. Let R(n) be the largest integer r for which p−r quadratic generators can have S₄/(J S₂)=0 (J denotes their linear span). A finite matrix being onto makes this true for a nonempty Zariski-open set of ordered generators whenever it is possible at all. Additional generators give all smaller nonnegative r. We obtain

    n²/sqrt(6) − O(n) ≤ R(n) ≤ n²/sqrt(6).

The upper bound uses the curvature space of dimension n²(n²−1)/12: its injective source has dimension r(r+1)/2. Equivalently subtract the dimensions of Sym⁴ and Sym²(Sym²) in the dual Gauss test, as in infinite-quartic.md. Lower and upper bounds have the same leading constant, without determining R(n) exactly. In the usual rigidity notation, n≥3, q=n+r<p, fixed smooth source parameters at a regular marked point, arbitrary smooth equimetric partner: the resulting finite-dimensional second-jet test determines the normal metric when the partner's second-form span is contained on an open neighborhood. This corollary needs the separate nested-branch argument, and does not eliminate a noncontained partner or prove a fixed-domain assertion by itself.

## 1. An equivariant module of short length

All constructions in §§1–3 may first be made over C. Take t=3k, k≥3, and l=3t−2. In l variables let S' be the polynomial ring. We construct a linear matrix

    Φ : S'(−1)^(3t) → S'^3

with finite-length cokernel N, equivariant for a finite group such that each coordinate variable is an eigenvector and the target's constant space W is irreducible of dimension three. To see this, put ω=exp(2πi/3); in W take U to be the cyclic shift on three coordinates, D=diag(1,ω,ω²), and G the finite group they generate. The representation is irreducible since D has three distinct weight lines and U permutes them transitively. The nine matrices P_α=U^iD^j, α=(i,j) in (Z/3)^2, transform under conjugation by characters χ_α. Divide the l variables into nine groups of size at most k (e.g. seven k and two k−1); variables of group α transform by χ_α^{-1}. Use t blocks of three columns. Block h of Φ is Σ_α L_{hα}(x_α)P_α, where each L is an independent arbitrary linear form in the indicated group. Every block is equivariant because χ_α cancels its inverse.

For a nonzero x let A be its nonzero groups, and let a nonzero complex row w test left nullity of the matrix. Set d=dim span{wP_α: α∈A}. For each block the scalar values on active groups vary freely and independently, so Φ(x) has w as left kernel vector in codimension td in the parameter space. For unit-norm w the nine vectors wP_α have the tight-frame identity

    Σ_α (wP_α)* (wP_α) = 3 I.

Indeed summing conjugates of w* w by the three diagonal matrices removes off-diagonal entries; summing the three cyclic shifts then yields the stated scalar matrix. Consequently |A|≤3d: take the trace against orthogonal projection to the active row span (equivalently use the adjoint columns). If |A|=3d and d<3, all complementary vectors are perpendicular to that span. For d=1 three active vectors are collinear; for d=2 three complementary vectors are collinear. In both cases [w] is among finitely many eigenlines: two distinct Weyl matrices having proportional row images means w is a left eigenvector of their nonscalar quotient. Each such quotient has three distinct eigenvalues (diagonal with distinct entries, or a 3-cycle weighted shift with nonzero cube). The Hermitian argument bounds an algebraically defined complex locus; it does not replace complex dimension by real dimension.

Vary [x],[w] for a fixed A,d. If d=3 the dimension is at most l−1+2=3t−1. If d<3 and |A|=3d it is at most k|A|−1=td−1 since [w] is finite. Otherwise |A|≤3d−1 and the dimension is at most k(3d−1)−1+2<td. Thus in all cases the incidence of coefficients, [x] and [w] has dimension strictly less than the full coefficient space. The strata are algebraic constructible and finite in number. A general such Φ has rank three at every nonzero x. Its maximal minors have radical the homogeneous maximal ideal, hence grade l=3t−3+1 in the polynomial ring.

Use the standard Buchsbaum–Rim exactness theorem for a map of free modules of ranks e≥g whose maximal-minor ideal has grade e−g+1. The resolution starts with Λ^{g+1}E⊗Λ^g G* → E → G, E=S'(−1)^{3t}, G=S'^3. Here the previous free module starts in degree four, since g=3. Thus for j=0,1,2,3,

    dim N_j / 3 = binom(l+j−1,j) − t binom(l+j−2,j−1),

taking the second term zero when j=0. For j=3 the result is zero by l+2=3t; hence all higher components vanish as well. There are exactly 3t independent columns in degree one. Reference for the complex and its grade criterion: D. Eisenbud, Commutative Algebra with a View Toward Algebraic Geometry, Appendix A2.6 (Buchsbaum–Rim complex); see also the worked degree shifts in the generic 3-by-6 example at https://macaulay2.com/doc/Macaulay2-1.26.06/share/doc/Macaulay2/HighestWeights/html/___Example_sp2.html . No generic full matrix is substituted for Φ in the grade argument.

## 2. Three equal initial components and the effect of the free variables

For the image of Φ, order scalar monomials by a graded term order, but keep the coefficient of each monomial in W together. The space of its possible leading coefficients at a fixed monomial μ, supplemented by zero, is a vector subspace of W. It is stable under G because G acts diagonally on each scalar monomial and irreducibly on W. Thus this space is zero or all of W. Multiplication by any variable carries a full leading space to a full leading space. The initial module is consequently I⊗W for a single monomial ideal I. This description preserves Hilbert function by ordinary elimination in each finite homogeneous piece. In particular the scalar monomial quotient T=S'/I has u=l−t surviving variables, its degree-three component vanishes, and its Hilbert function is exactly one third of N's in each degree. Variables in I₁ can be dropped entirely.

Adjoin v=a−l free variables, with a≥l, and extend the module by tensoring with their polynomial ring. The presented module now has a variables and the same 3t columns. Its initial monomial model is three copies of T[free variables]. This scalar algebra has z=v+u=a−t surviving variables. Its entire degree-three dimension is

    H = binom(a+2,3) − t binom(a+1,2).

This follows by convolution of the preceding Hilbert function with that of the free polynomial variables, or by flat polynomial extension of the resolution.

For any set D of d≥1 of the z surviving variables let H_j(D) count allowed degree-j monomials using only D. Suppose

    binom(v+1,2) ≥ H/z .                                            (A)

Then H₃(D)/d≤H/z. Indeed, adding a missing free variable gives at least H₂(D) new cubic monomials, and H₃(D)≤d H₂(D) by factoring off one variable. Thus the average cannot decrease as free variables are adjoined. After every free variable is present, adding a single missing surviving controlled variable gives at least binom(v+1,2) new cubics, by multiplying that variable by the free quadratics; the initial ideal is extended from the controlled block. If the original average exceeded H/z, these two steps would force the total H to exceed z(H/z), which is impossible.

If

    m ≥ z−1+ceil(H/z),                                               (B)

then m general quadrics kill degree three in this scalar monomial quotient. To verify this, projectivize any possible surviving dual cubic F. Let s be its number of essential linear variables, equal to its first-derivative rank (see infinite-quartic.md §I). The essential s-plane S₀ varies in dimension s(z−s). On any coordinate Grassmann chart choose its s pivot coordinates D. Restricting its forms by setting all other variables to zero is an isomorphism of S₀ onto the linear forms in D, and hence injective on Sym³(S₀). A dual cubic in the monomial quotient has zero coefficients on forbidden cubic monomials, a property preserved on restriction to D. Thus the possible F on a given chart have dimension at most s(z−s)+H₃(D)−1 including the choice of essential space. Each quadratic imposed on F must pair to zero with the s-dimensional span of its first contractions, giving s independent equations on the ambient quadratic coefficients. By (A),(B), ms≥s(z−s)+H₃(D). Projection of this incidence is not dense. The m raw quadrics in a variables induce arbitrary quadrics in the surviving z, so the same conclusion holds there as well.

For clarity, openness transfers this property from the initial module back to the original Φ. Restrict to degrees at most three, and realize the chosen scalar monomial order there by one weight vector (one may take a lex order and separated integer weights in each degree). At a monomial with full leading-coefficient space take three actual image elements with leading coefficients a basis. Rescaling coordinates by powers of a parameter and dividing out their leading powers gives these three pure leading terms in the special fiber. Do this for the finite set of degree-three monomials required to generate the degree-three initial image (or just take a leading basis of the degree-three image). At parameter zero these vectors, together with the cubic component contributed by the m fixed quadrics times all linear elements of the free target module, span the entire degree-three target, by the scalar result above. Nonvanishing of one minor persists for some nonzero parameter. Undoing the coordinate scaling gives a choice of m quadrics making degree three vanish for the original presented module. No restriction that the added quadrics be equivariant is imposed or required.

## 3. Recursion for the quartic algebra and its constant

Suppose in a old variables a quartic-zero quadratic algebra has degree-two dimension r and m=binom(a+1,2)−r. Adjoin three variables w₁,w₂,w₃. Use all six relations w_i w_j=0, the 3t linear-in-w relations supplied by the columns of Φ, and m quadrics in old variables. The part containing exactly one w, graded by old degree, is the module above modulo the m old quadrics. Vanishing of its old degree three is a nonempty open condition on those m quadrics by §2. Pure old quartic vanishing is another nonempty open condition by hypothesis; independence of the m old quadrics is open dense as well. Hence these conditions hold together. All degree-four terms vanish. The new degree-two dimension is

    r_new = r + (3a−3t) = r+3z,

as the old quadrics, mixed columns, and pure w-quadrics are independent in their respective bidegrees. This construction may use complex coordinates and a complex Φ. The final spanning conditions and the dimension of the quadratic relation space are rank tests defined over Q on unconstrained ordered quadrics. A nonempty complex Zariski-open set in that affine space has real members, giving the real assertion without requiring the three-dimensional Weyl action over R.

Take c=1/sqrt(6), τ=1−2c=1−sqrt(2/3). For any a≥1000 choose t=3ceil(τa/3), so τa≤t<τa+3, and set l=3t−2, z=a−t, v=a−3t+2. Then k=t/3≥3, 0<z≤a and v≥0. Put s=t/a. Direct expansion gives

    H/z = a²(1−3s)/(6(1−s)) + a/2 + 1/(3(1−s)).

The first coefficient decreases with s and equals τ/2 at s=τ, since 3τ²−6τ+1=0. As τ<0.184 and a≥1000 we have s<0.187, v≥(1−3τ)a−7≥0.441a, and H/z≤(τ/2)a²+a/2+1. In particular binom(v+1,2)>H/z: the left side is at least (0.441²/2)a² whereas the right side is at most (0.092+0.0005+0.000001)a². Thus (A) holds. If r≤ca²−a, then m≥(τ/2)a²+(3/2)a. Since z≤(1−τ)a and ceil(x)≤x+1, this implies (B).

For each residue class modulo 3 start at a₀∈{1000,1001,1002} with r=0. Update r by 3z as above. The invariant r≤ca²−a persists because 3z≤6ca and c(a+3)²−(a+3)−(ca²−a)=6ca+9c−3≥6ca. Conversely 3z≥6ca−9; since c(a+3)²−ca²=6ca+9c, the deficit from ca² grows by at most 9+9c every three steps. Thus R(a)≥ca²−O(a) for all sufficiently large a and hence the announced leading constant. This proof does not optimize the linear loss or the initial dimension.

## Relation to Fröberg's conjecture and status

For m independent quadrics in n variables the untruncated Fröberg series is (1−x²)^m/(1−x)^n. Its fourth coefficient equals

    binom(n+3,4)−m p+binom(m,2)
      = r(r+1)/2 − n²(n²−1)/12,  r=p−m.

Thus the necessary Gauss dimension bound is exactly the sign threshold in degree four. Near the threshold the preceding degree-three coefficient is positive (its leading term is [1/6−(1/2−1/sqrt(6))]n³), so truncation first at degree three does not explain the result. The present claim gives vanishing on the side m≥(1/2−1/sqrt(6))n²+O(n), with an unspecified sufficient positive linear buffer, and the matching necessary leading term. It does not identify the exact integer threshold, the dimension of the quotient on the other side, or the full Hilbert series.

Scope of literature check: Fröberg–Löfwall, Generic forms, arXiv:2504.13591, discusses the Hilbert-series formulation and the distinction between commutative and associative presentations. Nenashev, A note on Fröberg's conjecture for forms of equal degrees, C. R. Math. 355 (2017), 272–276, presents sufficient ranges; this work is not used as a theorem here. Boij–Dannetun–Lundqvist, Independence of generic forms and the Fröberg conjecture, arXiv:2605.03872, Theorem 1 treats d>2, and Theorem 2 reaches 2d−1, hence neither statement includes degree four for quadratic generators. No novelty claim or exhaustive negative literature conclusion is made. Sources: https://arxiv.org/abs/2504.13591 ; https://www.numdam.org/item/10.1016/j.crma.2017.01.011.pdf ; https://arxiv.org/abs/2605.03872 .

The parts most in need of an independent reconstruction are the projective rank-avoidance incidence for the Weyl blocks, the Buchsbaum–Rim degree/grade hypotheses, blockwise initial coefficients (individual target coordinates must not be ordered prematurely), and the support-dependent cubic incidence after adjoining a free polynomial block. No fact admission is claimed.
