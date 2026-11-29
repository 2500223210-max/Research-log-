# Exactly q commuting radial speed measurements at a singular marked point

Internal research note for the 2050 session. Fix a coordinate origin, n≥1 and 1≤q≤n. For f from a neighborhood of 0 in real n-space to Euclidean q-space measure the squared speeds |Xf|² along the q fixed analytic fields
[
 E=\sum_{j=1}^n x_j\partial_j,\qquad
 X_i=E+s x_i\partial_i\quad(1\le i<q),\quad s>0.
]
The fields commute and vanish at 0. Assume T=df(0) is onto and its columns tᵢ=T eᵢ for i<q are independent. This is a nonempty first-jet Zariski open condition. The marked point and the source coordinates are part of the data.

**Upper bound.** If g has the same measured Taylor series as f, their Taylor series differ by a single ambient Euclidean motion. For real analytic f and g, or for two germs in a quasianalytic linear class with injective Taylor map, equality of the measured germs implies actual congruence. For arbitrary smooth f,g the general conclusion proved here is formal. A finite version recovers Taylor terms through order k from the measurements through order k+1, k≥1.

Indeed the quadratic Euler-speed term is |Tx|², so both derivatives have the same Gram matrix. Their maps on the common quotient by ker T yield an isometry of the full ambient space. Apply that orthogonal map and a translation to align both values and derivatives. Suppose the aligned series agree below degree k≥2, and denote the homogeneous degree-k part of g−f by h. In a speed difference the only term of degree k+1 is twice (XT x)·Xh, where XT x denotes the action of the field on the linear map x↦Tx. The product of two differences has degree at least 2k>k+1. Write L=Tx. The Euler measurement gives L·h=0; differentiating it gives L·∂ᵢh=−tᵢ·h. Substituting into the Xᵢ measurement gives
[
 0=(L+s x_i t_i)\cdot(kh+s x_i\partial_i h)
 =s x_i(k-1+s x_i\partial_i)(t_i\cdot h).
]
On a monomial x^α the parenthesized operator has eigenvalue k−1+sαᵢ>0. Consequently tᵢ·h=0 for all i<q. Their fixed common orthogonal complement is one-dimensional. Thus h=c(x)v for a fixed nonzero v in that line. Since T is onto, x↦v·Tx is a nonzero polynomial, so L·h=0 gives c=0. This includes q=1 with an empty list of tᵢ. Induction proves the upper bound; each step uses only the stated measurement degree.

## Lower bound for arbitrary analytic linear channels at this very point

Let A consist of m<q finite-order scalar linear differential operators on a symmetric metric tensor with fixed real analytic coefficient germs at 0, of any rank at the marked point. In any nonempty open subset of the finite jets of maps at 0 one can find two noncongruent real analytic map germs with those jets in the open set and with exactly the same A-measurements. Indeed one can take two maps sharing the same chosen finite jet, provided a full-rank midpoint jet is chosen in the open set (extend to a first jet if only values were specified).

Choose such a polynomial midpoint f. Let L_fW have entries fᵢ·∂ⱼW+fⱼ·∂ᵢW and put D₀=A L_f, an m-by-q operator matrix of order at most d. Let F be the field of fractions of the ring of real analytic germs at the given point. In its differential operator ring write the unknown column Q with coefficients on the right in the form Qⱼ=Σ_{|α|≤N}∂^α∘aⱼα. The equation D₀ Q=0 is linear over F in these right coefficients: compute D₀ᵢⱼ ∂^α in the right-coefficient basis first, then multiply its coefficients by aⱼα. There are q binom(n+N,n) unknowns and at most m binom(n+N+d,n) equations. For large N the former number is greater, hence there is a nonzero column Q over F. The right-coefficient monomials are independent by the ordinary operator normal form. Multiply **on the right** by a common nonzero analytic denominator b for all the right coefficients. Then Q'=Q∘b has analytic right coefficients at the very origin, is nonzero, and D₀ Q'=0. No ordinary-point translation or analytic existence theorem is needed.

For any prescribed integer J, choose analytic φ such that W=Q'φ is a nonzero germ and vanishes to order greater than max(J,1). For example take φ=x₁^M exp(tℓ·x) with M>max(J,1)+ord Q'. The column Q'∘x₁^M is nonzero (a component has nonzero product principal symbol). Choose real ℓ where that component's highest symbol is a nonzero analytic germ; varying t avoids the finitely many roots of the resulting nonzero polynomial over F, after canceling exp(tℓ·x). Set f±=f±W. Then
[
 A\big(m(f+W)-m(f-W)\big)=2A L_fW=0.
]
The endpoints have the same J-jet and same full-rank derivative and value at the marked point. A hypothetical congruence must therefore have identity orthogonal part and zero translation; it would give W=0. This proves the marked-point lower bound, even for channels that vanish or have variable rank at 0. This is a statement against uniform uniqueness on a finite-jet open set; the midpoint construction does not prescribe either full endpoint germ in advance.

## Smooth distinctions

For q=1 and a smooth general endpoint, the single Euler speed gives actual smooth congruence. The function Ef has regular zero at 0 because d(Ef)(0)=df(0)≠0. On the two sides of this smooth hypersurface Eg equals Ef or −Ef; smoothness of Eg across its regular zero forces the signs to agree. The continuous function g∓f has zero Euler derivative, so it is constant along every radial segment and equals its value at the origin.

There is also a direct smooth test when the midpoint F=(f+g)/2 is affine with onto derivative T satisfying the column condition. Write W=(g−f)/2. The exact equalities say (XT x)·XW=0. Constant and linear terms of W give an infinitesimal ambient motion: Euler forces (Tx)·DW(0)x=0, hence DW(0)=S T for a skew S (polarize and use surjectivity of T). Subtract that velocity and the constant term. With W now zero to first order, the Euler equation implies E(L·W)=L·W, hence L·W=0 along contracting rays. The other equations give (Xᵢ−1)(tᵢ·W)=0 by the same product rule as above with EW in place of kh. The backward linear flow of Xᵢ contracts all coordinates at least as fast as exp(t) for t≤0. Since W is of order two, the eigenvalue-one equation forces tᵢ·W=0. Then L·W=0 and surjectivity of T force W=0 by continuity off and on the zero hyperplane of v·L. Before subtraction W was an ambient Killing velocity along F, giving congruent endpoints by the Cayley transform. For a general smooth midpoint and q≥2, equality of Taylor series leaves a possible flat difference; the homogeneous argument does not give smooth unique continuation.

In the smooth lower bound for m<q, a punctured version of the right-coefficient linear algebra gives even a flat nonzero germ. On disjoint balls accumulating only at 0 take a smaller constant-rank open in each, choose a nonzero smooth kernel section and multiply by a cutoff; the right-coefficient equation is preserved. Apply each resulting column to a compactly supported test function producing a nonzero velocity in that ball. Scale the sequence sufficiently fast (for example to bound derivatives through order j on ball j by 2⁻ʲ times its minimum distance from 0 to power j). Their zero-extended sum is smooth, flat at 0 and nonzero on every neighborhood, and solves the exact linearized measurements. The same two-endpoint and surjectivity argument gives noncongruent smooth germs with identical infinite jets.
