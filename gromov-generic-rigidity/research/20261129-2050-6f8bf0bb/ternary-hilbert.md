# Complete generic metric-jet dimensions for threefolds in five-space

Team 20261129-2050-6f8bf0bb. New proof attempt, **unverified**. Finite base-case record: minimal-order.md, blob f9544cba4ae634df21a4ad66a106bb7f5df7aec6. This note proves propagation from its order-seven rank and supplies a single integral cubic graph attaining all the ranks. No assumptions about the smoothness of the image at the particular witness, or lifting formal solutions, are needed.

At one interior point of a fixed parameterized three-dimensional source let Φ_K send a (K+1)-jet of a map to Euclidean five-space to its ordinary degree-K metric jet. Set b_K=binom(K+3,3) and d_K=binom(K+2,2). Over the real or complex numbers the codimension of the Zariski closure of its image in the 6b_K-dimensional fixed-source metric jet space is

    c_K = 0                                  for 0≤K≤6,
    c_K = b_K − 3d_{K+1} + 21                for K≥7.

In fact the second formula is the differential corank at all orders above the same nonempty open set of 8-jets. It gives 6,21,43,73 for K=7,8,9,10. For K≥8 the increment c_K−c_{K−1} equals d_{K−3}−6. This is an assertion about image dimensions and infinitesimal variation of metric jets, rather than about a differential generating set for their full ideal. No map comparison, compactness or proximity hypothesis enters this calculation.

## A sparse common witness

Use the very same graph at zero for every order,

    f=(x,y,z, x²+y²+z²+xyz, x²+2y²+3z²+z³).

Direct Gaussian elimination modulo 1009 gives raw Jacobian ranks 60,120,210,336,504,714,969 for K=2,…,8. To reproduce this independently using the complete direct matrix and elimination in minimal-order.md, replace only the pseudorandom coefficient assignment in its vertical branch by

```python
vertical = ({(2,0,0):1, (0,2,0):1, (0,0,2):1, (1,1,1):1},
            {(2,0,0):1, (0,2,0):2, (0,0,2):3, (0,0,3):1})
f = vertical[a-3].get(u,0)
```

The parameter seed is then unused. This changed program was run. A second calculation using the polarized cofactor of the two Hessians, after factoring out symmetric gradients, gave the same seven ranks. The modular lower bound at K=7 and the characteristic-zero upper bound below prove rank 714 there; the full ranks for K≤6 follow directly from the witnesses. The graph has full second osculating space, and its second normal pencil is spanned by I and diag(1,2,3) up to scalar factors.

## The homogeneous symbol in any high degree

At a given immersion point one may use a rigid target motion and use a nonsingular projection of f as common source coordinates, so that f=(x,F) and dF=0 at the point. For a variation (a,v) set α_i=a_i+Σ_A v_A F^A_i. In the metric linearization the part acting on homogeneous α_{m+1} and v_m is

    (α,v) ↦ symgrad α −2Σ_A v_A H_A,      H_A=Hess F^A(0).

The annihilator of its image, with the factorial pairing in degree m, consists of polynomial symmetric matrices T(ξ) of degree m such that Tξ=0 and 〈T,H_A〉=0. Write J=span(H₁,H₂)^⊥ and choose any four-matrix basis B₀,…,B₃ of J. The coefficient column for T is a polynomial syzygy of the ternary 3×4 linear matrix C(ξ)=[B₀ξ,…,B₃ξ].

On the nonempty open set of complex pencils that can be simultaneously diagonalized with first member nonsingular and three distinct generalized eigenvalues, the common projective zero locus of the four maximal minors is finite. Indeed rank C(ξ)<3 exactly when there exists a nonzero covector η with ξ⊙η in the pencil (use symmetry and annihilation of J). Its three singular members each have rank two, each factors into two linear forms over C, and there are no rank-one members. Each projective ξ must be one of these six factors. Conversely each factor gives rank drop. The diagonalized pencil shows all six projectively distinct. A nonconstant homogeneous common divisor of all four minors would have an infinite zero set in the complex projective plane. Thus the signed minors Δ have gcd one and are not all zero. They generate the rational kernel, of dimension one, by cofactor expansion. If a rational scalar times Δ is polynomial in every component, its denominator in lowest terms divides every minor; hence the scalar is polynomial. Each minor is cubic. The homogeneous annihilator at m≥3 consequently has dimension d_{m−3}.

The weighted map accordingly has kernel dimension
     
    3d_{m+1}+2d_m−(6d_m−d_{m−3})=6,  m≥3.

