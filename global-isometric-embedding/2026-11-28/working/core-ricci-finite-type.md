# The normal Ricci-defect Bianchi system is generically of finite type at critical codimension

Let dim T=n, m=n−1, q=s_m=m(m+1)/2, and dim E=q. Write h∈E⊗Sym²T*. If h and a metric normal connection obey Gauss and Codazzi, its normal Ricci defect C∈Λ²T*⊗so(E) satisfies two *linear homogeneous* equations when h and the normal connection are fixed:

    β_h(C)(X,Y,Z;u):=Σ_cyc C(X,Y)h(Z,u)=0,    d^{D^E}C=0.

These are the off-diagonal and normal diagonal components of the ordinary differential Bianchi identity for the combined tangent/normal metric connection (whose only curvature block is C). The first equation alone always has nonzero symbol space at critical codimension for n≥3, as in 06-ricci-bianchi.md.

**Theorem.** For every n there is a nonempty Zariski-open subset of complex h on which the displayed pair has no nonzero complex characteristic covector. Its real part is Zariski open dense as well. Equivalently for such h and any nonzero ξ, there is no nonzero C∈ker β_h satisfying ξ∧C=0.

### Fixed hyperplane calculation

Identify so(E) with Λ²E* using the normal metric; all arguments below use alternating forms on E and do not require any intermediate image subspace to be nondegenerate. Fix H=ker ξ, t∈T with ξ(t)=1 and B=h|Sym²H:Sym²H→E. Write k=corank B, K=ker B, E'=im B, F=E/E'. Let f:H→F be h(i,t) mod E'. Assume f is onto, and set P=ker f. For i∈P choose a lift X_i∈Sym²H solving B X_i=h(i,t), defined modulo K. Write s_2f=Sym²f. A sufficient condition for no characteristic in direction ξ is

    W:=s_2f(K)+span{s_2f(X_i): i∈P}=Sym²F.                   (A)

The left side is intrinsic despite the lift ambiguity. If k=0 the condition is automatic.

Indeed ξ∧C=0 means C=ξ∧A where only A|H matters, so write A_i∈Λ²E* for i∈H. The restricted Bianchi equation says A_i(h(j,u),v)=A_j(h(i,u),v) for i,j∈H,u∈T,v∈E. In particular A_i(B(j,l),v) is fully symmetric in i,j,l∈H. We claim A_i vanishes on E'×E': writing T_{ijl,ab}=A_i(B(j,l),B(a,b)), the homogeneous relation T_{ijl,ab}+T_{iab,jl}=0 follows by alternation in E. For any five vectors, the possible pair positions form the vertices of the connected odd-cyclic Petersen graph, on each edge adjacent values summing to zero. Thus T vanishes and the claim follows by spanning.

Fix a complement F≅E/E'. Write U_α(i,j,l)=A_i(B(j,l),α) for α∈F and ω_i=A_i|F×F. The above symmetry makes U_α a cubic. Pair the remaining equation A_i(h(j,t),·)=A_j(h(i,t),·) with B(r,s). Vanishing on E'×E' gives

    U_{f_j}(i,r,s)=U_{f_i}(j,r,s).

If i∈P, surjectivity of f shows U_α vanishes whenever any of its three arguments is in P. It therefore descends to a cubic on F. The last formula then gives a fully symmetric Q∈Sym⁴F* such that U_α(i,r,s)=Q(α,f_i,f_r,f_s). Since B(K)=0, Q vanishes upon contraction on s_2f(K). For i∈P and j arbitrary, pair the equation A_i(h(j,t),·)=A_j(h(i,t),·) instead with α∈F. The mixed part on the left vanishes because f_i=0, giving

    ω_i(f_j,α)=Q(α,f_j,s_2f(X_i)).

The left side is alternating and the right side symmetric in (f_j,α); hence both vanish. This proves Q kills the rest of W. Condition (A) implies Q=0, so all the mixed blocks vanish. What remains is ω_i(f_j,α)=ω_j(f_i,α); surjectivity first makes ω_i=0 for i∈P, then the descended trilinear tensor on F is symmetric in the first pair and alternating in the last pair, hence zero. Consequently A|H=0.

