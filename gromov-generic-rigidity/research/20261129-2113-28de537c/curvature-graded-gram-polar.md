# The ordinary two-frame as one tensor kernel of the filtered Gram tangent

Let W denote the q+1 measured slots, π:S²V*→W the fixed measurements (π is invertible at the top target q=p−1). Choose M at the first generic row-rank drop of the raw M-jet Gram map Φ. At a generic realization f let T=im dΦ_f in the graded space Y=⊕_(j≤M) W⊗Sym^j V*, using Taylor polynomials for jet coordinates. The elementary constant-rank slice argument in curvature-generic-jacobian-flag.md shows that the tangent image of every other realization is in this same T. The argument is an existence statement about the generic first-endpoint chart; maximal numerical rank alone is insufficient, even for squared linear measurements.

On the good frame chart set E=span{(dfᵃ,π Hess fᵃ)}, H=E∩W, with dim H=q−n and E→V* onto. Define, for homogeneous scalar h of degree M and (p,b)∈V*⊕W, the graded two-slot test

    ρ_h(p,b) = π(p⊙dh) in degree M−1,   −h b in degree M,

with all other slots zero. The reconstruction is exactly

    E = ker { (p,b) ↦ [h ↦ ρ_h(p,b) mod T] }.

In particular this formula computes the full ordinary projected two-frame using T with no choice of a conormal, subprincipal symbol or rational descent of individual coefficients. The underlying T is determined by the measured point on the generic locus, and can be computed at a supplied generic first realization from its single Jacobian; every realization, including a singular comparison endpoint, is covered by the same formula.

**Proof.** Put C=T∩(W⊗Sym^M). The Jacobian at M−1 is generically surjective, so C is proper (otherwise T would equal all Y). For every degree-M+1 homogeneous covector-valued polynomial α, the pure top jet π sym∂α lies in C: take a target variation W₀ homogeneous of degree M+1 satisfying (df(0))ᵀW₀=α, possible by immersion. Only the constant part of df contributes to its metric variation in order M.

For each coordinate u of any realization and every h, the linearized metric jet π(du⊙dh) lies in T. Write du=p+Bx+O(|x|²), with B=Hess u and b=πB. Up to order M the difference between that jet and ρ_h(p,b) is π sym∂(h Bx), hence is already in C. Thus the displayed kernel contains E and every partner row.

Its vertical subspace is Z(C)={b∈W: b⊗Sym^M⊂C}, hence H⊂Z(C). For the reverse inclusion pick a nonzero functional annihilating the proper top subspace C; this is used only to bound dimension. Its degree-M symmetric matrix-valued symbol S(ξ) has S(ξ)ξ=0 because C contains all projected symmetric gradients, and its coefficient vectors annihilate Z(C). Thus its W*-valued coefficients belong to ann H. The frame criterion implies that every nonzero polynomial syzygy in ann H spans ann H: for the frame-square witness the n by n+1 evaluation matrix has a one-dimensional rational kernel with linearly independent signed cofactor polynomials, and these ranks persist on the good chart. Therefore Z(C)=H. Projecting the kernel to V* gives dimension at most n+dim H=q; it already contains the q-dimensional E, completing the proof. In the reconstruction itself only a quotient and an ordinary linear kernel are formed.

If only comparison is required, subtract a first-endpoint linear combination matching the gradient of the partner coordinate. This leaves only the vertical test and Z(C)=H. Conversely a measured-only implementation can compute T from bounded-degree Veronese features. On a maximal output pivot I take features through a common degree large enough to contain the r+1-output slice relations from the generic-tangent lemma for every extra output. Their gradients already have full conormal rank, so the feature tangent kernel equals T generically. One may use the coarse explicit degree D>(r+1)3^r for a quadratic map with r≥1, since D≥r gives binom(r+2D,r)≤(3D)^r/r! while binom(r+1+D,r+1)≥D^(r+1)/(r+1)!. Thus this alternative too needs no chosen scalar relation.

## A completely primal replacement for the dimension bound

It suffices to impose the following finite open frame condition on H. For n+1 fixed nonzero source covectors η_i, the n-dimensional subspaces (H+π(η_i⊙V*))/H are hyperplanes of W/H with total intersection zero. At the projective-frame witness W/H reads the n diagonal entries and the all-ones square. For each i≤n choose η_i with coordinate i zero and all other coordinates and their sum nonzero; its image is exactly the hyperplane where coordinate i is zero. For the last choose all coordinates nonzero but their sum zero; its image is the last coordinate hyperplane. Thus the condition is nonempty and persists by ordinary minor tests.

Assume b∈Z(C) outside H and put K=H+span(b). By that condition some η=dt makes a↦π(dt⊙a) onto W/K. Here one may take linear source coordinates (x′,t) for the following polynomial calculation; the original constant coefficient projection is transported linearly. Write the projected symmetric gradient modulo K as A∂_t+Σ_i B_i∂_i, with A onto, and choose any right inverse R. For a homogeneous W/K-valued polynomial F=Σ_(j=0)^M t^j F_j(x′), let v_0=0 and successively set

    v_(j+1) = R(F_j−Σ_i B_i∂_i v_j)/(j+1).

Each v_j is homogeneous of degree M+1−j. The degree-M+1 covector field α=Σ t^j v_j solves π sym∂α=F modulo K; the final coefficient v_(M+1) is constant so its x′ derivatives vanish. In the full top slot C contains all these symmetric gradients as well as every polynomial with coefficients in K by b∈Z(C). It would therefore contain the entire top slot, contrary to properness. This proves Z(C)=H without selecting any functional, cofactor polynomial, symbol or dual space.

The reconstruction works equally for any common linear superspace T′ of the realized tangent images that projects onto all lower slots and misses some top-slot direction. Neither this primal proof nor the two-slot tensor kernel needs the exact generic image tangent. For a single measured-only finite computation, take any coarse order at which T′=ker[Π Dv(y)] is proper on the generic measured image, and project successively to find the first truncated order at which this projected superspace is proper. At that order it supplies exactly the two hypotheses above. Thus one nontrivial feature constraint suffices; no requirement that the feature gradients span the full conormal remains.
