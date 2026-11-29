# One elementary rank-one cubic removes the first metric stresses

For maximal target and n≥3, jacobian-general-lower.md already proves that the least order of a genuine full metric relation is at least 2n+1. The two-layer construction in jacobian-moving-span-star-lift.md also shows how the frozen symbol's first cofactor stress is removed by actual third derivatives. The following refinement gives a rank-one graph cubic for all degrees through 2n−1. It does not improve the strongest order and uses no scalar Hessian closure.

Take the same tangent frame u₀,...,u_n with unique relation Σc_i u_i=0 and ℓ_i(ξ)=ξ(u_i). The normal Hessians h_ν form a basis of the quadrics vanishing on the frame. Choose two fixed real vectors v in the tangent space and w in its dual. The polynomial graph consists of the components

    F_ν(x)=h_ν(x,x)/2 + h_ν(v,v) w(x)^3/6.

For each pair a,b choose a nonzero τ on ℓ_a=ℓ_b=0 and outside all the other hyperplanes. Pick η annihilating the remaining n−1 frame vectors, and write τ⊙η=Σd_ν h_ν. In the two-layer ordinary strain test, if the top homogeneous stress is CP with C the cofactor and deg P=j−n, pair it with the preceding symbol kernel at τ. The derivative hitting P drops out since C(τ)=0. Up to a nonzero constant, the obstruction is

    P(τ) τ(v) η(v) w(u_a) w(u_b) w(c_a u_a+c_b u_b) Π_{i≠a,b}ℓ_i(τ).

Indeed Σd_ν h_ν(v,v)=(τ⊙η)(v,v), and the symmetrized differential of the cofactor is the symmetric product of u_a,u_b,c_a u_a+c_b u_b times the displayed remaining factors. For the finite list of initially chosen τ, both v and w can avoid all listed real hyperplanes simultaneously. On every pairwise intersection the multiplier consequently stays nonzero on a dense open set. Thus P vanishes on the star of all pairwise intersections. Restricting to each individual hyperplane gives n distinct linear divisors, so deg P<n forces P to vanish. For j<n the diagonal homogeneous stress was already zero.

The diagonal block and the preceding layer's kernel corrections therefore fill every metric output layer through 2n−1 at this single cubic graph, preserving all previously matched output layers. This is surjectivity of the ordinary metric jet Jacobian, hence excludes universal metric relations through that order. At j=n it suffices to use just one τ because P is constant. At n=2 the pairwise intersection has no nonzero τ; codimension zero gives the actual second-order flatness identity, so the uniform n+1 bound requires n≥3. No extension of this rank-one cubic calculation to the layer 2n is claimed.
