# Exact Gram reduction of Codazzi and an integrated Ricci test

Let G be a smooth positive semidefinite section of Sym²(Sym²T*M) of constant rank q. Put S=Sym²TM, K=rad G, E=S/K with induced metric, and B:S→E the quotient. Assume G has the Gauss alternation of R(g). Signs below use R(X,Y)=[∇_X,∇_Y]−∇_[X,Y] and the Euclidean Ricci equation <R^E(X,Y)η,ζ>=<[A_η,A_ζ]X,Y>, with <A_η X,Y>=<B(X,Y),η>.

There is a unique tensor T∈Sym³T*M⊗Sym²T*M with

    T_{pij,kl}+T_{pkl,ij} = ∇_p G_{ij,kl}.                     (1)

For injectivity label five slots 1,…,5. The ten possible values indexed by the unordered pair occupying the last two slots form vertices of the Petersen graph. Equations for all permutations specify sums of the two vertex values for disjoint pairs. The Petersen graph is connected and has an odd cycle, hence the homogeneous system has zero kernel, including for repeated arguments. For existence, the domain decomposes by Pieri as [5]⊕[4,1]⊕[3,2], while the codomain decomposes as [5]⊕[4,1]⊕[3,2]⊕[2,2,1]. The last component is the second Bianchi alternation of the derivative of the Gauss alternation; it vanishes on tensors of the form (1) by direct cyclic cancellation and on ∇G by the differential Bianchi identity for R(g). This yields the assertion (with a zero Schur module when dimension is too small). The alternation onto [2,2,1] is nonzero in dimensions ≥3, equivalently the usual representation description of algebraic covariant curvature derivatives. For a change by a fully symmetric Q∈Sym⁴T*M, the induced change in T is

    (∇_a Q_bcde+∇_b Q_acde+∇_c Q_abde−∇_d Q_abce−∇_e Q_abcd)/2.

**Exact Codazzi condition.** A metric connection on E making DB totally symmetric exists if and only if T_{abc,·} vanishes on K for all a,b,c. The connection is then unique. Its explicit formula for A,C∈S is

    <D_i(B(A)),B(C)>=G(∇_i A,C)+T_{iA,C}.                    (2)

Necessity follows by differentiating G with T_{abc,de}=<(D_aB)_bc,B_de>. For sufficiency, the right side of (2) is independent of C modulo K. For A∈Γ(K), differentiation of G(A,C)=0 gives G(∇_iA,C)=−(∇_iG)(A,C)=−T_{iA,C}, so it also descends on the first argument as a connection. Equation (1) gives metric compatibility; symmetry of T in its first three slots gives Codazzi. Thus, for a full normal space, the normal connection is determined by G and dG. Write C_{iab}=(D_iB)_ab. Its Gram is explicitly <C_I,C_J>=T_{I,·}G⁺T_{J,·} using any auxiliary metric to compute a pseudoinverse. This contraction is independent of auxiliary choices.

**Integrated necessary condition.** Let M be closed and assume full GCR. Write U=tr B. Then

    ∫ (|DB|²−|D U|²)
    = ∫ [ (1/2)Σ_{α,β}|[A_α,A_β]|²
        + Σ_{ijk}<B_ij,B(R_ki e_k,e_j)+B(e_k,R_ki e_j)> ].   (3)

Here A_α are evaluated in an orthonormal frame of E. All terms are intrinsic functions of g,G,∇G. For proof replace <D_kB_ij,D_kB_ij> by <D_kB_ij,D_iB_kj>, integrate by parts in k, commute D_kD_i, then integrate by parts in i. The uncommuted term equals ∫|D U|² using D_iB_ij=D_jU. The normal curvature contribution is −Σ<B_ij,R^E_ki B_kj>. The Ricci equation gives this as (1/2)Σ|[A_α,A_β]|²: the contraction with indices i,k is −<A_α A_β,[A_β,A_α]>_F. The commutators acting on the two covariant tangent slots give the two displayed tangent curvature terms. This proves (3).

In particular on a flat torus, the right side of (3) is nonnegative and is zero only for pairwise commuting shape operators. A constant B_α=ξ_α² (with arbitrarily chosen constant covectors) has Gauss=0 and satisfies Codazzi for the trivial flat normal connection. Including two nonorthogonal, nonparallel covectors gives noncommutation, so it cannot satisfy Ricci, even when the ξ_α|H squared span Sym²H* on a hyperplane H and the form is ordinary. If the ambient first normal is full, (2) forces the flat connection as the only candidate here.

**More than the contracted test on a flat torus.** Suppose an actual global isometric immersion F:T^n→R^N exists, in parallel flat coordinates with orthonormal parallel basis e_i. Then G is totally symmetric. The ambient third derivative splits as

    ∂_{abc}F = C_abc − Σ_i G_ab,ci ∂_iF .

Hence the six-index tensor

    (1/Vol)∫[ T_{abc,·}G⁺T_{def,·} + Σ_i G_ab,ci G_de,fi ]

is fully symmetric, positive semidefinite as a quadratic form on cubics, and is a positive sixth-moment tensor supported on the dual frequency lattice. This follows by Fourier series of F: with angular frequencies k and normalized Fourier coefficients, it equals Σ_k |F̂(k)|² k^{⊗6}. The second and fourth moments of that *same measure* are respectively the inverse-normalized constant metric in the chosen covariant coordinates (i.e. g) and (1/Vol)∫G. Positivity of moment matrices and compatibility of moments therefore give actual global integral restrictions on candidate G. If the normal span does not fill E, third derivatives may have components outside im(B), which must then be included. Higher even moments come from higher ambient derivatives of F and are likewise consistent on the dual frequency lattice.

These identities exclude explicit candidate Gram fields. They do not eliminate all admissible Gram fields for any given large-dimensional metric.
