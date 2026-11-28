# Analyticization of a free isometric projective core in the same dimension

**Proposition.** Let h be real analytic on X=RP^d. Every smooth free isometric embedding U:(X,h)→R^D can be C²-approximated by real analytic free isometric embeddings into the same R^D.

Use the round metric and its connection. Let X_a be the standard infinitesimal rotations with an Ad-invariant inner product on so(d+1), and on each natural tensor bundle write T=Σ L_{X_a}²−I. The infinitesimal rotations span every tangent space, so T is elliptic with negative-definite L² form, invertible C^{0,α}→C^{2,α} in the sense of its solution operator. Equivariance of d and K=2sym∇ implies that they intertwine the corresponding T's. For a vector-valued v let

    S=dv·dv,   p=<Tv,dv>,   q=2Σ_a d(X_a v)·d(X_a v)+S−2<Tv,∇²v> .

Leibniz and equivariance give TS=Kp+q. The identity S=K T⁻¹p+T⁻¹q follows first for smooth v and then distributionally at C^{2,α} regularity, or by working in little Hölder spaces throughout. Both P=T⁻¹p and Q=T⁻¹q are bounded quadratic maps C^{2,α}→C^{2,α}.

Approximate U in C^{4,α} by a real analytic free embedding F (finite round spherical-harmonic partial sums upstairs, retaining even harmonics). Let H=h−dF·dF. At each point define v as the minimal norm solution of

    <dF,v>=−P(v),    −2<∇²F,v>=H−Q(v).

Freeness makes the linear right inverse an algebraic Gram inverse in dF and ∇²F, with bounded C^{2,α} norm uniformly for all such sufficiently close approximations. Hence the right side followed by that inverse is a contraction on a fixed small C^{2,α} ball when H is small. Its solution depends real analytically in Banach spaces on F in C^{4,α} and h in C^{2,α}, by the analytic implicit function theorem. For the solution,

    d(F+v)·d(F+v)=dF·dF+K<dF,v>−2<∇²F,v>+S=h.

All operations including the Casimir and Gram inverse are equivariant under SO(d+1). Since F and h are real analytic on a compact analytic homogeneous space, their rotation orbits are Banach real analytic in the respective finite-order Hölder norms (use complex extensions over a uniform neighborhood or uniform Cauchy estimates on finitely many charts). Uniqueness of the small fixed point implies that the orbit of v is likewise analytic. Evaluation at a fixed point and local analytic sections of SO(d+1)→RP^d imply v analytic. The arbitrarily small C² displacement preserves freeness and embeddedness.

**Analytic tube.** Given this free F in R^{N−1}, include the hyperplane into R^N and start with constant velocity e_N. This matches h'_0=0. Solve for F_tt by the N inner products against F_t, F_i and F_{ij}:

    <F_tt,F_t>=0,     <F_tt,F_i>=0,
    <F_tt,F_{ij}>=<F_{ti},F_{tj}>−(1/2)∂²_t h_ij.

The matrix is invertible initially by free core and continuity, and the system is noncharacteristic Cauchy–Kowalevskaya for analytic h_t. Differentiation of <F_t,F_t>, <F_t,F_i>, <F_i,F_j> confirms exact metric propagation. The F_{ij} equation in each chart transforms with the others, so local unique solutions glue. Compactness yields a common two-sided collar. Injectivity follows for a sufficiently thin collar by compactness plus local embeddings along the embedded core.

**Conditional source of a smooth free core.** The Yang–Wang preprint, https://hexagonmath.org/pdf/2611.00824v1, Proposition 3.1, states two-sided metric perturbability near any phase-regular F₀ in D≥s_d+1 with arbitrary prescribed C² tolerance. Here U₀ is phase regular because ker II is a line spanned by C_x≠0 and one can choose ξ with C_x ξ≠0. D=N−2=s_d+d−1≥s_d+1 for d≥2. With q=xᵀBx, choose the C² tolerance so that (u,q) stays free near (U₀,q), which is a linearly rescaled full Veronese. Apply the stated proposition to h−ε²dq² in the target R^{N−2}. The map (u,εq) then induces h in R^{N−1} and is free for every ε≠0. U₀ itself is an embedding: rank of xxᵀ−yyᵀ is ≤2, whereas rank B is 3. Smallness preserves embeddedness. The analyticization and collar assertions above are independent of this preprint once existence of a smooth free realization is granted.