The rank over C bounds real rank and the rank of a real linear map is unchanged by complexification. The six distinct factor powers constructed in minimal-order.md give a direct realization of these directions when m≥5.

## The base kernel and the residual differential operator

In addition to the 15 variations v=Af+b of a Euclidean motion (A skew), at order 7 there are 2d₈ highest vertical freedoms and six weighted top-kernel freedoms. They are independent: all the latter freedoms start at ordinary map degree ≥7 in the normalized chart, whereas a Euclidean motion vanishing through degree two is zero when the columns f_i,f_ij span five-space. Their combined dimension is 15+2d₈+6=111=825−714. Thus every map-variation jet with zero metric variation through order seven agrees through **map degree six** with a single Euclidean motion. Returning to the original coordinates preserves this contact assertion. The rank bound applies on the generic pencil locus, where the explicit modular witness attains it, so the order-seven rank is constant on an open neighborhood of the witness in jet space (and throughout an open dense set). This argument uses the ordinary differential at f, not a nonlinear implication for two arbitrary equal-metric 7-jets.

For an arbitrary input variation v along a good f work in the original fixed coordinates. Pick five columns from the first and second derivatives of f giving an invertible matrix U; use the corresponding derivatives of v for the matrix V. Put A(x)=V(x)U(x)⁻¹. For 1≤|I|≤6 set R_I(x)=∂^I v(x)−A(x)∂^I f(x). Together with A+Aᵗ these are linear functions of the derivatives of v. At every good point their jet maps vanish on the kernel of the degree-seven metric differential by the base-kernel assertion; the frame recovers the unique skew linear part of that motion. If B(x) denotes the matrix v-jet ↦ j⁷(dΦ_f v)(x), there is consequently a local smooth matrix L(x) with

    ((R_I(x))_{1≤|I|≤6}, A(x)+A(x)ᵗ) = L(x) j⁷(dΦ_f v)(x).

Here dΦ_f v is the smooth symmetric tensor with components 〈v_i,f_j〉+〈f_i,v_j〉. To justify smooth dependence without any formal integrability assumption, choose an invertible rank-714 minor of B, persisting on the patch. Use its columns as a frame for im B, its rows to recover coefficients in that frame, and apply the residual matrix to the resulting preimage. Any error lies in ker B and is annihilated. This constructs L rationally in jet coordinates on that patch. Openness ensures that every smooth representative with a good 8-jet at the base point has such a patch.

## Propagation and counting

Put K=7+t. Suppose at the marked point j^K(dΦ_f v)=0. Any finite variation jet under consideration may be represented by smooth functions. The residual identity gives vanishing of all R_I and of A+Aᵗ through degree t. For t≥1 and |I|=1,2, the exact differentiated identity

    ∂_j R_I=R_{I+e_j}−(∂_j A)∂^I f

gives zero jet through t−1 for every (∂_j A)∂^I f. Multiplying the five frame columns by the smooth inverse of U gives j^{t−1}∂_j A=0. Thus the derivatives of A of orders 1,…,t vanish and A at the point is skew. By differentiating the R_I identities up to t times, every derivative of v of orders 1,…,6+t agrees at that point with A(0) times the corresponding derivative of f. This last conclusion also holds when t=0 by the base case. Subtracting Af+b with the matching constant b makes v vanish through order K−1.

Use the normalized Monge chart only for the remaining count; vanishing through order K−1 does not depend on that choice. The degree-(K−1) metric condition first sets the tangential part of degree K to zero: its symmetric gradient vanishes, and a Euclidean Killing covector is affine (combine first derivatives of the Killing equations in cyclic order to express all second derivatives through derivatives of the symmetric gradient). A homogeneous field of degree K≥2 in that kernel is zero. At degree K the remaining variables are precisely the three tangential degree-(K+1) polynomials and two normal degree-K polynomials in the weighted symbol above, plus two arbitrary normal degree-(K+1) polynomials. The triangular substitution for α does not change their counts. By the symbol result the first group has kernel six and all the last group survives. These account for the entire kernel after the motion has been subtracted, and every element so counted actually satisfies the truncated equation. Reinstating the motion gives

    dim ker dΦ_K = 15 + 6 + 2d_{K+1},     K≥7.

Subtract from 5b_{K+1} to obtain the rank and then from 6b_K to obtain the claimed codimension. The identification of generic rank with algebraic image dimension uses characteristic zero. The uniform sufficient 8-jet condition and this calculation may be used with compact or noncompact sources locally; neither this pointwise Hilbert function nor its modular witness alone establishes smoothness of the image at a particular represented metric.