### Avoidance over all hyperplanes

Work over C. For fixed ξ the spatial matrix B is an arbitrary q×q matrix; h(i,t) is arbitrary independently. Its exact-corank-k stratum has codimension k². If k²>m, a generic h avoids this stratum for all ξ∈P^m already. For k²≤m, failure of surjectivity of f adds at least m−k+1 conditions, for total k²+m−k+1>m when k≥1.

On the remaining stratum, to fail (A) a nonzero projective functional ℓ∈P((Sym²F)*) must annihilate W. Hold E' and f fixed. Since s_2f is onto, ℓ∘s_2f defines a nonzero linear functional on Sym²H. The arbitrary k-plane K must lie in its hyperplane, imposing k independent conditions on Gr(k,Sym²H). For each vector of a basis of P (dim m−k), h(i,t)∈E' can be chosen freely, equivalently X_i mod K can be chosen freely, independently. Each such column being annihilated by ℓ∘s_2f imposes a further independent condition, since this nonzero functional descends to Sym²H/K. Thus there are m conditions for fixed ℓ. Varying ℓ loses at most s_k−1 conditions. In particular the total fixed-ξ codimension of the bad incidence locus is at least

    k²+m−s_k+1 = m+k(k−1)/2+1 > m .

The bad characteristic incidence itself is closed: parameterize ξ and a nonzero C by projective spaces and impose β_h C=0, ξ∧C=0. Its projection on h is closed by projectivity. The estimates above show its dimension is strictly smaller than the space of h after allowing the m-dimensional family of ξ. The complement is a nonempty Zariski open over the reals as well.

### Consequences for smooth data that stay in the good locus

For fixed h let Z=ker β_h, r=dim Z. The fiber of the first prolongation Z₁ consists of the kernel of Alt:T*⊗Z→Λ³T*⊗Λ²E*. Higher Z_j are the successive symmetric prolongations. The graded dual module ⊕ Z_j* is generated in degree zero by Z*, with its degree-one relations given by the transpose of Alt. Its presentation matrix has entries linear in a covector. Absence of nonzero complex characteristics means its rank-r minors have no common projective zero. The minors annihilate the cokernel by the adjugate identity. One may choose n homogeneous combinations of degree-r minors forming a system of parameters in the polynomial ring (successively cut the projective base locus); they form a regular sequence, so their quotient vanishes in degrees above n(r−1). Hence Z_j=0 for j>n(r−1). This finite bound is deliberately coarse; r=0 is trivial.

If h(x) and the connection are smooth on a connected region and h(x) stays in the indicated locus, an actual defect solving both equations is determined throughout the region by a finite jet at any one chosen point. One can see the propagation directly, without fixing a rank stratum for ker β_h: at a point choose j with Z_j=0. Differentiate the algebraic equation j times and the closure equation j−1 times. The resulting leading linear map on symmetric j-th partial derivatives of C is injective, hence remains so in a neighborhood. A smooth left inverse expresses all order-j derivatives linearly in derivatives of orders <j. Uniqueness along curves for the lower jet follows by ordinary linear differential equations. Propagating the zero germ along a path works even if j changes, since at an endpoint of a region of vanishing all finite derivatives vanish by continuity. In particular local vanishing of the Ricci defect implies vanishing throughout such a connected region. The result does not assert that every Gauss–Codazzi solution has zero defect; finite type allows nonzero global parallel prolongations.

For the uniform random modular matrix convention of work/ricci-symbol.py, additional exact computations over GF(1009) (working script core-ricci-prolong.py) gave the symbol dimensions

| n | dims Z, Z₁, Z₂, … until zero |
|---|---|
| 3 | 1, 0 |
| 4 | 10, 4, 1, 0 |
| 5 | 55, 55, 25, 5, 1, 0 |
| 6 | 209, 330, 246, 110, 36, 6, 1, 0 |

These numbers are not needed in the generic-characteristic proof; they are not asserted to give a closed formula in n or ranks over the real numbers.
