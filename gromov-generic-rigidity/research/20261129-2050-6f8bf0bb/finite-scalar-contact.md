# Finite contact from differentiated universal scalar rows

Team 20261129-2050-6f8bf0bb. Derivation awaiting independent review, supplementing scalar-differentiation.md. The only geometric input is the finite metric-row recovery stated there (first variation of universal metric-jet identities). No mixed second variation or graph Hessian example is used. This gives a short finite-point argument, not the best previously proposed order from the balanced-frequency method.

Fix n<q=n+r<n(n+1)/2, n≥3, smooth maps near an interior marked point p. Coordinates and source parameters are fixed. Write m=Df, assume df injective and h_f:Sym²TV→N_f onto on a neighborhood, and set H=im h_f*. At the marked point require H∩(ξ⊙T*)=0 for some ξ≠0. Assume there is a finite family of rows L_α(j^K m) on symmetric tensors whose common kernel at each point of the neighborhood is H, and whose scalar expressions

    L_α(j^K Df) [ Hess_(Df) f^b ] = 0

are universal for immersions. More precisely, the rows are smooth functions of the raw metric K-jet on an ambient chart (polynomials in the principal-symbol construction); the indicated identity holds along arbitrary smooth variations of f there, and for a comparison endpoint with the same marked metric jet and any nearby jets in that chart, without requiring the comparison endpoint itself general. Take K≥2. The noncharacteristic and rank assumptions need only hold at p, as they are open. They are generic marked-jet assumptions on the first endpoint in the prior works. No claims about a compact source or mapping-space topology are needed here.

**Claim.** For any e≥0, equality of metric jets through L=2K−1+e implies equality of the parameterized map jets through e+2 up to one Euclidean motion, for every unrestricted comparison. In particular 2K−1 suffices for the full marked second frame. We prove this by an explicit one-endpoint linear differential left inverse for the derivative of the osculating affine coefficients, of order at most K−1 in the scalar residual. This is not an assertion that order K−1 is optimal.

## Projections and residual

Choose any smooth positive definite auxiliary fiber metric on symmetric two-tensors in the chart. Let Π be the resulting smooth projection onto H; it can be obtained from h_f* and an invertible Gram minor. For any scalar function u define a(u) in ambient R^q by requiring that its tangent component be df(grad_m u) and that its normal component solve

    h_f* a(u)_N = Π Hess_m u.

The normal equation has a unique solution by normal surjectivity; the construction is linear in the derivatives of u and smooth in the first and second jet of f. Put R(u)=(1−Π)Hess_m u. Direct differentiation, with f_i=∂_if, gives the exact ordinary-coordinate identities

    u_i = ⟨a(u), f_i⟩,      u_ij = ⟨a(u),f_ij⟩ + R(u)_ij,
    ⟨∂_i a(u), f_j⟩ = R(u)_ij.

Conversely the row tuple L_α Hess_m u and R(u) determine each other by smooth fiberwise linear maps: the row map restricted to any complement of H is injective of constant rank, with a smooth left inverse after fixing a minor.

## A pointwise differential left inverse

Fix a constant v∈R^q and scalar c, put φ=⟨v,f⟩ and W=(φ−c)a(u)−uv. The linear metric variation along this ambient vector field is

    δm_ij = ⟨∂_i W,f_j⟩+⟨∂_j W,f_i⟩ = 2(φ−c)R(u)_ij.

Differentiate the universal scalar row along f+sW. In the following formula the row and its differential are evaluated at j^K m. In any fixed chart it gives

    L_α[Hess_m W^b]
      = L_α[ (δΓ)^k_ij f^b_k ]
        − dL_α[j^K δm] [Hess_m f^b] .

Here δΓ is the standard first order linear operator in δm for the Levi-Civita connection. This is a genuine identity for every choice of u,v,c and b; it is not restricted to zeros of the residual. Now evaluate at a variable point y and set the previously constant parameter c=φ(y) only after differentiating. Every derivative of (φ−c)R(u) at y of order ≤K uses derivatives of R(u) through at most K−1. In expanding Hess_m W^b at y, the (φ−c) Hess_m a_b term vanishes, a_b Hess_m φ is killed by L_α, and −v_b Hess_m u contributes −v_b L_α R(u). The remaining term is L_α[dφ⊙ da_b], with ⊙ the sum of the two tensor products. Thus

    ( L_α[dφ⊙da_b] )_α = D_{f,v,b}(j^{K−1}R(u)),

