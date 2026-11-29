# A marked origin: radial metric components and coordinate trace

Internal research note, 2050 session. Fix linear coordinates x on a neighborhood of 0 in real n-space, n≥3, and Euclidean ambient space of dimension n+1. For an immersion f let m(f)ᵢⱼ=〈∂ᵢf,∂ⱼf〉. The n+1 measurements are the n functions Σᵢxᵢmᵢⱼ and the single function Σᵢmᵢᵢ. All occurrences of transpose, gradient and trace of a source matrix below use the **fixed coordinate** Euclidean structure. No orthonormal-coordinate assumption is imposed on df(0).

**Claim.** Suppose that the normal second fundamental form of f at 0 is definite. If a real analytic map g to the same ambient space has identical measured germs and f is real analytic, then the two germs are Euclidean congruent. For smooth f and g the argument proves equality of their entire Taylor series after one ambient rigid motion. More generally it proves formal uniqueness for formal real jets with an immersed, definite first endpoint. Only the marked origin is covered; the measurement loses rank there. The theorem concerns hypersurfaces, with sign of the single unit normal free.

## Initial alignment

The linear term of the j-th radial component is Σᵢxᵢmᵢⱼ(0). Hence the two first fundamental forms at 0 are identical. In particular g is immersed there. Apply an ambient translation and orthogonal transformation to arrange f(0)=g(0)=0 and df(0)=dg(0)=T, an (n+1)-by-n matrix of rank n. Put V=im T. Choose a unit normal ν such that the symmetric matrix H with entries 〈ν,∂ᵢ∂ⱼ f(0)〉 is positive definite. Use the same ν to define K for g. These are raw normal Hessians in the chosen coordinates. The map Tᵗ identifies the tangent image V bijectively with the coordinate covector space; its use below introduces no factor (TᵗT)⁻¹ into radial contraction or coordinate trace.

Write polynomial Taylor terms with their usual factorial denominators. For any homogeneous vector polynomial w of degree l, put (sym dw)ᵢⱼ=∂ᵢwⱼ+∂ⱼwᵢ. Euler's identity gives
[
 [x\mathbin{\lrcorner}\operatorname{sym}dw]_j
   =(l-1)w_j+\partial_j(x\cdot w).
]
For l≥2 this expression has zero kernel: contraction with x gives 2l(x·w)=0, then (l−1)w=0. At degree one in the metric difference, only the tangent quadratic difference contributes, as sym dw with w=Tᵗ(g−f)₂. The degree-two radial equation forces w=0. Thus the two tangent quadratic coefficients coincide. The normal quadratic terms are respectively ν(xᵗHx)/2 and ν(xᵗKx)/2.

## The initial normal Hessian

At degree two in m(g)−m(f), all terms containing the common tangent quadratic coefficients cancel. The remaining tensor is
[
 b=\operatorname{sym}dw+(Kx)(Kx)^t-(Hx)(Hx)^t,
 \qquad w=T^t(g-f)_3.
]
The possible normal cubic difference is killed by Tᵗ. Put U=(xᵗKx)²−(xᵗHx)². Since x contracts the displayed quadratic tensor difference to ∇U/4, the radial equation reads 2w+∇(x·w)=−∇U/4. The unique solution is w=−∇U/24: U is quartic and x·∇U=4U. The trace equation gives
[
 0=2\operatorname{div}w+|Kx|^2-|Hx|^2
   =-\Delta U/12+|Kx|^2-|Hx|^2.
]
Using Δ(xᵗKx)²=8|Kx|²+4(tr K)(xᵗKx) and its H analogue yields
[
 (\operatorname{tr}K)K-K^2=(\operatorname{tr}H)H-H^2.
]
We denote this quadratic matrix map by R. It uses coordinate trace. It need not be the geometric Ricci endomorphism for the actual metric TᵗT.

