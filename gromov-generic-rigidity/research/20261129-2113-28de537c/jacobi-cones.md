# Ambient codimension at most n−3: the curvature at one point suffices

Continuous session 20261129-2113-28de537c; input 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. Author computation awaiting an independent fixed-version check. This is an alternative proof for a restricted range, aimed at determining how much of the universal metric-jet argument one can remove. It uses no derivative of curvature and concerns arbitrary second-fundamental-form competitors. It makes no literature priority claim.

**Claim.** For n≥4 and 1≤r≤n−3 the ordinary Gauss curvature tensor of a general r-tuple h of symmetric forms on an n-space V determines h up to an orthogonal change of normal basis. Equivalently, if
\[
 R_h(x,z,k,l)=\langle h(x,k),h(z,l)\rangle-
               \langle h(x,l),h(z,k)\rangle
\]
is the same for h and any k' with the same normal dimension, then k'=A h with A orthogonal. We work algebraically over the complex numbers and apply the result to real data. The normal scalar product is nondegenerate symmetric bilinear upon complexification, without complex conjugates.

Put d=n−1−r≥2. Associate to h the variety X_h of directions [x] such that h(x,x)=0. For general h it is a smooth irreducible complete intersection of r quadrics of dimension d in P(V); the quadratic forms in its ideal are exactly the span H of the components of h. Here one may use ordinary Bertini smoothness and irreducibility successively for the complete, basepoint-free system of quadrics, and the fact that the ideal sheaf of a positive-dimensional projective complete intersection is generated in degree two by its defining quadrics in that degree. Equivalently its homogeneous ideal is saturated and radical for a smooth positive-dimensional complete intersection. These standard algebraic-geometric inputs are part of this branch's cost.

For any algebraic curvature tensor R define Y_R to consist of directions [x] for which there is a d-plane K in W=V/⟨x⟩ satisfying
\[
   J_x(K,W)=0,\qquad R(x,z,k,l)=0\quad(z\in W,\ k,l\in K),
   \qquad J_x(z,l)=R(x,z,x,l).
\]
The first condition makes the second independent of the chosen lifts of k,l; the lift of z can always be changed by a multiple of x. One can equivalently use the (d+1)-plane over K in V and require R(x,V,above K,above K)=0, which includes the Jacobi condition. Both are closed conditions on projective flags and Y_R is closed. If h(x,x)=0, the map h(x,·) descends to W with target of dimension r; choose any d-plane in its kernel. The two curvature conditions follow immediately. Thus X_h⊆Y_(R_h), with no derivative-rank or reality restriction on a realization.

**Dimension of the extraneous flags.** At fixed x and K choose a complement W to x and let W=K⊕Z with dim Z=r. The freely specifiable blocks of h are λ=h(x,x), linear forms a_i=h_i(x,·) on W and symmetric forms b_i=h_i|_W. Consider λ≠0, using finitely many charts, say λ₁≠0. Replace b₁ in the coordinate list by the arbitrary symmetric matrix
\[
       J=\sum_i\lambda_i b_i-\sum_i a_i\otimes a_i.
\]
This is an invertible coordinate change with λ,a,b₂,…,b_r retained. Requiring J(K,W)=0 costs rd+c independent parameters with c=d(d+1)/2. For i>1 set a'_i=(a_i−λ_i a₁/λ₁)|_K. These are still independent free covectors on K before further restrictions, since J is already an independent coordinate.

* If all a'_i vanish, this costs (r−1)d additional parameters. The case r=1 is included. After allowing the rd parameters of the Grassmannian of K, the net codimension at fixed x is at least c+(r−1)d>r, since d≥2.
* Otherwise fix an index i with a'_i nonzero. With J,λ,a and all b_j, j≠1,i, fixed, vary the mixed entries b_i(z,·)|_K for z running over a basis of Z; b₁ is adjusted automatically to keep J fixed. For each such z the variation of the remaining constraint R(x,z,·,·)|_(K×K) is exactly a'_i∧δb_i(z,·)|_K. This map has positive rank because dim K≥2. For the r distinct z these are independent groups of input coordinates and independent output tests. Thus the remaining affine equations cost at least r parameters, uniformly over this stratum. After the same Grassmannian allowance the net codimension at fixed x is at least c+r>r.

Including [x] then adds n−1 parameters. By the dimension-of-fibers bound, for a dense-open set of h the subset of Y_(R_h) outside X_h has dimension < n−1−r=d. Dropping flags or taking the closure of this extraneous constructible subset cannot increase its dimension. This argument deals with rank-deficient Jacobi matrices as well: it never presumes K is their entire kernel.

**Identifying every competitor.** X_h is the unique irreducible component of Y_(R_h) of dimension d and there are no larger components. For any k' with the same R, its r homogeneous scalar quadrics have a projective common zero set X_(k') of dimension at least d (projective dimension theorem, allowing dependent or zero equations). This set is contained in Y_R. Some irreducible component of X_(k') of dimension ≥d must therefore equal X_h. Every component of k' vanishes as a polynomial on X_h, so belongs to H. Hence k'=A h for a constant matrix at the point. No genericity of k' is required.

On another dense-open set of h the Gauss map in the normal pairing is injective: if a symmetric bilinear form B on the normal space satisfies ⟨B h_ik,h_jl⟩−⟨B h_il,h_jk⟩=0, then B=0. For a witness take h_a=x¹⊙x^(a+1) for a=1,…,r, possible since r≤n−1. Here h_11=0 and h_(1,a+1) give the r normal basis vectors. The (1,i,1,j) curvature equations read the negatives of every matrix entry of B. Genericity follows by a nonzero minor, independently of whether this star witness itself defines a smooth complete intersection. Apply the injectivity to B=AᵗA−I to obtain the required isometry. Real independent h and real k' give real A by resolving in an independent real row basis.

For actual smooth maps satisfying these pointwise generic hypotheses on a neighborhood, the normal isometries are smooth by a fixed independent normal frame of h values. The three-line skew-polarization in two-variations.md then gives one local Euclidean motion. The fixed-domain conclusion still requires a separate open-dense globalization. For r=n−2 the necessary space K has dimension one and the wedge rank argument in the second case stops. This identifies the limit of this proof, not a counterexample to rigidity beyond it.