for an explicitly specified linear combination obtained by the two displayed identities and the product rule. Its coefficients are smooth in y and the finite jet of f.

Choose at p a constant vector v such that dφ(p)=ξ, possible by immersivity. The map η↦(L_α[dφ⊙η])_α is injective at p because its zero set means dφ⊙η∈H and η↦dφ⊙η is injective. On a smaller neighborhood a fixed minor gives a smooth left inverse. The same v works for all output b. Applying this pointwise left inverse yields a smooth one-endpoint operator

    da(u) = D_f(j^{K−1}R(u)) .

In particular j^{K−1+s}_p R(u)=0 implies j^s_p da(u)=0 for s≥0. No actual partner, integration or global smooth solution is used in this implication. Although c was specialized to φ(y), the final pointwise formula for every y is smooth; one may differentiate that resulting identity to take more jets. One must not substitute c=φ as a function before computing δm or Hess W.

## Applying the estimate and anchoring the Gram calculation

Let m'=Dg agree with m to L=2K−1+e at p. Then g is also immersive on a smaller neighborhood. Universality gives L_α(j^K m')Hess_{m'}g^b=0. Since j^K m'−j^K m vanishes to L−K, and the two Christoffel symbols agree through L−1, the residuals R_b=R(g^b) vanish through h=L−K=K−1+e. This comparison is jetwise, not an equality of tensors on the neighborhood. Put the rows a(g^b)ᵗ into B. The left inverse implies j^e_p dB=0, and the first exact residual identity gives dg=B df everywhere. Consequently j_p^{e+2}g agrees with B(p)j_p^{e+2}f up to translation; here the positive derivatives of B through e+1 vanish.

It remains to establish orthogonality at p without requiring another block of K derivatives. Set

    u = (|g−g(p)|²−|f−f(p)|²)/2,
    a₀ = Bᵗ(g−g(p))−(f−f(p)),    Δ=m'−m.

Then a₀ matches the tangent gradient of u exactly. Computing the covariant Hessian using the common reference connection of m gives

    Hess_m u − h_f* (a₀)_N = Δ+ Σ_b (g^b−g^b(p)) R_b .

Hence

    R(u)=(1−Π)Δ+ Σ_b (g^b−g^b(p))R_b,
    a(u)−a₀=(h_f*)^{-1} ΠΔ

where the latter inverse is taken from H to the normal space only. The anchored factor gains one vanishing order, giving j_p^{h+1}R(u)=0; Δ itself is zero through L≥h+1. The left inverse thus shows j_p^{e+1}da(u)=0. In the normal correction to a₀ the derivative of Δ is known to the required order (L≥e+2). Differentiating a₀, the term (dB)ᵗ(g−g(p)) also vanishes through e+1. We obtain

    j_p^{e+1}((BᵗB−I)df)=0 .

At p already dB=0, even for e=0. The value and first derivative of this last relation show B(p)ᵗB(p)−I kills every f_i(p) and f_ij(p). These vectors span the ambient space, so B(p) is orthogonal. The translation is g(p)−B(p)f(p). No connection of the normal bundle of g or orthogonality of an approximate field before this last step was assumed.

## Regularity and status

The statement is valid for formal finite jets realized by polynomial representatives in a chart. A jet of Df through L is computed from the (L+1)-jet of f, and likewise for g. The proof may choose smooth extensions of those finite jets, then uses only the equalities at p to the indicated order. Thus for actual C^{L+1} maps the conclusion follows by replacing their marked jets by polynomial representatives; it does not require differentiating the constructed fields on low-regularity neighborhoods beyond their class. For genuinely smooth metric agreement on an open set, R_b=0 and the same identity gives dB=0 directly. This local result does not establish a sharper formal bound such as K+floor((s−1)/2)+e; the latter uses a different two-frequency calculation. Further lowering the row differentiation order requires a new cancellation.