For H>0 and n≥3, R(H)>0. If R(K)=R(H), each eigenvalue λ of K satisfies λ(tr K−λ)>0, hence all eigenvalues have the sign of tr K. Reflect ν for the second immersion by the ambient orthogonal reflection fixing V if needed, so K>0. Both H and K commute with the common R. In an eigenbasis for K, the eigenvalues ρᵢ of R satisfy
[
 \rho_i-\rho_j=(\lambda_i-\lambda_j)\sum_{a\ne i,j}\lambda_a.
]
The sum is positive, so K is scalar on each eigenspace of R. The same holds for H. In one common orthonormal basis, write λᵢ=exp yᵢ. Then the vector of eigenvalues of R equals the gradient of F(y)=Σ_{i<j}exp(yᵢ+yⱼ). Its Hessian on z has quadratic value Σ_{i<j}exp(yᵢ+yⱼ)(zᵢ+zⱼ)², positive for nonzero z when n≥3. Integration on line segments gives injectivity of the gradient on all of real n-space. Thus K=H after the single reflection. Now U=0 gives w=0. After this alignment the normal terms agree through degree 2 and the tangent terms through degree 3.

## Homogeneous induction

Assume k≥3, the normal terms agree through degree k−1 and the tangent terms through degree k. Write v=〈ν,(g−f)ₖ〉, and w=Tᵗ(g−f)ₖ₊₁. The degree-k metric difference is exactly
[
 b_{ij}=\partial_iw_j+\partial_jw_i+(Hx)_i\partial_jv+(Hx)_j\partial_iv
       =\partial_i\alpha_j+\partial_j\alpha_i-2H_{ij}v,
 \qquad \alpha=w+(Hx)v.
]
Indeed the leading normal first derivative of f is Hx; the squared normal difference starts in degree 2k−2>k. Every product involving the differentiated tangent difference of degree k and a positive-degree tangent first derivative is also of higher order. The measured equations say x⌟b=0 and tr b=0.

The following inner-product argument uses only the definite matrix H. Put G=H^{-1/2} and equip real scalar polynomials with the Fischer inner product 〈p,q〉=(p(G∂)q)(0), extended by summing equal-degree pairings. It is positive definite by orthogonal diagonalization of G and positivity of the resulting monomial weights. Derivation ∂ᵢ has adjoint multiplication by (G⁻¹x)ᵢ. For tensor polynomials pair component slots by G⊗G. Then
[
 \langle b,\operatorname{sym}d\alpha\rangle_{G\otimes G}
 =2\sum_{a,b',j}G_{jb'}\langle x_a b_{ab'},\alpha_j\rangle
 =0,
 \qquad
 \langle b,Hv\rangle_{G\otimes G}
 =\langle (GHG):b,v\rangle=0 .
]
In the first sum, summation over a is understood before using x⌟b=0. The second vanishes since GHG=I and the supplied trace is the coordinate trace. Thus 〈b,b〉=0, whence b=0. In particular sym dα=2Hv.

For detail on compatibility, applying the commuting-derivative combination ∂ᵢ∂ₖ bⱼₗ+∂ⱼ∂ₗ bᵢₖ−∂ᵢ∂ₗ bⱼₖ−∂ⱼ∂ₖ bᵢₗ to a symmetric gradient gives zero. Hence the same combination applied to Hv yields zero. In linear coordinates making H the identity, this forces every mixed derivative vᵢⱼ with i≠j to vanish (choose a third distinct index) and every vᵢᵢ+vⱼⱼ to vanish. For n≥3 these identities give Hess v=0. The degree-k homogeneous v is therefore zero. A symmetric gradient of α equal to zero gives all second derivatives of α zero by differentiating the equation and permuting three indices. Since α has degree k+1, α=w=0. This establishes the induction at the next order.

Taylor uniqueness for analytic germs now proves the claim. With smooth endpoints this calculation gives formal congruence; it does not establish that a flat difference vanishes on a neighborhood. The same conclusions at any finite stage use only the indicated measured homogeneous coefficients: degree k in the trace and degree k+1 in the radial components recover the normal term of degree k and the tangent term of degree k+1 after the initial alignment, for k≥2. For k=2 those statements use the initial normal-Hessian calculation. A smooth endpoint agreeing to all orders with an analytic endpoint need not be analytic merely because their jets agree; that case would require an additional unique continuation argument.
